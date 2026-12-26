#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -f "$work"/*.lean "$work"/*.olean "$work"/result.json; rmdir "$work"' EXIT
python3 -B checks.py > "$work/result.json"
cmp certificate.json "$work/result.json"
(cd first && python3 -B restore.py && sha256sum --check RETURNS.sha256)
cp lean/*.lean "$work/"
(
  cd "$work"
  export LEAN_PATH="$PWD"
  lean --version
  for name in SignCut Predict Flags Witnesses Controls Cardinality Menu Triples Bias Rigidity
  do
    lean -j1 -o "$name.olean" "$name.lean"
    leanchecker -v "$name"
  done
)
