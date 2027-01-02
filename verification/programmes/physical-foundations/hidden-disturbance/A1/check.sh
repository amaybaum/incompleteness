#!/bin/sh
# run from this folder; needs python3 with numpy and core Lean (path in $LEAN, default: lean); about 21 s
set -e
for f in Round Stage2 Joint; do ${LEAN:-lean} $f.lean; done
python3 two.py 1
python3 same.py 1
python3 remainder.py
python3 count3.py
python3 stage2.py
