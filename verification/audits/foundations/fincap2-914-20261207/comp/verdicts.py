#!/usr/bin/env python3
"""FINCAP-2: run the kernel checks and generate the verdict lines of PLAN.md section 6.

Usage (from anywhere inside the repository, at this record's branch head):

    LEAN="<command that runs lean v4.33.0>" \
    LEAN_PATH="<built OIBridge and Mathlib library directories>" \
    python3 verification/audits/foundations/fincap2-914-20261207/comp/verdicts.py

The script builds an olean of FINCAP-MIN's `FinCapMin.lean` (control C4) into a temporary
directory, runs `$LEAN` from `verification/lean-mathlib` on the record's `lean/FinCap2.lean` with
that directory prepended to `LEAN_PATH`, writes the output to `lean/FinCap2.out`, and prints the
controls and the verdict lines. Verdicts are printed only when C0-C4 are green; they are read from
exit statuses and `#print axioms` lines, never from other log text.
"""
import os
import re
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
REC = os.path.dirname(HERE)
ROOT = subprocess.run(["git", "-C", REC, "rev-parse", "--show-toplevel"],
                      capture_output=True, text=True, check=True).stdout.strip()
LM = os.path.join(ROOT, "verification", "lean-mathlib")
RECORD_LEAN = os.path.join(REC, "lean", "FinCap2.lean")
FCM_DIR = os.path.join(ROOT, "verification", "audits", "foundations", "fincap-min-914-20261206",
                       "lean")
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def run(args, extra_path=None):
    env = dict(os.environ)
    if extra_path:
        env["LEAN_PATH"] = extra_path + os.pathsep + env.get("LEAN_PATH", "")
    p = subprocess.run(os.environ["LEAN"].split() + args, cwd=LM, capture_output=True, text=True,
                       env=env)
    return p.returncode, p.stdout + p.stderr


def axioms(out):
    found = {}
    for name, ax in re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", out, re.S):
        found[name] = {a.strip() for a in ax.split(",") if a.strip()}
    for name in re.findall(r"'([^']+)' does not depend on any axioms", out):
        found[name] = set()
    return found


