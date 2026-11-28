#!/usr/bin/env python3
"""Final-H decision rule of REPORT §8 (#1468), read from structured files only (§A.44).
  evaluate.py DELTA_JSON DRIFT_JSON OUT_JSON
Exit 0 CLEAN: every mechanical condition of §8 holds; only the listed edits are read and classified (PLAN §3).
Exit 1 READ: something needs reading beyond the edit list: the token loss differs from the baseline, an edit
       touches a prediction/status row, the drift d7794dc9..H is non-empty (§8 step 1), or §§3.2-6 are not
       H-independent (an added or changed edit names ledger row X-47, X-48, X-11 or X-71).
Exit 2 BLOCKED: an edit does not apply at H, or --prev-edits was not given.
Exit 3 ERROR: missing argument, malformed input or any failure; OUT_JSON, if writable, then holds outcome ERROR."""
import json, re, sys
BASE_LOST = {'papers/Substratum.md': {'4': 1}, 'book/glossary.md': {'10^122': 1},
             'book/The-Incompleteness-of-Observation-FULL.md': {'10^122': 1}}  # REPORT §2, Layer R at H
SITE_ROWS = re.compile(r'\bX-(47|48|11|71)\b')  # the ledger rows of REPORT §§4-6 (§8, last paragraph)
DELTA_KEYS = {'schema': str, 'rev': str, 'edits_sha256': str, 'not_applicable': list, 'tokens': dict,
              'edits': list, 'added': (list, type(None)), 'changed': (dict, type(None)),
              'removed': (list, type(None)), 'reason_only': (list, type(None)),
              'listed_rows': (dict, type(None))}
DRIFT_KEYS = {'schema': str, 'files': dict, 'tokens_lost_total': int, 'table_lines': int}


class Malformed(Exception):
    pass


def check(obj, keys, name):
    if not isinstance(obj, dict):
        raise Malformed('%s is not an object' % name)
    for k, t in keys.items():
        if k not in obj or not isinstance(obj[k], t):
            raise Malformed('%s: key %s missing or of the wrong type' % (name, k))


def evaluate(d, dr):
    check(d, DELTA_KEYS, 'delta')
    check(dr, DRIFT_KEYS, 'drift')
    if d['schema'] != 'a1exit-regression-delta/2' or dr['schema'] != 'a1exit-regression-drift/1':
        raise Malformed('unexpected schema')
    for f, v in d['tokens'].items():
        check(v, {'lost': dict}, 'delta tokens ' + f)
    for e in d['edits']:
        check(e, {'id': str, 'table': (str, type(None))}, 'delta edit')
    lost = {f: v['lost'] for f, v in d['tokens'].items() if v['lost']}
    listed = set(d['added'] or []) | set(d['changed'] or {})
    rows = d['listed_rows'] or {}
    if d['added'] is not None and not listed <= set(rows):
        raise Malformed('listed_rows does not cover every added or changed edit')
    site_edits = sorted(i for i in listed if any(SITE_ROWS.search(r) for r in rows[i]))
    res = {'schema': 'a1exit-regression-recheck/2', 'rev': d['rev'], 'edits_sha256': d['edits_sha256'],
           'not_applicable': d['not_applicable'],
           'token_loss_as_baseline': lost == BASE_LOST,
           'token_loss_difference': {f: [BASE_LOST.get(f), lost.get(f)] for f in set(BASE_LOST) | set(lost)
                                     if BASE_LOST.get(f) != lost.get(f)},
           'prediction_or_status_rows': [e for e in d['edits'] if e['table'] in ('prediction', 'status')],
           'drift_nonempty': bool(dr['files']),
           'drift_tokens_lost': dr['tokens_lost_total'], 'drift_table_lines': dr['table_lines'],
           'drift_files': dr['files'],
           'site_edits': site_edits,
           'h_independent': not dr['files'] and not site_edits,
           'read': {'added': d['added'], 'changed': d['changed'], 'removed': d['removed'],
                    'reason_only': d['reason_only'],
                    'number_or_table_edits_among_them': [e['id'] for e in d['edits'] if e['id'] in listed]}}
    why = []
    if d['added'] is None:
        res['outcome'] = 'BLOCKED'; why.append('--prev-edits not given')
    elif d['not_applicable']:
        res['outcome'] = 'BLOCKED'; why.append('edits do not apply at H: the re-cut is incomplete')
    else:
        if not res['token_loss_as_baseline']:
            why.append('token loss differs from the baseline')
        if res['prediction_or_status_rows']:
            why.append('an edit touches a prediction or status table row')
        if dr['files']:
            why.append('the drift d7794dc9..H is non-empty: read the number tokens and table lines of its '
                       'changed lines (§8 step 1)')
        if site_edits:
            why.append('added or changed edits at an X-47, X-48, X-11 or X-71 site (%s): reread §§3.2-6'
                       % ' '.join(site_edits))
        if why:
            res['outcome'] = 'READ'
            why.append('rerun baseline.py --compare-tree (REPORT §8 step 3) where a row or lost token is listed')
        else:
            res['outcome'] = 'CLEAN'; why.append('only the listed edits are read and classified (PLAN §3)')
    res['why'] = '; '.join(why)
    return res


def main():
    out = sys.argv[3] if len(sys.argv) > 3 else None
    try:
        if len(sys.argv) != 4:
            raise Malformed('usage: evaluate.py DELTA_JSON DRIFT_JSON OUT_JSON')
        d, dr = (json.load(open(p, encoding='utf-8')) for p in sys.argv[1:3])
        res = evaluate(d, dr)
    except Exception as exc:  # a crash or malformed input never reads as READ or BLOCKED
        res = {'schema': 'a1exit-regression-recheck/2', 'outcome': 'ERROR',
               'why': '%s: %s' % (type(exc).__name__, exc)}
    try:
        if out:
            with open(out, 'w', encoding='utf-8') as fh:
                json.dump(res, fh, indent=1, sort_keys=True)
                fh.write('\n')
    except Exception as exc:
        print('ERROR: cannot write %s: %s' % (out, exc)); return 3
    print('%s: %s' % (res['outcome'], res['why']))
    return {'CLEAN': 0, 'READ': 1, 'BLOCKED': 2}.get(res['outcome'], 3)


if __name__ == '__main__':
    sys.exit(main())
