#!/bin/sh
# reproduces every number of REPORT.md
cd "$(dirname "$0")"
for f in worlds worlds2 starts pilot pilotall carry; do echo "### $f.py"; python3 $f.py; done
echo "### First.lean"; lean First.lean
