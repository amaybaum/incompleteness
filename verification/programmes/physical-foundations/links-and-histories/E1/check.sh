#!/bin/bash
# reproduces every number and theorem of REPORT.md (about 30 CPU seconds)
cd "$(dirname "$0")"
for f in Recomb Common Bits; do echo "== $f.lean"; lean $f.lean 2>&1; done
echo "== Limit.lean"; lean -o Limit.olean Limit.lean 2>&1
echo "== Settings.lean"; EXTRA_LEAN_PATH=$PWD lean Settings.lean 2>&1
rm -f Limit.olean
echo "== balls.py"; python3 balls.py 2>&1
echo "== gaps"; grep -nE 'sorry|native_decide|^axiom' *.lean || echo none
