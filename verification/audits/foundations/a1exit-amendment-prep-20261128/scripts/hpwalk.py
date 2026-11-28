"""Independent restatement of the r6 R6.HP.2 region walk (tool segments.walk_region at e9d75a32) over the
first-parent chain E..END, for every site of the frozen site map. Read-only. Output JSON.
Control: on E..53c6601a every step must be at one of the six merges of R6.A1CFG.4."""
import json, subprocess, sys, hashlib
import os
REPO = os.environ.get('OI_REPO', '.')  # a clone of this repository
E = 'e837e3dbaa605efc867a213f3345cee14c36d8f5'
OLDH = '53c6601a10419b6b333cc992474272501ab542af'
END = sys.argv[1]
OUT = sys.argv[2]
def git(*a):
    return subprocess.run(['git', '-C', REPO] + list(a), capture_output=True, check=True).stdout.decode()
chain = git('rev-list', '--first-parent', '--reverse', '%s..%s' % (E, END)).split()
parent = {}
prev = E
for c in chain:
    fp = git('rev-parse', c + '^1').strip()
    assert fp == prev, (c, fp, prev)
    parent[c] = prev; prev = c
_blob = {}
def blob_id(rev, path):
    k = (rev, path)
    if k not in _blob:
        r = subprocess.run(['git', '-C', REPO, 'rev-parse', '--verify', '-q', '%s:%s' % (rev, path)], capture_output=True, text=True)
        _blob[k] = r.stdout.strip() if r.returncode == 0 else None
    return _blob[k]
_lines = {}
def lines(rev, path):
    b = blob_id(rev, path)
    if b is None:
        return []
    if b not in _lines:
        t = git('cat-file', 'blob', b)
        parts = t.split('\n')
        if t.endswith('\n'):
            parts = parts[:-1]
        _lines[b] = parts if t else []
    return _lines[b]
def occ(ls, block):
    n = len(block)
    return [i for i in range(len(ls) - n + 1) if ls[i] == block[0] and ls[i:i + n] == block] if block else []
sha = lambda ls: hashlib.sha256('\n'.join(ls).encode()).hexdigest()
def trim(ls):
    a, b = 0, len(ls)
    while a < b and not ls[a].strip(): a += 1
    while b > a and not ls[b - 1].strip(): b -= 1
    return list(ls[a:b])
def walk(path, block):
    region = list(block); steps = []
    for k, c in enumerate(chain, 1):
        p = parent[c]
        if blob_id(p, path) == blob_id(c, path):
            continue
        lp, lc = lines(p, path), lines(c, path)
        op, oc = occ(lp, region), occ(lc, region)
        if len(op) == 1 and len(oc) == 1:
            continue
        if len(op) != 1:
            return 'provenance-ambiguous', steps, region, {'commit': c, 'count_at_parent': len(op)}
        i0 = op[0]; i1 = i0 + len(region)
        cp, cc = {}, {}
        for l in lp: cp[l] = cp.get(l, 0) + 1
        for l in lc: cc[l] = cc.get(l, 0) + 1
        ua = next((j for j in range(i0 - 1, -1, -1) if cp[lp[j]] == 1 and cc.get(lp[j], 0) == 1), None)
        la = next((j for j in range(i1, len(lp)) if cp[lp[j]] == 1 and cc.get(lp[j], 0) == 1), None)
        ca = lc.index(lp[ua]) if ua is not None else -1
        cb = lc.index(lp[la]) if la is not None else len(lc)
        if ca >= cb:
            return 'provenance-ambiguous', steps, region, {'commit': c, 'reason': 'anchors out of order'}
        pre = trim(lp[(ua + 1 if ua is not None else 0):(la if la is not None else len(lp))])
        post = trim(lc[ca + 1:cb])
        steps.append({'commit': c, 'parent': p, 'position': k, 'pre_sha256': sha(pre), 'post_sha256': sha(post),
                      'pre': pre, 'post': post})
        region = list(post)
        if not region:
            return 'removed', steps, region, {}
    return ('changed' if steps else 'carried'), steps, region, {}
sm = json.loads(git('show', OLDH + ':verification/audits/foundations/a1exit-ledger-20261120/sitemap.json'))
assert sm['pin'] == E, sm['pin']
res = []
for i, s in enumerate(sm['sites']):
    f = s['file']
    if not (f.startswith('papers/') or f.startswith('book/')) or not f.endswith('.md'):
        continue
    ls = lines(E, f)
    block = [ls[s['line'] - 1]]
    st, steps, region, det = walk(f, block)
    res.append({'index': i, 'file': f, 'line_at_E': s['line'], 'row': s['row'], 'code': s['code'], 'owner': s['owner'],
                'p0_id': s['p0_id'], 'status': st, 'detail': det, 'steps': steps, 'final_region': region})
json.dump({'E': E, 'end': END, 'chain_length': len(chain), 'sites': res}, open(OUT, 'w'), indent=1, ensure_ascii=False)
oldchain = set(git('rev-list', '--first-parent', '%s..%s' % (E, OLDH)).split())
six = {'0cd5d5bfb4f6641c8b08706c4eb636ee730ebbf0', 'a1f38284d21338b66119c870a551a670c73e3fa7', '0ba358ccf05eb461c3a5bd686062f65115c293fc',
       '4de2eabd6c7c88dc214db70a813ec44b8641b630', '7f28886f4cc96fbfa7407af1fdc37de2f0e562e5', OLDH}
old_steps = [(r['index'], st['commit']) for r in res for st in r['steps'] if st['commit'] in oldchain]
print('sites', len(res), 'chain', len(chain), 'statuses', {s: sum(1 for r in res if r['status'] == s) for s in set(r['status'] for r in res)})
print('control: old-segment sites changed', len({i for i, _ in old_steps}), 'steps', len(old_steps), 'foreign', [x for x in old_steps if x[1] not in six])
new = [(r['index'], st['commit'][:9]) for r in res for st in r['steps'] if st['commit'] not in oldchain]
print('new-segment steps', len(new), 'sites', len({i for i, _ in new}))
from collections import Counter
print(Counter(c for _, c in new))
