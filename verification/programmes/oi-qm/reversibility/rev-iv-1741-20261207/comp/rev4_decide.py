#!/usr/bin/env python3
"""REV-IV (#1741) decision script, plan section 8.

Reads the record's row table and trace outputs, the RevIV kernel output, and the predecessor
outputs and REV-DEP result through `git show`, checks the controls (K, S, X, T1-T5, P), checks
every named kernel witness against its output file, and prints the outcome. Verdict text is
generated only when every control is green; otherwise the script prints the pending and failed
items and no verdict.

Usage (from anywhere inside the repository checkout):
    python3 -I rev4_decide.py [--rev COMMIT]
The record's own files are read from the commit `--rev` (default HEAD), so a sparse checkout
suffices. Optional reviewer inputs, read when present at that commit:
    comp/review_premise.tsv   premise<TAB>ACCEPT|REJECT<TAB>class<TAB>need
    comp/review_T5.tsv        paragraph<TAB>OK|MISASSIGNED
    comp/review_result.tsv    item<TAB>ACCEPT|REJECT   (items: P, classes, layer0-a, layer0-b, layer0-c, scope:<row>=<forced condition>)
"""
import re
import subprocess
import sys

REC = 'verification/programmes/oi-qm/reversibility/rev-iv-1741-20261207'
PRE = 'verification/programmes/oi-qm/reversibility'
REVDEP = ('6555041d15499d4b73f5cf20cab097211e95c652',
          'verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md')
OUTS = {
    'RevIV': [REC + '/lean/RevIV.out'],
    'REV-III': [PRE + '/rev-iii-1741-20261207/lean/RevIII.out'],
    'REV-MIN': [PRE + '/rev-min-1741-20261206/lean/ForwardChannel.out',
                PRE + '/rev-min-1741-20261206/lean/ForwardOrder.out'],
    'REV-OBS': [PRE + '/rev-obs-1741-20261206/lean/InterventionNecessity.out',
                PRE + '/rev-obs-1741-20261206/lean/InterventionRealization.out'],
    'REV-RED': [PRE + '/rev-red-1741-20261207/lean/ReducedAgreement.out'],
}
FR_LEAN = PRE + '/rev-fr-1741-20261206/ForwardRootedReturn.lean'
FR_RESULT = PRE + '/rev-fr-1741-20261206/RESULT.md'
CENSUS = PRE + '/rev-iii-1741-20261207/lean/Census.out'
PERMITTED = {'propext', 'Classical.choice', 'Quot.sound'}
FORBIDDEN = re.compile(r'\b(sorry|admit|native_decide|unsafe|implemented_by|extern)\b|^\s*axiom\b', re.M)
LINE_CAP = 800
CLASSES = {'A', 'A_X', 'B', 'C', 'D', 'U', 'O'}


def git_show(rev, path):
    if rev == 'WORKTREE':  # record files from the working tree, everything else from HEAD
        if path.startswith(REC + '/'):
            top = subprocess.run(['git', 'rev-parse', '--show-toplevel'], capture_output=True,
                                 text=True).stdout.strip()
            try:
                with open(f'{top}/{path}', encoding='utf-8') as fh:
                    return fh.read()
            except OSError:
                return None
        rev = 'HEAD'
    p = subprocess.run(['git', 'show', f'{rev}:{path}'], capture_output=True, text=True)
    return p.stdout if p.returncode == 0 else None


def axiom_lines(text):
    """Map declaration name -> list of axioms from `#print axioms` output (multi-line joined)."""
    res = {}
    joined = re.sub(r',\s*\n\s*', ', ', text)
    for m in re.finditer(r"'([^']+)' depends on axioms: \[([^\]]*)\]", joined):
        res[m.group(1)] = [a.strip() for a in m.group(2).split(',') if a.strip()]
    for m in re.finditer(r"'([^']+)' does not depend on any axioms", joined):
        res[m.group(1)] = []
    return res


def norm_dep(s):
    return (s.replace('′', "'").replace('″', '"').replace('→', '->')
            .replace('←', '<-').strip())


