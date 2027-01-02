#!/bin/bash
# Reproduces every number and proof of REPORT.md (about 50 CPU s).  Needs ../run.sh and ../mlean.sh (Lean 4.33.0 with Mathlib).
cd "$(dirname "$0")"; T=$(mktemp -d)
{ python3 strings.py; python3 twosided.py
  lean -o $T/Strings.olean Strings.lean
  EXTRA_LEAN_PATH=$T lean Strings2.lean
  lean Robust.lean
  lean Dependent.lean
  echo "sorry or native_decide in the Lean files: $(cat *.lean | grep -cE 'sorry|native_decide')"; } 2>&1 | grep -v "^\s*$" | grep -E "error|axioms|FAILS|passes|undecided|table|excess|near angle|1\.16|sorry|cpu" | cut -c1-260 | tee check.log
rm -rf $T
