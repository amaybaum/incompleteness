#!/bin/sh
# reproduces every number and theorem of REPORT.md (second.py also runs own.py silently and A1's counting procedure)
cd "$(dirname "$0")"
python3 own.py || exit 1
python3 second.py || exit 1
for f in Joint Distance; do lean $f.lean || exit 1; done
echo "ALL RAN"
