"""Classify the corpus-changing first-parent merges on OLDH..END. Read-only."""
import json, subprocess, sys, re
import os
REPO = os.environ.get('OI_REPO', '.')  # a clone of this repository; OLDH = '53c6601a10419b6b333cc992474272501ab542af'
END, SP, OUT = sys.argv[1], sys.argv[2], sys.argv[3]
def git(*a): return subprocess.run(['git', '-C', REPO] + list(a), capture_output=True, check=True).stdout.decode()
def show(rev, p):
    r = subprocess.run(['git', '-C', REPO, 'show', '%s:%s' % (rev, p)], capture_output=True)
    return r.stdout.decode() if r.returncode == 0 else ''
led = json.load(open(SP + '/wt/verification/audits/foundations/a1exit-deletion-20261121/ledger.json'))
ledgered = sorted(led['files'].keys()) if isinstance(led.get('files'), dict) else sorted({s['file'] for s in led['splices']})
edits = json.load(open(SP + '/wt/verification/audits/foundations/a1exit-deletion-20261121/edits.json'))['edits']
o13 = json.load(open(SP + '/r5/new-edit-records-D402-D412.json'))
hp = json.load(open(SP + '/out/hpwalk.json'))
PAT = re.compile(r'\bA1\b|finit|posit \(ii\)|item \(ii\)|total-finiteness|six structural|sixth of|Fourteen')
res = []
for c in git('rev-list', '--first-parent', '--reverse', '%s..%s' % (OLDH, END)).split():
    p = git('rev-parse', c + '^1').strip()
    files = git('diff', '--name-only', p, c).split()
    corpus = [f for f in files if re.match(r'^(papers|book)/[^/]*\.md$', f)]
    if not corpus:
        continue
    led_ch = [f for f in files if f in ledgered]
    gone, came = [], []
    for r in edits + o13:
        if r['file'] in files and r.get('old'):
            a, b = show(p, r['file']).count(r['old']), show(c, r['file']).count(r['old'])
            if a == 1 and b != 1: gone.append(r['id'])
            if a != 1 and b == 1: came.append(r['id'])
    added = [l[1:] for f in corpus for l in git('diff', '-U0', p, c, '--', f).splitlines() if l.startswith('+') and not l.startswith('+++')]
    removed = [l[1:] for f in corpus for l in git('diff', '-U0', p, c, '--', f).splitlines() if l.startswith('-') and not l.startswith('---')]
    hits_add = sorted({m.group(0) for l in added for m in PAT.finditer(l)})
    hits_rem = sorted({m.group(0) for l in removed for m in PAT.finditer(l)})
    steps = [(s['index'], s['file'], s['line_at_E'], s['row'], s['code']) for s in hp['sites'] for st in s['steps'] if st['commit'] == c]
    res.append({'commit': c, 'first_parent': p, 'subject': git('log', '-1', '--format=%s', c).strip(),
                'pr': (re.search(r'#(\d+)', git('log', '-1', '--format=%s', c)) or [None, None])[1],
                'files_changed': len(files), 'corpus_files': corpus, 'ledgered_files_changed': led_ch,
                'other_files': [f for f in files if f not in corpus],
                'edit_old_removed': gone, 'edit_old_restored': came, 'pattern_hits_added': hits_add, 'pattern_hits_removed': hits_rem,
                'hp_site_steps': steps})
json.dump(res, open(OUT, 'w'), indent=1)
for r in res:
    print(r['commit'][:9], '#%s' % r['pr'], 'corpus', len(r['corpus_files']), 'ledgered', len(r['ledgered_files_changed']), 'other', len(r['other_files']),
          '| old gone', r['edit_old_removed'], 'restored', r['edit_old_restored'], '| +', r['pattern_hits_added'], '-', r['pattern_hits_removed'], '| sites', len(r['hp_site_steps']))
