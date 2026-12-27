"""CTRL-COH-3 (#865) Lean control KB5 (C0-C3, plan §5), adapted from CTRL-COH's lean_controls.py.

Usage: python3 lean_controls.py LEANFILE ENVDIR LOCKFILE OUTJSON
ENVDIR is a Lake project that provides Mathlib and OIBridge; every compile runs as
`flock LOCKFILE lake env lean FILE` from ENVDIR.
C0  the file compiles (exit status 0, no error message);
C1  no `sorry`, `admit` or `native_decide` token in the file;
C2  every `#print axioms` line lists only propext, Classical.choice, Quot.sound, and every
    required theorem is audited;
C3  a copy with one proof replaced by `sorry` turns C1 and C2 red.
"""
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
REQUIRED = ["budget_mass_le", "budget_no_point_mass", "law_sum_one", "law_push", "law_cond",
            "law_mix", "budget_mix", "rare_action_bound", "dpt_isolated", "gk_mov_card",
            "gk_distance_le", "gk_distinct", "translation_count", "affine_cond_count",
            "affine_single_cell", "wordsAt_finite", "wordsUpTo_finite"]
BANNED = re.compile(r"\b(sorry|admit|native_decide)\b")


def compile_(path, env, lock):
    p = subprocess.run(["flock", lock, "lake", "env", "lean", path], cwd=env,
                       capture_output=True, text=True, timeout=1200)
    return p.returncode, p.stdout + p.stderr


def c1(text):
    return not BANNED.search(text)


def c2(out):
    audits = dict(re.findall(r"'OIBridge\.CtrlCoh3\.(\w+)' depends on axioms: \[([^\]]*)\]", out))
    for name in re.findall(r"'OIBridge\.CtrlCoh3\.(\w+)' does not depend on any axioms", out):
        audits[name] = ""
    bad = {k: v for k, v in audits.items()
           if not set(a.strip() for a in v.split(",") if a.strip()) <= ALLOWED}
    missing = [r for r in REQUIRED if r not in audits]
    return (not bad and not missing), bad, missing


def main():
    src, env, lock, outp = sys.argv[1:5]
    text = open(src).read()
    rc, out = compile_(src, env, lock)
    res = {"C0": rc == 0 and ": error" not in out, "C1": c1(text)}
    ok2, bad, missing = c2(out)
    res["C2"] = ok2
    res["C2_detail"] = {"violations": bad, "missing": missing}
    res["lines"] = text.count("\n")
    # C3: replace the proof of `translation_count` by `sorry` in a temporary copy
    m = re.search(r"(theorem translation_count[\s\S]*?:= by\n)([\s\S]*?)(\n\n)", text)
    mutant = text[:m.end(1)] + "  sorry" + text[m.start(3):]
    tmp = tempfile.mkdtemp()
    try:
        mp = os.path.join(tmp, "CtrlCoh3Mutant.lean")
        open(mp, "w").write(mutant)
        rc2, out2 = compile_(mp, env, lock)
        m_c1 = c1(mutant)
        m_c2, mbad, _ = c2(out2)
    finally:
        shutil.rmtree(tmp)
    res["C3"] = (not m_c1) and (not m_c2) and "translation_count" in mbad
    res["C3_detail"] = {"mutant_C1": m_c1, "mutant_C2": m_c2, "mutant_violations": mbad}
    with open(outp, "w") as fh:
        json.dump(res, fh, indent=1, sort_keys=True)
    print(json.dumps({k: res[k] for k in ("C0", "C1", "C2", "C3", "lines")}))


if __name__ == "__main__":
    main()
