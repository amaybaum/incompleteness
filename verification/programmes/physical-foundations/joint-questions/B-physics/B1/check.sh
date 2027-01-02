#!/bin/sh
# reproduces every number in REPORT.md (about 7 s of CPU)
cd "$(dirname "$0")"
( python3 rounded.py; for a in "2 1000" "3 60000"; do python3 reciprocal.py $a; done
python3 models.py; lean Small.lean; lean Joint.lean | grep -v -i 'omit\|linter\|consider\|^$\|Module\|AddComm\|DecidableEq n' ) 2>&1 | grep -v '^\[cpu' | tee check.log
