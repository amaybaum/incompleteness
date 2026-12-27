"""Replay the fixed BORN-GEOM source comparisons with exact rational arithmetic."""

from fractions import Fraction as F
import gzip
import json
from pathlib import Path
import sys


TARGETS = {
    ("2", 3): ((1, 4), 2),
    ("2", 5): ((1, 2), 3),
    ("34", 3): ((1, 4), 2),
    ("34", 5): ((1, 2), 3),
    ("130", 3): ((6, 7), 1),
    ("130", 5): ((7, 8), 1),
}


def key_of(key):
    return key[1], key[5]


def read_sources(native, geometry):
    groups = json.loads((geometry / "comp/certificates.json").read_text())
    assert {key_of(group["keys"][0]) for group in groups} == TARGETS.keys()
    keys = {tuple(key) for group in groups for key in group["keys"]}
    assert len(keys) == sum(len(group["keys"]) for group in groups) == 14
    sources = {}
    with gzip.open(native / "amend3/certs.jsonl.gz", "rt") as stream:
        for line in stream:
            entry = json.loads(line)
            key = tuple(entry["key"])
            if entry["stage"] == "1" and key in keys:
                assert key not in sources
                sources[key] = entry["cert"]
    assert sources.keys() == keys
    return groups, sources


def read_signatures(f, read):
    rows = []
    orbit = []
    for x in range(len(f)):
        travelled = [x]
        for _ in range(3):
            travelled.append(f[travelled[-1]])
        assert f[travelled[-1]] == x
        orbit.append(travelled)
        rows.append([1] + [int(read[j] == 0) for j in travelled])
    return orbit, rows


def signature(law, delay, orbit, rows):
    total = sum(law)
    assert total > 0 and min(law) >= 0
    return [F(sum(w * rows[visits[delay]][i] for w, visits in zip(law, orbit)), total)
            for i in range(5)]


def closed_effect_values(point):
    return point + [point[0] - p for p in point[1:]]


def without_test(point):
    return point[:1] + point[2:]


def keep_all(point):
    return point


def allocation(menu, names, midpoint, reference, project, exact, feasible):
    """Check P*b - s*m = m-z, with b,s >= 0, and recover lambda=1/(1+s)."""
    target, z = project(midpoint), project(reference)
    cols = [project(point) for point in menu] + [[-v for v in target]]
    rhs = [a - b for a, b in zip(target, z)]
    status, result = feasible(exact.transpose(cols), rhs)
    if status == "infeasible":
        assert all(exact.dot(result, col) >= 0 for col in cols)
        assert exact.dot(result, rhs) < 0
        assert exact.dot(result, target) == 0 < exact.dot(result, z)
        return {"separator": result}

    assert status == "feasible" and min(result) >= 0
    weight = 1 / (1 + result[-1])
    rest = [weight * v for v in result[:-1]]
    if weight == 1:
        # The reference is itself in the menu, including in the full signature.
        weight = F(1, 2)
        rest[menu.index(reference)] = F(1, 2)
    assert 0 < weight < 1 and weight + sum(rest) == 1
    joined = [weight * v + sum(a * point[i] for a, point in zip(rest, menu))
              for i, v in enumerate(reference)]
    assert project(joined) == target
    return {
        "lambda": weight,
        "remaining_weights": {name: a for name, a in zip(names, rest) if a},
        "tested_outcome_excess": midpoint[1] - joined[1],
    }


