#!/bin/sh
# usage: LEAN=/path/to/lean sh lean.sh   (core Lean 4, about 50 s). Reach.lean and Turn.lean are unchanged copies of W3's files.
cd "$(dirname "$0")/lean" || exit 1; export LEAN_PATH=.
"$LEAN" -o Reach.olean Reach.lean && "$LEAN" -o Turn.olean Turn.lean && "$LEAN" Lane.lean; rm -f Reach.olean Turn.olean
