#!/bin/bash
# LEAN = lean of core Lean 4.37.1.  Uses ../W2/lean and ../W6/Return.lean unchanged.  About 2 minutes.
H="$(cd "$(dirname "$0")" && pwd)"; W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT; cp "$H"/../W2/lean/*.lean "$H"/../W6/Return.lean "$H"/*.lean "$W"; cd "$W"
for f in Copies Gate GateRod Eternal Word Word4 Cover4 Endless Armour Line2 AndSafe Return Bounded Inert Trivial; do
  LEAN_PATH=. "${LEAN:-lean}" -o $f.olean $f.lean 2>&1 | grep -E "error|sorry|Bounded|Inert|inert|Trivial"; done
