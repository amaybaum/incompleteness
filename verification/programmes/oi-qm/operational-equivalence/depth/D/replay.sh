#!/usr/bin/env bash
set -euo pipefail
# Run from depth/ with a path to operational-equivalence/ and a new build directory.
public=${1:?comparison directory required}
public=$(cd "$public" && pwd)
build=${2:?new private build directory required}
here=$(pwd)
(
  cd "$public"
  sha256sum --quiet -c FIRST-RETURNS.sha256
)
mkdir "$build"
cp "$public/independent/B/first/Reachable.lean" "$public/independent/D/first/Remote.lean" \
  Link.lean Filter.lean Exact.lean Timeout.lean "$build/"
cd "$build"
export LEAN_PATH=.
compiler=${LEAN_BIN:-lean}
timeout 35s "$compiler" -j1 -o Reachable.olean Reachable.lean > Reachable.txt
timeout 35s "$compiler" -j1 -o Remote.olean Remote.lean > Remote.txt
diff -u "$public/independent/B/first/axioms.txt" Reachable.txt
diff -u "$public/independent/D/first/axioms.txt" Remote.txt
for module in Link Filter Exact Timeout; do
  timeout 35s "$compiler" -j1 -o "$module.olean" "$module.lean"
done > axioms.txt
diff -u "$here/axioms.txt" axioms.txt
