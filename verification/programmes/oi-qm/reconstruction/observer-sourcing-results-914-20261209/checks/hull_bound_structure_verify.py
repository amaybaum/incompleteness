#!/usr/bin/env python3
"""Independently verify the frozen hull-window prediction and every exact certificate."""

import argparse
from hashlib import sha256
import json
from pathlib import Path
import sys

SIZE = 32
J = (-8, -6, -4, -2, 2, 4, 6, 8)
FQLIST = (3, 5, 7, 11, 13, 17)
HOLDOUT = (13, 17)
PAIRS = ((23, 9), (25, 29), (31, 1), (3, 7))
SINGLES = (27, 5)
ODD_OUTSIDE = (11, 13, 15, 17, 19, 21)
SPEC = tuple((j, s) for j in (-5, 5) for s in range(4)) + tuple((0, s) for s in range(6, 10))
CUTS = tuple((j, t) for j in (-5, 5) for t in (0, 2, 3, 4)) + ((0, 8), (0, 10))
PAPER = "199f895e91dbe413ab156556567fda80f7d4a77c97bb037f03684fcdb85d1675"
FREEZE_COMMIT = "2308f12134adee04bff9c6d6c9c56570b6135bfe"
BASELINE = "d63659d553da41da65ea266bc9dee00bb49ba4a56bb5ce69eb142038fd33b11b"
ALPHABET = "0123456789abcdefg"
BASE32_ABLATION = {8, 9, 10, 11, 12, 13, 18, 19, 20, 21, 22, 23}


def dump(path, data):
    path.write_text(json.dumps(data, ensure_ascii=False, indent=1, sort_keys=True) + "\n",
                    encoding="utf-8")


def cone(t, q):
    w = [0] * 32
    for k in range(t + 1):
        z = (t - 2 * k) % 32
        w[z] = (w[z] + 1) % q
    return w


def shifted(kern, index):
    return kern[-index:] + kern[:-index] if index else kern[:]


def forward_columns(kernels, t, q):
    """Advance all basis states by the cone formula, not the solver's matrix."""
    k0, k1, k2 = kernels[t], kernels[t + 1], kernels[t + 2]
    n0, n1 = [(-v) % q for v in k0], [(-v) % q for v in k1]
    return (
        [shifted(n0, j) + shifted(n1, j) for j in range(32)]
        + [shifted(k1, j) + shifted(k2, j) for j in range(32)]
    )


def empty(k):
    return not any(k)


