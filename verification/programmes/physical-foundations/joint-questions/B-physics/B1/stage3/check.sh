#!/bin/sh
# reproduces every number in REPORT.md (about 1 s of CPU)
cd "$(dirname "$0")"
( python3 close.py; lean Closure.lean ) 2>&1 | grep -v '^\[cpu' | tee check.log
