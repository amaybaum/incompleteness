#!/bin/sh
# usage: check.sh LEAN   (core Lean 4.37.1). About 3 s.
cd "$(dirname "$0")"; "$1" Budget.lean || echo FAILED; grep -n "sorry\|native_decide\|^axiom" Budget.lean && echo FORBIDDEN; python3 check.py
