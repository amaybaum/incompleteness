#!/bin/sh
# usage: sh check.sh > check.log 2>&1      reproduces everything in REPORT.md and AUDIT.md (about 35 CPU s). Compiled files go to a temporary folder.
cd "$(dirname "$0")"; H=$(cd .. && pwd); B=$(mktemp -d); ulimit -t 20
A=../../WT/al/verification/programmes/physical-foundations/alike-from-inside
sha256sum ACCOUNT0.md
echo "== audit.py"; python3 audit.py
echo "== FH/First.lean (unchanged)"; sha256sum < $A/FH/First.lean; lean $A/FH/First.lean
echo "== AuditFair.lean"; lean AuditFair.lean
echo "== CX/Starts.lean (unchanged)"; sha256sum < $A/CX/Starts.lean; timeout 60 lean $A/CX/Starts.lean
echo "== AuditStarts.lean"; timeout 60 lean AuditStarts.lean
cp *.lean $B; cd $B; export EXTRA_LEAN_PATH=$B
for f in Tab Gone Mask Steps Filter Main Model Sign Exact; do echo "== $f.lean"; timeout 60 lean $f.lean -o $f.olean || echo "FAILED $f"; done
cd - > /dev/null; rm -rf $B
grep -nE 'sorry|native_decide|^ *axiom|#exit' *.lean || echo "no forbidden words"
echo ALL DONE
