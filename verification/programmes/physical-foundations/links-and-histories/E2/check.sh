#!/bin/sh
# reproduces every number of REPORT.md; run inside this folder
cd "$(dirname "$0")"
for p in nine.py div.py; do echo "== $p"; python3 $p 2>&1 | grep -v '^\[cpu'; done
for f in Log.lean Small.lean; do echo "== $f"; lean $f 2>&1 | grep -v '^\[cpu'; done
