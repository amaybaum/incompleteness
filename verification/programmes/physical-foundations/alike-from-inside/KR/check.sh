#!/bin/bash
# reproduces every number and theorem of REPORT.md; the two-body searches use a fixed seed
cd "$(dirname "$0")"
echo "== own.py"; python3 own.py 2>/dev/null
echo "== ball.py"; for d in 2 3 4 5; do python3 ball.py $d 2>/dev/null; done
echo "== Parts.lean"; lean Parts.lean 2>/dev/null; echo "exit $?"; grep -c -w -E 'sorry|native_decide' Parts.lean
echo "== Cut.lean"; lean Cut.lean 2>/dev/null; echo "exit $?"; grep -c -w -E 'sorry|native_decide' Cut.lean
