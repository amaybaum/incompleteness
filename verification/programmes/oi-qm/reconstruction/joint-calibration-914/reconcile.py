"""Reconcile the two F1-A2 outputs without running either search.

The direct author reports raw membership. Here we independently normalize
those hits and compare them with the reconstructed representatives. Also
compare the two raw bitmaps, byte for byte, before discarding any lift.
"""
import hashlib
import json
import sys
from collections import Counter
from pathlib import Path

N = 5**9
WIDTH = (N + 7) // 8


def require(ok, why):
    if not ok:
        raise ValueError(why)


def digits(i):
    require(0 <= i < N, ("index", i))
    return tuple((i // 5**power) % 5 for power in range(8, -1, -1))


def index(row):
    require(len(row) == 9, ("arity", row))
    out = 0
    for x in row:
        require(type(x) is int and 0 <= x < 5, ("residue", row))
        out = 5*out + x
    return out


def normal(row):
    p, q, u, v, w, z, c, d, delay = row
    k = (v - z) % 5
    require(k and w != u, ("aligned joint hit", row))
    inv = pow(k, -1, 5)
    return (k*(p-q) % 5, 0, (u+z)*inv % 5, 1, (w+z)*inv % 5, 0,
            k*(c-q) % 5, k*d % 5, (delay-z)*inv % 5)


def members(data):
    for j, byte in enumerate(data):
        while byte:
            bit = byte & -byte
            yield 8*j + bit.bit_length() - 1
            byte -= bit


def valid(b):
    require(len(b) == WIDTH and b[-1] < (1 << (N - 8*(WIDTH-1))),
            "wrong bitmap length or padding")
    return b


def difference(a, b):
    valid(a)
    valid(b)
    if a == b:
        return None
    for j, (x, y) in enumerate(zip(a, b)):
        if x != y:
            bit = (x ^ y) & -(x ^ y)
            return dict(row=digits(8*j + bit.bit_length() - 1),
                        left=bool(x & bit), right=bool(y & bit))
    raise ValueError("inconsistent byte comparison")


def equal(a, b, label):
    diff = difference(a, b)
    require(diff is None, (label, diff))


def fixture(indices):
    data = bytearray(WIDTH)
    for i in indices:
        data[i//8] |= 1 << (i % 8)
    return bytes(data)


def controls():
    zero = fixture([])
    a = fixture([0, 1])
    b = fixture([0, N-1])
    endpoints = [(0, (0,)*9), (1, (0,)*8 + (1,)), (N-1, (4,)*9)]
    for i, row in endpoints:
        require(digits(i) == row and index(row) == i, "index round trip")
    equal(zero, bytes(WIDTH), "empty comparison")
    require(list(members(a)) == [0, 1] and list(members(b)) == [0, N-1],
            "fixture encoding")
    diff = difference(a, b)
    require(diff == dict(row=digits(1), left=True, right=False),
            "missed equal-size mismatch")
    return dict(passed=True, empty_equal=True, unequal_first=diff,
                index_round_trips=[i for i, _ in endpoints])


def read(name):
    return json.loads(Path(name + ".json").read_bytes())


def reconcile():
    for name in ("direct", "reduced", "reconcile"):
        require(read(name + "-controls")["passed"] is True, name + " controls")
    a = read("direct")
    b = read("reduced")
    require((a["tuples"], a["trajectories"]) == (N, 25*N), "direct coverage")
    require(b["visits"] == [125, 125, 125], "branch coverage")
    names = ["P", "H", "U", "J"] + ["stage" + str(i) for i in range(5)]
    require(len(a["stages"]) == 5, "stage vector")
    images = {n: valid(Path(n + ".bin").read_bytes()) for n in names + ["expanded"]}
    sets = {n: int.from_bytes(v, "little") for n, v in images.items()}
    for n, total in zip(names, [a[k] for k in names[:4]] + a["stages"]):
        require(type(total) is int and sets[n].bit_count() == total, ("count", n))
    require(sets["stage0"].bit_count() == N, "stage zero")
    for n, m in zip(names[4:], names[5:]):
        require(sets[m] & ~sets[n] == 0, ("not nested", n, m))
    require((sets["H"] | sets["U"]) & ~sets["P"] == 0, "P inclusion")
    equal(images["U"], images["stage1"], "U")
    equal(images["J"], (sets["H"] & sets["U"]).to_bytes(WIDTH, "little"), "H and U")
    equal(images["J"], images["stage4"], "last stage")
    equal(images["J"], images["expanded"], "raw J vs expanded reconstruction")

    # Physical positive and negative controls must also survive the large pass.
    h_bit = 1 << index((1, 0, 4, 0, 1, 0, 2, 2, 0))
    require(sets["U"] & 1 and not (sets["H"] & 1 or sets["stage2"] & 1),
            "zero release witness")
    require(sets["H"] & h_bit and not sets["U"] & h_bit, "archive witness")
    counts = Counter()
    first = None
    for i in members(images["J"]):
        if first is None:
            first = digits(i)
        row = digits(i)
        require(index(row) == i, ("joint index", i))
        counts[normal(row)] += 1
    other = [tuple(row) for row in b["representatives"]]
    for row in other:
        require(digits(index(row)) == row and normal(row) == row, ("normal form", row))
    require(sorted(set(other)) == other, "repeated or unsorted representative")
    diffs = set(counts).symmetric_difference(other)
    if diffs:
        bad = min(diffs)
        raise ValueError(("representative mismatch", bad, "in direct", bad in counts))
    for row, n in counts.items():
        require(n == 100, ("orbit", row, n))
    require(a["J"] == 100*len(other), "multiplicity")
    require(Path("witness.json").exists() == bool(a["J"]), "witness status")
    stages = a["stages"]
    drops = [x-y for x, y in zip(stages, stages[1:])]
    empty = next((i for i, v in enumerate(stages) if not v), None)
    require(drops == a["drops"] and empty == a["first_empty_stage"], "stage report")
    require(a["complete_pair_masks"] == N and a["extractions"] == 25*N, "support")
    require(a["release_checked"] == sum(a["U_by_x_where_e_equals_A"]) == a["U"]
            and sum(a["U_by_x_where_F5_differs_from_D"]) == stages[2], "U accounting")
    require(b["expanded"] == a["J"] and b["distinct"] == len(other)
            and b["candidate_overlap"] == b["survivor_overlap"] == 0,
            "reconstruction accounting")
    require(hashlib.sha256(images["expanded"]).hexdigest() == b["expanded_sha256"],
            "expansion digest")
    require(a["first_J_index"] == (index(first) if first is not None else None),
            "lexicographic order")
    if first is not None:
        require(read("witness")["effective"] == list(first), "first witness")
    return dict(raw_equal=True, normalized_equal=True, stage4_equal=True,
                direct_joint=a["J"], representatives=len(other),
                joint_twelve_position_settings=125*a["J"], first_effective_hit=first,
                drops=drops, first_empty=empty,
                bitmap_sha256={n: hashlib.sha256(im).hexdigest() for n, im in images.items()})


if __name__ == "__main__":
    require(len(sys.argv) == 2, "use controls or production")
    fn, task = {"controls": ("reconcile-controls.json", controls),
                "production": ("reconciliation.json", reconcile)}[sys.argv[1]]
    with Path(fn).open("x", encoding="utf-8") as fp:
        json.dump(task(), fp, sort_keys=True, indent=2)
        fp.write("\n")
