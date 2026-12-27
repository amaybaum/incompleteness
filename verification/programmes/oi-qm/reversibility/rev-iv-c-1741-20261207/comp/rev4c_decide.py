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
suffices. Inputs from the reviews, read when present at that commit:
    comp/review_premise.tsv   premise<TAB>VALIDATED|VALIDATED-NARROWER|NOT-VALIDATED<TAB>scope
                              (a witness `premise:<id>` holds iff the verdict is VALIDATED or VALIDATED-NARROWER)
    comp/review_T5.tsv        offset<TAB>k<TAB>commit   the reviewer's sample: every tenth N assignment from position k in the trace at commit (default: the commit checked)
                              recheck<TAB>file      a file sent to re-check by a misassignment
                              paragraph<TAB>OK|MISASSIGNED
                              a MISASSIGNED paragraph that is no longer N at the commit checked counts as corrected; its file goes to re-check
    comp/review_result.tsv    item<TAB>ACCEPT|REJECT   (items: P, classes, layer0-a, layer0-b, layer0-c, weaken-P2,
                              implies:<X>=><Y> for an implication between menu conditions the reviewer accepts)

T5's file-wide re-check (plan section 7): every N assignment in a file sent to re-check needs its own OK line.
The files sent by the first T5 sample (TRIGGERED below) stay in that set; a FULL paragraph is covered by an
OK line on itself or on its chapter mirror. The decision rule of plan section 8 is the function `decide`;
`rev4_decide_test.py` exercises each of its branches.
"""
import re
import subprocess
import sys

REC = 'verification/programmes/oi-qm/reversibility/rev-iv-1741-20261207'
RECC = 'verification/programmes/oi-qm/reversibility/rev-iv-c-1741-20261207'  # REV-IV-C change (1)
REVIV_AT = 'c9db9687c1398a37bf44222075cdf6e8b1502bf3'  # REV-IV-C change (1)
OWN = ('comp/rows.tsv', 'comp/review_result.tsv', 'comp/review_premise.tsv', 'comp/review_T5.tsv')  # change (1)
PRE = 'verification/programmes/oi-qm/reversibility'
REVDEP = ('6555041d15499d4b73f5cf20cab097211e95c652',
          'verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md')
OUTS = {
    'RevIV': [REC + '/lean/RevIV.out'],
    'REV-IV-C': [RECC + '/lean/RevIVC.out'],  # REV-IV-C change (2)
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
FULL = 'book/The-Incompleteness-of-Observation-FULL.md'
# files sent to re-check by the first T5 sample (result review of 728e5eba, RESULT section 11)
TRIGGERED = ['papers/Main.md', 'papers/Introduction.md', 'papers/Structure.md', 'book/ch02-substratum.md',
             'book/ch18-beyond.md', FULL]
# implications between menu conditions with their kernel witnesses (plan section 3); reflexive and
# transitive closure is taken; an implication the reviewer accepts is added from review_result.tsv
IMPLIES = [
    ('G', 'W2s', 'REV-MIN:returnsOnSupport_of_bijective'),
    ('W2s', 'FI-inf', 'REV-MIN:fiInfty_of_returnsOnSupport'),
    ('W2s', 'W4', 'REV-MIN:w4_of_returnsOnSupport'),
    ('G', 'NR', 'REV-OBS:nr_of_bijective'),
    ('NR', 'FI-inf', 'REV-OBS:fiInfty_w4_of_nr'),
    ('NR', 'W4', 'REV-OBS:fiInfty_w4_of_nr'),
]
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


def atoms(cond):
    """A condition as a set of menu atoms: 'FI-inf + W4' -> {'FI-inf', 'W4'}."""
    return frozenset(a.strip() for a in re.split(r'\+|∧|\band\b', cond) if a.strip())


def closure(edges):
    imp = set(edges)
    while True:
        new = {(a, d) for (a, b) in imp for (c, d) in imp if b == c} - imp
        if not new:
            return imp
        imp |= new


def implies(x, y, imp):
    """x implies y (conjunctions of atoms): every atom of y is implied by some atom of x."""
    key = ' + '.join(sorted(x))
    return all(any(a == b or (a, b) in imp for a in x) or (key, b) in imp for b in y)


def decide(rows, failed, pending, revres, edges):
    """Plan section 8. rows: dicts with class, need; O rows carry their forced condition in need.
    failed / pending: lists of control items. revres: review items. edges: (X, Y) implications with a
    checked witness. Returns the outcome line."""
    if failed:
        return 'OUTCOME: void (a control failed); no verdict rendered'
    if pending:
        return 'OUTCOME: not rendered; controls pending (see blocking items). No verdict text is generated.'
    cls = [r['class'] for r in rows]
    forced = [atoms(r['need']) for r in rows if r['class'] == 'O']
    if 'A' in cls or any('G' in f for f in forced):
        return 'OUTCOME: RECOMMEND-KEEP'
    urows = [r for r in rows if r['class'] == 'U']
    lay = [k for k in ('layer0-a', 'layer0-b', 'layer0-c') if revres.get(k) != 'ACCEPT']
    if urows or lay:
        why = [f"U row {r['id']}" for r in urows] + [f'Layer-0 {k[-1]} not passed' for k in lay]
        return 'OUTCOME: INCOMPLETE (' + '; '.join(why) + ')'
    xs = sorted({atoms(r['need']) for r in rows if r['class'] == 'A_X'} |
                {f for f in forced if f - {'G0', 'none'}}, key=lambda c: sorted(c))
    if not xs:
        return 'OUTCOME: RECOMMEND-RETIRE'
    imp = closure(edges)
    name = lambda c: ' + '.join(sorted(c))
    top = [x for x in xs if all(implies(x, y, imp) for y in xs)]
    if not top:
        return ('OUTCOME: INCOMPLETE (no condition among ' + '; '.join(name(x) for x in xs)
                + ' is established to imply the others)')
    x = top[0]
    if implies(frozenset({'G'}), x, imp):
        return (f'OUTCOME: RECOMMEND-WEAKEN-TO-X with X = {name(x)} (strict logical weakening of (iii), '
                'G => X by the stated witnesses; Layer-0 (b) is the empirical-content accounting)')
    if revres.get('weaken-P2') == 'ACCEPT':
        return f'OUTCOME: RECOMMEND-WEAKEN-TO-X with X = {name(x)} (independent condition; qualifying P2 recorded)'
    return f'OUTCOME: INCOMPLETE (X = {name(x)} is not shown implied by G and no qualifying P2 candidate)'


def t5_status(t5, nlist, mirror, sample_nlist=None):
    """T5 from review_T5.tsv. nlist: N paragraphs in file order. mirror: paragraph -> chapter mirror.
    Returns (state, lines) with state 'green', 'failed' or 'pending'."""
    if t5 is None:
        return 'pending', ['T5: pending (reviewer input absent; the reviewer draws the sample)']
    ok, bad, files, offset = set(), [], set(TRIGGERED), None
    for l in t5.split('\n'):
        if not l or l.startswith('#'):
            continue
        f = l.split('\t')
        if f[0] == 'offset':
            offset = int(f[1])  # optional third field: the commit the sample was drawn at (read in main)
        elif f[0] == 'recheck':
            files.add(f[1])
        elif f[1] == 'OK':
            ok.add(f[0])
        else:
            bad.append(f[0])
    nset = set(nlist)
    open_bad = [p for p in bad if p in nset]          # misassigned and still N at this commit
    fixed = set(bad) - set(open_bad)                  # misassigned and since reassigned
    files |= {p.split('#')[0] for p in bad}           # plan section 7: the file goes to re-check
    if FULL in files:
        files |= {mirror[p].split('#')[0] for p in nlist if p.startswith(FULL + '#') and p in mirror}
    covered = lambda p: p in ok or mirror.get(p) in ok or p in fixed
    lines = []
    if open_bad:
        return 'failed', [f'T5: FAILED; misassigned and not corrected {open_bad}']
    if offset is None:
        return 'pending', ['T5: pending (no sample offset recorded by the reviewer)']
    sample = [p for p in (sample_nlist or nlist)[offset::10] if p in nset]
    if fixed:
        lines.append(f'T5: {len(fixed)} misassignments recorded and corrected: {sorted(fixed)}')
    miss_s = [p for p in sample if not covered(p)]
    miss_f = [p for p in nlist if p.split('#')[0] in files and not covered(p)]
    lines.append(f'T5 sample: offset {offset}, {len(sample)} of {len(nlist)}; {len(sample) - len(miss_s)} checked')
    lines.append(f'T5 file re-check: {len(files)} files, {len([p for p in nlist if p.split("#")[0] in files])} '
                 f'N assignments, {len([p for p in nlist if p.split("#")[0] in files]) - len(miss_f)} checked')
    if miss_s or miss_f:
        return 'pending', lines + [f'T5: pending ({len(miss_s)} sample and {len(miss_f)} re-check paragraphs unchecked)']
    return 'green', lines + ['T5: green']


def p_status(revres):
    """Control (P) from review_result.tsv: ACCEPT green, REJECT failed (a plan section 10 stop), else pending."""
    return {'ACCEPT': 'green', 'REJECT': 'failed'}.get(revres.get('P'), 'pending')


def nlist_at(rev):
    """The effective N assignments in file order in the record at commit `rev`."""
    hits = git_show(rev, REC + '/comp/trace_hits.out') or ''
    asg = git_show(rev, REC + '/comp/trace_assign.tsv') or ''
    para = re.findall(r'^PARA (\S+)\t', hits, re.M)
    amap = {l.split('\t')[0]: l.split('\t') for l in asg.split('\n') if l and not l.startswith('#')}
    return [p for p in para if p in amap and amap[p][2].startswith('N-')]


def main():
    rev = 'HEAD'
    if '--rev' in sys.argv:
        rev = sys.argv[sys.argv.index('--rev') + 1]
    out = []
    say = out.append
    fails, pending = [], []

    def rec(p):  # REV-IV-C change (1): own rows and review files, the rest from REV-IV at REVIV_AT
        if p in OWN:
            t = git_show(rev, RECC + '/' + p)
            if t is not None or p in ('comp/rows.tsv', 'comp/review_result.tsv'):
                return t
        return git_show(REVIV_AT, REC + '/' + p)

    say(f'REV-IV decide at {rev}')
    # ---- kernel outputs
    lean = rec('lean/RevIV.lean')
    revout = rec('lean/RevIV.out')
    ax = {}
    for key, paths in OUTS.items():
        ax[key] = {}
        for p in paths:
            t = git_show(REVIV_AT if p.startswith(REC + '/') else rev, p)  # change (1)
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
    # REV-IV-C change (3): the (K) checks on this unit's Lean file, with the line cap of its plan section 7
    leanc = git_show(rev, RECC + '/lean/RevIVC.lean') or ''
    outc = git_show(rev, RECC + '/lean/RevIVC.out') or ''
    kprintsc = re.findall(r'^#print axioms (\S+)', leanc, re.M)
    kc_ok = bool(leanc) and bool(outc)
    if FORBIDDEN.search(re.sub(r'#print axioms', '', leanc)):
        kc_ok = False
        fails.append('K: forbidden token in RevIVC.lean')
    if re.search(r'\berror\b', outc):
        kc_ok = False
        fails.append('K: error in RevIVC.out')
    for n in kprintsc:
        full = n if n.startswith('OIBridge.') else 'OIBridge.RevIVC.' + n
        a = ax['REV-IV-C'].get(full)
        if a is None or not set(a) <= PERMITTED:
            kc_ok = False
            fails.append(f'K: axiom line missing or not permitted for {n} (RevIVC)')
    linesc = leanc.split('\n')
    if linesc and linesc[-1] == '':
        linesc = linesc[:-1]
    if len(linesc) > 750:
        kc_ok = False
        fails.append(f'K: {len(linesc)} Lean lines in RevIVC.lean exceed the cap 750')
    say(f'K (RevIVC): {"green" if kc_ok else "FAILED"}; {len(kprintsc)} axiom lines; Lean lines {len(linesc)}')
    # (S) and (X)
    for ctl, names in (('S', ['fwdRouted_toForward', 'fwdRoutedAtStorage_toForward', 'spec_I1', 'spec_I2',
                              # REV-IV-C change (4)
                              'RevIVC.mx_spec_bijective', 'RevIVC.fvb_of_injective', 'RevIVC.fwdFamily_equiv',
                              'RevIVC.fwdOrbit_equiv', 'RevIVC.spec_bounded_gap', 'RevIVC.spec_reviving',
                              'RevIVC.spec_pIndivisible']),
                       ('X', ['kc4_countermodel', 'kw_swap_countermodel', 'kw_collapse_countermodel',
                              'keq_countermodel', 'p1_six_fiInfty_w4',
                              # REV-IV-C change (4)
                              'RevIVC.mx_countermodel', 'RevIVC.bd_fvb_model', 'RevIVC.bd1_countermodel',
                              'RevIVC.bd2_countermodel', 'RevIVC.rigid_model', 'RevIVC.rigid_g0_countermodel'])):
        bad = [n for n in names if (f'OIBridge.RevIV.{n}' not in kprints
               or not set(ax['RevIV'].get(f'OIBridge.RevIV.{n}', ['x'])) <= PERMITTED)
               if not n.startswith('RevIVC.')] + \
              [n for n in names if n.startswith('RevIVC.') and (n[len('RevIVC.'):] not in kprintsc
               or not set(ax['REV-IV-C'].get(f'OIBridge.{n}', ['x'])) <= PERMITTED)]  # change (4)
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

    prem = {}
    for l in (rec('comp/review_premise.tsv') or '').split('\n'):
        f = l.split('\t')
        if len(f) >= 2 and not l.startswith('#'):
            prem[f[0]] = f[1]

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
        if key == 'premise':
            v = prem.get(name)
            return None if v in ('VALIDATED', 'VALIDATED-NARROWER') else f'{w}: premise verdict {v}'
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
    say(f'Witnesses: {wcount} references checked; REV-FR read from its module and its stated axiom result; '
        f'premise witnesses against comp/review_premise.tsv ({len(prem)} verdicts)')
    edges = []
    for a, b, w in IMPLIES:
        e = check_witness(w)
        if e:
            fails.append(f'implication {a} => {b}: {e}')
        else:
            edges.append((a, b))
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
    mirror = {p: f[3] for p, f in amap.items() if len(f) > 3 and f[3] != '-'}
    t5txt = rec('comp/review_T5.tsv')
    sbase = None
    for l in (t5txt or '').split('\n'):
        f = l.split('\t')
        if f[0] == 'offset' and len(f) > 2 and f[2]:
            sbase = f[2]
    st5, l5 = t5_status(t5txt, nlist, mirror, nlist_at(sbase) if sbase else None)
    for l in l5:
        say(l)
    if st5 == 'failed':
        fails.append('T5')
    elif st5 == 'pending':
        pending.append('T5: fresh sample and file-wide re-check by the result reviewer')
    revres = {}
    t = rec('comp/review_result.tsv')
    if t:
        for l in t.split('\n'):
            if l and not l.startswith('#'):
                a, b = l.split('\t')[:2]
                revres[a] = b
    for k, v in revres.items():
        if k.startswith('implies:') and v == 'ACCEPT':
            x, y = k[len('implies:'):].split('=>')
            edges.append((x.strip(), y.strip()))
    sp = p_status(revres)
    if sp == 'green':
        say('P: green')
    elif sp == 'failed':
        fails.append('P: a predecessor verdict or Main statement is contradicted (plan section 10 stop)')
        say('P: FAILED')
    else:
        pending.append('P: no predecessor verdict or Main statement contradicted (writer found none; reviewer confirmation absent)')
        say('P: pending (writer found no contradiction; reviewer input absent)')
    if revres.get('classes') != 'ACCEPT':
        pending.append('result review of the classes, witnesses and Group V/VI readings (not accepted in review_result.tsv)')
    if revres.get('classes-U') != 'ACCEPT':  # REV-IV-C change (5)
        pending.append('result review of the three REV-IV-C classes (classes-U not accepted in review_result.tsv)')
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
        say(f"  O  {r['id']} forces {r['need']}: {r['note']}")
    for p in pending:
        say(f'  pending: {p}')
    for f in fails:
        say(f'  FAILED: {f}')
    say('')
    say(decide(rows, fails, pending, revres, edges))
    if not fails and not pending:
        say(f'B rows with source (xiii): {xiii}')
    code = 2 if fails else 0
    print('\n'.join(out))
    return code


if __name__ == '__main__':
    sys.exit(main())
