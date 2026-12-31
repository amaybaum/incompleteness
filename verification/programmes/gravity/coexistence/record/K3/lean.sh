#!/bin/bash
# builds all Lean files (core 4.37.1, no Mathlib) into build/ ; needs `lean` on the PATH; about 30 s
cd "$(dirname "$0")"
mkdir -p build; export LEAN_PATH=$PWD/build
for f in Copies OneLine Message3D Vote Memory; do echo "== $f"; lean -o build/$f.olean $f.lean 2>&1 | grep -v "^$"; done
