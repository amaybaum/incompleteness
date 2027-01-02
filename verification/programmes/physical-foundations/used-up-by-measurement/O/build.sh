#!/bin/bash
# core Lean 4.37.1; compiles the unchanged files of #2145/#2147 and then the new ones
cd "$(dirname "$0")/lean"; mkdir -p build; export LEAN_PATH=$PWD/build
for f in "$@"; do echo "== $f"; ${LEAN:-lean} -o build/$f.olean $f.lean; done
