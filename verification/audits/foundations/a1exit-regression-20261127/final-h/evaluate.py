#!/usr/bin/env python3
"""Final-H decision rule of REPORT §8 (#1468), read from structured files only (§A.44).
  evaluate.py DELTA_JSON DRIFT_JSON OUT_JSON
Exit 0: every mechanical condition of §8 holds; only the listed edits are read and classified (PLAN §3).
Exit 1: a condition needs reading beyond the edit list (token loss differs, a prediction/status row, drift).
Exit 2: blocked (an edit does not apply at H, or an input is malformed)."""
import json, sys
BASE_LOST = {'papers/Substratum.md': {'4': 1}, 'book/glossary.md': {'10^122': 1},
             'book/The-Incompleteness-of-Observation-FULL.md': {'10^122': 1}}  # REPORT §2, Layer R at H
d, dr = (json.load(open(p, encoding='utf-8')) for p in sys.argv[1:3])
if d.get('schema') != 'a1exit-regression-delta/1' or dr.get('schema') != 'a1exit-regression-drift/1':
    print('BLOCKED: unexpected schema'); sys.exit(2)
lost = {f: v['lost'] for f, v in d['tokens'].items() if v['lost']}
new = set(d['added'] or []) | set(d['changed'] or {})
res = {'schema': 'a1exit-regression-recheck/1', 'rev': d['rev'], 'edits_sha256': d['edits_sha256'],
       'not_applicable': d['not_applicable'],
       'token_loss_as_baseline': lost == BASE_LOST,
       'token_loss_difference': {f: [BASE_LOST.get(f), lost.get(f)] for f in set(BASE_LOST) | set(lost)
                                 if BASE_LOST.get(f) != lost.get(f)},
       'prediction_or_status_rows': [e for e in d['edits'] if e['table'] in ('prediction', 'status')],
       'drift_tokens_lost': dr['tokens_lost_total'], 'drift_table_lines': dr['table_lines'],
       'drift_files': dr['files'],
       'read': {'added': d['added'], 'changed': d['changed'], 'removed': d['removed'],
                'reason_only': d['reason_only'],
                'number_or_table_edits_among_them': [e['id'] for e in d['edits'] if e['id'] in new]}}
if d['added'] is None:
    res['outcome'] = 'BLOCKED'; res['why'] = '--prev-edits not given'
elif d['not_applicable']:
    res['outcome'] = 'BLOCKED'; res['why'] = 'edits do not apply at H: the re-cut is incomplete'
elif (not res['token_loss_as_baseline'] or res['prediction_or_status_rows'] or dr['tokens_lost_total']
      or dr['table_lines']):
    res['outcome'] = 'READ'; res['why'] = 'token loss, table row or drift beyond the edit list: read it; ' \
        'rerun baseline.py --compare-tree (REPORT §8 step 3)'
else:
    res['outcome'] = 'CLEAN'; res['why'] = 'only the listed edits are read and classified (PLAN §3)'
json.dump(res, open(sys.argv[3], 'w', encoding='utf-8'), indent=1, sort_keys=True)
print('%s: %s' % (res['outcome'], res['why']))
sys.exit({'CLEAN': 0, 'READ': 1}.get(res['outcome'], 2))
