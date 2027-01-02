#!/bin/sh
# usage: sh check.sh > check.log 2>&1     reproduces every number of REPORT.md
set -e; cd "$(dirname "$0")"
L=../../WT/hd/verification/programmes/physical-foundations/hidden-disturbance/C1
sha256sum ACCOUNT0.md
for f in own1 own2 own3; do echo "== $f.py"; python3 $f.py; done
echo "== careful_order.py"; python3 careful_order.py $L
echo "== Own2.lean"; lean Own2.lean
grep -nE 'sorry|native_decide|^axiom' Own2.lean && exit 1 || echo "no forbidden words"
T=$(mktemp -d)
for f in ../C2/Own ../C2/Far ../C2/Closed ../C1/Helper ../C1/Product; do echo "== $f.lean (theirs, rebuilt)"; lean $f.lean; done
echo "== Three, Alike (theirs, rebuilt)"; cp $L/Three.lean ../C1/Alike.lean $T; cd $T; "$OLDPWD"/lean -o Three.olean Three.lean > /dev/null; LEAN_PATH=. "$OLDPWD"/lean Alike.lean | grep 'depends on'; cd "$OLDPWD"; rm -rf $T
echo ALL DONE
