#!/bin/bash
# all numbers of REPORT.md; the Lean part re-checks copies of A1's main file and converse (about 28 CPU s)
cd "$(dirname "$0")"; V=$(cd .. && pwd); T=$(mktemp -d); cp ../A1/Strings.lean ../A1/Strings2.lean $T
{ python3 check.py; cd $T
  lean -o $T/Strings.olean Strings.lean; EXTRA_LEAN_PATH=$T lean Strings2.lean; } 2>&1 | grep -v '^\s*$' | tee $V/AY/check.log
rm -rf $T
