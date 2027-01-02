#!/bin/bash
# reproduces every number of REPORT.md (about 200 CPU seconds). "check.sh new" runs the second part only (about 120 s).
cd "$(dirname "$0")"
if [ "$1" != new ]; then
for f in planar2 witness extra kappa more; do echo "== $f.py"; python3 $f.py; done
python3 mk.py; echo "== Patterns.lean"; lean Patterns.lean; echo "== Steps.lean"; lean Steps.lean | grep -v -i -e linter -e '^$' -e 'warning'
fi
for f in three loop undo; do echo "== $f.py"; python3 $f.py; done
export EXTRA_LEAN_PATH=$PWD/ol; mkdir -p ol; cp ../DX/Note.lean ol/Note.lean
echo "== Bridge.lean, BridgeNote.lean (with DX's Note.lean), Loop.lean"
for f in Rigid Full Bridge ol/Note; do lean -o ol/$(basename $f).olean $f.lean >/dev/null; done
lean Bridge.lean | grep -e axioms -e error; lean BridgeNote.lean; python3 mkloop.py; lean Loop.lean; rm -r ol
for f in Full Rigid; do echo "== $f.lean"; lean $f.lean; done
