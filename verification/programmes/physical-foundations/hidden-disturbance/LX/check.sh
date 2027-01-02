#!/bin/sh
# usage: sh check.sh   from the folder LX, inside the working folder with lean.sh and mlean.sh. Rebuilds everything (about 80 CPU seconds).
cd "$(dirname "$0")/.." || exit 1; T=LX/tmp; mkdir -p $T
for f in A1/Round A1/Stage2 A1/Joint A2/Knots A2/Joint B2/Levels C2/Squeeze C2/SumRule C2/Tables C2/Influence CX/OneBody CX/Local CX/Escapes JT/OneList LX/ProbeCore; do echo "== $f"; lean $f.lean; done
export LEAN_PATH=$PWD/$T
for f in Three ModelsHead; do echo "== C1/$f"; lean -o $T/$f.olean C1/$f.lean; done
for f in Models Careful; do echo "== C1/$f"; lean C1/$f.lean; done
unset LEAN_PATH; export EXTRA_LEAN_PATH=$PWD/$T
for f in A2/Measure B1/Hidden B2/Size; do echo "== $f"; lean $f.lean; done
echo "== AX/Gradual"; lean -o $T/LXGradual.olean AX/Gradual.lean; echo "== B2/Change"; lean -o $T/LXChange.olean B2/Change.lean
for f in LX/ProbeM LX/ProbeJoin; do echo "== $f"; lean $f.lean; done
grep -nE 'sorry|native_decide|^ *axiom ' A1/*.lean A2/*.lean AX/*.lean B1/*.lean B2/*.lean C1/*.lean C2/*.lean CX/*.lean JT/*.lean LX/*.lean || echo "forbidden words: none"
rm -rf $T
