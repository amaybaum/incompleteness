#!/bin/bash
# usage: lean.sh FILE.lean ; needs `lean` 4.33.0 on the PATH and Mathlib on LEAN_PATH; Line and Freeze (from ../K2) are compiled first
cd "$(dirname "$0")"; mkdir -p ol; export LEAN_PATH="$LEAN_PATH:$PWD/ol"
[ -f ol/Line.olean ] || lean ../K2/Line.lean -o ol/Line.olean
[ -f ol/Freeze.olean ] || lean ../K2/Freeze.lean -o ol/Freeze.olean
lean "$@"
