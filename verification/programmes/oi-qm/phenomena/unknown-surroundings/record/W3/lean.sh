#!/bin/sh
# usage: LEAN=/path/to/lean sh lean.sh   (core Lean 4, no Mathlib; about 40 s)
cd "$(dirname "$0")" || exit 1
"$LEAN" -o Reach.olean Reach.lean && LEAN_PATH=. "$LEAN" Turn.lean; rm -f Reach.olean
