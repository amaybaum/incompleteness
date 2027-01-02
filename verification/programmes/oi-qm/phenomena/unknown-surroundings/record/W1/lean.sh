#!/bin/sh
# $LEAN = core Lean 4.37.1, $MLEAN = Lean 4.33 with Mathlib
"$LEAN" Quiet.lean; "$LEAN" Wall.lean; $MLEAN "$PWD/Never.lean"
