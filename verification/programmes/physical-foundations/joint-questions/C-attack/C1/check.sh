#!/bin/bash
# run inside this folder; LEAN: core Lean 4.37.1, MLEAN: Lean 4.33.0 with Mathlib
cd "$(dirname "$0")"
{ python3 check.py && python3 net.py && ${LEAN:-lean} Tables.lean && ${MLEAN:-lean} Ball.lean; } 2>&1 | grep -v 'cpu\|linter\|^Hint\|apply\|^Note\|^$' | tee check.log