def forward_model(q):
    # kernels[0] is Q_-2, kernels[1] is Q_-1.
    kernels = [[(q - 1) if j == 0 else 0 for j in range(32)]] + [
        cone(t, q) for t in range(-1, 32 * q + 1)
    ]
    zero = [0] * 32
    unit = [1] + [0] * 31
    half = [int(j == 16) for j in range(32)]
    period = None
    for t in range(1, 32 * q + 1):
        first, second, third = kernels[t:t + 3]
        require(third == [(second[(j - 1) % 32] + second[(j + 1) % 32] - first[j]) % q
                          for j in range(32)], f"forward recurrence q={q}, T={t}")
        if second == zero and third == unit and period is None:
            period = t
        if t == 16 * q:
            expect = [
                [int(k == 32 * (j // 32) + (j + 16) % 32) for k in range(64)]
                for j in range(64)
            ]
            require(second == zero and third == half and forward_columns(kernels, t, q) == expect,
                    f"CP-HT at q={q}")
    require(period == 32 * q, f"exact period at q={q}")
    rows = [shifted(cone(s, q), j % 32) for j, s in SPEC]
    matrix = [r[:] for r in rows]
    pivots = 0
    for k in range(32):
        row = next((i for i in range(pivots, len(matrix)) if matrix[i][k]), None)
        if row is None:
            continue
        matrix[pivots], matrix[row] = matrix[row], matrix[pivots]
        leading = matrix[pivots]
        inv = pow(leading[k], -1, q)
        for i in range(pivots + 1, len(matrix)):
            v = matrix[i]
            multiplier = v[k] * inv % q
            if multiplier:
                matrix[i] = [(a - multiplier * b) % q for a, b in zip(v, leading)]
        pivots += 1
        if pivots == len(matrix):
            break
    require(pivots == 12, f"CP-R row rank at q={q}")
    controls = {"order": period, "half_turn_basis_count": 64, "rank": pivots,
                "kernel_dimension": 32 - pivots, "reference_count": check_reference(q)}
    return kernels, rows, controls


def check_reference(q):
    by_cut = [[j % 32 for j, when in CUTS if when == t] for t in range(11)]
    for flags in range(256):
        val = [0] * 32
        for pos, donor in enumerate(J):
            val[donor % 32] = (flags >> pos) & 1
        left1 = (val[24] + val[26] + val[28] + val[30]) % q
        right1 = (val[2] + val[4] + val[6] + val[8]) % q
        pair_sum = (left1 + right1) % q
        for km in range(q):
            for kp in range(q):
                lag = [0] * 32
                blank = [0] * 32
                blank[27], blank[25], blank[5], blank[7] = km, -km % q, kp, -kp % q
                cur = [(x + y) % q for x, y in zip(val, blank)]
                require([(x - y) % q for x, y in zip(cur, blank)] == val, "load difference")
                expect = {
                    (-5, 0): (0, km), (5, 0): (0, kp),
                    (-5, 2): ((val[26] + val[28]) % q, 0),
                    (5, 2): ((val[4] + val[6]) % q, 0),
                    (-5, 3): (0, left1), (5, 3): (0, right1),
                    (-5, 4): (left1, 0), (5, 4): (right1, 0),
                    (0, 8): (0, pair_sum), (0, 10): (0, pair_sum),
                }
                for cut, contacts in enumerate(by_cut):
                    for site in contacts:
                        j = site if site < 16 else site - 32
                        require((lag[site], cur[site]) == expect[j, cut],
                                f"reference mismatch at q={q}, mask={flags}, cut={cut}, site={j}")
                    if cut < 10:
                        nxt = [(l + r - p) % q for l, r, p in
                               zip(cur[-1:] + cur[:-1], cur[1:] + cur[:1], lag)]
                        lag, cur = cur, nxt
    return 256 * q * q


def dist_to_set(k, targets):
    return min(min((k-j) % 32, (j-k) % 32) for j in targets)


def sites_outside(radius, target):
    return {k for k in range(32) if dist_to_set(k, target) > radius}


def both(sites):
    return sites | {i + 32 for i in sites}


def tested_regions(q):
    out = {f"main/R_>{a}": (both(sites_outside(a, (0,))), None) for a in range(4, 10)}
    for mode in ("c5", "abl"):
        out[f"{mode}/R_out"] = out["main/R_>9"]
    if q == 3:
        out["main/R_out"] = out["main/R_>9"]
        for bound in range(3):
            out[f"main/R^J_{bound}"] = both(sites_outside(bound, J)), None
        for bound in range(2):
            out[f"main/R^S_{bound}"] = both(sites_outside(bound, (-5, 0, 5))), None
        out["main/FULL"] = set(range(64)), None
        out["abl/R^J_1"] = out["main/R^J_1"]
        read_ports = {32+j for j in (1, 3, 7, 9, 23, 25, 29, 31)}
        rw = read_ports | {6, 10, 22, 24, 26, 30}
        changes = {f"C2_Rw_minus_lag_{j}": rw-{j % 32} for j in (-8, -6, -2, 6)}
        changes["C2_Rw"] = rw
        changes["C2_Rw_minus_u-2_on_J"] = rw-{j % 32 for j in J}
        for name, region in changes.items():
            out[f"c2/{name}"] = region, 1
            out[f"c2_mirror/{name}"] = {32*(x//32)+(-x)%32 for x in region}, 1
    return out


def require(condition, message):
    if not condition:
        raise ValueError(message)


def decoded(data, q, n):
    require(isinstance(data, str) and len(data) == n, "wrong vector encoding length")
    vector = [ALPHABET.index(k) for k in data]
    require(max(vector, default=0) < q, "noncanonical residue")
    return vector


def verify_case(record, q, name, t, i, region, rows, cols):
    require(record[:4] == [q, name, t, i] and len(record) == 7,
            f"missing, duplicate or out-of-order certificate at {(q, name, t, i)}")
    flag, val, coeff = record[4:]
    vec = decoded(val, q, 64)
    mode = name.split("/", 1)[0]
    idx = i % 32
    if flag == "w":
        require(coeff == "", f"stray coefficients at {(q, name, t, i)}")
        require(all(j in region for j, v in enumerate(vec) if v), "witness leaves the region")
        image = [0] * 64
        for j, v in enumerate(vec):
            if v:
                image = [(x + v * y) % q for x, y in zip(image, cols[j])]
        past, curr = image[:32], image[32:]
        if mode == "c5":
            ok = all(curr[k % 32] == int(k == i) for k in J)
        else:
            ok = curr == [int(k == idx) for k in range(32)]
            if mode != "abl":
                ok = ok and all(sum(x*y for x, y in zip(r, past)) % q == 0 for r in rows)
        require(ok, f"bad forward witness at {(q, name, t, i)}")
        return "1"
    require(flag == "d", "the row is neither a witness nor a separator")
    past, curr = vec[:32], vec[32:]
    if mode == "c5":
        ok = empty(past) and all(j in {k % 32 for k in J} or v == 0 for j, v in enumerate(curr))
        require(ok and coeff == "", "C5 separator does not factor through donor current slots")
    elif mode == "abl":
        require(empty(past) and coeff == "", "ablation separator does not factor through the current slice")
    else:
        weights = decoded(coeff, q, 12)
        rebuilt = [sum(r[j]*a for r, a in zip(rows, weights)) % q for j in range(32)]
        require(rebuilt == past, "separator is outside the scored row span")
    require(bool(curr[idx]), "separator does not see its target donor")
    sparse = [(j,v) for j,v in enumerate(vec) if v]
    require(all(sum(v*cols[c][j] for j, v in sparse) % q == 0 for c in region),
            f"separator is nonzero on a propagated generator at {(q, name, t, i)}")
    return "0"


def endpoint_prediction(q, t, start_end, load):
    fixed = {}
    anchors = []
    for first, last in start_end:
        n = t if (first - t) % 2 else t-1
        counts = [0] * 32
        for j in range(first-n, first+n+1, 2):
            counts[j % 32] += 1
        rhs = counts[(load-1) % 32] - int(load % 32 == (first+n+1) % 32)
        anchors.append((counts, rhs))
        for j in range(first, last):
            if (j - t) % 2:
                z, c = (j-t) % 32, (j-t+1) % 32
            else:
                z, c = (j+t+1) % 32, (j+t) % 32
            x = int(c == load % 32)
            if z in fixed and fixed[z] != x:
                return "0"
            fixed[z] = x
    for j in SINGLES:
        if fixed.get(j, 0):
            return "0"
        fixed[j] = 0
    freedoms = []
    for a, b in PAIRS:
        if a in fixed and b in fixed:
            if (fixed[a] + fixed[b]) % q:
                return "0"
        elif a in fixed:
            fixed[b] = -fixed[a] % q
        elif b in fixed:
            fixed[a] = -fixed[b] % q
        else:
            freedoms.append(tuple((w[a]-w[b]) % q for w, _ in anchors))
    freedoms.extend(tuple(w[j] % q for w, _ in anchors) for j in ODD_OUTSIDE if j not in fixed)
    residual = tuple((y - sum(w[j]*v for j, v in fixed.items())) % q for w, y in anchors)
    nonzero = [col for col in freedoms if any(col)]
    if not any(residual):
        return "1"
    if not nonzero:
        return "0"
    if len(anchors) == 1:
        return "1"
    x, y = nonzero[0]
    if any((x*b-y*a) % q for a, b in nonzero[1:]):
        return "1"
    return str(int((x*residual[1]-y*residual[0]) % q == 0))


def formula(q):
    half = 16*q
    windows = {f"main/R_>{a}": list(range(half+a-7, half+11-a)) for a in range(5, 9)}
    windows["main/R_>9"] = []
    windows["main/R_>4"] = sorted(
        set(range(half-3, half+7))
        | {32*m+d for m in range(1, q+1) for d in (-17, -16)}
        | {32*m+d for m in range(1, q) for d in (-11, -10)}
    )
    windows["c5/R_out"] = [t for t in range(1, 32*q+1) if t % 32 in BASE32_ABLATION]
    windows["abl/R_out"] = windows["c5/R_out"][:]
    intervals = {f"main/R_>{a}": ((-a, a),) for a in (4, 8, 9)}
    if q == 3:
        intervals.update({"main/R_out": ((-9, 9),),
                          "main/R^J_1": ((-9, -1), (1, 9)),
                          "main/R^J_2": ((-10, 10),)})
    predictions = {
        name: ["".join(endpoint_prediction(q, t, ends, i) for i in J) for t in range(1, 32*q+1)]
        for name, ends in intervals.items()
    }
    for name in ("main/R_>4", "main/R_>8", "main/R_>9"):
        require(windows[name] == passes(predictions[name]),
                f"closed-form and per-load predictions disagree in {name} at q={q}")
    return {"windows": windows, "strings": predictions}


def passes(strings):
    return [t for t, bits in enumerate(strings, 1) if bits == "11111111"]


def inspect_field(handle, q):
    kernels, rows, controls = forward_model(q)
    cases = tested_regions(q)
    values = {name: [] for name in sorted(cases)}
    accepted = rejected = 0
    for t in range(1, 32*q+1):
        columns = forward_columns(kernels, t, q)
        for name in sorted(cases):
            region, horizon = cases[name]
            if horizon is not None and t != horizon:
                continue
            bits = []
            for i in J:
                r = json.loads(handle.readline())
                k = verify_case(r, q, name, t, i, region, rows, columns)
                bits.append(k)
                if k == "1":
                    accepted += 1
                else:
                    rejected += 1
            values[name].append("".join(bits))
    # Each symmetric region is paired with itself. Legacy C2 uses the mirror region.
    for name, valueset in values.items():
        if name.startswith("c2_mirror/"):
            continue
        mirror_name = name.replace("c2/", "c2_mirror/", 1) if name.startswith("c2/") else name
        require(values[mirror_name] == [s[::-1] for s in valueset], f"reflection control {name} at q={q}")
    return {"per_load": values, "passing_horizons": {name: passes(v) for name, v in values.items()},
            "controls": controls, "witness_count": accepted, "certificate_count": rejected}


def canonical_legacy(table, confirmed):
    require(confirmed["order_M"] == table["controls"]["order"], "K1 predecessor order")
    known = confirmed["per_load"]
    original_regions = tested_regions(3)
    for property_name in ("CP1_reference_trajectory_matches_closed_form_2304",
                          "CP1a_u0_affine_in_loads_2304", "rows_cover_all_20_scored_fields",
                          "SMS_equals_Minv", "M_Minv_identity"):
        require(confirmed["checkpoints"][property_name] is True, f"K1 {property_name}")
    require(confirmed["checkpoints"]["CP1b_rank_rows"] == table["controls"]["rank"]
            and confirmed["checkpoints"]["CP1b_dim_K"] == table["controls"]["kernel_dimension"],
            "K1 predecessor rank/nullity")
    for mode, rows in known.items():
        for region, values in rows.items():
            # In the predecessor both independently implemented recording and main
            # strings were required to agree. The new verifier checks the same primal
            # result and all duals on the original regions.
            here = "main" if mode == "recording" else mode
            key = f"{here}/{region}"
            # The legacy schema stores one string at T=1 for C2 rather than
            # storing it in a one-item list as for other single-horizon cases.
            canonical = [values] if mode in ("c2", "c2_mirror") else values
            require(table["per_load"][key] == canonical, f"K1 legacy table mismatch at {mode}:{region}")
            if mode not in ("c2", "c2_mirror"):
                require(table["passing_horizons"][key] == confirmed["passing_horizons"][mode][region],
                        f"K1 predecessor pass-list mismatch at {key}")
            layout = confirmed["c2_regions_T1"] if mode.startswith("c2") else confirmed["regions"]
            if region in layout:
                sign = -1 if mode == "c2_mirror" else 1
                slots = {32*sl+(sign*j)%32 for sl, j in layout[region]["cells"]}
                require(original_regions[key][0] == slots, f"K1 predecessor region mismatch at {key}")


def check_publication(args):
    require(sha256(args.predictions.read_bytes()).hexdigest() == PAPER, "paper prediction digest changed")
    require(args.frozen_commit == FREEZE_COMMIT, "wrong Step 6 publication commit")


def verify(args, expected):
    require(bool(args.certificates and args.legacy_table and args.expected and args.table),
            "add certificates, predecessor replay table, expectations and output table")
    require(json.loads(args.expected.read_bytes()) == expected, "structured prediction table changed")
    legacy_bytes = args.legacy_table.read_bytes()
    require(sha256(legacy_bytes).hexdigest() == BASELINE, "K1 predecessor replay byte mismatch")
    legacy = json.loads(legacy_bytes)
    observations = {}
    with args.certificates.open(encoding="utf-8") as handle:
        header = json.loads(handle.readline())
        require(header["schema"] == "hull-bound-structure-certificates/1"
                and header["frozen_commit"] == args.frozen_commit
                and header["predictions_sha256"] == PAPER, "wrong certificate schema or freeze")
        for q in FQLIST:
            observations[str(q)] = inspect_field(handle, q)
            require(header["controls"][str(q)] == observations[str(q)]["controls"],
                    f"the two implementations disagree on CP-R or CP-HT at q={q}")
            if q == 3:
                canonical_legacy(observations["3"], legacy)
        require(not handle.read(1), "unexpected trailing certificate rows")
    controls = {f"K{n}": True for n in range(1, 8)}
    discrepancies = []
    for q in FQLIST:
        field = observations[str(q)]
        exp = expected["fields"][str(q)]
        for key, values in exp["strings"].items():
            actual = field["per_load"][key]
            require(len(values) == len(actual), "per-load table length disagreement")
            for t, (claimed, seen) in enumerate(zip(values, actual), 1):
                if seen != claimed:
                    discrepancies.append({"q": q, "case": key, "horizon": t,
                                          "predicted": claimed, "verified": seen})
                    break
        for key, wanted in exp["windows"].items():
            seen = field["passing_horizons"][key]
            if seen != wanted:
                discrepancies.append({"q": q, "case": key,
                                      "first_horizon": min(set(seen) ^ set(wanted)),
                                      "prediction": "full-pass list"})
        c5 = field["passing_horizons"]["c5/R_out"]
        require(bool(c5) and c5 == exp["windows"]["c5/R_out"], f"K3 C5 comparison at q={q}")
    at_three = observations["3"]["passing_horizons"]
    row_change = len(at_three["abl/R_out"]) - len(at_three["main/R_out"])
    exact_exclusion = 96 - len(at_three["abl/R_out"])
    predicted_at_three = expected["fields"]["3"]["windows"]
    predicted_split = (len(predicted_at_three["abl/R_out"]) - len(predicted_at_three["main/R_>9"]),
                       96 - len(predicted_at_three["abl/R_out"]))
    controls["K7"] = (row_change, exact_exclusion) == predicted_split == (36, 60)
    require(all(controls.values()), "required independent control failed")
    holdout_findings = [x for x in discrepancies if x["q"] in HOLDOUT]
    if holdout_findings:
        status = "NEGATIVE (not structural)"
    elif discrepancies:
        status = "UNDECIDED (predecessor or comparator prediction disagrees)"
    else:
        status = "POSITIVE (structural, horizon-uniform)"
    dump(args.table, {
        "schema": "hull-bound-structure-table/1",
        "prediction_commit": args.frozen_commit,
        "prediction_sha256": PAPER,
        "legacy_table_sha256": BASELINE,
        "certificate_stream_sha256": sha256(args.certificates.read_bytes()).hexdigest(),
        "holdout_fields": list(HOLDOUT),
        "verdict": status,
        "comparisons": {"discrepancies": discrepancies, "holdout_discrepancies": holdout_findings},
        "controls": controls,
        "row_ablation_q3": {"scored_rows": row_change, "exact_current": exact_exclusion},
        "fields": observations,
    })
    print(status)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--predictions", required=True, type=Path)
    parser.add_argument("--frozen-commit", required=True)
    parser.add_argument("--emit-expected", type=Path)
    parser.add_argument("--expected", type=Path)
    parser.add_argument("--legacy-table", type=Path)
    parser.add_argument("--certificates", type=Path)
    parser.add_argument("--table", type=Path)
    args = parser.parse_args()
    try:
        check_publication(args)
        expected = {"schema": "hull-bound-structure-predictions/1", "paper_sha256": PAPER,
                    "freeze": args.frozen_commit, "fields": {str(q): formula(q) for q in FQLIST}}
        if args.emit_expected:
            dump(args.emit_expected, expected)
        else:
            verify(args, expected)
    except (ValueError, KeyError, TypeError, OSError) as exc:
        print(f"STOP: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
