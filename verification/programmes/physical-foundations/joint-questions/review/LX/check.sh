#!/bin/bash
# repeats the audit's Lean runs through the wrappers in the parent folder (about 145 s CPU)
cd "$(dirname "$0")/.."; mkdir -p LX/c/ole
{ sha256sum -c LX/sha.txt | grep -v ': OK'
for f in AX/T2 AX/Attack BX/BX BY/Budget B2/Link B1/Small B2/Ordinary B2/OneCopy C1/Tables B1/stage3/Closure; do LX/one.sh core $f.lean; done
LX/one.sh ml A2/Ball.lean -o LX/c/ole/Ball.olean; LX/one.sh ml A1/Strings.lean -o LX/c/ole/Strings.olean
for f in A2/Repair A2/Sign A2/Comp A1/Strings2 A1/Robust A1/Dependent C1/Ball C1/joint/Gentle CX/Net B1/Joint B1/stage2/Mark B2/stage2/Mix; do LX/one.sh ml $f.lean; done
./lean.sh LX LX/Witness.lean; } 2>&1 | grep -v '^\[cpu' | tee LX/check.log
