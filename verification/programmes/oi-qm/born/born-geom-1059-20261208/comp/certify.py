"""Extract the accepted BORN-GEOM inputs and their exact linear constraints."""

from collections import defaultdict
from fractions import Fraction as F
import gzip
import json
from pathlib import Path
import runpy
import sys
import time


def read_certificates(source, stage, keys):
    matches = {}
    with gzip.open(source, "rt") as stream:
        for line in stream:
            entry = json.loads(line)
            key = tuple(entry["key"])
            if key in keys and entry["stage"] == stage:
                assert key not in matches
                matches[key] = entry["cert"]
    return matches


def fractions(matrix):
    return [[F(value) for value in row] for row in matrix]


def strings(matrix):
    return [[str(value) for value in row] for row in matrix]


def main(source, destination):
    start = time.process_time()
    exact = runpy.run_path(str(source / "comp/frag.py"))
    dot, rank, nullspace, det, mm, mv, trans, identity = (
        exact[name]
        for name in ("dot", "rank", "nullspace", "det", "matmul", "matvec", "transpose", "ident")
    )
    targets = {}
    for line in (source / "amend3/stage4.jsonl").read_text().splitlines():
        entry = json.loads(line)
        if entry.get("embed") == "nonclassical":
            targets[tuple(entry["key"])] = entry
    stage4 = read_certificates(source / "amend3/certs.jsonl.gz", "4", targets)
    stage5 = read_certificates(source / "amend4/certs.jsonl.gz", "5", targets)
    assert len(targets) == len(stage4) == len(stage5) == 14

    groups = defaultdict(list)
    for key in sorted(targets, key=lambda key: (int(key[1]), key[5])):
        assert stage4[key]["ctx"] == stage5[key]["ctx"]
        assert stage4[key]["lp"]["status"] == "infeasible"
        groups[json.dumps(stage4[key]["ctx"])].append(key)
    assert len(groups) == 6

    coordinates = [(i, j) for i in range(4) for j in range(i, 4)]
    witnesses = {("2", 5): (0, -1), ("130", 5): (0, -1)}

    def tensor_row(x, y):
        return [x[i] * y[j] + (x[j] * y[i] if i != j else 0) for i, j in coordinates]

    results = []
    for context, keys in groups.items():
        rays, action, unit, effects, dimension = json.loads(context)
        rays, action, effects = map(fractions, (rays, action, effects))
        unit = list(map(F, unit))
        assert dimension == 4 and rank(rays) == 4
        assert len(rays) == 8 and len(effects) == 9 and unit in effects
        scales = [dot(unit, ray) for ray in rays]
        assert all(scale > 0 for scale in scales)
        rays = [[entry / scale for entry in ray] for ray, scale in zip(rays, scales)]
        assert len(set(map(tuple, rays))) == 8 and mv(trans(action), unit) == unit
        images = [mv(action, ray) for ray in rays]
        assert set(map(tuple, images)) == set(map(tuple, rays))
        assert set(map(tuple, mm(effects, action))) == set(map(tuple, effects))

        deletion_ranks = [rank(rays[:i] + rays[i + 1:]) for i in range(8)]
        null_rows = [tensor_row(ray, ray) for ray in rays]
        invariance_rows = [
            [a - b for a, b in zip(tensor_row(images[i], images[j]), tensor_row(rays[i], rays[j]))]
            for i in range(8) for j in range(i, 8)
        ]
        values = [[dot(effect, ray) for ray in rays] for effect in effects]
        zero_sets = [[i + 1 for i, value in enumerate(row) if value == 0] for row in values]
        assert all(any(row) for row in values) and all(v >= 0 for row in values for v in row)
        assert deletion_ranks == [4] * 8 and det(action) == 1
        assert len(zero_sets[5]) >= 2

        invariant_forms = nullspace(null_rows + invariance_rows, len(coordinates))
        assert len(invariant_forms) == 2
        coefficients = witnesses.get((keys[0][1], keys[0][5]), (1, -1))
        form = [[F(0)] * 4 for _ in range(4)]
        for (i, j), column in zip(coordinates, zip(*invariant_forms)):
            form[i][j] = form[j][i] = dot(coefficients, column)
        assert mm(mm(trans(action), form), action) == form
        assert all(dot(ray, mv(form, ray)) == 0 for ray in rays)

        total = [sum(column) for column in zip(*rays)]
        pivot = next(i for i, x in enumerate(total) if x)
        basis = [total] + [row for i, row in enumerate(identity(4)) if i != pivot]
        gram = mm(mm(basis, form), trans(basis))
        minors = [det([row[:k] for row in gram[:k]]) for k in range(1, 5)]
        assert all((-1) ** i * value > 0 for i, value in enumerate(minors))
        pairings = [dot(total, mv(form, ray)) for ray in rays]
        assert all(value > 0 for value in pairings)
        results.append({
            "keys": keys,
            "R": strings(rays),
            "A": strings(action),
            "E": strings(effects),
            "u": list(map(str, unit)),
            "scales": list(map(str, scales)),
            "detA": str(det(action)),
            "deletion_ranks": deletion_ranks,
            "permutation": [rays.index(image) + 1 for image in images],
            "zero_sets": zero_sets,
            "raw_q_basis": strings(nullspace(null_rows, len(coordinates))),
            "invariant_q_basis": strings(invariant_forms),
            "witness_coefficients": list(coefficients),
            "witness_form": strings(form),
            "witness_basis": strings(basis),
            "witness_leading_minors": list(map(str, minors)),
            "witness_future_pairings": list(map(str, pairings)),
            "sixth_effect_values": list(map(str, values[5])),
            "historical_exponents": [
                [list(key), {p: reading[0] for p, reading in stage5[key]["exponent"].items()}]
                for key in keys
            ],
        })
    destination.write_text(json.dumps(results, indent=2) + "\n")
    print(f"{len(targets)} keys / {len(results)} input contexts, {time.process_time() - start:.3f} s CPU")
    for row in results:
        print(
            [(k[1], k[5]) for k in row["keys"]],
            "deletion ranks", sorted(set(row["deletion_ranks"])),
            "det A", row["detA"], "sixth effect", row["sixth_effect_values"],
            "witness minors", row["witness_leading_minors"],
        )


if __name__ == "__main__":
    main(Path(sys.argv[1]), Path(sys.argv[2]))
