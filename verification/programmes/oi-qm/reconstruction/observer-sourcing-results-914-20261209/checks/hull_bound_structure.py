#!/usr/bin/env python3
"""Produce exact loading witnesses and separating covectors for the frozen hull tests."""

import argparse
import hashlib
import json
from pathlib import Path
import sys

LENGTH = 32
DONORS = (-8, -6, -4, -2, 2, 4, 6, 8)
FIELDS = (3, 5, 7, 11, 13, 17)
ROW_SPEC = tuple((j, s) for j in (-5, 5) for s in range(4)) + tuple((0, s) for s in range(6, 10))
SCORED = tuple((j, t) for j in (-5, 5) for t in (0, 2, 3, 4)) + ((0, 8), (0, 10))
DIGITS = "0123456789abcdefg"
PREDICTION_HASH = "199f895e91dbe413ab156556567fda80f7d4a77c97bb037f03684fcdb85d1675"
PREDICTION_COMMIT = "2308f12134adee04bff9c6d6c9c56570b6135bfe"
IDENTITY = [[int(i == j) for i in range(64)] for j in range(64)]
EVEN_CURRENT = tuple(range(32, 64, 2))
DONOR_CURRENT = tuple(32 + (j % LENGTH) for j in DONORS)


def step(column, q):
    previous, current = column[:LENGTH], column[LENGTH:]
    return current + [
        (current[(j - 1) % LENGTH] + current[(j + 1) % LENGTH] - previous[j]) % q
        for j in range(LENGTH)
    ]


def cone_row(j, s):
    return tuple((j + s - 2 * k) % LENGTH for k in range(s + 1))


def rank(vectors, q):
    basis = {}
    for vector in vectors:
        vector = list(vector)
        for j, row in basis.items():
            c = vector[j]
            if c:
                vector = [(x - c * y) % q for x, y in zip(vector, row)]
        j = next((i for i, x in enumerate(vector) if x), None)
        if j is not None:
            inv = pow(vector[j], -1, q)
            basis[j] = [(inv * x) % q for x in vector]
    return len(basis)


def reference_pairs(load, left, right, q):
    inner = [(load[j - 1] + load[j + 1]) % q for j in (-5, 5)]
    outer = [(load[j - 3] + load[j - 1] + load[j + 1] + load[j + 3]) % q for j in (-5, 5)]
    pairs = []
    for k, r, s in zip((left, right), inner, outer):
        pairs.extend(((0, k), (r, 0), (0, s), (s, 0)))
    pairs.extend([(0, sum(outer) % q)] * 2)
    return pairs


def reduction_control(q):
    rows = [cone_row(j, s) for j, s in ROW_SPEC]
    dense = [[row.count(j) % q for j in range(LENGTH)] for row in rows]
    row_rank = rank(dense, q)
    if row_rank != 12:
        raise ValueError(f"CP-R row rank is {row_rank} at q={q}")
    by_cut = {t: [j for j, when in SCORED if when == t] for t in {t for j, t in SCORED}}
    for index in range(256):
        load = {j: (index >> i) & 1 for i, j in enumerate(DONORS)}
        for left in range(q):
            for right in range(q):
                field = [0] * LENGTH
                for j, value in load.items():
                    field[j % LENGTH] = value
                for j, value in ((-5, left), (-7, -left), (5, right), (7, -right)):
                    field[j % LENGTH] = value % q
                state = [0] * LENGTH + field
                observed = {}
                for t in range(11):
                    for j in by_cut.get(t, ()):
                        observed[j, t] = state[j % LENGTH], state[32 + j % LENGTH]
                    if t < 10:
                        state = step(state, q)
                if [observed[key] for key in SCORED] != reference_pairs(load, left, right, q):
                    raise ValueError(f"CP-R reference mismatch at q={q}, load={index}, stocks={(left, right)}")
                blank = field[:]
                for j in DONORS:
                    blank[j % LENGTH] = 0
                if any((field[j] - blank[j]) % q != load.get(j if j <= 16 else j - 32, 0)
                       for j in range(LENGTH)):
                    raise ValueError(f"CP-R load difference failed at q={q}")
    return {"rank": row_rank, "kernel_dimension": 32 - row_rank, "reference_count": 256 * q * q}


