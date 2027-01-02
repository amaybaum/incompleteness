#!/bin/bash
# reproduces every number and Lean statement of the report; output in check.log.  Rigid.lean is an unchanged copy of ../D1/Rigid.lean (imported by Note.lean)
cd "$(dirname "$0")"; export EXTRA_LEAN_PATH=$PWD
{ cmp Rigid.lean ../D1/Rigid.lean && echo "Rigid.lean: same as D1's"
  for f in leak note small right loop; do echo "== $f.py"; python3 $f.py; done
  echo "== Worlds.lean (core)"; lean Worlds.lean
  lean -o Rigid.olean Rigid.lean >/dev/null
  echo "== Note.lean"; lean Note.lean 2>&1 | grep -E "error|sorry|axioms"
  echo "== D1/Full.lean"; lean ../D1/Full.lean 2>&1 | grep -E "error|sorry|axioms"
  echo "== sorry / native_decide / axiom"; grep -nE "sorry|native_decide|^axiom" *.lean ../D1/*.lean ../D2/*.lean || echo none
} 2>&1 | grep -v "^\[cpu" | tee check.log
