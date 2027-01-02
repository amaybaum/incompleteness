#!/bin/sh
# Rebuilds every result of this folder (about 47 CPU seconds).  Needs python3 and core Lean 4.37 (set LEAN to the program if it isn't in the path).
cd "$(dirname "$0")"; L=${LEAN:-lean}; T=$(mktemp -d); export LEAN_PATH=$T PYTHONDONTWRITEBYTECODE=1
echo "== worlds (exact)"; python3 worlds.py
echo "== figures (exact)"; python3 figures.py
echo "== Three.lean"; $L -o $T/Three.olean Three.lean
echo "== ModelsHead.lean"; $L -o $T/ModelsHead.olean ModelsHead.lean
echo "== Models.lean: same as written by emit.py?"; python3 emit.py > $T/Models.lean; [ -f Models.lean ] || cp $T/Models.lean Models.lean; cmp $T/Models.lean Models.lean && echo yes
$L Models.lean
echo "== Careful.lean: same as written by careful.py?"; python3 careful.py > $T/Careful.lean; cmp $T/Careful.lean Careful.lean && echo yes; $L Careful.lean
echo "== forbidden words (none expected)"; grep -nE 'sorry|native_decide|^ *axiom' Three.lean ModelsHead.lean Models.lean Careful.lean || echo none
rm -rf "$T"
