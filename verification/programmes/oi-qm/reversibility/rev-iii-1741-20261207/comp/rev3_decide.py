#!/usr/bin/env python3
"""REV-III decision rule (PLAN.md section 6), evaluated from the committed outputs.

Run from the record directory: python3 -I comp/rev3_decide.py

1. Controls. Each must hold, or no verdict is printed:
   - lean/RevIII.out: no error line; every axiom line within propext, Classical.choice, Quot.sound;
   - lean/RevIII.lean: no sorry, admit, native_decide or axiom declaration;
   - lean/Census.out: the census self-test line ends in "pass";
   - comp/rev3_enum.out: last line "VERDICT: every control holds; controls green";
   - every kernel witness named in NEED below appears with a permitted axiom line in the output
     file named beside it (this record's or a predecessor record's).
2. need(r) for each row: the weakest chain condition (G > W2s > FIW4 > none) proved sufficient,
   with a witness for the next weaker one failing. The table states each row's witnesses; the
   script checks them and refuses a row whose witnesses are missing.
3. The rule, applied to the Nat rows, then the Glob list.
"""
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent.parent
PRED = HERE.parent
OK_AX = {"propext", "Classical.choice", "Quot.sound"}
CHAIN = ["G", "W2s", "FIW4", "none"]  # strongest first

OUTS = {
    "RevIII": HERE / "lean" / "RevIII.out",
    "ForwardRootedReturn": None,  # REV-FR's output is in its RESULT.md (no .out file)
    "ForwardOrder": PRED / "rev-min-1741-20261206" / "lean" / "ForwardOrder.out",
    "ForwardChannel": PRED / "rev-min-1741-20261206" / "lean" / "ForwardChannel.out",
    "InterventionNecessity": PRED / "rev-obs-1741-20261206" / "lean" / "InterventionNecessity.out",
}

# (row, kind, need, sufficiency witnesses, witnesses that the next weaker condition fails)
# kind: Nat or control. Witnesses are (output, theorem name).
NEED = [
    ("Nat-1 Main §4.5 falsifiability statement: the hidden sector is a deterministic bijection",
     "Nat", "G",
     [],  # the statement is G itself
     [("RevIII", "k0_nat1_w2s_not_sufficient")]),
    ("Nat-2 physical identification of §3.4's characterization theorem (law level)",
     "Nat", "none",
     [("RevIII", "k0_fwd_equivalence")],
     []),
    ("Nat-3 item (iv) applied to nature: max-entropy invariant law on the finite representative",
     "Nat", "none",
     [("RevIII", "k1_eventual_image")],
     []),
    ("control S <=> D <=> Q_fb and the characterization theorem (forward realizations)",
     "control", "none",
     [("RevIII", "k0_fwd_equivalence")],
     []),
    ("control Lemma 3 measure selection, eventual-image representative",
     "control", "none",
     [("RevIII", "k1_eventual_image")],
     []),
    ("control Lemma 3 literal clause: counting measure on the whole carrier invariant (full support; W2s = G there by REV-FR FR-3)",
     "control", "G",
     [("RevIII", "k1_specialization")],
     [("RevIII", "k0_lemma3_literal_countermodel")]),
    ("control doubly stochastic marginal of §3.2 (uniform prior; W2s = G there by REV-FR FR-3)",
     "control", "G",
     [("RevIII", "k3_specialization")],
     [("RevIII", "k0_ds_countermodel")]),
    ("control CP-indivisibility of §3.2 as a channel family, with P-indivisible input",
     "control", "FIW4",
     [("RevIII", "k0_cp_indivisible")],
     [("RevIII", "k0_cp_countermodel")]),
    ("control recurrence-scale P-indivisibility of §2.3 (return within the horizon)",
     "control", "FIW4",
     [("ForwardOrder", "fwd_pIndivisible_of_return_nonperm")],
     [("ForwardOrder", "m3_facts")]),
    ("control C5: the permutation matrix of the update is unitary",
     "control", "G",
     [("ForwardChannel", "pushMat_mem_unitaryGroup_iff")],
     [("RevIII", "k0_nat1_w2s_not_sufficient")]),  # with the iff: c3 satisfies W2s and its matrix is not unitary
]


def axiom_lines(path):
    out = {}
    for line in path.read_text().splitlines():
        m = re.match(r"'([^']+)' (depends on axioms: \[(.*)\]|does not depend on any axioms)", line)
        if m:
            name = m.group(1).split(".")[-1]
            axs = set(a.strip() for a in m.group(3).split(",")) if m.group(3) else set()
            out[name] = axs
    return out


def main():
    fails = []
    rev_out = OUTS["RevIII"].read_text()
    if re.search(r": error", rev_out):
        fails.append("RevIII.out has an error line")
    src = (HERE / "lean" / "RevIII.lean").read_text()
    if re.search(r"\bsorry\b|\badmit\b|native_decide|^axiom ", src, re.M):
        fails.append("RevIII.lean has a forbidden construct")
    cen = (HERE / "lean" / "Census.out").read_text()
    st = [l for l in cen.splitlines() if l.startswith("SELFTEST")]
    if len(st) != 1 or not st[0].endswith(": pass"):
        fails.append("census self-test")
    enum = (HERE / "comp" / "rev3_enum.out").read_text().strip().splitlines()
    if enum[-1] != "VERDICT: every control holds; controls green":
        fails.append("enumeration controls")
    axcache = {k: axiom_lines(v) for k, v in OUTS.items() if v is not None}
    for k, ax in axcache.items():
        bad = [n for n, a in ax.items() if not a <= OK_AX]
        if bad:
            fails.append(f"{k}: axiom lines outside the permitted set: {bad}")
    rows = []
    for row, kind, need, suff, nxt in NEED:
        for out, name in suff + nxt:
            if name not in axcache.get(out, {}):
                fails.append(f"{row}: witness {out}.{name} not found with an axiom line")
        rows.append((row, kind, need))
    print("CONTROLS", "green" if not fails else "FAILED: " + "; ".join(fails))
    if fails:
        print("VERDICT: not rendered (a control failed)")
        return 1
    for row, kind, need in rows:
        print(f"NEED {kind:7s} {need:5s} {row}")
    nat = [(r, n) for r, k, n in rows if k == "Nat"]
    obs = "FIW4"  # REV-OBS section 5.4, REV-RED section 5: observation forces at most FI-inf and W4
    keep = [r for r, n in nat if n == "G"]
    if keep or obs == "G":
        outcome = "keep"
        why = "need(r) = G for " + "; ".join(keep)
    else:
        strongest = min((n for _, n in nat), key=CHAIN.index)
        if strongest in ("W2s", "FIW4"):
            outcome = f"weaken to {strongest}, subject to the Layer-0 test"
        elif strongest == "none":
            outcome = "retire with local hypotheses, subject to the Layer-0 test"
        else:
            outcome = "undecided"
        why = f"strongest need over Nat = {strongest}"
    glob = [r for r, k, n in rows if n == "G" and k == "control"]
    print(f"OBS forces at most: {obs}")
    print(f"OUTCOME: {outcome} ({why})")
    print("GLOB (keep G as a local hypothesis): " + " | ".join(glob))
    if outcome == "keep":
        print("LAYER-0 TEST: not applicable (it governs non-keep outcomes only)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
