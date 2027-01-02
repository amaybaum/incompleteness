#!/bin/sh
# reproduces every number of REPORT.md (needs ../B2/pilot.py and ../B2/worlds.py)
cd "$(dirname "$0")"
for f in locks orbit roles word slots bell age; do echo "### $f.py"; python3 $f.py; done
for f in Own Age; do echo "### $f.lean"; lean $f.lean; done
