#!/bin/sh
# reproduces every number in REPORT.md (about 10 s of CPU)
cd "$(dirname "$0")"
( python3 s2.py; python3 lump.py; lean Mark.lean ) 2>&1 | grep -v '^\[cpu' | tee check.log
