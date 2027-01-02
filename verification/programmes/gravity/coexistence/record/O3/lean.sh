#!/bin/bash
# core Lean 4.37.1 (`lean` on the PATH) for Islands and Mover, after ../K3/lean.sh; Needs.lean needs Lean 4.33.0 with Mathlib
cd "$(dirname "$0")"
mkdir -p build; export LEAN_PATH=$PWD/build:$PWD/../K3/build
for f in Islands Mover; do echo "== $f"; lean -o build/$f.olean $f.lean 2>&1 | grep -v "^$"; done