def check_instance(key, group, stored, pair, positive, rules, exact, feasible):
    family, rule, graph, q, carrier, prep_index = key
    assert (family, graph, q, carrier) == ("R4", "C4", 2, "E")
    f, read, states = rules.build(family, int(rule), graph, q, carrier)
    spec, laws = rules.prep_sets(family, graph, q, f, read, states)[prep_index]
    assert spec == ("sites", (3, 0) if prep_index == 3 else (0, 1), "sum")
    assert len(laws) == 2
    orbit, rows = read_signatures(f, read)
    old = [signature(law, t, orbit, rows) for law in laws for t in range(4)]
    old_names = [f"P{c}({t})" for c in range(2) for t in range(4)]
    cylinders = [[int(value == c) for value in read] for c in range(2)]
    new = [signature(law, t, orbit, rows) for law in cylinders for t in range(4)]
    new_names = [f"C{c}({t})" for c in range(2) for t in range(4)]
    menu, names = old + new, old_names + new_names

    stored_rays = [list(map(F, row)) for row in group["R"]]
    stored_effects = [list(map(F, row)) for row in group["E"]]
    unit = list(map(F, group["u"]))
    action = [list(map(F, row)) for row in group["A"]]
    assert list(map(F, stored["unit"])) == unit
    assert [list(map(F, row)) for row in stored["A"]] == action
    assert [list(map(F, row)) for row in stored["effects"]] == stored_effects

    def coordinates(sig):
        return [sig[t + 1] if y == 0 else sig[0] - sig[t + 1]
                for t, y in stored["psi"]]

    rays = [old[4 * c + t] for c, t in stored["ray_src"]]
    assert len(set(map(tuple, rays))) == len(rays) == 8
    assert [coordinates(ray) for ray in rays] == stored_rays
    assert exact.rank(stored_rays) == 4
    for law_i, old_point in enumerate(old):
        v = coordinates(old_point)
        following = old[4 * (law_i // 4) + (law_i + 1) % 4]
        assert exact.dot(unit, v) == 1
        assert [exact.dot(e, v) for e in stored_effects] == closed_effect_values(old_point)
        assert exact.matvec(action, v) == coordinates(following)
    assert all(0 <= p <= 1 for ray in menu for p in ray)
    assert [1 - ray[1] for ray in rays] == list(map(F, group["sixth_effect_values"]))
    assert all(rays[i - 1][1] == 1 for i in pair) and rays[positive - 1][1] < 1

    frame = []
    basis = []
    for i, ray in enumerate(stored_rays, 1):
        if exact.rank(basis + [ray]) > len(basis):
            frame.append(i)
            basis.append(ray)
    assert frame == [1, 2, 3, 5] and positive in frame
    assert exact.rank(old) == exact.rank(list(map(without_test, old))) == 4
    assert exact.rank(menu) == 5 and exact.rank(list(map(without_test, menu))) == 4
    transfer = exact.solve([without_test(rays[i - 1]) for i in frame],
                           [rays[i - 1][1] for i in frame])
    assert all(exact.dot(transfer, without_test(point)) == point[1] for point in old)
    assert any(exact.dot(transfer, without_test(point)) != point[1] for point in new)
    midpoint = [(a + b) / 2 for a, b in zip(*(rays[i - 1] for i in pair))]
    results = {}
    for i in frame:
        reference = rays[i - 1]
        results[i] = {
            label: allocation(pool, labels, midpoint, reference, project, exact, feasible)
            for label, pool, labels, project in (
                ("archived_full", old, old_names, keep_all),
                ("archived_without_test", old, old_names, without_test),
                ("extended_full", menu, names, keep_all),
                ("extended_without_test", menu, names, without_test),
            )
        }
    assert "separator" in results[positive]["extended_full"]
    return {
        "key": key,
        "states": states,
        "initial_supports": [sum(law) for law in laws],
        "site_cylinder_supports": [sum(law) for law in cylinders],
        "tested_outcome": [0, 1],
        "positive_value": 1 - rays[positive - 1][1],
        "old_p0_from_unit_and_remaining_p": transfer,
        "midpoint": midpoint,
        "allocation": results,
    }


def main(native, geometry):
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(native / "comp"))
    import frag
    import rules
    from natalg import lp_feasible

    groups, sources = read_sources(native, geometry)
    output = []
    for group in groups:
        pair, positive = TARGETS[key_of(group["keys"][0])]
        for key in group["keys"]:
            output.append(check_instance(key, group, sources[tuple(key)], pair, positive,
                                         rules, frag, lp_feasible))
    print(json.dumps(output, default=str, indent=2))


if __name__ == "__main__":
    main(Path(sys.argv[1]), Path(sys.argv[2]))
