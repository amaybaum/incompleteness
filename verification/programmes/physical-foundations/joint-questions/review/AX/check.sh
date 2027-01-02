#!/bin/sh
# usage: check.sh LEAN PYTHON   (core Lean is enough)
cd "$(dirname "$0")"; L=${1:-lean}; P=${2:-python3}
$P t.py; $P attack.py; $L T2.lean; $L Attack.lean
