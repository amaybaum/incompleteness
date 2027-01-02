#!/bin/sh
# usage: sh weak.sh > weak.log 2>&1     Weak.lean, bench.py
cd "$(dirname "$0")"; H=$PWD; T=$(mktemp -d); python3 weak.py
cp ../../WT/hd/verification/programmes/physical-foundations/hidden-disturbance/C1/Three.lean ../C1/Helper.lean ../C1/Chain.lean Weak.lean $T; cd $T; export LEAN_PATH=$T
$H/lean -o Three.olean Three.lean >/dev/null; $H/lean -o Helper.olean Helper.lean >/dev/null
for f in Chain Weak; do echo "== $f.lean"; $H/lean $f.lean; done; grep -nE 'sorry|native_decide|^ *axiom' Weak.lean || echo "no forbidden words"
cd $H; rm -rf $T; echo "== bench.py"; python3 bench.py
