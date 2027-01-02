#!/bin/sh
# usage: LEAN=/path/to/lean sh check.sh   (core Lean 4.37.1; python3)
set -e; cd "$(dirname "$0")"
for f in OneBody Local Escapes; do echo "== $f.lean"; ${LEAN:-lean} $f.lean; grep -nE 'sorry|native_decide|^axiom' $f.lean && exit 1 || true; done
echo "== own.py"; python3 own.py
[ -f own2.py ] && { echo "== own2.py"; python3 own2.py; } || true
