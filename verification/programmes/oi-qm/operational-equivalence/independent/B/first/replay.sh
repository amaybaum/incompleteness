#!/usr/bin/env bash
# Run in this directory with Lean 4.33.0 and Python 3.
set -euo pipefail
timeout 28s "${LEAN:-lean}" -j1 Reachable.lean | diff -u axioms.txt -
timeout 28s python3 check.py | diff -u check.json -
printf '%s\n' 'Lean and exact example outputs match.'
