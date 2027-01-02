#!/bin/bash
# reproduces every number of REPORT.md: Lean files first (about 110 s), then the programs (about 30 s)
cd "$(dirname "$0")"; rm -rf lean/build
for f in Copies Gate GateRod Word Word4 Cover4 Endless AndSafe Observer Two NoTrace Select; do ./build.sh $f 2>&1 | grep -E "^==|error|sorry|axioms"; done
run(){ echo "== $*"; python3 "$@" 2>/dev/null; }
run chain_all.py; run certificate.py; run hand.py; run raw.py; run raw2.py; run far.py; run hands.py; run raw3.py; run faults.py
