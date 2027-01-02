#!/bin/bash
# needs Mathlib for LEAN; compiles the first report's Capacity and Shuffle first
cd "$(dirname "$0")/.."; mkdir -p ol; export EXTRA_LEAN_PATH=$PWD/ol; export LEAN_PATH=$LEAN_PATH:$PWD/ol; PY=${PY:-python3}; LEAN=${LEAN:-lean}
$PY stage2/check.py
for f in Capacity Shuffle; do $LEAN -o ol/$f.olean $f.lean >/dev/null 2>&1; done
for f in Bridge Parted; do echo "== $f.lean"; $LEAN stage2/$f.lean 2>&1; done
