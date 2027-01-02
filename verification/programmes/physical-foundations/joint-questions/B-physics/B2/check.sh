#!/bin/sh
# usage: check.sh LEAN LAST_ROUND_FOLDER   (core Lean 4.37.1; folder used-up-by-measurement). About 11 s.
cd "$(dirname "$0")"; for f in OneCopy Ordinary Link; do echo "== $f.lean"; "$1" $f.lean || echo FAILED; done
grep -n "sorry\|native_decide\|^axiom" OneCopy.lean Ordinary.lean Link.lean && echo FORBIDDEN
echo "== check.py"; python3 check.py "$2"