def main():
    with tempfile.TemporaryDirectory() as tmp:
        mrc, mout = run(["--root=" + FCM_DIR, "-o", os.path.join(tmp, "FinCapMin.olean"),
                         os.path.join(FCM_DIR, "FinCapMin.lean")])
        rc, out = run([RECORD_LEAN], extra_path=tmp)
    with open(os.path.join(REC, "lean", "FinCap2.out"), "w") as f:
        f.write(out.replace(REC + os.sep, "").replace(ROOT + os.sep, ""))
    ax, max_ = axioms(out), axioms(mout)
    src = open(RECORD_LEAN).read()

    def clean(names, table=ax):
        return all(n in table and table[n] <= ALLOWED for n in names)

    P = "FinCap2."
    controls = [
        ("C0 record file builds (exit 0, no error)", rc == 0 and "error" not in out),
        ("C1 no sorry/admit/native_decide in the record file",
         not re.search(r"\b(sorry|admit|native_decide)\b", src)),
        ("C2 every printed axiom set within {propext, Classical.choice, Quot.sound}",
         len(ax) == 27 and all(v <= ALLOWED for v in ax.values())),
        ("C3 specializations c3_n1 (kernel stochastic-inverse lemma), c3_n3 (capacity_floor "
         "composite), c3_n5 (rootedMap_periodic)", clean([P + "c3_n1", P + "c3_n3", P + "c3_n5"])),
        ("C4 FinCapMin.lean from FINCAP-MIN builds (exit 0) with clean axioms; reused "
         "t1_two_sided, t1_one_sided_fails clean",
         mrc == 0 and "error" not in mout and bool(max_) and all(v <= ALLOWED for v in max_.values())
         and clean(["FinCapMin.t1_two_sided", "FinCapMin.t1_one_sided_fails"])),
    ]
    counter = [
        ("CC1 shift: AB = I, not column-stochastic, not a permutation (n1d)", clean([P + "n1d"])),
        ("CC2 N1d: non-permutation with stochastic right inverse under prior delta_0; "
         "column-stochastic under the uniform prior (n1d)", clean([P + "n1d"])),
        ("CC3 partial swap: M_1 = log2 k (n3_attain)", clean([P + "n3_attain"])),
        ("CC4 Bool x Z flip: aperiodic with Finite Bool (n5_flip_ctrl)",
         clean([P + "n5_flip_ctrl"])),
    ]
    green = True
    for name, ok in controls + counter:
        print(("GREEN  " if ok else "RED    ") + name)
        green = green and ok
    if not all(ok for _, ok in controls):
        print("VOID: a control failed; no verdict is printed.")
        return 1

    v = {}
    if clean([P + "n1", P + "n1_perm_of_col", P + "n1_col_of_perm", P + "n1_BA_of_perm",
              "FinCapMin.t1_two_sided"]):
        v["N1"] = ("NS", "For stochastic A, B on any carrier with AB = I, A is a permutation "
                   "matrix exactly when every column of A sums to one, and exactly when BA = I.")
    if clean([P + "n1b", P + "n1b_col"]):
        v["N1b"] = ("Free", "The stochastic-inverse step does not read (xv) for the rooted maps of "
                    "a bijection of V x H with finite H under the uniform hidden prior: each is "
                    "column-stochastic on any V.")
    if clean([P + "n1c"]):
        v["N1c"] = ("NS", "Every one-sided stochastic pair on V has A a permutation matrix exactly "
                    "when V is finite.")
    if clean([P + "n1d"]):
        v["N1d"] = ("Necessary", "The uniform hidden prior is necessary for N1b within bijections "
                    "of V x H with finite H.")
    if clean([P + "g0", P + "g0_alph"]):
        v["G0"] = ("Free", "Conditional mutual information of a finitely supported law, read on its "
                   "support with value-set alphabets, does not read finiteness of the alphabets; "
                   "on finite alphabets it equals the kernel's.")
    if clean([P + "n3_V", P + "n3_H"]):
        v["N3-bounds"] = ("Free", "M <= log2|V| does not read finiteness of H or of the "
                          "histories, and M <= log2|H| does not read (xv), for any deterministic "
                          "step.")
    if clean([P + "n3_attain", P + "n3_sharp_V", P + "n3_sharp_H"]):
        v["N3-sharp"] = ("Sharp bound", "N3's bound log2 min(|V|, |H|) is attained, by a "
                         "bijection, whenever the smaller carrier is finite.")
    if clean([P + "n3_unbounded"]):
        v["N3-necessary"] = ("Necessary", "One finite capacity, visible or hidden, is necessary "
                             "for a bound on M within bijections of V x H.")
    if clean([P + "n5", P + "n5_of_finite", P + "n5_of_subsingleton", P + "n5_ctr_counter",
              P + "n5_ctr_flip"]):
        v["N5"] = ("NS", "Every realization on V x H with a finitely supported hidden prior has a "
                   "periodic rooted family exactly when V is finite and (H is finite or |V| <= 1).")
    for k in ["N2", "N4"]:
        v.setdefault(k, ("Undecided", "No target theorem or fallback is kernel-checked."))

    interp = {"N1": "hidden-side (uniform prior, finite H, bijection)",
              "N1b": "hidden-side (uniform prior, finite H, bijection)",
              "N1c": "observer-side ((xv))", "N1d": "prior-dependent",
              "N3-bounds": "either capacity", "N3-sharp": "either capacity",
              "N3-necessary": "either capacity", "N5": "total-substratum", "N2": "none",
              "N4": "observer-side ((xv) or FC1)"}
    print()
    for key in ["G0", "N1", "N1b", "N1c", "N1d", "N2", "N3-bounds", "N3-sharp", "N3-necessary",
                "N4", "N5"]:
        if key in v:
            print("VERDICT  %-13s %-12s %s" % (key, v[key][0], v[key][1]))
    print()
    for key in ["N1", "N1b", "N1c", "N1d", "N2", "N3-bounds", "N3-sharp", "N3-necessary", "N4",
                "N5"]:
        if key in v and v[key][0] != "Undecided":
            print("INTERPRETATION  %-13s %s" % (key, interp[key]))
    productive = ("N1" in v and "N1b" in v) or "N3-sharp" in v or "N5" in v
    print()
    print("PRODUCTIVITY  " + ("productive" if productive else "confirming"))
    return 0 if green else 1


if __name__ == "__main__":
    sys.exit(main())
