#!/bin/bash
# Builds every Lean file of this folder in a temporary directory and prints errors and axioms.
#   CORE  = lean of core Lean 4.37.1
#   MATH  = lean of Lean 4.33.0, MPATH = path to the compiled Mathlib and its packages (W1/Never, W4/Recover, X4/Fade, W6/Overlap)
H="$(cd "$(dirname "$0")" && pwd)"; W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT
cd "$H"; CORE=${CORE:-lean}; MATH=${MATH:-lean}
one() { local o; o="$W/$(basename "$3" .lean).olean"; rm -f "$o"; LEAN_PATH="$2" "$1" -o "$o" "$H/record/$3.lean" 2>&1 | grep -E "error|sorry|axioms|exception|not exist" | sed "s|$H/||"; [ -s "$o" ] || echo "FAILED $3"; }
old() { for f in Copies Gate GateRod Eternal Rod Word Word4 Cover4 Endless Reader Waste Amnesia; do one "$CORE" "$W" from-2146/$f; done
  for f in W4/Reread W2/lean/Armour W2/lean/Line2 W2/lean/AndSafe; do one "$CORE" "$W" $f; done; }
small() { for f in W1/Quiet W1/Wall X4/Border X12/Mix W3/Reach W3/Turn W6/Return W8/Front X3/lean/Lane; do one "$CORE" "$W" $f; done; }
math() { for f in W1/Never W4/Recover X4/Fade W6/Overlap; do one "$MATH" "$MPATH" $f; done; }
# W5: the case tree. StepMid0 to StepMid7 need up to 3 GB and about a minute each, so two run at a time. W5/lean/Rod replaces the older module Rod, which nothing needs any more at that point.
count() { for f in Field StepOut; do one "$CORE" "$W" W5/lean/$f; done
  for p in "0 1" "2 3" "4 5" "6 7"; do for i in $p; do one "$CORE" "$W" W5/lean/StepMid$i & done; wait; done
  for f in Step Law Use Rod; do one "$CORE" "$W" W5/lean/$f; done; }
review() { for f in W7/lean/Waves X568/Bounded X568/Inert X568/Trivial; do one "$CORE" "$W" $f; done; }
old & small & math & wait
review
count
