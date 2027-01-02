#!/bin/sh
# LEAN = core Lean 4.37.1, MLEAN = command that runs a file with Mathlib (Lean 4.33)
H="$(cd "$(dirname "$0")" && pwd)"
"${LEAN:-lean}" "$H/Return.lean"
[ -n "$MLEAN" ] && $MLEAN "$H/Overlap.lean"
