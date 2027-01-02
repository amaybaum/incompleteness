#!/bin/bash
# reproduces every number and theorem of REPORT.md.  Python 3 (no packages); core Lean 4.37; Lean 4.33 with Mathlib.  Runners can be replaced: RUN, LEAN, MLEAN
cd "$(dirname "$0")"; RUN=${RUN-}; LEAN=${LEAN:-lean}; MLEAN=${MLEAN:-lean}; r=0
for p in worlds contacts kicks; do echo "### $p.py"; $RUN python3 $p.py 2>&1 | grep -v '^\[cpu'; [ ${PIPESTATUS[0]} = 0 ] || r=1; done
for f in "$LEAN Merge.lean" "$MLEAN Alike.lean" "$MLEAN Devices.lean" "$MLEAN Contacts.lean"; do echo "### ${f##* }"; o=$($f 2>&1) || r=1; echo "$o" | grep -v '^\[cpu'; echo "$o" | grep -q 'sorryAx\|error' && r=1; done
n=$(cat *.lean | grep -c '^#print axioms'); echo "axiom reports asked for: $n"
grep -n 'sorry\|native_decide\|^axiom' *.lean && r=1; [ $r = 0 ] && echo "CHECK PASSED" || echo "CHECK FAILED"; exit $r
