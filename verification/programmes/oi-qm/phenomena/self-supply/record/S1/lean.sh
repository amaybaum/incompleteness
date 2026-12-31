#!/bin/bash
# core Lean 4.37.1, no Mathlib, about 25 s.  Copies.lean is an unchanged copy from #2143 record/K3
cd "$(dirname "$0")"; mkdir -p build; export LEAN_PATH=$PWD/build
L=${LEAN:-lean}   # core Lean 4.37.1 on the PATH
for f in Copies Eternal Rod; do echo "== $f"; $L -o build/$f.olean $f.lean 2>&1 | grep -E "error|sorry|axioms"; done
