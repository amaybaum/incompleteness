#!/usr/bin/env python3
"""FINCAP-5: run the kernel checks and generate the verdict lines of PLAN.md section 5.

Usage (from anywhere inside the repository, at this record's branch head):

    LEAN="<command that runs lean v4.33.0>" \
    LEAN_PATH="<built OIBridge and Mathlib library directories>" \
    python3 verification/audits/foundations/fincap5-914-20261207/comp/verdicts.py

The script reads FINCAP-MIN's `FinCapMin.lean`, FINCAP-2's `FinCap2.lean`, FINCAP-3's
`FinCap3.lean` and FINCAP-4's `FinCap4.lean` from the commit `HEAD` (`git show`), builds their
oleans into a temporary directory (control C4), runs `$LEAN` (from `verification/lean-mathlib`
when it is checked out) on the record's `lean/FinCap5.lean` with that directory prepended to
`LEAN_PATH`, writes the output to `lean/FinCap5.out`, runs a copy of the record file with
F5-suf's proof replaced by `sorry` (countercontrol CC5), and prints the controls and the verdict
lines. Verdicts are printed only when C0-C4 and CC1-CC5 are green; they are read from exit
statuses and `#print axioms` lines, never from other log text.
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
RECORD_LEAN = os.path.join(REC, "lean", "FinCap5.lean")
FOUND = "verification/audits/foundations/"
DEPS = [("FinCapMin", FOUND + "fincap-min-914-20261206/lean/FinCapMin.lean"),
        ("FinCap2", FOUND + "fincap2-914-20261207/lean/FinCap2.lean"),
        ("FinCap3", FOUND + "fincap3-914-20261207/lean/FinCap3.lean"),
        ("FinCap4", FOUND + "fincap4-914-20261207/lean/FinCap4.lean")]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
P = "FinCap5."
PRINTED = {P + n for n in ["f5_nec", "real_of_run", "noise_law", "noise_of_vf", "f5_suf",
                           "f5_iff", "c3a", "c3b", "c3c", "cc1a", "cc1b", "cc2_bf", "cc3"]}
# CC5: the set fixed in PLAN.md section 6 at form (i).
SORRY_SET = {P + n for n in ["f5_suf", "f5_iff", "cc1b"]}
SUF_PROOF_START = "combLaw P0 T a τ := by\n  rcases finite_or_infinite V"
SUF_PROOF_END = "\nend Suf\n"
HARD_STOP_LINES = 750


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
    i = src.index(SUF_PROOF_START) + len("combLaw P0 T a τ := by")
    j = src.index(SUF_PROOF_END, i)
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
        bad = os.path.join(tmp, "FinCap5Sorry.lean")
        with open(bad, "w") as f:
            f.write(src_bad)
        brc, bout = run([bad], extra_path=tmp)
    with open(os.path.join(REC, "lean", "FinCap5.out"), "w") as f:
        f.write(out.replace(REC + os.sep, "").replace(ROOT + os.sep, ""))
    ax, bax = axioms(out), axioms(bout)

    def clean(names, table=ax):
        return all(P + n in table and table[P + n] <= ALLOWED for n in names)

    def c1(text):
        return not re.search(r"\b(sorry|admit|native_decide)\b", text)

    def c2(table):
        return set(table) == PRINTED and all(v <= ALLOWED for v in table.values())

    nlines = src.count("\n")
    controls = [
        ("C0 record file builds (exit 0, no error)", rc == 0 and "error" not in out),
        ("C1 no sorry/admit/native_decide in the record file", c1(src)),
        ("C2 every printed axiom set within {propext, Classical.choice, Quot.sound}", c2(ax)),
        ("C3 c3a (FS and FHs give BF and VF), c3b (VF gives RB), c3c (FS and VF give FHs) "
         "build with clean axioms and stay clean when F5-suf's proof is removed",
         clean(["c3a", "c3b", "c3c"]) and clean(["c3a", "c3b", "c3c"], bax)),
        ("C4 FinCapMin.lean, FinCap2.lean, FinCap3.lean and FinCap4.lean build (exit 0) with "
         "clean axioms", deps_ok),
    ]
    counter = [
        ("CC1 (a) the Z translation cc2 satisfies BF and VF (cc1a); (b) V = Z, P_0 = zP0, "
         "K = 1, T(x) uniform on {2x, 2x+1}: BF (N = 1) and VF hold, and f5_suf gives a "
         "realization with value zP0(3)/2 at (3, 6) (cc1b)", clean(["cc1a", "cc1b"])),
        ("CC2 delta_0 family of d4_ins: VF holds, BF fails for every N, no finite-H "
         "realization (cc2_bf)", clean(["cc2_bf"])),
        ("CC3 V = N, P_0 = geom, K = 1, T(x) = Bern(1/(x+2)) on {2x, 2x+1}: the conditionals "
         "are laws, RB with N = 2, BF with N = 1, VF fails, no finite-H realization (cc3)",
         clean(["cc3"])),
        ("CC5 F5-suf's proof replaced by sorry: the copy builds, sorryAx appears in exactly "
         "the printed lines of {f5_suf, f5_iff, cc1b}, C1 and C2 turn red",
         src_bad != src and brc == 0 and not c1(src_bad) and not c2(bax)
         and set(bax) == PRINTED
         and {n for n, v in bax.items() if "sorryAx" in v} == SORRY_SET
         and all(bax[n] == ax.get(n) for n in PRINTED - SORRY_SET)),
    ]
    green = True
    for name, ok in controls + counter:
        print(("GREEN  " if ok else "RED    ") + name)
        green = green and ok
    print("LINES  record file %d (hard stop above %d)" % (nlines, HARD_STOP_LINES))
    if nlines > HARD_STOP_LINES:
        print("STOP: the record file exceeds the hard-stop line count; no verdict is printed.")
        return 1
    if not green:
        print("VOID: a control failed; no verdict is printed.")
        return 1

    nec = clean(["f5_nec"])
    suf = clean(["real_of_run", "noise_law", "noise_of_vf", "f5_suf"])
    iff = nec and suf and clean(["f5_iff"])
    print()
    if iff:
        verdict = "PROVED"
        print("VERDICT  F5-iff  PROVED  A finite-H realization of the comb exists exactly when "
              "BF and VF hold, on any visible carrier, any P_0, finite A, any K. Witnesses: "
              "f5_nec (=>), f5_suf (<=).")
    else:
        verdict = "OPEN"
        print("VERDICT  F5-iff  OPEN")
        if nec:
            print("VERDICT  F5-nec  BF and VF is necessary.")
        if suf:
            print("VERDICT  F5-suf  BF and VF suffices.")
    cc3_line = clean(["cc3"])
    if cc3_line:
        print("VERDICT  CC3     RB and BF does not suffice for a finite-H realization of the "
              "comb (RB with N = 2, BF with N = 1, VF fails). Witness: cc3.")
    print()
    print("INTERPRETATION  observer-side, start-conditioned fan-in and response values (BF and "
          "VF); accessibility without point-mass preparations not assessed")
    productive = verdict == "PROVED" or cc3_line
    print()
    print("PRODUCTIVITY  " + ("productive" if productive else
                              ("confirming" if nec else "non-gem")))
    return 0


if __name__ == "__main__":
    sys.exit(main())