def shift_half_turn():
    return [
        [int(k == 32 * (j // 32) + (j + 16) % 32) for k in range(64)]
        for j in range(64)
    ]


def compute_controls(q):
    result = reduction_control(q)
    halfway = shift_half_turn()
    columns = IDENTITY
    first = None
    for t in range(1, 32 * q + 1):
        columns = [step(c, q) for c in columns]
        if t == 16 * q and columns != halfway:
            raise ValueError(f"CP-HT failed on a basis element at q={q}")
        if first is None and columns == IDENTITY:
            first = t
    if first != 32 * q:
        raise ValueError(f"computed period {first} does not equal the tested period at q={q}")
    return {**result, "order": first, "half_turn_basis_count": 64}


def distance(x, y):
    return min((x - y) % LENGTH, (y - x) % LENGTH)


def all_slots(sites):
    return tuple(sl * LENGTH + j for sl in (0, 1) for j in sites)


def a_region(a):
    return all_slots([j for j in range(LENGTH) if distance(j, 0) > a])


def cases(q):
    outcome = {f"main/R_>{a}": (a_region(a), None) for a in range(4, 10)}
    outcome["c5/R_out"] = a_region(9), None
    outcome["abl/R_out"] = a_region(9), None
    if q != 3:
        return dict(sorted(outcome.items()))
    outcome["main/R_out"] = a_region(9), None
    for g in (0, 1, 2):
        allowed = [j for j in range(32) if min(distance(j, d) for d in DONORS) > g]
        outcome[f"main/R^J_{g}"] = all_slots(allowed), None
    for h in (0, 1):
        allowed = [j for j in range(32) if min(distance(j, s) for s in (-5, 0, 5)) > h]
        outcome[f"main/R^S_{h}"] = all_slots(allowed), None
    outcome["abl/R^J_1"] = outcome["main/R^J_1"]
    outcome["main/FULL"] = tuple(range(64)), None
    ring = lambda n: n % LENGTH
    current = {32 + ring(s * h) for s in (-1, 1) for h in (1, 3, 7, 9)}
    lag = {ring(j) for j in (-8, -6, -2, 6, -10, 10)}
    c2 = {"C2_Rw": current | lag}
    for j in (-8, -6, -2, 6):
        c2[f"C2_Rw_minus_lag_{j}"] = c2["C2_Rw"] - {ring(j)}
    c2["C2_Rw_minus_u-2_on_J"] = c2["C2_Rw"] - {ring(j) for j in DONORS}
    for name, cellset in c2.items():
        outcome[f"c2/{name}"] = tuple(sorted(cellset)), 1
        outcome[f"c2_mirror/{name}"] = tuple(sorted(32 * (j // 32) + ring(-j) for j in cellset)), 1
    return dict(sorted(outcome.items()))


def projector(name):
    mode = name.split("/", 1)[0]
    if mode == "abl":
        return (), tuple((j,) for j in EVEN_CURRENT), {x: i for i, x in enumerate(EVEN_CURRENT)}
    if mode == "c5":
        return (), tuple((j,) for j in DONOR_CURRENT), {x: i for i, x in enumerate(DONOR_CURRENT)}
    odd_rows = tuple(i for i, (j, s) in enumerate(ROW_SPEC) if (j + s) % 2)
    forms = tuple(cone_row(*ROW_SPEC[i]) for i in odd_rows) + tuple((j,) for j in EVEN_CURRENT)
    return odd_rows, forms, {x: len(odd_rows) + i for i, x in enumerate(EVEN_CURRENT)}


def echelon(rows, nvar, q):
    """Row reduce a projected generator matrix together with its left action."""
    nr = len(rows)
    rows = [row + [int(i == j) for j in range(nr)] for i, row in enumerate(rows)]
    pivot_columns = []
    for c in range(nvar):
        r = len(pivot_columns)
        p = next((j for j in range(r, nr) if rows[j][c]), None)
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        inv = pow(rows[r][c], -1, q)
        if inv != 1:
            rows[r] = [x * inv % q for x in rows[r]]
        pivot = rows[r]
        for j, row in enumerate(rows):
            if j == r or not row[c]:
                continue
            mult = row[c]
            rows[j] = [(x - mult * y) % q for x, y in zip(row, pivot)]
        pivot_columns.append(c)
        if len(pivot_columns) == nr:
            break
    return rows, pivot_columns


def encode(vector):
    return "".join(DIGITS[x] for x in vector)


def certify_case(columns, region, t, q, odd_rows, forms, target_index):
    active = tuple(j for j in region if (j % 2) == ((t + 1 - j // LENGTH) % 2))
    rows = [[sum(columns[j][k] for k in form) % q for j in active] for form in forms]
    reduced, pivots = echelon(rows, len(active), q)
    for i in DONORS:
        k = target_index[32 + (i % 32)]
        rhs_col = len(active) + k
        sep = next((row for row in reduced[len(pivots):] if row[rhs_col]), None)
        if sep is None:
            witness = [0] * 64
            for r, v in enumerate(pivots):
                witness[active[v]] = reduced[r][rhs_col]
            yield i, "w", encode(witness), ""
            continue
        coefficients = sep[len(active):]
        y = [0] * 64
        for coefficient, form in zip(coefficients, forms):
            if coefficient:
                for j in form:
                    y[j] = (y[j] + coefficient) % q
        weights = [0] * len(ROW_SPEC)
        for r, coefficient in zip(odd_rows, coefficients):
            weights[r] = coefficient
        yield i, "d", encode(y), encode(weights) if odd_rows else ""


def write_row(handle, row):
    handle.write(json.dumps(row, separators=(",", ":"), sort_keys=True) + "\n")


def run(args):
    data = args.predictions.read_bytes()
    if hashlib.sha256(data).hexdigest() != PREDICTION_HASH:
        raise ValueError("the prediction digest differs from the frozen statement")
    if args.certificates and args.frozen_commit != PREDICTION_COMMIT:
        raise ValueError("the exact Step 6 publication commit is required")
    controls = {str(q): compute_controls(q) for q in FIELDS}
    if not args.certificates:
        print(json.dumps({"controls": controls}, sort_keys=True))
        return
    with args.certificates.open("w", encoding="utf-8", newline="\n") as handle:
        write_row(handle, {
            "schema": "hull-bound-structure-certificates/1",
            "frozen_commit": args.frozen_commit,
            "predictions_sha256": PREDICTION_HASH,
            "controls": controls,
        })
        for q in FIELDS:
            regions = cases(q)
            projectors = {name: projector(name) for name in regions}
            columns = IDENTITY
            for t in range(1, 32 * q + 1):
                columns = [step(c, q) for c in columns]
                for name, (region, only_at) in regions.items():
                    if only_at is not None and t != only_at:
                        continue
                    for record in certify_case(columns, region, t, q, *projectors[name]):
                        write_row(handle, [q, name, t, *record])
    print("Exact solver completed after CP-R, CP-HT and order checks.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--predictions", type=Path, required=True)
    parser.add_argument("--frozen-commit")
    parser.add_argument("--certificates", type=Path)
    args = parser.parse_args()
    try:
        run(args)
    except (ValueError, OSError) as exc:
        print(f"STOP: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
