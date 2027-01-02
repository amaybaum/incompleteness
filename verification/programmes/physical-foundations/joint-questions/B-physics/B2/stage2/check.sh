#!/bin/sh
# usage: check.sh MATHLIB_LEAN_COMMAND   (Lean 4.33.0 with Mathlib). Numbers of REPORT2. About 17 s.
cd "$(dirname "$0")"; echo "== Mix.lean"; $1 Mix.lean || echo FAILED; grep -n "sorry\|native_decide\|^axiom" Mix.lean && echo FORBIDDEN
echo "== waves.py"; python3 waves.py; echo "== sort.py"; python3 sort.py
