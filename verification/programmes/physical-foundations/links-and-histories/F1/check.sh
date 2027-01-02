#!/bin/sh
# reproduces every number of REPORT.md; order matters (Bridge before Chain before Model)
cd "$(dirname "$0")"; export EXTRA_LEAN_PATH="$PWD"
python3 circuit.py; python3 settings.py; python3 noise.py; python3 control.py
lean Control.lean
lean Tie.lean
lean -o Bridge.olean Bridge.lean; lean -o Chain.olean Chain.lean; lean Model.lean
rm -f Bridge.olean Chain.olean; grep -nE 'sorry|native_decide|^axiom' *.lean || echo "no sorry, no native_decide, no axiom in the files"
