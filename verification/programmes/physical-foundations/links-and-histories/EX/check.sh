#!/bin/bash
# reproduces every number of REPORT.md and REPORT-E1.md; run inside this folder. Files of E1 and E2 are copied and recompiled, not changed.
cd "$(dirname "$0")"; q() { grep -v '^\[cpu'; }
echo "== own.py"; python3 own.py 2>&1 | q
cp ../E2/Log.lean Log.lean; cp ../E1/Limit.lean Limit.lean
echo "== E2 Log.lean";   lean --root=. -o Log.olean Log.lean 2>&1 | q
echo "== E2 Small.lean"; lean ../E2/Small.lean 2>&1 | q
echo "== Check.lean (EX)"; LEAN_PATH=$PWD lean Check.lean 2>&1 | q
for f in Recomb Common Bits; do echo "== E1 $f.lean"; lean ../E1/$f.lean 2>&1 | q; done
echo "== E1 Limit.lean"; lean --root=. -o Limit.olean Limit.lean 2>&1 | q
echo "== E1 Settings.lean"; EXTRA_LEAN_PATH=$PWD lean ../E1/Settings.lean 2>&1 | q
echo "== Time.lean (EX)"; EXTRA_LEAN_PATH=$PWD lean Time.lean 2>&1 | q
echo "== sorry, native_decide, axiom in the Lean files:"; grep -nE "sorry|native_decide|^axiom" ../E1/*.lean ../E2/*.lean *.lean || echo none
rm -f Log.olean Limit.olean
