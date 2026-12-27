#!/usr/bin/env python3
"""FINCAP-4: run the kernel checks and generate the verdict lines of PLAN.md section 6.

Usage (from anywhere inside the repository, at this record's branch head):

    LEAN="<command that runs lean v4.33.0>" \
    LEAN_PATH="<built OIBridge and Mathlib library directories>" \
    python3 verification/audits/foundations/fincap4-914-20261207/comp/verdicts.py

The script reads FINCAP-MIN's `FinCapMin.lean`, FINCAP-2's `FinCap2.lean` and FINCAP-3's
`FinCap3.lean` from the commit `HEAD` (`git show`), builds their oleans into a temporary directory
(control C4), runs `$LEAN` (from `verification/lean-mathlib` when it is checked out) on the
record's `lean/FinCap4.lean` with that directory prepended to `LEAN_PATH`, writes the output to
`lean/FinCap4.out`, runs a copy of the record file with D1's proof replaced by `sorry`
(countercontrol CC5), and prints the controls and the verdict lines. Verdicts are printed only
when C0-C4 and CC0-CC5 are green; they are read from exit statuses and `#print axioms` lines,
never from other log text.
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
RECORD_LEAN = os.path.join(REC, "lean", "FinCap4.lean")
FOUND = "verification/audits/foundations/"
DEPS = [("FinCapMin", FOUND + "fincap-min-914-20261206/lean/FinCapMin.lean"),
        ("FinCap2", FOUND + "fincap2-914-20261207/lean/FinCap2.lean"),
        ("FinCap3", FOUND + "fincap3-914-20261207/lean/FinCap3.lean")]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
P = "FinCap4."
PRINTED = {P + n for n in ["d1", "d2", "d_iff", "d3", "d5", "d4_nec", "d4_ins", "c3_i",
                           "combReal_one", "c3_ii", "c3_iii", "c3_iv", "cc0a", "cc0b", "cc2",
                           "cc4"]}
# CC5: the set fixed in PLAN.md section 7 (D1, D-iff, C3(i)-(iv), CC0(a)).
SORRY_SET = {P + n for n in ["d1", "d_iff", "c3_i", "c3_ii", "c3_iii", "c3_iv", "cc0a"]}
D1_PROOF_START = "combLaw P0 T a τ := by\n  classical\n  obtain ⟨x₀, -⟩"
D1_PROOF_END = "\nend D1\n"


def run(args, extra_path=None):
    env = dict(os.environ)
    if extra_path:
        env["LEAN_PATH"] = extra_path + os.pathsep + env.get("LEAN_PATH", "")
    p = subprocess.run(os.environ["LEAN"].split() + args,
                       cwd=LM if os.path.isdir(LM) else None,
                       capture_output=True, text=True, env=env)
    return p.returncode, p.stdout + p.stderr


def axioms(out):
    found = {}
    for name, ax in re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", out, re.S):
        found[name] = {a.strip() for a in ax.split(",") if a.strip()}
    for name in re.findall(r"'([^']+)' does not depend on any axioms", out):
        found[name] = set()
    return found


def mutate(src):
    i = src.index(D1_PROOF_START) + len("combLaw P0 T a τ := by")
    j = src.index(D1_PROOF_END, i)
    return src[:i] + "\n  sorry\n" + src[j:]


def main():
    src = open(RECORD_LEAN).read()
    src_bad = mutate(src)
    deps_ok = True
    with tempfile.TemporaryDirectory() as tmp:
        srcdir = os.path.join(tmp, "src")
        os.mkdir(srcdir)
        for mod, path in DEPS:
            text = subprocess.run(["git", "-C", ROOT, "show", "HEAD:" + path], capture_output=True,
                                  text=True, check=True).stdout
            with open(os.path.join(srcdir, mod + ".lean"), "w") as f:
                f.write(text)
            drc, dout = run(["--root=" + srcdir, "-o", os.path.join(tmp, mod + ".olean"),
                             os.path.join(srcdir, mod + ".lean")], extra_path=tmp)
            dax = axioms(dout)
            deps_ok = (deps_ok and drc == 0 and "error" not in dout and bool(dax)
                       and all(v <= ALLOWED for v in dax.values()))
        rc, out = run([RECORD_LEAN], extra_path=tmp)
        bad = os.path.join(tmp, "FinCap4Sorry.lean")
        with open(bad, "w") as f:
            f.write(src_bad)
        brc, bout = run([bad], extra_path=tmp)
    with open(os.path.join(REC, "lean", "FinCap4.out"), "w") as f:
        f.write(out.replace(REC + os.sep, "").replace(ROOT + os.sep, ""))
    ax, bax = axioms(out), axioms(bout)

    def clean(names, table=ax):
        return all(P + n in table and table[P + n] <= ALLOWED for n in names)

    def c1(text):
        return not re.search(r"\b(sorry|admit|native_decide)\b", text)

    def c2(table):
        return set(table) == PRINTED and all(v <= ALLOWED for v in table.values())

    c3_0 = ("example [Fintype A] [DecidableEq A] (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c))\n"
            "    (hW : ∀ a : Fin K → A, (Function.support (combLaw P0 T a)).Finite) :\n"
            "    ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) "
            "(I : A → Equiv.Perm (V × H))\n"
            "      (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧\n"
            "        ∀ (a : Fin K → A) (τ : Traj V K), combReal φ I μ P0 a τ = combLaw P0 T a τ :=\n"
            "  d1 P0 T hP0 hT hW\n")
    controls = [
        ("C0 record file builds (exit 0, no error)", rc == 0 and "error" not in out),
        ("C1 no sorry/admit/native_decide in the record file", c1(src)),
        ("C2 every printed axiom set within {propext, Classical.choice, Quot.sound}", c2(ax)),
        ("C3 C3(0) example with D1's fixed statement builds; c3_i (Fintype V, finite sum over "
         "V x H), c3_ii (n4a's conclusion at K = 1), c3_iii (RevRealizable at |A| = 1), "
         "c3_iv (realized conditionals equal T_k for every extension of a_{<=k})",
         rc == 0 and c3_0 in src and clean(["c3_i", "c3_ii", "c3_iii", "c3_iv"])),
        ("C4 FinCapMin.lean, FinCap2.lean and FinCap3.lean build (exit 0) with clean axioms",
         deps_ok),
    ]
    counter = [
        ("CC0 (a) V = N, A = Bool, K = 2, non-Markov conditionals: D1 applies and gives "
         "P_a(tau) = 3/32 (cc0a); (b) the data of CC1-CC3 and D4 are laws (cc0b)",
         clean(["cc0a", "cc0b"])),
        ("CC1 geometric family: FD holds, WF-comb fails, no finite-H realization (d3)",
         clean(["d3"])),
        ("CC2 Z translation: realizable, fails WF-comb and FD (cc2)", clean(["cc2"])),
        ("CC3 delta_0 family: RB with N = 1, no finite-H realization (d4_ins)",
         clean(["d4_ins"])),
        ("CC4 A = N, distinct laws on Bool: D1's conclusion fails (cc4); the projection lemma "
         "combReal_one builds and agrees with step1", clean(["cc4", "combReal_one"])),
        ("CC5 D1's proof replaced by sorry: the copy builds, sorryAx appears in exactly the "
         "printed lines of {d1, d_iff, c3_i, c3_ii, c3_iii, c3_iv, cc0a}, C1 and C2 turn red",
         src_bad != src and brc == 0 and not c1(src_bad) and not c2(bax)
         and set(bax) == PRINTED
         and {n for n, v in bax.items() if "sorryAx" in v} == SORRY_SET
         and all(bax[n] == ax.get(n) for n in PRINTED - SORRY_SET)),
    ]
    green = True
    for name, ok in controls + counter:
        print(("GREEN  " if ok else "RED    ") + name)
        green = green and ok
    if not green:
        print("VOID: a control failed; no verdict is printed.")
        return 1

    v = {}
    if clean(["d1"]):
        v["D1"] = ("Free", "D1 does not read (xv); it reads WF-comb: on any visible carrier V, "
                   "finite A and any horizon K, the comb is the visible law of one bijection phi "
                   "and one time-independent intervention family I_a of V x H, H finite, under "
                   "one prior mu (form (i)).")
    if clean(["d2"]):
        v["D2"] = ("Necessary", "WF-comb is necessary for a finite-H realization of the comb "
                   "within finitely supported P_0.")
    if clean(["d1", "d2", "d_iff"]):
        v["D-iff"] = ("NS", "A finite-H realization of the comb exists exactly when FHs, within "
                      "finitely supported P_0 (FS). Witnesses: d1 (<=), d2 (=>).")
    if clean(["d3"]):
        v["D3"] = ("Insufficient", "FD does not suffice for a finite-H realization of the comb "
                   "within finitely supported P_0.")
    if clean(["d4_nec", "d4_ins"]):
        v["D4"] = ("Necessary; Insufficient", "RB with N = |H| is necessary for a finite-H "
                   "realization of the comb within all P_0; RB does not suffice for it within "
                   "P_0 of infinite support.")
    if clean(["d5"]):
        v["D5"] = ("Necessary", "BF (at most |H| starts reach each record at each slot) is "
                   "necessary for a finite-H realization of the comb within all P_0; every "
                   "root-conditional probability is a subset sum of mu.")
    order = ["D1", "D2", "D-iff", "D3", "D4", "D5", "N2f"]
    for k in order:
        v.setdefault(k, ("Undecided", "No target theorem is kernel-checked (unreached)."))

    interp = {"D1": "observer-side, window (WF-comb)", "D2": "observer-side, window (WF-comb)",
              "D-iff": "observer-side, window (WF-comb)", "N2f": "observer-side, window (WF-comb)",
              "D3": "observer-side, number of response forms (insufficient; necessary within "
                    "finitely supported P_0)",
              "D4": "observer-side, per root (RB), relative to finite-H realizations",
              "D5": "observer-side, fan-in across starts"}
    print()
    for key in order:
        print("VERDICT  %-6s %-24s %s" % (key, v[key][0], v[key][1]))
    print()
    for key in order:
        if v[key][0] != "Undecided":
            print("INTERPRETATION  %-6s %s" % (key, interp[key]))
    print("INTERPRETATION  the characterization with infinitely many starts stays open")
    productive = v["D-iff"][0] == "NS" or (
        v["D1"][0] == "Free" and (v["D4"][0] != "Undecided" or v["D5"][0] != "Undecided"))
    print()
    print("PRODUCTIVITY  " + ("productive" if productive else "elaborating"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
