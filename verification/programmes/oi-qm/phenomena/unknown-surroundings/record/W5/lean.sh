#!/bin/bash
# LEAN = lean of core Lean 4.37.1.  About 5 minutes.
H="$(cd "$(dirname "$0")" && pwd)"; W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT; cp "$H"/lean/*.lean "$W"; cd "$W"
grep -l "sorry\|native_decide" *.lean && echo "FORBIDDEN WORD FOUND"
for f in ${@:-Copies Line2 Field StepOut StepMid0 StepMid1 StepMid2 StepMid3 StepMid4 StepMid5 StepMid6 StepMid7 Step Law Use Rod}; do
  LEAN_PATH=. "${LEAN:-lean}" -o $f.olean $f.lean 2>&1 | grep -E "error|sorry|axioms"; [ -f $f.olean ] && echo "$f compiled" || echo "$f FAILED"; done
