#!/usr/bin/env python3
"""FINCAP-3: run the kernel checks and generate the verdict lines of PLAN.md section 6.

Usage (from anywhere inside the repository, at this record's branch head):

    LEAN="<command that runs lean v4.33.0>" \
    LEAN_PATH="<built OIBridge and Mathlib library directories>" \
    python3 verification/audits/foundations/fincap3-914-20261207/comp/verdicts.py

The script builds oleans of FINCAP-MIN's `FinCapMin.lean` and FINCAP-2's `FinCap2.lean` (control
C4) into a temporary directory, runs `$LEAN` from `verification/lean-mathlib` on the record's
`lean/FinCap3.lean` with that directory prepended to `LEAN_PATH`, writes the output to
`lean/FinCap3.out`, runs a copy of the record file with one proof replaced by `sorry`
(countercontrol CC5), and prints the controls and the verdict lines. Verdicts are printed only
when C0-C4 are green; they are read from exit statuses and `#print axioms` lines, never from
other log text.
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
RECORD_LEAN = os.path.join(REC, "lean", "FinCap3.lean")
FOUND = os.path.join(ROOT, "verification", "audits", "foundations")
FCM_DIR = os.path.join(FOUND, "fincap-min-914-20261206", "lean")
FC2_DIR = os.path.join(FOUND, "fincap2-914-20261207", "lean")
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
N_PRINTED = 24
SORRY_SITE = "exact ⟨H, inferInstance, φ, I (), μ, h0, h1, fun _ => h ()⟩"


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
    src = open(RECORD_LEAN).read()
    with tempfile.TemporaryDirectory() as tmp:
        mrc, mout = run(["--root=" + FCM_DIR, "-o", os.path.join(tmp, "FinCapMin.olean"),
                         os.path.join(FCM_DIR, "FinCapMin.lean")])
        frc, fout = run(["--root=" + FC2_DIR, "-o", os.path.join(tmp, "FinCap2.olean"),
                         os.path.join(FC2_DIR, "FinCap2.lean")], extra_path=tmp)
        rc, out = run([RECORD_LEAN], extra_path=tmp)
        bad = os.path.join(tmp, "FinCap3Sorry.lean")
        with open(bad, "w") as f:
            f.write(src.replace(SORRY_SITE, "sorry", 1))
        src_bad = open(bad).read()
        brc, bout = run([bad], extra_path=tmp)
    with open(os.path.join(REC, "lean", "FinCap3.out"), "w") as f:
        f.write(out.replace(REC + os.sep, "").replace(ROOT + os.sep, ""))
    ax, max_, fax, bax = axioms(out), axioms(mout), axioms(fout), axioms(bout)

    def clean(names, table=ax):
        return all(n in table and table[n] <= ALLOWED for n in names)

    def c1(text):
        return not re.search(r"\b(sorry|admit|native_decide)\b", text)

    def c2(table):
        return len(table) == N_PRINTED and all(v <= ALLOWED for v in table.values())

    P = "FinCap3."
    controls = [
        ("C0 record file builds (exit 0, no error)", rc == 0 and "error" not in out),
        ("C1 no sorry/admit/native_decide in the record file", c1(src)),
        ("C2 every printed axiom set within {propext, Classical.choice, Quot.sound}", c2(ax)),
        ("C3 specializations c3_r1 (kernel classes S, D, Q_fb), c3_n2 (cmi through g0_alph), "
         "c3_w (n1c_fin's conclusion), c3_e1 (consistent with n5)",
         clean([P + "c3_r1", P + "c3_n2", P + "c3_w", P + "c3_e1"])),
        ("C4 FinCapMin.lean and FinCap2.lean build (exit 0) with clean axioms",
         mrc == 0 and "error" not in mout and bool(max_)
         and all(v <= ALLOWED for v in max_.values())
         and frc == 0 and "error" not in fout and bool(fax)
         and all(v <= ALLOWED for v in fax.values())),
    ]
    counter = [
        ("CC1 S4 fails WF and both realizability classes; FC3e holds (r1n_k0)",
         clean([P + "r1n_k0"])),
        ("CC2 shift: AB = I, finite row supports, fails FCR, not a permutation (w_shift)",
         clean([P + "w_shift"])),
        ("CC3 Z translation: a permutation failing FCR (w_zshift)", clean([P + "w_zshift"])),
        ("CC4 Bern(0.6)/Bern(0.4), weights 1/2: cmiG < p0 delta^2 / log 2 (n2_ctr)",
         clean([P + "n2_ctr"])),
        ("CC5 one proof replaced by sorry: the copy builds and n4c_ctrl alone gains sorryAx, "
         "so C1 and C2 turn red and every verdict is void",
         src_bad != src and brc == 0 and not c1(src_bad) and not c2(bax)
         and len(bax) == N_PRINTED and "sorryAx" in bax.get(P + "n4c_ctrl", set())
         and all(bax.get(n) == ax[n] for n in ax if n != P + "n4c_ctrl")),
    ]
    green = True
    for name, ok in controls + counter:
        print(("GREEN  " if ok else "RED    ") + name)
        green = green and ok
    if not all(ok for _, ok in controls + counter):
        print("VOID: a control failed; no verdict is printed.")
        return 1

    v = {}
    if clean([P + "r1"]):
        v["R1"] = ("NS", "On any V and K, a law of (X_0, ..., X_K) is the visible law of a "
                   "bijection of V x H with H finite and a finitely supported initial law, and is "
                   "the fixed-basis Born law of a finite unitary system read into V, exactly when "
                   "it is WF. R1 is a representation result and derives no quantum statistics.")
    if clean([P + "r1n_k0", P + "pg_law", P + "r1n_k1", P + "r1n_ctrl"]):
        v["R1n"] = ("Insufficient", "FC3e does not suffice for R1 within finite-H "
                    "realizations.")
    if clean([P + "n4a"]):
        v["N4a"] = ("Free", "The one-step intervention dilation does not read (xv); it reads WF "
                    "of the initial law and of the finitely many one-step conditionals.")
    if clean([P + "n4b"]):
        v["N4b"] = ("Necessary", "WF is necessary for the one-step intervention dilation within "
                    "finite-H realizations.")
    if clean([P + "n4c", P + "n4c_ctr", P + "n4c_ctrl"]):
        v["N4c"] = ("Necessary", "Finitely many distinct one-step action-indexed laws is "
                    "necessary for a realization by one bijection and one prior on a finite "
                    "carrier V x H; a finite action alphabet is not.")
    if clean([P + "pin_pt", P + "cmi3_eq", P + "n2_cmi3", P + "n2"]):
        v["N2"] = ("Free", "The readback lemma does not read (xv); it reads a finite sample "
                   "space, with values in arbitrary types: cmiG >= p0 delta^2 in nats.")
    elif clean([P + "n2q"]):
        v["N2"] = ("Weakened", "The readback lemma's qualitative form does not read (xv); its "
                   "quantitative form is undecided.")
    if clean([P + "w_perm", P + "w_id_fcr", P + "w_zshift", P + "w_shift"]):
        v["W"] = ("Sufficient", "FCR suffices for the stochastic-inverse step (A a permutation "
                  "matrix) on any carrier.")
    if clean([P + "e1"]):
        v["E1"] = ("Insufficient", "A finite visible carrier does not suffice for eventual "
                   "periodicity of the rooted maps within GRoot.")
    order = ["R1", "R1n", "N4a", "N4b", "N4c", "N2", "W", "E1"]
    for k in order:
        v.setdefault(k, ("Undecided", "No target theorem or fallback is kernel-checked."))

    interp = {"R1": "observer-side, window (WF)", "N4a": "observer-side, window (WF)",
              "N2": "observer-side, window (WF)",
              "R1n": "observer-side, window (WF), relative to finite-H realizations",
              "N4b": "observer-side, window (WF), relative to finite-H realizations",
              "N4c": "observer-side, number of distinct action-indexed laws",
              "W": "observer-side, per root (FCR)",
              "E1": "total-substratum, no hidden-side condition inferred"}
    print()
    for key in order:
        print("VERDICT  %-4s %-12s %s" % (key, v[key][0], v[key][1]))
    print()
    for key in order:
        if v[key][0] != "Undecided":
            print("INTERPRETATION  %-4s %s" % (key, interp[key]))
    exposes = any(v[k][0] in ("Insufficient", "Necessary") for k in order)
    productive = (v["N4a"][0] == "Free" or v["N2"][0] in ("Free", "Weakened"))
    print()
    if productive:
        print("PRODUCTIVITY  productive")
    elif exposes:
        print("PRODUCTIVITY  productive if an Insufficient or Necessary verdict exposes a "
              "condition Main does not state (judged in RESULT.md)")
    elif v["R1"][0] != "Undecided":
        print("PRODUCTIVITY  elaborating")
    else:
        print("PRODUCTIVITY  confirming")
    return 0 if green else 1


if __name__ == "__main__":
    sys.exit(main())
