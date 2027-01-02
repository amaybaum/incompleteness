#!/bin/sh
# usage: sh check.sh > check.log 2>&1    reproduces every number of REPORT.md and P.md; fails on sorry or errors
set -e; cd "$(dirname "$0")"
sha256sum ACCOUNT0.md
for f in Own Far Closed P; do echo "== $f.lean"; lean $f.lean; echo "$(grep -c '^theorem' $f.lean) theorems"; grep -nE 'sorry|native_decide|^axiom' $f.lean && exit 1 || true; done
for f in count couples table pcheck; do echo "== $f.py"; python3 $f.py; done
echo ALL DONE
