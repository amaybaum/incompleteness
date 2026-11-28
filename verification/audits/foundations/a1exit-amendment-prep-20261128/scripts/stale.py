"""Stale-edit inventory: for each edit whose old text is absent at MAIN, find the first-parent commit that removed it,
the paragraph at MAIN replacing the old site, and compare with the edit's new text. Read-only git access."""
import json, subprocess, sys, difflib, hashlib
import os
REPO = os.environ.get('OI_REPO', '.')  # a clone of this repository
H = '53c6601a10419b6b333cc992474272501ab542af'
MAIN = '9be526b6458c53bb7801d094227ec27503121269'
SP = sys.argv[1]
def git(*a):
    return subprocess.run(['git', '-C', REPO] + list(a), capture_output=True, check=True).stdout
cache = {}
def blob(rev, p):
    k = (rev, p)
    if k not in cache:
        r = subprocess.run(['git', '-C', REPO, 'show', '%s:%s' % (rev, p)], capture_output=True)
        cache[k] = r.stdout.decode('utf-8') if r.returncode == 0 else None
    return cache[k]
chain = git('rev-list', '--first-parent', '--reverse', '%s..%s' % (H, MAIN)).decode().split()
P = json.load(open(SP + '/wt/verification/audits/foundations/a1exit-deletion-20261121/edits.json'))['edits']
O = json.load(open(SP + '/r5/new-edit-records-D402-D412.json'))
ids = sys.argv[2].split(',')
recs = {r['id']: r for r in P + O}
sha = lambda s: hashlib.sha256(s.encode()).hexdigest()
def para_at(text, idx):
    s = text.rfind('\n\n', 0, idx); e = text.find('\n\n', idx)
    return text[s + 2 if s >= 0 else 0: e if e >= 0 else len(text)]
out = []
for i in ids:
    r = recs[i]; f = r['file']; old = r['old']; new = r['new']
    th = blob(H, f); pos = th.index(old); ph = para_at(th, pos)
    gone = None; prev = H
    for c in chain:
        t = blob(c, f)
        if t is not None and t.count(old) != 1 and blob(prev, f).count(old) == 1:
            gone = c; break
        prev = c
    subj = git('log', '-1', '--format=%s', gone).decode().strip() if gone else None
    tm = blob(MAIN, f)
    # best-matching paragraph at MAIN
    paras = tm.split('\n\n'); best = max(paras, key=lambda q: difflib.SequenceMatcher(None, ph, q, autojunk=False).quick_ratio())
    best = max(sorted(paras, key=lambda q: -difflib.SequenceMatcher(None, ph, q, autojunk=False).quick_ratio())[:5],
               key=lambda q: difflib.SequenceMatcher(None, ph, q, autojunk=False).ratio())
    newpara_h = ph.replace(old, new)
    out.append({'id': i, 'file': f, 'old': old, 'old_sha256': sha(old), 'new': new, 'new_sha256': sha(new),
                'reason': r.get('reason'), 'removed_at': gone, 'removed_by': subj,
                'new_present_at_main': tm.count(new), 'para_at_H': ph, 'para_at_main': best,
                'ratio_main_vs_H_para': round(difflib.SequenceMatcher(None, ph, best, autojunk=False).ratio(), 3),
                'ratio_main_vs_edited_H_para': round(difflib.SequenceMatcher(None, newpara_h, best, autojunk=False).ratio(), 3),
                'mirror_of': r.get('mirror_of')})
json.dump(out, open(sys.argv[3], 'w'), indent=1, ensure_ascii=False)
for o in out:
    print(o['id'], o['file'], 'removed_by:', (o['removed_at'] or '')[:9], o['removed_by'], '| new@main', o['new_present_at_main'],
          '| r(H)', o['ratio_main_vs_H_para'], 'r(edited)', o['ratio_main_vs_edited_H_para'])
