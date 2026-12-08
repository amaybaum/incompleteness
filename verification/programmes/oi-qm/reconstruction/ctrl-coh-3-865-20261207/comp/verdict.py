"""CTRL-COH-3 (#865) decision rule (plan §6), controls KB1-KB7 and summary tables.

Usage: python3 verdict.py OUTDIR SUMMARYJSON
Reads OUTDIR/{primary.json, replay.json, lean_controls.json}; writes SUMMARYJSON and prints the
control lines, the labels and the placement in the owner's interpretation table.

Labels are generated from proof flags and measurements and are printed only when every control
is green. Paper proofs (RESULT.md) enter as declared flags: the script does not check a paper
proof; it checks that the finite evidence does not contradict the declared bounds.
"""
import json
import os
import sys
from collections import defaultdict
from fractions import Fraction as Fr

HERE = os.path.dirname(os.path.abspath(__file__))
RS = (1, 2, 3)

# ---- declared proof flags (layer stated beside each) ------------------------------------
# B5a (paper, RESULT.md §4, counting step kernel-checked: affine_cond_count,
# affine_single_cell): for the affine named rules every realized word g either acts as the
# identity on every test or has d_{R,T0}(g, id) >= (q-1)/q, for every R >= 1, in P_R (under
# H-SEL) and in P_R^seq; T0 = events on Lambda at the empty word.
AFFINE_ISOLATION = {("shift", 2), ("shift", 3), ("bpswap", 2), ("bpswap", 3), ("lr", 2)}
# Parity (paper, RESULT.md §5): for second-order rules with F reading l and r only, every
# realized word with odd phi-count has d_{R,T0}(g, id) >= (q-1)/q, both classes.
PARITY_ODD = {("R1", 2), ("R2", 2)}
# B4 envelope (finitary maps, mathematical, not shown native): X1 (kernel finite forms
# gk_distance_le, gk_distinct, budget_mass_le; limit on paper) and X2 (paper, rotation group,
# RESULT.md §3) under H-SEL for every named rule; in P_R^seq for the site-permutation rules
# (paper, RESULT.md §3); open in P_R^seq for the second-order rules.
ENVELOPE = {"P_R": {"shift": "X1+X2", "bpswap": "X1+X2", "lr": "X1+X2", "R1": "X1+X2",
                    "R2": "X1+X2"},
            "P_R^seq": {"shift": "X1+X2", "bpswap": "X1+X2", "lr": "open", "R1": "open",
                        "R2": "open"}}
# CTRL-COH countermodel (d) (kernel-checked there: rotation_infinite_order,
# angle_subgroup_dense), used only by KB1.
COUNTERMODEL_D = {"rotation_infinite_order": True, "angle_subgroup_dense": True}


def exact_label(flags, green):
    """generic exact-axis rule (plan §6)"""
    if not green:
        return "VOID"
    if flags.get("x1_refuted"):
        return "NATIVE-OBSTRUCTED"
    if flags.get("rotation_infinite_order") and flags.get("angle_subgroup_dense"):
        return "X1 and X2, closure SO(2)"
    if flags.get("x1") and flags.get("x2"):
        return "NATIVE-CONTINUOUS"
    if flags.get("x1") and flags.get("x2_refuted"):
        return "NATIVE-X1-DISCONNECTED"
    if flags.get("x1"):
        return "NATIVE-X1"
    return "OPEN"


def approx_label(flags, green):
    if not green:
        return "VOID"
    if flags.get("identity_isolated_T0"):
        return "NATIVE-APPROX-OBSTRUCTED"
    if flags.get("approx_reversible"):
        return "NATIVE-APPROX-CONTINUOUS (reversible)"
    if flags.get("approx_stochastic"):
        return "NATIVE-APPROX-CONTINUOUS (stochastic)"
    return "OPEN"


def F(x):
    return None if x is None or x == "None" else Fr(x)


def dR(row, R):
    xs = [F(row.get(f"d0_R{R}")), F(row.get(f"d1_R{R}"))]
    xs = [x for x in xs if x is not None]
    return max(xs) if xs else None


