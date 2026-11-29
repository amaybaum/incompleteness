#!/usr/bin/env python3
"""n1c_eval.py: a scratch evaluator of item 2 (i), written only from SP/rv-n1c/revised-spec.md (§32.3 (i) as revised).
Not a repository file; not the production item2i_check.py.

Usage (cwd = the disposable clone):
  python3 -I n1c_eval.py <base> <M.json> <frozen.json> <rows.json> <edits.json> <stale.json> <P-edits.json> <out.json>
         [--no-frozen-complete]
<base> is the commit whose texts are "the texts at H" (H itself, or a control's single-parent child of H).
Exit 0 exactly when clauses (a)-(e) hold.  A crash is a failure of the run (§32.6 rule 3).
"""
import importlib.util, json, os, re, subprocess, sys, tempfile

G1_WITHDRAWN = ['D184', 'D185', 'D255', 'D256', 'D404', 'D405', 'D406', 'D407', 'D408', 'D409']
RD = 'verification/audits/foundations/a1exit-deletion-20261121/'
UNMAPPED_BASE = -10_000_000   # (f, H, h) keys: -10_000_000 - h, distinct per h, never a pin line, never -1 or None


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    opts = [a for a in sys.argv[1:] if a.startswith('--')]
    base, mp, fp, rp, ep, sp, pp, out = args
    frozen_complete = '--no-frozen-complete' not in opts
    clone = os.getcwd()
    spec = importlib.util.spec_from_file_location('edits_check', os.path.join(clone, RD, 'edits_check.py'))
    ec = importlib.util.module_from_spec(spec); spec.loader.exec_module(ec)
    M, FZ, rows = (json.load(open(p, encoding='utf-8')) for p in (mp, fp, rp))
    data = json.load(open(ep, encoding='utf-8'))
    stale = json.load(open(sp, encoding='utf-8'))
    pkind = {e['id']: e['kind'] for e in json.load(open(pp, encoding='utf-8'))['edits']}
    pin = M['pin']
    res, fails = [], []

    def entry(clause, disp, what, **ev):
        e = {'clause': clause, 'disposition': disp, 'item': what, 'evidence': ev}
        res.append(e)
        if disp == 'FAIL':
            fails.append(e)

    cache = {}

    def show(rev, path):
        if (rev, path) not in cache:
            r = subprocess.run(['git', '-C', clone, 'show', '%s:%s' % (rev, path)], capture_output=True)
            cache[(rev, path)] = r.stdout.decode('utf-8') if r.returncode == 0 else None
        return cache[(rev, path)]

    lmaps = {}

    def L(f):
        if f not in lmaps:
            a, b = show(pin, f), show(base, f)
            lmaps[f] = {} if (a is None or b is None) else ec.line_map(a, b)
        return lmaps[f]

    def back(f, h):
        v = L(f).get(h)
        return v if v is not None else None

    def corr(f, h, p):
        # h corresponds to p: h maps back to p and is the only H counterpart of p
        return back(f, h) == p and [x for x, v in L(f).items() if v == p] == [h]

    def hline(f, h):
        t = show(base, f)
        ls = t.split('\n') if t is not None else []
        return ls[h - 1] if 1 <= h <= len(ls) else ''

    PTRPAT = lambda s: bool(ec.PTR.search(s) or re.search(r'\bA1\b', s))
    fz = {(s['file'], s['line']): s for s in FZ['sites']}
    fz_p0 = {s['p0_id']: s for s in FZ['sites'] if s['p0_id'] not in ('new', 'extra', 'p2-census')}
    ov = rows.get('site_overrides', {})

    # (a) other scans
    if data.get('drafting_base') != base_h():
        entry('a', 'FAIL', 'drafting_base', drafting_base=data.get('drafting_base'), H=base_h())
    inf, reg, caps, ids = ec.static_new(data)
    for name, lst in (('infinity', inf), ('register', reg), ('caps', caps), ('identifier', ids),
                      ('preservation', ec.preservation(data)), ('mirror_parity', ec.mirror_parity(data)),
                      ('lean', ec.lean_check(data, lambda p: ec.git_show(data['drafting_base'], p)))):
        for x in lst:
            entry('a', 'FAIL', name, finding=list(x) if isinstance(x, tuple) else x)

    # override keys must be line keys
    for k in ov:
        if not re.match(r'^.+:\d+$', k):
            entry('c', 'FAIL', 'override not keyed by a line', key=k)

    # (b) re-key
    ptr_keys = {}   # pin key -> list of sources
    for s in M['sites']:
        if s.get('code') != 'ptr':
            continue
        f, h = s['file'], s['line']
        if h is None:
            entry('b', 'FAIL', '%s:None' % f, reason='ptr site of M with no line'); continue
        p = back(f, h)
        k = (f, p) if p is not None else (f, UNMAPPED_BASE - h)
        ptr_keys.setdefault(k, []).append(('M', h))
    for k, src in ptr_keys.items():
        if len(src) > 1:
            for _, h in src:
                entry('b', 'FAIL', '%s:%d' % (k[0], h), reason='two or more ptr sites of M re-key to one pin line', pin_line=k[1])
    restored = set()

    # (c)
    for s in M['sites']:
        f, h, reason = s['file'], s['line'], s.get('reason') or ''
        key = '%s:%s' % (f, h)
        if reason.startswith('override anchor mismatch at '):
            if s['p0_id'] in ov:
                entry('c', 'FAIL', key, reason='override keyed by p0_id'); continue
            K = key
            if K not in ov:
                entry('c', 'FAIL', key, reason='mismatch override key not found'); continue
            p = int(K.rsplit(':', 1)[1]); A = ov[K]['anchor']
            # c1
            f0 = fz.get((f, p))
            if f0 is None:
                entry('c1', 'FAIL', K, reason='frozen map has no site at p')
            else:
                t = show(base, f); ls = t.split('\n')
                hits = [i for i, l in enumerate(ls, 1) if A in l]
                if len(hits) == 1 and corr(f, hits[0], p):
                    entry('c1', 'RESTORE', K, anchor_line=hits[0], maps_back_to=p, frozen_code=f0['code'])
                    if f0['code'] == 'ptr':
                        restored.add((f, p))
                elif f0['code'] == 'ptr':
                    entry('c1', 'FAIL', K, anchor_lines=hits, maps_back=[back(f, x) for x in hits], frozen_code='ptr')
                else:
                    entry('c1', 'LIST', K, anchor_lines=hits, maps_back=[back(f, x) for x in hits], frozen_code=f0['code'])
            # c2: the receiving site
            pid = s['p0_id']
            if pid in ('new', 'p2-census'):
                if PTRPAT(hline(f, h)):
                    entry('c2', 'FAIL', key, receiver=pid, reason='receiver line matches a pointer pattern')
                else:
                    entry('c2', 'LIST', key, receiver=pid)
            elif pid == 'extra':
                pass  # the override's own key, disposed of by c1
            else:
                s0 = fz_p0.get(pid)
                if s0 is None:
                    entry('c2', 'FAIL', key, receiver=pid, reason='no frozen site with this p0_id')
                elif s0['line'] is not None and corr(f, h, s0['line']):
                    entry('c2', 'RESTORE', key, receiver=pid, frozen_line=s0['line'], frozen_code=s0['code'])
                    if s0['code'] == 'ptr':
                        restored.add((s0['file'], s0['line']))
                elif s0['code'] == 'ptr':
                    entry('c2', 'FAIL', key, receiver=pid, frozen_line=s0['line'], maps_back=back(f, h), frozen_code='ptr')
                else:
                    entry('c2', 'LIST', key, receiver=pid, frozen_line=s0['line'], maps_back=back(f, h), frozen_code=s0['code'])
        elif h is not None and (key in ov or (s['p0_id'] == 'new' and reason != 'unclassified new site')):
            # c3
            src = 'site_overrides' if key in ov else 'new_site_rules read list'
            if not corr(f, h, h):
                f0 = fz.get((f, h))
                bad = s.get('code') == 'ptr' or (f0 is not None and f0['code'] == 'ptr') or PTRPAT(hline(f, h))
                entry('c3', 'FAIL' if bad else 'LIST', key, source=src, maps_back=back(f, h), code=s.get('code'),
                      frozen_code=f0['code'] if f0 else None)
    for k in restored:
        ptr_keys.setdefault(k, []).append(('restored', None))
    # (b) frozen completeness (revised-spec addition B-1)
    if frozen_complete:
        for (f, l), s0 in sorted(fz.items()):
            if s0['code'] == 'ptr' and (f, l) not in ptr_keys:
                entry('b', 'FAIL', '%s:%d' % (f, l), reason='frozen ptr site is not a ptr pin line of the map of (b) and (c)')

    # (d) cross-check
    tmp = tempfile.NamedTemporaryFile('w', suffix='.json', delete=False, dir=os.path.dirname(os.path.abspath(out)))
    json.dump({'pin': pin, 'sites': [{'file': f, 'line': l, 'code': 'ptr'} for (f, l) in ptr_keys]}, tmp); tmp.close()
    ec.SITEMAP = tmp.name
    n, n_ok, bad = ec.sitemap_check(data, read_pin=lambda p: show(pin, p), read_base=lambda p: show(base, p))
    named = [r for r in stale if r.get('id') in G1_WITHDRAWN and r.get('action') == 'withdraw']
    for b in bad:
        m = re.match(r'^ptr site (.+):(-?\d+) has no edit$', b)
        if not m or int(m.group(2)) < 1:
            entry('d', 'FAIL', b); continue
        f, p = m.group(1), int(m.group(2))
        hs = [h for h, v in L(f).items() if v == p]
        if len(hs) != 1:
            entry('d', 'FAIL', b, H_counterparts=hs); continue
        h = hs[0]; line = hline(f, h); pt = show(pin, f).split('\n')
        cands = []
        for r in named:
            if r['file'] != f or pkind.get(r['id']) != 'ptr':
                continue
            occ = [i for i, l in enumerate(pt, 1) if r['old_P'] in l]
            if show(pin, f).count(r['old_P']) == 1 and occ == [p] and r['new_P'] in line and r['old_P'] not in line:
                cands.append(r['id'])
        pf = not ec.PTR.search(line) and not ec.REPO_PAT.search(line)
        if len(cands) == 1 and pf:
            entry('d', 'ADMIT', b, h=h, record=cands[0], pointer_free=True)
        else:
            entry('d', 'FAIL', b, h=h, records=cands, pointer_free=pf)
    # (e)
    spans = {}
    for e in data['edits']:
        t = show(base, e['file'])
        for old in [e['old']] + ([e['old_step2']] if 'old_step2' in e else []):
            if t is not None and old and t.count(old) == 1:
                i = t.index(old); a = t[:i].count('\n') + 1; z = a + old.count('\n')
                spans.setdefault(e['file'], []).append((a, z, e['id']))
    for s in M['sites']:
        if (s.get('reason') or '') != 'unclassified new site':
            continue
        f, h = s['file'], s['line']; line = hline(f, h)
        cov = [i for a, z, i in spans.get(f, []) if a <= h <= z]
        if PTRPAT(line) and not cov:
            entry('e', 'FAIL', '%s:%d' % (f, h), reason='pointer pattern, covered by no edit')
        else:
            entry('e', 'LIST', '%s:%d' % (f, h), covered_by=cov, pointer_pattern=PTRPAT(line))
    result = {'base': base, 'pin': pin, 'ptr_pin_lines': n, 'with_edit': n_ok,
              'exit': 1 if fails else 0, 'entries': res}
    json.dump(result, open(out, 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
    for e in res:
        if e['disposition'] != 'RESTORE':
            print(e['disposition'], e['clause'], e['item'], json.dumps(e['evidence'], ensure_ascii=False)[:200])
    print('exit', result['exit'])
    sys.exit(result['exit'])


def base_h():
    return 'feca0cd4368d8845ea9570f77844df19098b81d8'


main()
