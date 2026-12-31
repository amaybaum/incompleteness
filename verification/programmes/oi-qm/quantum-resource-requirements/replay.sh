#!/usr/bin/env bash
# Run from a fresh extraction, Linux with Python 3.12 and Lean 4.33.0.
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONPATH PYTHONOPTIMIZE
python3 --version
lean --version
for f in A/check.py A/five.py A/product.py A/stronger.py B/checks.py B/extras.py B/predictive.py C/checks.py C/algebra.py D/checks.py D/contacts.py E/check.py E/audit.py resource.py cheap.py access.py note.py frontier.py threshold.py seed.py design.py review/info/additional_tests.py review/note/four_effects.py review/scales/certify_scales.py review/scales/boundary_controls.py review/walsh/audit.py review/composition/INDEPENDENT.py review/test/splice_verify.py review/test/cross_checks.py review/test/prefix_flow.py review/source/review_seed.py review/source/review_c2.py review/return/controls.py review/return/witness.py review/return/matrix_controls_v2.py review/degree/notes.py review/degree/projection.py review/follow/conditioning_check.py review/follow/price_audit.py review/follow/shell_audit.py review/follow/hazard_audit.py review/matched/exact.py review/final/objections.py review/final/audit.py
do
  echo "Checking $f"
  (cd "$(dirname "$f")"; python3 -B "$(basename "$f")")
done
axioms=""
for f in Screen Finite Return Groups Precision Trials
do
  echo "Lean $f"
  reply=$(lean -j1 -M2550 -DwarningAsError=true "$f.lean")
  printf '%s\n' "$reply"
  axioms+="$reply"$'\n'
done
diff -u AXIOMS.txt <(printf '%s' "$axioms")
python3 -IB - <<'PY'
from pathlib import Path
import re
rows=['Module\tImports\tKind\tDeclaration\tLine']
theorems=[]
for name in 'Screen Finite Return Groups Precision Trials'.split():
    lines=Path(name+'.lean').read_text().splitlines()
    assert [x for x in lines if x.startswith('import ')]==['import Std']
    ns,=[x.split()[1] for x in lines if x.startswith('namespace ')]
    for number,line in enumerate(lines,1):
        m=re.match(r'(?:@\[[^\]]*\] *)?(def|theorem|structure|inductive) (\w+)',line)
        if m is None: continue
        kind,n=m.groups()
        declaration=ns+'.'+n
        rows.append('\t'.join([name,'Std',kind,declaration,str(number)]))
        if kind=='theorem': theorems.append(declaration)
assert rows==Path('INVENTORY.tsv').read_text().splitlines()
reports=Path('AXIOMS.txt').read_text().splitlines()
assert sorted(theorems)==sorted(row.split("'")[1] for row in reports)
for row in reports:
    m=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",row)
    assert m, row
    if m[2] is not None:
        assert set(m[2].split(', '))<={'propext','Quot.sound','Classical.choice'},row
print(len(rows)-1,'explicit declarations,',len(theorems),'theorem reports, inventories agree')
PY
echo 'Scoped replay and Lean inventories complete.'
