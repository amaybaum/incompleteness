#!/bin/sh
# Reproduces both results. Needs Lean 4.33.0, Mathlib v4.33.0 (commit db584cd6), and a git clone of the repository that
# holds commit 0fb48b86 (OIBridge, base of #2178) and the #2178 research head 1d6a1c4f.
#   REPO=clone MATHLIB=built-Mathlib-project sh check.sh WORKDIR
# The OIBridge part compiles 49 modules (minutes). The Bell part alone takes about half a minute: add "bell" as second argument.
set -e
HERE=$(cd "$(dirname "$0")" && pwd); W=${1:?work folder}; mkdir -p "$W/src/OIBridge" "$W/out/OIBridge"; W=$(cd "$W" && pwd)
LEAN_PATH="$(for d in "$MATHLIB" "$MATHLIB"/.lake/packages/*; do printf %s "$d/.lake/build/lib/lean:"; done)$W/out"; export LEAN_PATH
cd "$W/src"; cp "$HERE"/bell/*.lean .
for m in ClosedWorld Bell Rounded Needed NotEmpty; do lean $m.lean -o ../out/$m.olean; done
lean Axioms.lean
[ "$2" = bell ] && exit 0
OI=0fb48b8664a1da60236bcd62d9f8c5cc694d6cfc:verification/lean-mathlib/OIBridge
RE=1d6a1c4f20e60371b6a76ba85dd868598fe9d167:verification/programmes/oi-qm/compare-physical-conditions
get() { [ -f "OIBridge/$1.lean" ] && return; git -C "$REPO" show "$OI/$1.lean" > "OIBridge/$1.lean"
  for d in $(sed -n 's/^import OIBridge\.//p' "OIBridge/$1.lean"); do get $d; done; echo $1 >> ../order; }
rm -f ../order; rm -f OIBridge/*; for m in CellsTwo CellsLinksModel; do get $m; done
for m in $(cat ../order); do echo $m; lean OIBridge/$m.lean -o ../out/OIBridge/$m.olean > /dev/null; done
for m in D/Record B/Geometry successors/I/Exact successors/I/Ranks successors/I/Projection successors/I/Equivalence \
  finite-access/D/Pivot finite-access/D/Hull finite-access/D/Native; do git -C "$REPO" show "$RE/$m.lean" > $(basename $m).lean; done
cmp Native.lean "$HERE/native/Native.lean"
cp "$HERE"/native/Build.lean "$HERE"/native/Final.lean "$HERE"/native/Control.lean .; cp "$HERE"/native/Axioms.lean Axioms2.lean
for m in Record Geometry Exact Ranks Equivalence Projection Pivot Hull Native Build Final Control; do lean $m.lean -o ../out/$m.olean | grep -i -A3 "error\|axioms" || true; done
lean Axioms2.lean
