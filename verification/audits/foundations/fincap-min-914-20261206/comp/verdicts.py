#!/usr/bin/env python3
"""FINCAP-MIN: run the kernel checks and generate the verdict lines of PLAN.md section 7.

Usage (from anywhere inside the repository):

    LEAN="<command that runs lean v4.33.0 with LEAN_PATH set to the built OIBridge and
          Mathlib library directories>" python3 comp/verdicts.py

The script runs `$LEAN` from `verification/lean-mathlib` on the record's Lean file and on the
FINPREC file on `main`, writes the record file's output to `lean/FinCapMin.out`, and prints the
controls and the verdict lines. Verdicts are printed only when every control is green; they are
read from exit statuses and `#print axioms` lines, never from other log text.
"""
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REC = os.path.dirname(HERE)
ROOT = subprocess.run(["git", "-C", REC, "rev-parse", "--show-toplevel"],
                      capture_output=True, text=True, check=True).stdout.strip()
LM = os.path.join(ROOT, "verification", "lean-mathlib")
RECORD_LEAN = os.path.join(REC, "lean", "FinCapMin.lean")
FINPREC = os.path.join(ROOT, "verification", "programmes", "oi-qm", "approximation",
                       "finprec-lean-1216-20261206", "FinPrecHorizon.lean")
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def run(path):
    lean = os.environ["LEAN"]
    p = subprocess.run(lean.split() + [path], cwd=LM, capture_output=True, text=True)
    return p.returncode, p.stdout + p.stderr


def axioms(out):
    found = {}
    for name, ax in re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", out, re.S):
        found[name] = {a.strip() for a in ax.split(",") if a.strip()}
    for name in re.findall(r"'([^']+)' does not depend on any axioms", out):
        found[name] = set()
    return found


def main():
    rc, out = run(RECORD_LEAN)
    with open(os.path.join(REC, "lean", "FinCapMin.out"), "w") as f:
        f.write(out.replace(REC + os.sep, "").replace(ROOT + os.sep, ""))
    frc, fout = run(FINPREC)
    ax, fax = axioms(out), axioms(fout)
    src = open(RECORD_LEAN).read()
    P = "FinCapMin."
    need = ["xv_fc3", "fc3_fc2", "fc2_fc1", "fc3_fc3e", "l0", "l1_rooted", "l1_mix", "s1", "s2",
            "s3", "s4", "t1_one_sided_fails", "shiftRooted_menu", "t1_two_sided",
            "t1_two_sided_fintype", "t1_kernel_agrees", "t4_restrict", "t4_restrict_univ",
            "t4_fails_fc3e", "t6a_horizon", "t6a_fails_fc1_fc3e", "t6b_fails", "ctr_menu",
            "ctr_root_fc2"]
    kernel = ["OIBridge.Equivalence.finite_horizon_equivalence",
              "OIBridge.EquivalenceChain.isPermMatrix_of_stochastic_inverse",
              "OIBridge.HiddenMemory.capacity_floor", "OIBridge.C3.c3_necessity",
              "OIBridge.RootedClassification.rootedMap_periodic",
              "OIBridge.RootedClassification.finiteRootedRealizable_iff_pper",
              "OIBridge.RootedClassification.pper_of_finiteRootedRealizable"]
    finprec = ["OIBridge.FinPrecHorizon.horizon_gap",
               "OIBridge.FinPrecHorizon.card_ge_of_exact_to_horizon",
               "OIBridge.FinPrecHorizon.counter_exact"]

    def clean(table, names):
        return all(n in table and table[n] <= ALLOWED for n in names)

    controls = [
        ("C0 record file builds (exit 0, no error)", rc == 0 and "error" not in out),
        ("C1 no sorry/admit/native_decide in the record file",
         not re.search(r"\b(sorry|admit|native_decide)\b", src)),
        ("C2 every printed axiom set within {propext, Classical.choice, Quot.sound}",
         bool(ax) and all(v <= ALLOWED for v in ax.values())),
        ("C3 menu, order, collapse lemmas and S1-S4 proved", clean(ax, [P + n for n in need[:11]])),
        ("C4 kernel statements of plan section 3 resolve, axioms clean", clean(ax, kernel)),
        ("C5 Fintype specializations (t1_two_sided_fintype, t1_kernel_agrees, t4_restrict_univ)",
         clean(ax, [P + n for n in ["t1_two_sided_fintype", "t1_kernel_agrees",
                                    "t4_restrict_univ"]])),
        ("C6 FINPREC on main builds and its bounds stand", frc == 0 and clean(fax, finprec)),
    ]
    for name, ok in controls:
        print(("GREEN " if ok else "RED   ") + name)
    if not all(ok for _, ok in controls):
        print("VERDICTS VOID: a control failed")
        return 1

    def have(*ns):
        return clean(ax, [n if n.startswith("OIBridge.") else P + n for n in ns])

    # Each entry: target, proof theorems, FC_k, countermodel theorems for every maximal menu
    # condition that does not imply FC_k (empty tuple: Free if no FC_k).
    rows = [
        ("T1 (one-sided)", ("OIBridge.EquivalenceChain.isPermMatrix_of_stochastic_inverse",), "(xv), equal to FC2 and FC3 on its rooted class (L1)",
         ("t1_one_sided_fails", "shiftRooted_menu")),
        ("T1 (two-sided)", ("t1_two_sided",), None, ()),
        ("T4 (equivalence S, D, Q_fb; process dilation not formalized)", ("t4_restrict",), "FC1", ("t4_fails_fc3e", "s4")),
        ("T8 (through the Q_fb leg of T4: a finite-dimensional representation of one law)", ("t4_restrict",), "FC1, equal to FC2 for one preparation (L0)",
         ("t4_fails_fc3e", "s4")),
        ("T6a (rooted classification at each horizon, CAP-PHYS consumer 8)", ("t6a_horizon", "l1_rooted"), "FC2, equal to (xv) on the rooted class (L1)",
         ("t6a_fails_fc1_fc3e",)),
        ("T6b", ("OIBridge.RootedClassification.pper_of_finiteRootedRealizable", "l1_rooted"), "FC3 with finite H, equal to (xv) on the rooted class (L1)",
         ("t6b_fails", "ctr_menu", "ctr_root_fc2")),
    ]
    for tgt, proof, fck, cms in rows:
        if not have(*proof):
            print(f"{tgt}: undecided.")
        elif fck is None:
            print(f"{tgt} does not read (xv).")
        elif cms and have(*cms):
            print(f"{tgt} holds under {fck}, minimal on the menu.")
        else:
            print(f"{tgt} holds under {fck}; minimality open.")
    productive = have("t1_two_sided", "t1_one_sided_fails", "t6a_horizon", "t6a_fails_fc1_fc3e",
                      "l1_rooted", "l1_mix")
    print("Productivity (A.31): " + ("productive: T1, T6a and L1 give statements absent from "
                                    "CAP-PHYS A3-A5 and A1-FCLASS." if productive else
                                    "confirming."))
    return 0


if __name__ == "__main__":
    sys.exit(main())
