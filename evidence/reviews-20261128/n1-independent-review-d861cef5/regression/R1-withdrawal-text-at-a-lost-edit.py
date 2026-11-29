"""R1 (defect D-1, clause (d) unsound as written). D007's edit is lost (not withdrawn) and its H line, Main:590, carries
the new text of a withdrawn record of another file (D404, ch09). Expected: item 2 (i) FAILS at Main:586.
Observed with the literal section 1.2 reading (n1b_eval.py, no options): exit 0, "ADMITTED d ptr site papers/Main.md:586
has no edit {h: 590, withdrawn: [D404, D405], pointer_free: true}". --simulate also exits 0 (D007's pointer, "no property
of the substratum beyond finiteness", matches no PTR pattern). With the revised (d) of review.md section 9 item 6
(n1b_eval.py --d-bound): exit 1."""
MUTATION = {'papers/Main.md': lambda t: '\n'.join(l + ' It is one of the structural properties developed in Chapter 5 (see Chapter 5).' if i == 589 else l for i, l in enumerate(t.split('\n')))}
def EDIT_LIST(d): d['edits'] = [e for e in d['edits'] if e['id'] != 'D007']; return d
def STALE(s): return s
EVAL_OPTS = __import__('os').environ.get('N1_EVAL_OPTS', '--d-bound').split()
EXPECT = {'item2i': 1, 'simulate': 0}
# ---- self-contained runner (identical in every regression file) -------------------------------------------
# Usage: python3 -I <this file> <empty-dir> [<record-commit>]
#   Builds a disposable clone in <empty-dir> (git init + alternates to $REPO_OBJECTS, default
#   <repository clone>/.git/objects, + a copy of the shallow file), sparse-checks out H (papers/, book/,
#   verification/audits/foundations/), extracts the record directory
#   (checkers, edits.json, stale-edit-records.json) from <record-commit> (default d861cef5…, or the plan commit F),
#   applies MUTATION as a single-parent child of H, runs `ledger_check.py build` on it, then each command of CHECKS.
#   ITEM2I is the command template of the item 2 (i) evaluator: env N1_EVAL, default the reviewer's n1b_eval.py
#   interface: <eval> <base> <M.json> <frozen.json> <rows.json> <edits.json> <stale.json> <out.json>.
#   Exit 0 iff every check's exit status equals EXPECT. Nothing is deleted.
import json, os, subprocess, sys
H = 'feca0cd4368d8845ea9570f77844df19098b81d8'
REC_DEFAULT = 'd861cef54ea9f0e37e557c171d68f166076695cf'
G1 = 'verification/audits/foundations/a1exit-amendment-prep-20261128/g1/'
RD = 'verification/audits/foundations/a1exit-deletion-20261121/'
LG = 'verification/audits/foundations/a1exit-ledger-20261120/'
def sh(*a, cwd=None, check=True):
    r = subprocess.run(list(a), cwd=cwd, capture_output=True, text=True)
    if check and r.returncode: raise SystemExit('%s: %s' % (' '.join(a), r.stderr[-400:]))
    return r
def main():
    work, rec = os.path.abspath(sys.argv[1]), (sys.argv[2] if len(sys.argv) > 2 else REC_DEFAULT)
    objs = os.environ.get('REPO_OBJECTS', '<repository clone>/.git/objects')
    os.makedirs(work, exist_ok=False); C = work + '/clone'
    sh('git', 'init', '-q', C)
    open(C + '/.git/objects/info/alternates', 'w').write(objs + '\n')
    shallow = os.path.join(os.path.dirname(objs), 'shallow')
    if os.path.exists(shallow): open(C + '/.git/shallow', 'w').write(open(shallow).read())
    sh('git', '-C', C, 'sparse-checkout', 'set', 'papers', 'book', 'verification/audits/foundations')
    sh('git', '-C', C, 'checkout', '-q', '--detach', H)
    sh('git', '-C', C, 'config', 'user.email', 'r@x'); sh('git', '-C', C, 'config', 'user.name', 'r')
    os.makedirs(C + '/' + RD, exist_ok=True)
    src = G1 if rec == REC_DEFAULT else RD
    for n, p in (('edits_check.py', 'checkers/' if src == G1 else ''), ('edits.json', ''), ('stale-edit-records.json', '')):
        open(C + '/' + RD + n, 'w', encoding='utf-8').write(sh('git', '-C', C, 'show', '%s:%s%s%s' % (rec, src, p, n)).stdout)
    edits = json.load(open(C + '/' + RD + 'edits.json', encoding='utf-8'))
    stale = json.load(open(C + '/' + RD + 'stale-edit-records.json', encoding='utf-8'))
    edits, stale = EDIT_LIST(edits), STALE(stale)
    json.dump(edits, open(C + '/' + RD + 'edits.json', 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
    json.dump(stale, open(work + '/stale.json', 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
    for path, fn in MUTATION.items():
        t = open(C + '/' + path, encoding='utf-8').read(); open(C + '/' + path, 'w', encoding='utf-8').write(fn(t))
    if MUTATION: sh('git', '-C', C, 'commit', '-qam', 'regression mutation')
    base = sh('git', '-C', C, 'rev-parse', 'HEAD').stdout.strip()
    open(work + '/frozen.json', 'w', encoding='utf-8').write(sh('git', '-C', C, 'show', '%s:%ssitemap.json' % (H, LG)).stdout)
    sh('python3', '-I', '-B', LG + 'ledger_check.py', 'build', cwd=C)
    os.rename(C + '/' + LG + 'sitemap.json', work + '/M.json'); sh('git', '-C', C, 'checkout', '-q', '--', LG + 'sitemap.json')
    ev = os.environ.get('N1_EVAL', '<workspace>/rv-n1b/scripts/n1b_eval.py')
    cmds = {'item2i': ['python3', '-I', ev, base, work + '/M.json', work + '/frozen.json', C + '/' + LG + 'rows.json',
                       C + '/' + RD + 'edits.json', work + '/stale.json', work + '/item2i.json'] + EVAL_OPTS,
            'simulate': ['python3', '-I', '-B', RD + 'edits_check.py', '--commit', base, '--simulate']}
    ok = True
    for name, want in EXPECT.items():
        env = dict(os.environ, N1B_CLONE=C)   # the evaluator reads git objects from this clone, where the mutation exists
        if name == 'item2i' and os.path.exists(work + '/item2i.json'): raise SystemExit('stale result file')
        r = subprocess.run(cmds[name], cwd=C, capture_output=True, text=True, env=env)
        if name == 'item2i' and (not os.path.exists(work + '/item2i.json') or 'Traceback' in r.stderr):
            print('item2i    CRASH or no result file: a failure of the run, not a verdict'); ok = False; continue
        open(work + '/%s.txt' % name, 'w').write(r.stdout + r.stderr)
        print('%-9s exit %d expected %d %s' % (name, r.returncode, want, 'ok' if r.returncode == want else 'MISMATCH'))
        ok = ok and r.returncode == want
    print('REGRESSION', 'HOLDS' if ok else 'BROKEN'); sys.exit(0 if ok else 1)
main()