def main():
    out, sj = sys.argv[1], sys.argv[2]
    prim = json.load(open(f"{out}/primary.json"))
    rep = json.load(open(f"{out}/replay.json"))
    lean = json.load(open(f"{out}/lean_controls.json"))
    ctl = {}
    # cases that reached the 10-minute per-case limit in the primary or in the replay are
    # undecided (owner decision, #914 comment 7491298943) and enter no control or summary
    und_p = [c["id"] for c in prim["cases"] if c.get("status") == "undecided"]
    und_r = sorted(rep.get("undecided", {}))
    undecided = {**{i: "primary" for i in und_p}, **{i: "replay" for i in und_r}}
    cases = [c for c in prim["cases"] if c["id"] not in undecided]
    ctl["runs_complete"] = bool(prim.get("complete")) and bool(rep.get("complete"))

    # KB1
    kb1a = exact_label(COUNTERMODEL_D, True) == "X1 and X2, closure SO(2)"
    pl = prim["KB1_planted"]
    kb1b = all(p["bound_ok"] for p in pl) and len(pl) >= 6
    ctl["KB1"] = kb1a and kb1b
    # KB2
    kb2a = all(p["dpt"] == 1 for p in pl)
    bad2 = 0
    n2 = 0
    for c in cases:
        if c["seed"] != "uniform" or c["rule"] not in ("shift", "bpswap"):
            continue
        q = c["q"]
        for r in c["rows"]:
            if r["dpt0"]:
                for R in RS:
                    n2 += 1
                    bad2 += F(r[f"d0_R{R}"]) < Fr(q - 1, q)
            elif r.get("dpt1", 0):
                bad2 += 1
    ctl["KB2"] = kb2a and bad2 == 0 and n2 > 0
    ctl["KB2_detail"] = {"planted_dpt_one": kb2a, "checked": n2, "violations": bad2}
    # KB3
    k3 = prim["KB3"]
    env_viol = 0
    kt_ok = True
    for c in cases:
        if c["seed"] != "uniform":
            continue
        for r in c["rows"]:
            for R in RS:
                if F(r[f"d0_R{R}"]) > F(r[f"env0_R{R}"]):
                    env_viol += 1
        for R, v in c["K_T0"].items():
            kt_ok &= v["inside_box"] and v["vertices_found"] == v["vertices_expected"]
    ctl["KB3"] = (k3["checked"] > 0 and k3["violations"] == 0 and k3["planted_point_mass_rejected"]
                  and env_viol == 0 and kt_ok)
    ctl["KB3_detail"] = {**k3, "envelope_below_measured": env_viol, "K_T0_box": kt_ok}
    # KB4
    sys.path.insert(0, os.path.join(HERE, "..", "..", "ctrl-coh-865-20261207", "comp"))
    import ctrlcoh  # CTRL-COH D1 detector
    pos = ctrlcoh.d1_scan(ctrlcoh.S1_SPEC)
    neg = ctrlcoh.d1_scan(prim["PR_SPEC"])
    ctl["KB4"] = bool(pos) and not neg
    ctl["KB4_detail"] = {"planted_d_flagged": pos, "P_R_spec_hits": neg}
    # KB5
    ctl["KB5"] = lean["C0"] and lean["C1"] and lean["C2"] and lean["C3"] and lean["lines"] <= 800
    # KB6
    mism = 0
    rows_cmp = 0
    for c in cases:
        rr = rep["cases"].get(c["id"])
        if rr is None or len(rr) != len(c["rows"]):
            mism += 1
            continue
        for r in c["rows"]:
            a = {k: v for k, v in r.items() if k not in ("word", "n")}
            b = rr.get(r["word"])
            rows_cmp += 1
            if a != b:
                mism += 1
    ctl["KB6"] = mism == 0 and rows_cmp > 0
    ctl["KB6_detail"] = {"rows_compared": rows_cmp, "mismatches": mism}
    # KB7
    planted_seq = {"x1": False}
    kb7a = exact_label(planted_seq, True) == "OPEN"
    kb7b = exact_label({"x1_refuted": True}, False) == "VOID"
    ctl["KB7"] = kb7a and kb7b
    keys = ("KB1", "KB2", "KB3", "KB4", "KB5", "KB6", "KB7")
    green = all(ctl[k] for k in keys) and ctl["runs_complete"]

    # ---- consistency of the declared paper bounds with the finite evidence
    below = []
    cons = {"affine_rows": 0, "affine_below": 0, "odd_rows": 0, "odd_below": 0,
            "seed_rows": 0, "seed_below": 0}
    for c in cases:
        key = (c["rule"], c["q"])
        q = c["q"]
        for r in c["rows"]:
            if not r["dpt0"]:
                continue
            if c["seed"] == "uniform" and key in AFFINE_ISOLATION:
                for R in RS:
                    cons["affine_rows"] += 1
                    cons["affine_below"] += F(r[f"d0_R{R}"]) < Fr(q - 1, q)
                    if F(r[f"d0_R{R}"]) < Fr(q - 1, q):
                        below.append((c["id"], r["word"], f"d0_R{R}", r[f"d0_R{R}"], "B5a"))
                    cons["affine_rows"] += 1
                    cons["affine_below"] += F(r["d0_seq"]) < Fr(q - 1, q)
                    if F(r["d0_seq"]) < Fr(q - 1, q):
                        below.append((c["id"], r["word"], "d0_seq", r["d0_seq"], "B5a"))
            if c["seed"] == "uniform" and key in PARITY_ODD and r["n"] % 2 == 1:
                for R in RS:
                    cons["odd_rows"] += 1
                    cons["odd_below"] += F(r[f"d0_R{R}"]) < Fr(q - 1, q)
                    if F(r[f"d0_R{R}"]) < Fr(q - 1, q):
                        below.append((c["id"], r["word"], f"d0_R{R}", r[f"d0_R{R}"], "parity"))
            if c["seed"] != "uniform":
                # seed challenge bound (paper, RESULT.md §6): 1 - (largest site probability)
                cap = Fr(2, 3)
                for R in RS:
                    cons["seed_rows"] += 1
                    cons["seed_below"] += F(r[f"d0_R{R}"]) < 1 - cap
                    if F(r[f"d0_R{R}"]) < 1 - cap:
                        below.append((c["id"], r["word"], f"d0_R{R}", r[f"d0_R{R}"],
                                      "seed challenge"))
    consistent = cons["affine_below"] == 0 and cons["odd_below"] == 0 and cons["seed_below"] == 0

    # ---- per-case summaries
    summ = {}
    for c in cases:
        by_n = defaultdict(dict)
        for r in c["rows"]:
            n = r["n"]
            for R in RS:
                d = dR(r, R)
                if d is not None and d > 0:
                    k = f"min_nonzero_d_R{R}"
                    by_n[n][k] = str(min(F(by_n[n][k]), d)) if k in by_n[n] else str(d)
                e = F(r.get(f"env0_R{R}"))
                if e is not None and e > 0:
                    k = f"min_nonzero_env0_R{R}"
                    by_n[n][k] = str(min(F(by_n[n][k]), e)) if k in by_n[n] else str(e)
            s = F(r.get("d1_seq")) if r.get("d1_seq") is not None else F(r["d0_seq"])
            if s is not None and s > 0:
                k = "min_nonzero_d_seq"
                by_n[n][k] = str(min(F(by_n[n][k]), s)) if k in by_n[n] else str(s)
            by_n[n]["words"] = by_n[n].get("words", 0) + 1
            by_n[n]["dpt_one"] = by_n[n].get("dpt_one", 0) + int(r["dpt0"] or r.get("dpt1", 0))
            # words where the budget matters on the enumerated subclass
            if r.get("d1_seq") is not None:
                for R in RS:
                    if F(r[f"d1_R{R}"]) != F(r["d1_seq"]):
                        k = f"words_d_R{R}_below_d_seq"
                        by_n[n][k] = by_n[n].get(k, 0) + 1
        summ[c["id"]] = {"by_phi_count": {str(k): v for k, v in sorted(by_n.items())},
                         "K_T0": c.get("K_T0"), "states": c["states"], "W": c["W"],
                         "r_max": c["r"], "N0": c["N0"], "N1": c["N1"], "seconds": c["seconds"]}

    # ---- labels. Owner decision (#914 comment 7494279551): no label that relies on an
    # unreviewed paper step (drafts/paper-steps.md) is issued; it is recorded as withheld, with
    # what the computation alone supports. Kernel-checked steps may support labels.
    def evidence(rule, q, seeded):
        """smallest nonzero computed lower bound over the decided cases of (rule, q)"""
        mins = {}
        for c in cases:
            if c["rule"] != rule or c["q"] != q or (c["seed"] != "uniform") != seeded:
                continue
            for r in c["rows"]:
                for R in RS:
                    d = dR(r, R)
                    if d is not None and d > 0:
                        mins[f"d_R{R}"] = min(mins.get(f"d_R{R}", d), d)
                s = F(r.get("d1_seq")) if r.get("d1_seq") is not None else F(r["d0_seq"])
                if s is not None and s > 0:
                    mins["d_seq"] = min(mins.get("d_seq", s), s)
        ids = sorted(c["id"] for c in cases if c["rule"] == rule and c["q"] == q
                     and (c["seed"] != "uniform") == seeded)
        if not ids:
            return "no decided case"
        return ("smallest nonzero computed lower bound over the enumerated subclass, "
                + ", ".join(f"{k} = {v}" for k, v in sorted(mins.items()))
                + f" (decided cases: {', '.join(ids)}; finite evidence, not a limit)")

    lines = ["controls: " + " ".join(f"{k}={'green' if ctl[k] else 'RED'}" for k in keys)
             + f"; runs complete: {ctl['runs_complete']}"]
    lines.append("undecided cases (10-minute per-case limit reached): "
                 + (", ".join(f"{i} ({w})" for i, w in sorted(undecided.items())) or "none"))
    labels = {}
    withheld = []
    table = []
    # The declared bounds come from unreviewed paper steps whose labels are withheld (owner
    # decision, #914 comment 7494279551), so a computed value below one does not void the
    # verdict; it is reported against the step. A computed value is a lower bound over the
    # enumerated subclass and does not by itself refute a lower bound on d_{R,T0}.
    lines.append(f"draft-bound check: {len(below)} computed lower bounds (operationally distinct "
                 "words) fall below a bound stated in drafts/paper-steps.md"
                 + "".join(f"; {i} word {w} {k} = {v} ({st})" for i, w, k, v, st in below[:20])
                 + ("; ..." if len(below) > 20 else ""))
    if not green:
        lines.append("verdict: VOID (a control is red)")
    else:
        for rule, qs in (("shift", (2, 3)), ("bpswap", (2, 3)), ("lr", (2,)), ("R1", (2,)),
                         ("R2", (2,))):
            for q in qs:
                ev = evidence(rule, q, False)
                for cls in ("P_R (under H-SEL)", "P_R^seq"):
                    ex0, ap0 = exact_label({}, True), approx_label({}, True)
                    if (rule, q) in AFFINE_ISOLATION:
                        fl = {"x1_refuted": True, "identity_isolated_T0": True}
                        w = (f"{rule} q={q} {cls}: {exact_label(fl, True)} / "
                             f"{approx_label(fl, True)} withheld pending independent review "
                             "of B5a (drafts/paper-steps.md section 4)")
                        withheld.append(w)
                        lines.append(f"native {rule} q={q}, {cls}: label withheld pending "
                                     "independent review of B5a; without it the rule gives "
                                     f"exact {ex0}; approximate {ap0}")
                    else:
                        if (rule, q) in PARITY_ODD:
                            withheld.append(f"{rule} q={q} {cls}: isolation of odd phi-count "
                                            "words withheld pending independent review of "
                                            "B5b parity (drafts/paper-steps.md section 5)")
                        lines.append(f"native {rule} q={q}, {cls}: exact {ex0}; "
                                     f"approximate {ap0}")
                    labels[f"{rule} q={q} {cls}"] = (ex0, ap0)
                lines.append(f"computation alone, {rule} q={q}: {ev}")
                table.append((f"native realized maps, {rule} q={q}",
                              "not placed (OPEN in both classes; labels relying on unreviewed "
                              "paper steps withheld)"))
        for rule in ("shift", "bpswap", "lr", "R1", "R2"):
            withheld.append(f"envelope, {rule} observer: X1+X2 (P_R), "
                            f"{ENVELOPE['P_R^seq'][rule]} (P_R^seq) withheld pending "
                            "independent review of B4 X2, the passage to the infinite carrier "
                            "and section 3.6 (drafts/paper-steps.md section 3)")
            table.append((f"envelope, finitary maps, {rule} observer (not shown native)",
                          "not placed (withheld pending independent review)"))
        lines.append("envelope (finitary maps; mathematical, not shown native): kernel-checked "
                     "finite form only (gk_mov_card, gk_distance_le, gk_distinct; P_R under "
                     "H-SEL): on a finite carrier, d_R(g_k, id) <= q^(R-k) and g_k is "
                     "operationally distinct; planted g_k computed: "
                     + ("bound holds for k = 1..%d" % len(pl) if ctl["KB1"] else "see KB1"))
        withheld.append("seed challenge: isolation with constant 1/3 withheld pending "
                        "independent review of drafts/paper-steps.md section 6")
        for rule in ("shift", "bpswap"):
            for q in (2, 3):
                lines.append(f"computation alone, seed challenge, {rule} q={q}: "
                             f"{evidence(rule, q, True)}")
        for w in withheld:
            lines.append("withheld: " + w)

    summary = {"controls": ctl, "green": green, "consistency": cons, "consistent": consistent,
               "lines": lines, "labels": {k: list(v) for k, v in labels.items()},
               "table": table, "cases": summ, "undecided": undecided, "withheld": withheld,
               "draft_bound_below": below, "KB1_planted": pl,
               "primary_seconds": prim["seconds"], "replay_seconds": rep["seconds"],
               "lean": {k: lean[k] for k in ("C0", "C1", "C2", "C3", "lines")}}
    with open(sj, "w") as fh:
        json.dump(summary, fh, indent=1, sort_keys=True)
    print("\n".join(lines))
    for a, b in table:
        print(f"table: {a}: {b}")


if __name__ == "__main__":
    main()
