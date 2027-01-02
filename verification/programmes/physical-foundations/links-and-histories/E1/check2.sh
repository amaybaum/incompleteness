#!/bin/bash
# the part added after EX's report: Products, reach.py, Reach (uses EX's Time.lean). About 25 CPU seconds.
cd "$(dirname "$0")"; export EXTRA_LEAN_PATH=$PWD
echo "== Products.lean"; lean Products.lean 2>&1
echo "== reach.py"; python3 reach.py 2>&1
[ -f Limit.olean ] || lean -o Limit.olean Limit.lean >/dev/null 2>&1
[ -f Time.olean ] || lean -R ../EX -o Time.olean ../EX/Time.lean >/dev/null 2>&1
echo "== Reach.lean"; lean Reach.lean 2>&1; r=$?
[ $r = 0 ] && rm -f Limit.olean Time.olean
echo "== gaps"; grep -nE 'sorry|native_decide|^axiom' *.lean || echo none
