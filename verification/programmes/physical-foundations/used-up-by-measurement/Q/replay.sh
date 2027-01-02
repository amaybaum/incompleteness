#!/bin/bash
# Replays every program and proof of this folder.  PY and LEAN may be set to wrappers; LEAN needs Mathlib on its path (Lean 4.33.0), CORE any Lean 4.
# usage: replay.sh [programs|lean1|lean2]
cd "$(dirname "$0")"; mkdir -p ol; PY=${PY:-python3}; LEAN=${LEAN:-lean}; CORE=${CORE:-lean}; export EXTRA_LEAN_PATH=$PWD/ol; export LEAN_PATH=$LEAN_PATH:$PWD/ol
p(){ echo "== $1"; $PY $1; }; l(){ echo "== $1.lean"; $LEAN -o ol/$1.olean $1.lean 2>&1 | grep -v "^$" ; }
case ${1:-all} in programs|all) for f in family.py check.py access.py boxes.py genbox.py; do p $f; done;; esac
case ${1:-all} in lean1|all) echo "== Bench.lean"; $CORE Bench.lean; l CapWeak; for f in Capacity Shuffle Converse Copies; do l $f; done;; esac
case ${1:-all} in lean2|all) for f in BoxTable BoxA BoxB BoxC BoxD BoxWorld; do l $f; done;; esac
