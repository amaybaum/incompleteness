#!/bin/bash
# core Lean 4.37.1, about 15 s. Copies.lean is an unchanged copy from S1 (#2143 record/K3)
cd "$(dirname "$0")"; mkdir -p build; export LEAN_PATH=$PWD/build
L=${LEAN:-lean}   # core Lean 4.37.1 on the PATH
for f in Copies Gate GateRod; do echo "== $f"; $L -o build/$f.olean $f.lean 2>&1 | grep -E "error|sorry|axioms"; done
