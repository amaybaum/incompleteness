#!/bin/sh
# Rebuilds every number of this folder (about 45 CPU seconds).
# OLD: folder hidden-disturbance/C1 of the last round (worlds.py, careful.py, Three.lean).  RUN, LEAN: wrappers of this round or plain programs.
cd "$(dirname "$0")"; OLD=${OLD:-../../WT/hd/verification/programmes/physical-foundations/hidden-disturbance/C1}; OLD=$(cd "$OLD" && pwd)
RUN=${RUN:-}; LEAN=${LEAN:-lean}; T=$(mktemp -d); export LEAN_PATH=$T PYTHONDONTWRITEBYTECODE=1
echo "== order.py (exact)"; $RUN python3 order.py "$OLD"
echo "== heaps.py (exact)"; $RUN python3 heaps.py
echo "== beside.py (exact)"; $RUN python3 beside.py
echo "== names.py (exact)"; $RUN python3 names.py
echo "== arrow.py (sample; last line exact)"; $RUN python3 arrow.py "$OLD"
H=$PWD; case $LEAN in ../*) LEAN="$H/$LEAN";; esac
echo "== Three.lean (last round)"; cp "$OLD/Three.lean" $T/; (cd $T && $LEAN -o Three.olean Three.lean)
cp Helper.lean $T/; (cd $T && $LEAN -o Helper.olean Helper.lean > /dev/null)
for f in Alike Helper Product Chain; do echo "== $f.lean"; $LEAN $f.lean; done
echo "== forbidden words (none expected)"; grep -nE 'sorry|native_decide|^ *axiom' Alike.lean Helper.lean Product.lean Chain.lean || echo none
rm -rf "$T"
