#!/bin/sh
# reproduces every number and theorem of REPORT.md and KR.md (second.py uses A1's counting procedure; kr.py uses programs of KR and NR)
cd "$(dirname "$0")"
python3 own.py || exit 1
python3 second.py || exit 1
python3 kr.py 8 || exit 1
for f in Joint Distance Exchange; do lean $f.lean || exit 1; done
echo "ALL RAN"
