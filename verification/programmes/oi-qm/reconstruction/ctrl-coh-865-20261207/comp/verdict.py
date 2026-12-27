"""CTRL-COH (#865) decision rule (plan §5): controls, verdict lines and summary tables.

Usage: python3 verdict.py OUTDIR SUMMARYJSON
Reads OUTDIR/{primary.json, primary-s31.tsv, primary-s32.tsv, replay-s31.tsv, replay-s32.tsv,
lean_controls.json}; writes SUMMARYJSON and prints the control and verdict lines.

The verdict text is generated from the measurements and is printed only when every control is
green; otherwise the verdict is void. The approximate axis additionally takes, as a declared
input, the status of the paper proof for every n (RESULT.md, Theorem A): the script does not check
a paper proof. It checks that the finite windows do not contradict that theorem's bounds.
"""
import csv
import json
import sys
from collections import defaultdict
from fractions import Fraction as Fr

sys.path.insert(0, __file__.rsplit("/", 1)[0])
import ctrlcoh  # noqa: E402  (rule tables, for the join with the replay)

# Declared input: Theorem A (RESULT.md) is a paper proof, for every window n, that every word of
# operations affine over F_q (q prime) has coarse displacement 0 or at least the bound below,
# under H-res (rho = 1) and under any product prior with single-site ratio rho conditioned on
# fibres. Layer: mathematical derivation on paper.
THEOREM_A_PAPER_PROOF = True


def rho(q, cls):
    if cls == "hres":
        return Fr(1)
    w = Fr(cls)
    site = [1 - w, w] if q == 2 else [w, (1 - w) / 2, (1 - w) / 2]
    return max(site) / min(site)


def bound(q, cg, cls):
    r = rho(q, cls)
    if cls == "hres":
        return Fr(q - 1, q)
    return Fr(q - 1) / ((r * r if cg == "sum" else r) + q - 1)


def read(path):
    with open(path) as fh:
        return list(csv.DictReader(fh, delimiter="\t"))


