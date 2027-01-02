#!/bin/sh
# usage: check.sh MLEAN PYTHON   (MLEAN: command that runs Lean 4.33 with Mathlib and honours EXTRA_LEAN_PATH; about 57 s CPU)
cd "$(dirname "$0")"; M=${1:-lean}; P=${2:-python3}; T=$(mktemp -d); export EXTRA_LEAN_PATH=$T
$P words.py; $P tables.py
grep -nE '^[^-/]*\b(sorry|native_decide|axiom)\b' *.lean | grep -v '#print axioms' ; echo "forbidden words: none above"
$M -o $T/Ball.olean Ball.lean; $M Sign.lean; $M Comp.lean; $M Repair.lean
rm -rf $T
