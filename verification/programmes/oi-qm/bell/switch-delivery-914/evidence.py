"""Read existing packed measurements. No call here advances a physical state."""
from csv import DictReader
from ring import SIZE, SITES, Trace, unpack


def rows(path):
    with open(path, encoding="ascii", newline="") as file:
        yield from DictReader(file, delimiter="\t")


def expand(row):
    """Reassemble the lag, current and address layers without replay."""
    a = Trace(row["id"], int(row["first"]), int(row["last"]), int(row["override"]))
    raw = unpack(row["fields"])
    assert len(raw) == (a.last - a.first + 2) * SIZE
    for t in range(a.first, a.last + 1):
        off = (t - a.first) * SIZE
        a.p[t] = raw[off:off + SIZE]
        a.c[t] = raw[off + SIZE:off + 2 * SIZE]
        if t < a.last:
            index = bytearray((i + 1 + int(a.c[t][(i + 1) % SIZE] == 0)) % SIZE for i in SITES)
            if t == 3 and a.override != 255:
                index[14] = a.override
            a.idx[t] = bytes(index)
    assert a.digest() == row["sha256"]
    return a


def ledger(a, t, i):
    """Resolve a read, including its unused near/far alternative and all operands."""
    p, left, near, picked, value, out = a.read(t, i)
    unused = (2 * i + 3 - picked) % SIZE
    return dict(t=t, site=i, lag=p, current=a.c[t][i], left=left, near=near,
                address=picked, value=value, other=unused, unused=a.c[t][unused],
                next_lag=a.p[t + 1][i], out=out)


def differences(a, b):
    """Include address-only changes, changed slots, unchanged outcomes and returns."""
    for t in range(max(a.first, b.first), min(a.last, b.last)):
        for i in SITES:
            x, y = ledger(a, t, i), ledger(b, t, i)
            if x != y:
                yield x, y


def masses(comparison, tick, index):
    """Yield sorted label, two exact preimages, signed numerator and denominator."""
    menu = comparison["menu"]
    offset = 2 * tick if len(menu) == 1 else 0
    left, right = {}, {}
    for side, mapping in (("left", left), ("right", right)):
        for policy in comparison[side].split(","):
            for z in "0123456789abcdef":
                row = index[comparison["group"][0], comparison["local"], policy, z]
                label = row[menu][offset:offset + 2]
                mapping.setdefault(label, []).append(row["trace"])
    for label in sorted(left.keys() | right.keys()):
        a, b = left.get(label, []), right.get(label, [])
        yield label, a, b, len(a) - len(b), int(comparison["denominator"])


def check_tables():
    """Check the recorded classes and statistical witnesses from the atom IDs."""
    index = {(r["wing"], r["local"], r["remote"], r["z"]): r for r in rows("atoms.tsv")}
    assert len(index) == 1024
    tests = 0
    for law in rows("laws.tsv"):
        for t, state in enumerate(law["states"]):
            atoms = list(masses(law, t, index))
            d = int(law["denominator"])
            assert sum(len(a) for _, a, b, _, _ in atoms) == d
            assert sum(len(b) for _, a, b, _, _ in atoms) == d
            equal = all(gap == 0 for _, _, _, gap, _ in atoms)
            common = {k for k, a, b, _, _ in atoms if a and b}
            assert (state == "E") == equal and (state == "D") == (not common)
            if state == "S":
                assert law["overlap"][2 * t:2 * t + 2] in common
            tests += 1
    return tests