def main():
    out, sjson = sys.argv[1], sys.argv[2]
    prim = json.load(open(f"{out}/primary.json"))
    lean = json.load(open(f"{out}/lean_controls.json"))
    p31, p32 = read(f"{out}/primary-s31.tsv"), read(f"{out}/primary-s32.tsv")
    r31, r32 = read(f"{out}/replay-s31.tsv"), read(f"{out}/replay-s32.tsv")
    key = {}
    for r in ctrlcoh.rules():
        tab = r["perm"] if r["form"] == "bp" else r["f"]
        key[r["id"]] = f"{r['form']}{r['q']}:{''.join(map(str, tab))}"

    ctl = {}
    ctl["C0"], ctl["C1"], ctl["C2"], ctl["C3"] = lean["C0"], lean["C1"], lean["C2"], lean["C3"]
    d = prim["D1_D2"]
    ctl["D1"] = d["D1_S1_flagged"] and d["D1_planted_negative_passes"] and d["D1_rule_set_hits"] == 0
    ctl["D2"] = d["D1_S1_flagged"] and d["D1_planted_negative_passes"] and lean["C2"] \
        and "rotation_infinite_order" not in lean["C2_detail"]["missing"]
    d3t = sum(int(r["d3_tested"]) for r in p31)
    d3f = sum(int(r["d3_fail"]) for r in p31)
    ctl["D3"] = d3t > 0 and d3f == 0
    d4t = sum(int(r["d4_tested"]) for r in p31)
    d4f = sum(int(r["d4_fail"]) for r in p31)
    ctl["D4"] = d4t > 0 and d4f == 0
    ctl["D5"] = prim["D5"]["pass"]
    ctl["C4"] = all(ctl[k] for k in ("D1", "D2", "D3", "D4", "D5"))
    # C5: the replay reproduces every shared column of every row
    cols31 = [c for c in r31[0] if c != "key"]
    cols32 = [c for c in r32[0] if c != "key"]

    def keyed(rows, cols, idcol):
        dd = {}
        for r in rows:
            k = (key[r["rule"]] if idcol else r["key"],) + tuple(r[c] for c in cols if c in
                                                                 ("geometry", "L", "prior", "wp", "wt", "kind", "cg", "L0", "m", "cls"))
            assert k not in dd
            dd[k] = r
        return dd
    a31, b31 = keyed(p31, cols31, True), keyed(r31, cols31, False)
    a32, b32 = keyed(p32, cols32, True), keyed(r32, cols32, False)
    mism = 0
    for A, B, cols in ((a31, b31, cols31), (a32, b32, cols32)):
        if set(A) != set(B):
            mism += len(set(A) ^ set(B))
        for k in set(A) & set(B):
            mism += sum(1 for c in cols if A[k][c] != B[k][c])
    ctl["C5"] = mism == 0 and len(a31) == len(p31) and len(a32) == len(p32)
    ctl["C5_rows"] = [len(p31), len(p32)]
    ctl["C5_mismatches"] = mism
    green = all(ctl[k] for k in ("C0", "C1", "C2", "C3", "C4", "C5"))

    # ---- §3.2 finite evidence and the Theorem A consistency check
    viol = []
    agg = defaultdict(lambda: {"rules": set(), "min_delta": None, "max_defect": Fr(0),
                               "n_below": 0, "n_inv_nonid": 0})
    for r in p32:
        q = int(r["q"])
        dl = None if r["delta"] == "None" else Fr(r["delta"])
        b = bound(q, r["cg"], r["cls"])
        if r["affine"] == "True" and dl is not None and dl < b:
            viol.append(r)
        g = agg[(q, r["form"], r["affine"], r["cg"], r["cls"], int(r["L0"]), int(r["m"]))]
        g["rules"].add(r["rule"])
        if dl is not None:
            g["min_delta"] = dl if g["min_delta"] is None else min(g["min_delta"], dl)
            if dl < Fr(q - 1, q):
                g["n_below"] += 1
        g["max_defect"] = max(g["max_defect"], Fr(r["defect"]))
    named = [r for r in p32 if r["name"] == "BP-swap"]
    named_ok = all(r["delta"] != "None" and Fr(r["delta"]) >= bound(int(r["q"]), r["cg"], r["cls"])
                   for r in named)
    # per non-affine rule, H-res: delta by m at fixed (cg, L0)
    trend = defaultdict(dict)
    for r in p32:
        if r["cls"] == "hres" and r["affine"] == "False" and r["delta"] != "None":
            trend[(r["rule"], r["cg"], r["L0"])][int(r["m"])] = Fr(r["delta"])
    nonaff_decreasing = sum(1 for v in trend.values() if len(v) >= 3 and
                            all(v[a] > v[b] for a, b in zip(sorted(v), sorted(v)[1:])))
    nonaff_min = {}
    for (rule, cg, L0), v in trend.items():
        for m, x in v.items():
            k = f"{cg}:L0={L0}:m={m}"
            nonaff_min[k] = str(min(Fr(nonaff_min[k]), x)) if k in nonaff_min else str(x)
    # H-res challenge: does any row change sign of "delta >= bound" between classes for affine rules?
    challenge = {"affine_rows_below_bound": len(viol)}

    # ---- §3.1 counts
    c31 = defaultdict(lambda: defaultdict(int))
    for r in p31:
        g = c31[f"q={r['q']} {r['form']} {r['geometry']}"]
        g["cases"] += 1
        for k in ("n", "welldef", "ident", "coherent", "recperm", "invertible", "noninvertible",
                  "coherent_nonrecperm"):
            g[k] += int(r[k])
        g["group_" + r["group_type"]] += 1
        g["max_group_order"] = max(g["max_group_order"], int(r["group_order"]))
        g["simplex_cases"] += r["simplex"] == "True"

    # ---- verdict lines
    lines = ["controls: " + " ".join(f"{k}={'green' if ctl[k] else 'RED'}"
                                     for k in ("C0", "C1", "C2", "C3", "D1", "D2", "D3", "D4", "D5", "C4", "C5"))]
    if not green:
        lines.append("verdict: VOID (a control is red)")
    else:
        t2 = lean["C2"] and not lean["C2_detail"]["missing"]
        exact_v = "OBSTRUCTION" if t2 else "INCONCLUSIVE"
        lines.append(f"exact: {exact_v} (T2 `pointwise_obstruction` and T2' `polytope_group_finite`, "
                     f"`finiteCarrier_group_finite` kernel-checked; §3.1 counts over its stated space: "
                     f"{len(p31)} cases, every coherent group finite)")
        if THEOREM_A_PAPER_PROOF and named_ok and not viol:
            approx = ("APPROX-OBSTRUCTED, under H-res: named rule BP-swap (and every rule affine over "
                      "F_q) with single-cell interventions, block occupation and block sum mod q, "
                      "delta_n >= (q-1)/q for every n (Theorem A, paper); undecided: the non-affine rules")
        else:
            approx = "INCONCLUSIVE (Theorem A contradicted or not available)"
        lines.append("approximate: " + approx)
        lines.append("H-res challenge: " + ("no change of approximate verdict between H-res and the "
                                          "fibre-conditioned Bernoulli classes (Theorem A bounds hold in "
                                          "every finite window)" if not viol else
                                          f"H-res-dependent: {len(viol)} affine rows below the bound"))
    summary = {"controls": ctl, "green": green, "lines": lines,
               "D3": {"tested": d3t, "fail": d3f}, "D4": {"tested": d4t, "fail": d4f},
               "D5": prim["D5"], "D1_D2": prim["D1_D2"], "n_rules": prim["n_rules"],
               "digests": {"s31": prim.get("s31_digest"), "s32": prim.get("s32_digest")},
               "theoremA_violations": len(viol), "named_rule_rows": len(named),
               "s31_counts": {k: dict(v) for k, v in sorted(c31.items())},
               "s32_nonaffine_hres_rules_strictly_decreasing_in_m": nonaff_decreasing,
               "s32_nonaffine_hres_min_delta": dict(sorted(nonaff_min.items())),
               "s32_groups": [dict(q=k[0], form=k[1], affine=k[2], cg=k[3], cls=k[4], L0=k[5], m=k[6],
                                   n_rules=len(v["rules"]),
                                   min_delta=None if v["min_delta"] is None else str(v["min_delta"]),
                                   n_below_q1q=v["n_below"], max_defect=str(v["max_defect"]))
                              for k, v in sorted(agg.items())]}
    with open(sjson, "w") as fh:
        json.dump(summary, fh, indent=1, sort_keys=True)
    print("\n".join(lines))


if __name__ == "__main__":
    main()
