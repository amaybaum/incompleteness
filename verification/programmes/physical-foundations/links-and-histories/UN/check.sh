#!/bin/bash
# UN: reproduces every number and theorem of the report.  usage: ./check.sh > check.log
cd "$(dirname "$0")"; O=$PWD; mkdir -p lib; export EXTRA_LEAN_PATH=$O/lib
q(){ grep -v -e "^\[cpu" -e linter -e "^ *\[" -e "^$" -e warning -e "^consider" -e "^  omit"; }
echo "== small.py"; python3 small.py 2>&1 | q
echo "== All.lean (core Lean)"; lean All.lean 2>&1 | q
echo "== Carry.lean"; lean Carry.lean -o lib/Carry.olean 2>&1 | q
echo "== D2/Crowd.lean"; (cd ../D2; lean -R . Crowd.lean -o $O/lib/Crowd.olean) 2>&1 | q
echo "== Look.lean"; lean Look.lean 2>&1 | q
echo "== E1/Limit.lean, EX/Time.lean"; (cd ../E1; lean -R . Limit.lean -o $O/lib/Limit.olean; cd ../EX; lean -R . Time.lean -o $O/lib/Time.olean) 2>&1 | q
echo "== Join.lean"; lean Join.lean 2>&1 | q
echo "== words that mustn't occur"; grep -n -w -e sorry -e native_decide -e axiom *.lean || echo none
rm -rf lib
