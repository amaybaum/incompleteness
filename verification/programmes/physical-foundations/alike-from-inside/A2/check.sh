#!/bin/sh
# reproduces every number and theorem of REPORT.md
cd "$(dirname "$0")"
python3 worlds.py
python3 more.py
lean Small.lean
for f in Closed Triangle Copies; do lean $f.lean; done
