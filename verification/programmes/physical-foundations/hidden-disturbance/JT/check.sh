#!/bin/sh
# run in this folder; needs ../A1 (poles.py, remainder.py), python3 with numpy, Lean 4 as $LEAN.  About 40 CPU seconds.
set -e
python3 battery.py exact; for h in even odd handed; do python3 battery.py $h 2500; done
python3 joined.py rules; python3 joined.py cond 500; python3 small.py; python3 orders.py; python3 matrix.py; ${LEAN:-lean} OneList.lean
