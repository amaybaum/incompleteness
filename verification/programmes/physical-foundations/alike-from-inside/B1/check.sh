#!/bin/bash
# reproduces every number and theorem of REPORT.md; writes to stdout
cd "$(dirname "$0")"; T=$(mktemp -d)
gcc -O2 -o $T/laws laws.c
echo "== laws.c"; for a in "2 2 0" "2 3 0" "3 2 0" "4 2 100000" "3 3 20000"; do $T/laws $a 2>/dev/null; done
echo "== worlds.py"; python3 worlds.py 2>/dev/null
echo "== arrows.py"; python3 arrows.py 2>/dev/null
for f in Undo Pairs; do echo "== $f.lean"; lean $f.lean 2>/dev/null; echo "exit $?"; grep -c -w -E 'sorry|native_decide' $f.lean; done
rm -rf $T
