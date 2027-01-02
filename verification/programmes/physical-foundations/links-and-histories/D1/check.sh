#!/bin/bash
# reproduces every number of REPORT.md (about 100 CPU seconds). "check.sh new" runs the second part only (about 30 s).
cd "$(dirname "$0")"
if [ "$1" != new ]; then
for f in planar2 witness extra kappa more; do echo "== $f.py"; python3 $f.py; done
python3 mk.py; echo "== Patterns.lean"; lean Patterns.lean; echo "== Steps.lean"; lean Steps.lean | grep -v -i -e linter -e '^$' -e 'warning'
fi
for f in three loop undo; do echo "== $f.py"; python3 $f.py; done
for f in Full Rigid; do echo "== $f.lean"; lean $f.lean; done
