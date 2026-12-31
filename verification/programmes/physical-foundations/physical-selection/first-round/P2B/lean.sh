#!/bin/bash
# LEAN: a Lean 4.33.0 executable with Mathlib on LEAN_PATH
for f in lean/*.lean; do "${LEAN:-lean}" "$f" || exit 1; done
