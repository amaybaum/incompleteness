#!/bin/bash
# usage: lean.sh FILE.lean ; needs `lean` 4.33.0 on the PATH and Mathlib on LEAN_PATH; Line.lean is compiled first
cd "$(dirname "$0")"; mkdir -p ol; export LEAN_PATH="$LEAN_PATH:$PWD/ol"
[ -f ol/Line.olean ] || lean Line.lean -o ol/Line.olean
lean "$@"
