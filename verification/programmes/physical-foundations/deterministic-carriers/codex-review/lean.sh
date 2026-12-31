#!/bin/bash
# LEAN = core Lean 4.37.1; REC = folder "lasting-observer/record" of #2146. Speed.lean needs its files, Certified.lean stands alone.
H="$(cd "$(dirname "$0")" && pwd)"; LEAN=${LEAN:-lean}; W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT
cp "$REC"/from-2145/{Copies,Gate,GateRod,Eternal,Rod}.lean "$REC"/U2/{Word,Word4,Cover4,Endless,Reader}.lean "$REC"/U5/Waste.lean "$REC"/V3/Amnesia.lean "$H"/{Speed,Certified}.lean "$W"; cd "$W"
for f in Copies Gate GateRod Eternal Rod Word Word4 Cover4 Endless Reader Waste Amnesia Speed Certified; do LEAN_PATH="$W" "$LEAN" -o $f.olean $f.lean 2>&1 | grep -E "error|sorry|'(Speed|Certified)"; done; echo done