def main():
    rev = 'HEAD'
    if '--rev' in sys.argv:
        rev = sys.argv[sys.argv.index('--rev') + 1]
    out = []
    say = out.append
    fails, pending = [], []

    def rec(p):
        return git_show(rev, REC + '/' + p)

    say(f'REV-IV decide at {rev}')
    # ---- kernel outputs
    lean = rec('lean/RevIV.lean')
    revout = rec('lean/RevIV.out')
    ax = {}
    for key, paths in OUTS.items():
        ax[key] = {}
        for p in paths:
            t = git_show(rev, p)
            if t is None:
                fails.append(f'missing output {p}')
                continue
            ax[key].update(axiom_lines(t))
    # (K)
    kprints = re.findall(r'^#print axioms (\S+)', lean, re.M)
    k_ok = True
    if FORBIDDEN.search(re.sub(r'#print axioms', '', lean)):
        k_ok = False
        fails.append('K: forbidden token in RevIV.lean')
    if re.search(r'\berror\b', revout):
        k_ok = False
        fails.append('K: error in RevIV.out')
    for n in kprints:
        a = ax['RevIV'].get(n)
        if a is None or not set(a) <= PERMITTED:
            k_ok = False
            fails.append(f'K: axiom line missing or not permitted for {n}')
    lines = lean.split('\n')
    if lines and lines[-1] == '':
        lines = lines[:-1]
    wt0 = next((i for i, l in enumerate(lines) if l.startswith('/-! ## W-T')), None)
    wt1 = next((i for i, l in enumerate(lines) if wt0 is not None and i > wt0 and l.startswith('end RevIV')), None)
    wt_lines = (wt1 - wt0) if wt0 is not None and wt1 is not None else 0
    counted = len(lines) - wt_lines
    if counted > LINE_CAP:
        k_ok = False
        fails.append(f'K: {counted} counted Lean lines exceed the cap {LINE_CAP}')
    say(f'K: {"green" if k_ok else "FAILED"}; {len(kprints)} axiom lines, all within '
        f'{sorted(PERMITTED)}; Lean lines {len(lines)} total, {wt_lines} in the W-T block, {counted} counted')
    # (S) and (X)
    for ctl, names in (('S', ['fwdRouted_toForward', 'fwdRoutedAtStorage_toForward', 'spec_I1', 'spec_I2']),
                       ('X', ['kc4_countermodel', 'kw_swap_countermodel', 'kw_collapse_countermodel',
                              'keq_countermodel', 'p1_six_fiInfty_w4'])):
        bad = [n for n in names if f'OIBridge.RevIV.{n}' not in kprints
               or not set(ax['RevIV'].get(f'OIBridge.RevIV.{n}', ['x'])) <= PERMITTED]
        if bad:
            fails.append(f'{ctl}: missing or unpermitted {bad}')
        say(f'{ctl}: {"green" if not bad else "FAILED"} ({", ".join(names)})')
    # ---- row table
    rows = []
    hdr = None
    for l in rec('comp/rows.tsv').split('\n'):
        if not l:
            continue
        f = l.split('\t')
        if hdr is None:
            hdr = f
            continue
        rows.append(dict(zip(hdr, f)))
    ids = {r['id'] for r in rows}
    fr_src = git_show(rev, FR_LEAN) or ''
    fr_res = git_show(rev, FR_RESULT) or ''
    fr_ok_axioms = 'Every line is within the permitted set' in fr_res
    census = git_show(rev, CENSUS) or ''
    census_names = set(re.findall(r'^(?:TYPED|CITED-USES) (\S+)', census, re.M))

    def check_witness(w):
        key, _, name = w.partition(':')
        if key in OUTS:
            full = name if name.startswith('OIBridge.') else None
            cands = [k for k in ax[key] if k == full or k.endswith('.' + name)]
            if not cands:
                return f'{w}: no axiom line in {key} output'
            if not all(set(ax[key][c]) <= PERMITTED for c in cands):
                return f'{w}: axioms not permitted'
            return None
        if key == 'REV-FR':
            if not re.search(r'^(theorem|lemma) ' + re.escape(name) + r'\b', fr_src, re.M):
                return f'{w}: not a theorem of the REV-FR module'
            return None if fr_ok_axioms else f'{w}: REV-FR axiom statement not found'
        if key == 'main':
            return None if ('OIBridge.' + name) in census_names else f'{w}: not in the REV-III census'
        return f'{w}: unknown witness source'

    wcount = 0
    by_class = {}
    for r in rows:
        if r['class'] not in CLASSES:
            fails.append(f"row {r['id']}: unknown class {r['class']}")
        by_class.setdefault(r['class'], []).append(r)
        for col in ('suff', 'nonG', 'sharp', 'other'):
            if r[col] == '-':
                continue
            for w in r[col].split(','):
                wcount += 1
                e = check_witness(w)
                if e:
                    fails.append(f"row {r['id']}: {e}")
        if r['class'] == 'C' and (r['suff'] == '-' or r['nonG'] == '-'):
            fails.append(f"row {r['id']}: class C without a sufficiency witness and a model with X and not G")
        if r['class'] == 'B' and r['need'] != 'G':
            fails.append(f"row {r['id']}: class B without need = G")
    say(f'Witnesses: {wcount} references checked; REV-FR read from its module and its stated axiom result')
    # ---- premise review
    prem = {}
    t = rec('comp/review_premise.tsv')
    if t:
        for l in t.split('\n'):
            f = l.split('\t')
            if len(f) >= 4 and not l.startswith('#'):
                prem[f[0]] = (f[1], f[2], f[3])
    for r in rows:
        p = r['pending']
        if p.startswith('premise:'):
            key = p.split(':', 1)[1]
            if key in prem and prem[key][0] == 'ACCEPT':
                r['class'], r['need'] = prem[key][1], prem[key][2]
                r['pending'] = '-'
    # ---- trace controls
    hits = rec('comp/trace_hits.out')
    asg = rec('comp/trace_assign.tsv')
    para = re.findall(r'^PARA (\S+)\t', hits, re.M)
    filecount = dict((m.group(1), int(m.group(2))) for m in re.finditer(r'^FILE (\S+) (\d+)$', hits, re.M))
    total = int(re.search(r'^HIT-PARAGRAPHS (\d+)', hits, re.M).group(1))
    per_file = {}
    for p in para:
        per_file[p.split('#')[0]] = per_file.get(p.split('#')[0], 0) + 1
    t1 = per_file == filecount and len(para) == total
    amap = {}
    dup = 0
    for l in asg.split('\n'):
        if not l or l.startswith('#'):
            continue
        f = l.split('\t')
        if f[0] in amap:
            dup += 1
        amap[f[0]] = f
    t1 = t1 and set(amap) == set(para) and dup == 0
    say(f"T1: {'green' if t1 else 'FAILED'}; {len(para)} hit paragraphs in {len(filecount)} files, "
        f"{len(amap)} assigned, {dup} duplicates")
    if not t1:
        fails.append('T1')
    bad4 = []
    for p, f in amap.items():
        eff = f[2]
        if eff.startswith(('N-', 'W0:')):
            continue
        m = re.match(r'^(Mi|S):(.+)$', eff)
        if not m or m.group(2) not in ids:
            bad4.append(p)
    t4 = not bad4
    say(f"T4: {'green' if t4 else 'FAILED'}; every effective assignment is N, W0, or Mi/S of an existing row"
        + (f'; unresolved {bad4[:5]}' if bad4 else ''))
    if not t4:
        fails.append('T4')
    ident = set(re.findall(r'^TYPED (\S+) \|.*cited=true', census, re.M)) | \
        set(re.findall(r'^CITED-USES (\S+) ', census, re.M))
    cmap = {}
    for l in rec('comp/census_map.tsv').split('\n'):
        if l and not l.startswith('#'):
            a, b = l.split('\t')
            cmap[a] = b
    miss2 = sorted(i for i in ident if i not in cmap or cmap[i] not in ids)
    t2 = not miss2
    say(f"T2: {'green' if t2 else 'FAILED'}; {len(ident)} census identifiers (TYPED cited, CITED-USES), "
        f"{len(ident) - len(miss2)} mapped to rows" + (f'; unmapped {miss2[:5]}' if miss2 else ''))
    if not t2:
        fails.append('T2')
    dep = git_show(REVDEP[0], REVDEP[1]) or ''
    sec = dep.split('## 2. Classified census', 1)[-1].split('## 3.', 1)[0]
    dep_ids = [norm_dep(m.group(1)) for m in re.finditer(r'^\| ([HR][0-9][^|]*?) \|', sec, re.M)]
    dmap = {}
    for l in rec('comp/revdep_map.tsv').split('\n'):
        if l and not l.startswith('#'):
            a, b = l.split('\t')
            dmap[norm_dep(a)] = b
    rowlayer = {r['id']: r['layer'] for r in rows}
    miss3 = []
    for d in dep_ids:
        tgt = dmap.get(d)
        if tgt is None:
            miss3.append(d)
            continue
        k = tgt.startswith('kernel:')
        rid = tgt.split(':', 1)[1] if k else tgt
        if rid not in ids or (k and 'kernel' not in ' '.join(r['layer'] for r in rows if r['id'] == rid)):
            miss3.append(d)
    t3 = len(dep_ids) == 54 and not miss3
    say(f"T3: {'green' if t3 else 'FAILED'}; {len(dep_ids)} REV-DEP section 2 rows, "
        f"{len(dep_ids) - len(miss3)} mapped" + (f'; unmapped {miss3}' if miss3 else ''))
    if not t3:
        fails.append('T3')
    nlist = [p for p in para if amap[p][2].startswith('N-')]
    sample = nlist[9::10]
    say(f'T5 sample: every tenth N assignment in file order, {len(sample)} of {len(nlist)}:')
    for p in sample:
        say(f'  {p}\t{amap[p][2]}')
    t5 = rec('comp/review_T5.tsv')
    if t5 is None:
        pending.append('T5: reviewer re-check of every tenth N assignment (no review_T5.tsv)')
        say('T5: pending (reviewer input absent)')
    else:
        bad5 = [l for l in t5.split('\n') if l and not l.startswith('#') and not l.endswith('\tOK')]
        say(f"T5: {'green' if not bad5 else 'FAILED'}")
        if bad5:
            fails.append('T5')
    revres = {}
    t = rec('comp/review_result.tsv')
    if t:
        for l in t.split('\n'):
            if l and not l.startswith('#'):
                a, b = l.split('\t')[:2]
                revres[a] = b
    if revres.get('P') == 'ACCEPT':
        say('P: green')
    else:
        pending.append('P: no predecessor verdict or Main statement contradicted (writer found none; reviewer confirmation absent)')
        say('P: pending (writer found no contradiction; reviewer input absent)')
    if revres.get('classes') != 'ACCEPT':
        pending.append('result review of the classes, witnesses and Group V/VI readings (no review_result.tsv)')
    # ---- tallies
    def cnt(c):
        return len([r for r in rows if r['class'] == c])
    xiii = len([r for r in rows if r['class'] == 'B' and r['source'] == '(xiii)'])
    say('')
    say(f'Rows: {len(rows)} (row-directions); ' + ', '.join(f'{c} {cnt(c)}' for c in ['A', 'A_X', 'B', 'C', 'D', 'O', 'U']))
    say(f'B rows with source (xiii): {xiii}')
    for g in ['REV-III', 'I', 'II', 'III', 'III-DEP', 'IV-S', 'V', 'VI']:
        gr = [r for r in rows if r['group'] == g]
        say(f'  group {g}: ' + ', '.join(f"{c} {len([r for r in gr if r['class'] == c])}"
                                        for c in ['A', 'A_X', 'B', 'C', 'D', 'O', 'U']
                                        if any(r['class'] == c for r in gr)))
    urows = [r for r in rows if r['class'] == 'U']
    orows = [r for r in rows if r['class'] == 'O']
    say('')
    say('Blocking items:')
    for r in urows:
        say(f"  U  {r['id']} [{r['dir']}] pending {r['pending']}: {r['note']}")
    for r in orows:
        sc = revres.get('scope:' + r['id'])
        if sc is None:
            pending.append(f"O row {r['id']}: scope of the observational claim undetermined")
        say(f"  O  {r['id']} forcing {'undetermined' if sc is None else sc}: {r['need']}")
    for p in pending:
        say(f'  pending: {p}')
    for f in fails:
        say(f'  FAILED: {f}')
    say('')
    if fails:
        say('OUTCOME: void (a control failed); no verdict rendered')
        code = 2
    elif pending:
        say('OUTCOME: not rendered; controls pending (see blocking items). No verdict text is generated.')
        code = 0
    else:
        anyA = cnt('A') > 0
        forced = {r['id']: revres['scope:' + r['id']] for r in orows}
        if anyA or any(v == 'G' for v in forced.values()):
            say('OUTCOME: RECOMMEND-KEEP')
        elif urows or not all(revres.get(k) == 'ACCEPT' for k in ('layer0-a', 'layer0-b', 'layer0-c')):
            say('OUTCOME: INCOMPLETE')
        elif cnt('A_X') or any(v not in ('G0', 'none') for v in forced.values()):
            say('OUTCOME: RECOMMEND-WEAKEN-TO-X with X = ' + ', '.join(sorted(set(forced.values()))))
        else:
            say('OUTCOME: RECOMMEND-RETIRE')
        say(f'B rows with source (xiii): {xiii}')
        code = 0
    print('\n'.join(out))
    return code


if __name__ == '__main__':
    sys.exit(main())
