#!/bin/bash
# reproduces every number and theorem of REPORT.md
cd "$(dirname "$0")"
for f in marks switch relation; do echo "== $f.py"; python3 $f.py; echo "exit $?"; done
echo "== BX.lean"; lean BX.lean; echo "exit $?"; echo "sorry or native_decide: $(grep -c -w -E 'sorry|native_decide' BX.lean)"
