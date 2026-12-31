#!/bin/bash
# Rebuilds the seven files in order (Lean 4.33 with Mathlib, about one minute). Needs `lean` on the PATH and
# LEAN_PATH pointing to a built Mathlib. Compiled files go to a temporary folder. Stops at the first failure.
set -e
cd "$(dirname "$(readlink -f "$0")")"; O=$(mktemp -d); export LEAN_PATH="$O:$LEAN_PATH"
for f in L7Cone L7Bounded L7Spectral L7Dual L7Half L7Final L7Example; do echo "== $f"; lean -o "$O/$f.olean" "$f.lean" || { echo "FAILED $f"; exit 1; }; done
echo "all built"
