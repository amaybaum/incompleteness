#!/usr/bin/env python3
"""Drift probe (REPORT §8 step 1): per-file number tokens and table rows touched between two revs on
papers/*.md, book/*.md.
  drift.py AUDIT_DIR FROM TO [OUT_JSON]
Reuses baseline.py (parse_numbers, number_key, tables_index, table_class) and delta.py's corpus(). Read only."""
import sys, os, difflib, collections
AUD = sys.argv[1]  # .../a1exit-regression-20261127
sys.path.insert(0, os.path.join(AUD, '..', 'a1exit-regression-20261121')); sys.path.insert(0, AUD)
import baseline as bl, delta as dl
import json
A, B = sys.argv[2], sys.argv[3]; OUT = sys.argv[4] if len(sys.argv) > 4 else None
files = {}
ca, cb = dl.corpus(A), dl.corpus(B)
tl = 0; trows = collections.Counter(); nfiles = 0
for f in sorted(set(ca) | set(cb)):
    x, y = ca.get(f, ''), cb.get(f, '')
    if x == y: continue
    nfiles += 1
    tx, ty = dl.toks(x), dl.toks(y)
    lost, gained = tx - ty, ty - tx
    tl += sum(lost.values())
    la, lb = x.split('\n'), y.split('\n')
    ia, ib = bl.tables_index(la), bl.tables_index(lb)
    sm = difflib.SequenceMatcher(None, la, lb, autojunk=False)
    hits = []
    for op, a0, a1, b0, b1 in sm.get_opcodes():
        if op == 'equal': continue
        for i in range(a0, a1):
            t = ia.get(i)
            if t: hits.append(('old', i + 1, bl.table_class(' | '.join(t[1]['columns']))))
        for j in range(b0, b1):
            t = ib.get(j)
            if t: hits.append(('new', j + 1, bl.table_class(' | '.join(t[1]['columns']))))
    for h in hits: trows[h[2]] += 1
    files[f] = {'lost': dict(sorted(lost.items())), 'gained': dict(sorted(gained.items())), 'table_lines': hits}
    print('%s: lost %s gained %s; table lines changed %s' % (f, dict(sorted(lost.items())), dict(sorted(gained.items())), hits))
print('files changed: %d; tokens lost in total: %d; changed table lines by class: %s' % (nfiles, tl, dict(trows)))
if OUT:
    with open(OUT, 'w', encoding='utf-8') as fh:
        json.dump({'schema': 'a1exit-regression-drift/1', 'from': A, 'to': B, 'files': files,
                   'tokens_lost_total': tl, 'table_lines': sum(trows.values())}, fh, indent=1, sort_keys=True)
        fh.write('\n')
