#!/bin/sh
# run inside DX; the Lean line needs Mathlib
python3 check.py
lean re/Gentle.lean
