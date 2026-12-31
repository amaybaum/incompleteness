#!/bin/bash
# Builds every Lean file of this folder in a temporary directory and prints errors and axioms.
#   CORE  = lean of core Lean 4.37.1
#   MATH  = lean of Lean 4.33.0, MPATH = path to the compiled Mathlib and its packages (W1/Never, W4/Recover, X4/Fade)
H="$(cd "$(dirname "$0")" && pwd)"; W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT
CORE=${CORE:-lean}; MATH=${MATH:-lean}
one() { LEAN_PATH="$2" "$1" -o "$W/$(basename "$3" .lean).olean" "$H/record/$3.lean" 2>&1 | grep -E "error|sorry|axioms" | sed "s|$H/||"; }
old() { for f in Copies Gate GateRod Eternal Rod Word Word4 Cover4 Endless Reader Waste Amnesia; do one "$CORE" "$W" from-2146/$f; done
  for f in W4/Reread W2/lean/Armour W2/lean/Line2 W2/lean/AndSafe; do one "$CORE" "$W" $f; done; }
small() { for f in W1/Quiet W1/Wall X4/Border X12/Mix W3/Reach W3/Turn; do one "$CORE" "$W" $f; done; }
math() { for f in W1/Never W4/Recover X4/Fade; do one "$MATH" "$MPATH" $f; done; }
old & small & math & wait
