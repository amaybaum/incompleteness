#!/bin/sh
# usage: LEAN=/path/to/lean sh check.sh   (core Lean 4.37.1, no Mathlib; python3). Prints axioms of every theorem; fails on sorry or errors.
set -e; cd "$(dirname "$0")"
for f in SumRule Squeeze Influence Tables; do echo "== $f.lean"; ${LEAN:-lean} $f.lean; grep -c '^theorem' $f.lean | sed 's/$/ theorems/'; grep -nE 'sorry|native_decide|^axiom' $f.lean && exit 1 || true; done
echo "== machine.py"; python3 machine.py
