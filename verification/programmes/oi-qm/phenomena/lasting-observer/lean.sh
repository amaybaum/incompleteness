#!/bin/bash
# Builds every Lean file of this folder in a temporary directory and prints errors and axioms.
#   CORE  = lean of core Lean 4.37.1                         (U1, U2, U5, V3 and Models, Phase, Small, except Stream and Share)
#   MATH  = lean of Lean 4.33.0, MPATH = path to the compiled Mathlib and its packages
H="$(cd "$(dirname "$0")" && pwd)"; W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT
CORE=${CORE:-lean}; MATH=${MATH:-lean}
one() { # tool, path, folder, file
  mkdir -p "$W/$3"; LEAN_PATH="$2" "$1" -o "$W/$3/$(basename "$4" .lean).olean" "$H/$4" 2>&1 | grep -E "error|sorry|axioms" | sed "s|$H/||"; }
core() { for f in from-2145/{Copies,Gate,GateRod,Eternal,Rod} U2/{Word,Word4,Cover4,Endless,Reader} U4/{Models,Phase} V2/Small U5/{NoVault,Waste} V3/Amnesia U1/Shield; do one "$CORE" "$W/core" core record/$f.lean; done; }
m() { one "$MATH" "$MPATH:$W/$1" "$1" "$2"; }
exp1() { m e record/from-2145/Forget.lean; m e record/U3/Export.lean; (m e record/U3/History.lean & m e record/U3/Rule.lean & m e record/V2/Past.lean & wait); (m e record/U5/Stream.lean; m e record/V3/Share.lean); m e record/U3/Private.lean; m p record/U3/Exact.lean; }
exp2() { m a area/Area.lean; m a record/V1/World.lean; m b record/V1/Biased.lean; m c record/U4/Private.lean; m c record/U4/Shannon.lean; m c record/V2/Sharp.lean; }
core & exp1 & exp2 & wait
