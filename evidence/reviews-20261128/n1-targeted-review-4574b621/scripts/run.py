#!/usr/bin/env python3
"""Run one control in the single reused clone.  Usage: python3 -I run.py <id> <control.py header file> [eval opts...]
The header defines MUTATION, EDIT_LIST, STALE, EXPECT (as in the R1-R8 files; their runner part is not used).
Mirrors the R-file runner, except: one clone reused (checkout -f H before each run, nothing deleted), the record
directory is taken from the candidate 4574b621, and the evaluator is n1c_eval.py."""
import json, os, subprocess, sys
SP = '<workspace>/rv-n1c'
C = SP + '/clone'
H = 'feca0cd4368d8845ea9570f77844df19098b81d8'
CAND = '4574b621a50edaa357a9cf5aaaa70946c7e665c7'
P = '4c79be642ca631573f06b444903be75ec4f5e2b6'
G1 = 'verification/audits/foundations/a1exit-amendment-prep-20261128/g1/'
RD = 'verification/audits/foundations/a1exit-deletion-20261121/'
LG = 'verification/audits/foundations/a1exit-ledger-20261120/'


def sh(*a, cwd=None, check=True):
    r = subprocess.run(list(a), cwd=cwd, capture_output=True, text=True)
    if check and r.returncode:
        raise SystemExit('%s: %s' % (' '.join(a), r.stderr[-400:]))
    return r


cid, hdr = sys.argv[1], sys.argv[2]
opts = sys.argv[3:]
ns = {}
exec(open(hdr, encoding='utf-8').read(), ns)
work = SP + '/' + os.environ.get('RUNDIR', 'runs') + '/' + cid
os.makedirs(work, exist_ok=False)
sh('git', '-C', C, 'checkout', '-q', '-f', '--detach', H)
os.makedirs(C + '/' + RD, exist_ok=True)
for n, p in (('edits_check.py', 'checkers/'), ('edits.json', ''), ('stale-edit-records.json', '')):
    open(C + '/' + RD + n, 'w', encoding='utf-8').write(sh('git', '-C', C, 'show', '%s:%s%s%s' % (CAND, G1, p, n)).stdout)
edits = json.load(open(C + '/' + RD + 'edits.json', encoding='utf-8'))
stale = json.load(open(C + '/' + RD + 'stale-edit-records.json', encoding='utf-8'))
edits, stale = ns['EDIT_LIST'](edits), ns['STALE'](stale)
json.dump(edits, open(C + '/' + RD + 'edits.json', 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
json.dump(stale, open(work + '/stale.json', 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
for path, fn in ns['MUTATION'].items():
    t = open(C + '/' + path, encoding='utf-8').read()
    open(C + '/' + path, 'w', encoding='utf-8').write(fn(t))
if ns['MUTATION']:
    sh('git', '-C', C, 'commit', '-qm', 'control ' + cid, '--', *ns['MUTATION'].keys())
base = sh('git', '-C', C, 'rev-parse', 'HEAD').stdout.strip()
open(work + '/base.txt', 'w').write(base + '\n')
open(work + '/frozen.json', 'w', encoding='utf-8').write(sh('git', '-C', C, 'show', '%s:%ssitemap.json' % (H, LG)).stdout)
open(work + '/P-edits.json', 'w', encoding='utf-8').write(sh('git', '-C', C, 'show', '%s:%sedits.json' % (P, RD)).stdout)
b = sh('python3', '-I', '-B', LG + 'ledger_check.py', 'build', cwd=C)
open(work + '/build.txt', 'w').write(b.stdout)
open(work + '/M.json', 'w', encoding='utf-8').write(open(C + '/' + LG + 'sitemap.json', encoding='utf-8').read())
sh('git', '-C', C, 'checkout', '-q', '--', LG + 'sitemap.json')
cmds = {'item2i': ['python3', '-I', SP + '/scripts/n1c_eval.py', base, work + '/M.json', work + '/frozen.json',
                   C + '/' + LG + 'rows.json', C + '/' + RD + 'edits.json', work + '/stale.json', work + '/P-edits.json',
                   work + '/item2i.json'] + opts,
        'simulate': ['python3', '-I', '-B', RD + 'edits_check.py', '--commit', base, '--simulate']}
ok = True
summary = {'id': cid, 'base': base, 'checks': {}}
for name, want in ns['EXPECT'].items():
    r = subprocess.run(cmds[name], cwd=C, capture_output=True, text=True)
    open(work + '/%s.txt' % name, 'w').write(r.stdout + r.stderr)
    crash = 'Traceback' in r.stderr or (name == 'item2i' and not os.path.exists(work + '/item2i.json'))
    summary['checks'][name] = {'exit': r.returncode, 'expected': want, 'crash': crash}
    print('%-9s exit %d expected %d %s%s' % (name, r.returncode, want, 'ok' if r.returncode == want else 'MISMATCH',
                                             ' CRASH' if crash else ''))
    ok = ok and r.returncode == want and not crash
summary['holds'] = ok
json.dump(summary, open(work + '/summary.json', 'w'), indent=1)
print('REGRESSION', 'HOLDS' if ok else 'BROKEN')
sh('git', '-C', C, 'checkout', '-q', '-f', '--detach', H)
