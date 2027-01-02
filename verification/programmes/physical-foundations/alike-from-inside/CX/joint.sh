#!/bin/sh
# usage: sh joint.sh > joint.log 2>&1
cd "$(dirname "$0")"; echo "== own4.py"; python3 own4.py; echo "== Starts.lean"; lean Starts.lean; grep -nE 'sorry|native_decide|^ *axiom' Starts.lean || echo "no forbidden words"
