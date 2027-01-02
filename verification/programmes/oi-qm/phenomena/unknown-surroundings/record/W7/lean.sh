#!/bin/sh
# LEAN = path of a core Lean 4 binary (4.37.1 used)
cd "$(dirname "$0")/lean" && "${LEAN:-lean}" Waves.lean
