#!/bin/bash
# reproduces every number of REPORT.md; python3 with numpy, core Lean 4.37, Lean 4.33 with Mathlib.  Usage: ./check.sh [runner commands by environment]
cd "$(dirname "$0")"; PY=${PY:-python3}; LEAN=${LEAN:-lean}; MLEAN=${MLEAN:-lean}; r=0
$PY levels.py || r=1; $PY change.py || r=1
for f in "$LEAN Levels.lean" "$MLEAN Change.lean" "$MLEAN Size.lean"; do o=$($f 2>&1) || r=1; echo "$o" | grep -v '^\[cpu'; echo "$o" | grep -q 'sorryAx\|error' && r=1; done
grep -n 'sorry\|native_decide\|^axiom' *.lean && r=1; [ $r = 0 ] && echo "CHECK PASSED" || echo "CHECK FAILED"; exit $r
