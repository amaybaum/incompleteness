#!/bin/bash
# run inside this folder; MLEAN: Lean 4.33.0 with Mathlib
cd "$(dirname "$0")"
{ python3 rebuild.py && python3 check.py && ${MLEAN:-lean} Net.lean; } 2>&1 | grep -v 'cpu' | tee check.log
