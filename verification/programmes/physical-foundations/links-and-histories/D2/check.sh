#!/bin/bash
# reproduces every number and every Lean statement of the report; output in check.log
cd "$(dirname "$0")"
{ for f in crowd calls wave; do echo "== $f.py"; python3 $f.py; done
  echo "== Control.lean (core)"; lean Control.lean
  for f in Budget Crowd Tensor Ceiling Plane; do echo "== $f.lean (Mathlib)"; lean $f.lean 2>&1 | grep -E "error|sorry|axioms"; done
  echo "== words sorry / native_decide / axiom in the Lean files (should be none besides #print axioms)"; grep -nE "sorry|native_decide|^axiom" *.lean || echo none
} 2>&1 | grep -v "^\[cpu" | tee check.log
