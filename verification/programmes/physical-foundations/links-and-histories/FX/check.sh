#!/bin/bash
# reproduces every number and Lean check of FX's REPORT.md. Needs ../F1/Tie.lean and ../F2/Copies.lean.
cd "$(dirname "$0")"; export EXTRA_LEAN_PATH="$PWD" PYTHONDONTWRITEBYTECODE=1; T=$(mktemp -d)
[ -f Copies.olean ] || (cd ../F2; lean -o ../FX/Copies.olean Copies.lean >/dev/null)
[ -f Tie.olean ] || (cd ../F1; lean -o ../FX/Tie.olean Tie.lean >/dev/null)
{ python3 own.py $T/m; gcc -O2 -o $T/one ../F2/one.c; echo "FX's D for S=3 that obeys the plans, all combinations with -1,0,1 (F2's counting program prints):"; $T/one < $T/m
  python3 f1.py
  lean -o ClosureFull.olean ClosureFull.lean; lean General.lean; lean OneAnswer.lean; lean Only.lean
  echo "sorry / native_decide / axiom declarations:"; grep -cE 'sorry|native_decide|^axiom' ClosureFull.lean General.lean OneAnswer.lean Only.lean
} 2>&1 | grep -vE '^\[cpu|^$|linter|^(  |consider)' | tee check.log
rm -rf $T
