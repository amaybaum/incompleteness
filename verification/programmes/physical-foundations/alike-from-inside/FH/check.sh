#!/bin/sh
# Reruns the cheap parts. The search kr13.py (270 s) is NOT rerun: its recorded output is shown from kr13.log.
cd "$(dirname "$0")"; export OPENBLAS_NUM_THREADS=1
echo "== ACCOUNT0"; sha256sum ACCOUNT0.md
echo "== lp.py"; python3 lp.py
echo "== three.py"; python3 three.py
echo "== First.lean"; lean First.lean && echo "Lean: compiled"
echo "== kr13.log (recorded earlier, not rerun)"; cat kr13.log
echo "ALL DONE"
