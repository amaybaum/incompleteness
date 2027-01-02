#!/bin/sh
# reproduces every number of REPORT.md and re-checks Gradual.lean; about 7 s (attack1.py also reads ../A1/remainder.py)
cd "$(dirname "$0")"
for f in attack attack1 attack2; do python3 $f.py 2>&1 | grep -v '^\[cpu'; done
lean Gradual.lean 2>&1 | grep -v '^\[cpu'
