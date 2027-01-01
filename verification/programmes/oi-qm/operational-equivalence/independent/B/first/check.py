"""Reproduce exact diagnostic examples, independent of the physical candidate."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
import json

# X visible bit, R reference, H inaccessible bit. A preparation chooses an
# unordered pair with replacement and a fair switch, then makes the switch inaccessible.
bits = (0, 1)
atoms = tuple(product(bits, repeat=3))
half = F(1, 2)
probes = ("X", "R", "11")
actions = ("X", "R", "coin", "idle")
outcomes = (0, 1, 2)  # 2 is a null timeout in this diagnostic model


def law(pair):
    return tuple(F(pair.count(s), len(pair)) for s in atoms)


def mult(w, p):
    return tuple(w * v for v in p)


def mass(p):
    return sum(p, F(0))


def read(s, z):
    x, r, h = s
    return {"X": x, "R": r, "11": x*r, "H": h}[z]


def effect(p, z):
    return sum((w for s, w in zip(atoms, p) if read(s, z)), F(0))


def profile(p, fs):
    return (mass(p),) + tuple(effect(p, g) for g in fs)


def joint(p):
    return tuple(p[i] + p[i+1] for i in range(0, 8, 2))


def update(p, u, b):
    # Read before free reference evolution. No changes to X or H.
    result = [F(0)] * len(atoms)
    for (x, r, h), w in zip(atoms, p):
        if not w:
            continue
        if u == "coin":
            rate = half if b in bits else 0
        elif u == "idle":
            rate = int(b == 0)
        else:
            rate = int(b == read((x, r, h), u))
        result[atoms.index((x, 1-r, h))] += w*rate
    return tuple(result)


def post(p):
    assert mass(p) > 0
    return tuple(w/mass(p) for w in p)


def records(p, tree):
    if isinstance(tree, str):
        yes = effect(p, tree)
        return {((tree, 0),): mass(p)-yes, ((tree, 1),): yes}
    u, next_tree = tree
    table = {}
    for b in outcomes:
        r = update(p, u, b)
        if mass(r) == 0:
            continue
        # The branches of weight zero deliberately have no subtree.
        for path, w in records(post(r), next_tree[b]).items():
            table[((u, b),) + path] = mass(r) * w
    return table


normalized = {law(pair) for pair in combinations_with_replacement(atoms, 2)}
domain = sorted({mult(w, p) for w in [0, half, 1] for p in normalized})
adaptive = ("X", {0: "R", 1: ("coin", {0: "11", 1: "X"})})
tables = {p: records(p, adaptive) for p in domain}
ks = {(p, u, b): update(p, u, b) for p in domain for u in actions for b in outcomes}
positive = 0
for p in domain:
    assert sum(tables[p].values(), F(0)) == mass(p)
    assert all(w >= 0 for w in tables[p].values())
    for u in actions:
        assert sum(mass(ks[p, u, b]) for b in outcomes) == mass(p)
        for b in outcomes:
            r = ks[p, u, b]
            assert all(w >= 0 for w in r)
            if mass(r) > 0:
                positive += 1
                assert post(r) in normalized
                assert profile(post(r), probes) == mult(1/mass(r), profile(r, probes))


def compare(fs):
    pairs = [(p, q) for p, q in combinations(domain, 2) if profile(p, fs) == profile(q, fs)]
    gaps = {"branch": 0, "terminal": 0, "adaptive": 0}
    for p, q in pairs:
        gaps["terminal"] += any(effect(p, v) != effect(q, v) for v in probes)
        gaps["branch"] += any(profile(ks[p, u, b], fs) != profile(ks[q, u, b], fs)
                              for u in actions for b in outcomes)
        gaps["adaptive"] += tables[p] != tables[q]
        if fs == probes:
            assert joint(p) == joint(q)
    return {"distinct_pairs": len(pairs), "gaps_by_pair": gaps}


j0, j1 = compare(probes[:2]), compare(probes)
assert j0["distinct_pairs"] and all(j0["gaps_by_pair"].values())
assert j1["distinct_pairs"] and not any(j1["gaps_by_pair"].values())

copied = law(((0, 0, 0), (1, 1, 0)))
opposite = law(((0, 1, 0), (1, 0, 0)))
hidden = law(((0, 0, 1), (1, 1, 1)))
third = law(((1, 0, 0), (1, 0, 0)))
assert profile(copied, probes[:2]) == profile(opposite, probes[:2])
assert profile(copied, probes) == profile(hidden, probes) != profile(third, probes)
assert tables[copied] == tables[hidden]
assert {len(k) for k in tables[copied]} == {2, 3}
seq = ("X", {0: "R", 1: "R"})
joint_event = [records(p, seq)[(("X", 1), ("R", 0))] for p in [copied, opposite]]
direct = [effect(p, "11") for p in [copied, opposite]]
assert joint_event == direct == [half, 0]
returned = [mass(update(p, "H", 1)) for p in [copied, hidden]]
assert returned == [0, 1]

# Separate, intentionally small countermodels. Compare H=0 against H=1.
rate = [F(1, 4), F(3, 4)]
assert [r/r for r in rate] == [1, 1] and rate[0] != rate[1]
assoc = [{(y, y ^ h): half for y in bits} for h in bits]
for law2 in assoc:
    for idx in bits:
        assert sum(w for xy, w in law2.items() if xy[idx]) == half
together = [law2.get((1, 1), F(0)) for law2 in assoc]
assert together == [half, 0]
menu = [("idle",) + (("unlock",) if h else ()) for h in bits]
assert menu[0] != menu[1]
# Lost posterior: tick zero only in the audited domain. At tick one a port opens.
after = [(1, 0, h) for h in bits]
assert after[0][:2] == after[1][:2] and after[0][2] != after[1][2]
# Same menu at both cuts, but forbidden controller schedules over two nodes.
schedules = [{"u", "v", "uv"}, {"u", "v"}]
assert all({"u","v"} <= s for s in schedules) and ["uv" in s for s in schedules] == [True, False]

# Restricted preparation family on X,H,W. Read X now or report H and reset.
family = []
for xrate, h in [(F(1, 4), 0), (half, 1), (F(3, 4), 0)]:
    for w in bits:
        family.append(tuple((xrate if x else 1-xrate) * (y == h) * (z == w)
                            for x, y, z in atoms))
f = lambda p: effect(p, "X")
g = lambda p: effect(p, "R")  # the second coordinate is H in this separate model
assert all(max(p) < 1 for p in family)
assert all(f(p) != f(q) or g(p) == g(q) for p, q in combinations(family, 2))
assert f(family[2]) == (f(family[0]) + f(family[4]))/2
assert g(family[2]) != (g(family[0]) + g(family[4]))/2
mix = tuple((a+b)/2 for a,b in zip(family[0], family[4]))
assert mix not in family and f(mix) == f(family[2]) and g(mix) != g(family[2])

print(json.dumps({
    "joint_model": {
        "normalized": len(normalized), "weighted": len(domain),
        "one_step_updates": len(ks), "positive": positive,
        "J0": j0, "J1": j1, "coincidence": direct, "read_X1_then_R0": joint_event,
        "return_H1": returned,
        "adaptive_copied": [{"record": k, "mass": w} for k, w in tables[copied].items()]
    },
    "separate_controls": {
        "menu": menu, "report_one": rate, "joint_11_fixed_marginals": together,
        "terminal_H1": list(bits), "off_domain_H1": [s[2] for s in after],
        "joint_uv_legal": ["uv" in s for s in schedules],
        "restricted_points_f_g": [(f(p),g(p)) for p in family],
        "absent_mix_f_g": [f(mix),g(mix)]
    }
}, indent=2, sort_keys=True, default=str))
