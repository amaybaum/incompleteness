#!/bin/sh
# Lean 4.33.0 with Mathlib; LEAN_PATH must contain Mathlib and this folder. World.lean needs about two minutes.
set -e
lean Span.lean; lean Info.lean; lean -o Veil.olean Veil.lean; lean World.lean
