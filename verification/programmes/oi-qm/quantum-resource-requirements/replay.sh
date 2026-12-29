#!/usr/bin/env bash
# Run from a fresh extraction, Linux with Python 3.12 and Lean 4.33.0.
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONPATH PYTHONOPTIMIZE
python3 --version
lean --version
for f in A/check.py A/five.py A/product.py A/stronger.py B/checks.py B/extras.py B/predictive.py C/checks.py C/algebra.py D/checks.py D/contacts.py E/check.py E/audit.py resource.py cheap.py access.py note.py frontier.py threshold.py seed.py
do
  echo "Checking $f"
  (cd "$(dirname "$f")"; python3 -B "$(basename "$f")")
done
axioms=""
for f in Screen Finite Return Groups Precision
do
  echo "Lean $f"
  reply=$(lean -j1 -M2550 -DwarningAsError=true "$f.lean")
  printf '%s\n' "$reply"
  axioms+="$reply"$'\n'
done
diff -u AXIOMS.txt <(printf '%s' "$axioms")
echo 'Scoped replay and Lean inventories complete.'
