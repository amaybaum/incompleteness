"""Controls of design r6 amendment 3 (general multi-path reconciliation) on the engine's neutral in-memory trees:
RECON-MULTI, RECON-ENUM, RECON-CORPUS, RECON-CONFLICT, RECON-CATEGORY, RECON-SCI, RECON-BLOCK, RECON-TRIAL and
RECON-OVERLAP and RECON-RETAINED.

Each case is one in-process op C main-role stage (engine/execution.py) over commits built in memory: the pin H, a
candidate X carrying the ledger's splices, a main commit M, and reconciliation records drafted by the engine from those
objects (oi-reconciliation/2) with the writer's scientific effect. The stage's items, side changes and dispositions are
retained as the case's result. Cases the tool revision cannot evaluate yet are not built and are named in the record;
their rows record FAIL.
"""
import base64
import json
import copy
from types import SimpleNamespace

from ledger_coverage.engine import controls_engine as ce, execution as exmod, reconcile as rcmod, schema, util
from ledger_coverage.engine import rules as rulemod
from ledger_coverage.engine import pipeline as pl
from ledger_coverage.engine.gitobj import Overlay
from ledger_coverage.adapters import control_records

EFFECT = {'conclusions': 'none', 'assessment': 'control fixture: the change on main touches no planned edit',
          'method': 'control: every condition recomputed from git objects', 'verdict': 'no-effect'}
A = ce.doc_path            # notes/a.md, ledgered
B = ce.other_path          # notes/b.md, ledgered
C_PATH = 'notes/c.md'      # a corpus path the ledger does not list
B_TEXT = ('# heading two\n\nzero row one stands here.\n\nomega row two stands here.\n\nfinal row three.\n')
C_TEXT = '# heading three\n\nplain corpus text.\n'


class World:
    def __init__(self, a_text=ce.base_text, b_text=B_TEXT, two=True, three=False, earlier=None, extra=None,
                 sites=None, splice=('beta line two', 'beta line second'), mirror=False):
        self.w = ce.World(earlier if earlier is not None else a_text, sites=sites,
                          extra=dict({B: b_text.encode(), C_PATH: C_TEXT.encode()}, **(extra or {})))
        self.repo = self.w.repo
        self.H = self.w.pin if earlier is None else self.w.child(self.w.pin, a_text, subject='scientific base')
        self.a_text, self.b_text = a_text, b_text
        sa = a_text.index(splice[0])
        sps = [(A, sa, sa + len(splice[0]), splice[1])]
        if two:
            sb = b_text.index('omega row two')
            sps.append((B, sb, sb + len('omega row two'), 'omega row second'))
        if mirror:
            # B mirrors A's splice: the same old and new bytes in B's copy of the line (R6.PIPE.12, `mirror_of`)
            sb = b_text.index(splice[0])
            sps.append((B, sb, sb + len(splice[0]), splice[1]))
        if three:
            sc = C_TEXT.index('plain corpus')
            sps.append((C_PATH, sc, sc + len('plain corpus'), 'plain ledgered'))
        self.led = ce.ledger(self.H, sps, self.repo)
        if mirror:
            self.led['mirrors'] = [{'id': 'S2', 'mirror_of': 'S1'}]
        # the ledger's edit list: one entry per splice, so a scientific effect can name an edit id
        self.led['raw']['edits'] = [{'id': s['id'], 'file': s['file'], 'new': s['new']} for s in self.led['splices']]
        ch = {}
        for sp in self.led['splices']:
            data = self.repo.read(self.H, sp['file'])
            ch[sp['file']] = data[:sp['start']] + sp['new_bytes'] + data[sp['end']:]
        self.X = self.repo.derive(self.H, ch, parents=[self.H], subject='candidate')
        self.ctx = self.w.ctx()

    def main(self, changes):
        ch = {}
        for path, (old, new) in changes.items():
            data = self.repo.read(self.H, path).decode()
            assert old in data, (path, old)
            ch[path] = data.replace(old, new, 1).encode()
        return self.repo.derive(self.H, ch, parents=[self.H], subject='main')

    def record(self, M, path, effect=None):
        return rcmod.draft(self.repo, self.ctx, self.H, M, self.X, self.led, path,
                           scientific_effect=copy.deepcopy(effect or EFFECT))

    def record_resolved(self, M, path, resolutions, effect):
        return rcmod.draft(self.repo, self.ctx, self.H, M, self.X, self.led, path,
                           scientific_effect=copy.deepcopy(effect), resolutions=resolutions)

    def retain(self, text, line):
        site = '%s:%d@%s' % (A, line, self.w.pin[:8])
        self.ctx.sitemap['sites'].append({'site_id': site, 'file': A, 'pin_line': line})
        self.led['retained'] = [{'id': 'retained-fixture', 'site_ref': site, 'file': A, 'text': text, 'identity': True}]

    def coverage(self, ctx=None, context_adj=(), hp=()):
        """Op B's coverage run at X over the ledgered segment H..X (sec. 4), preceded, when the pin is earlier than
        H, by the HP segment pin..H whose one commit H is its pinned merge; context and HP adjudications given as
        entries."""
        ctx = ctx or self.ctx
        segs = [ce.seg(self.H, self.X, 'ledgered', ledger=self.led)]
        if self.H != self.w.pin:
            segs.insert(0, ce.seg(self.w.pin, self.H, 'hp', chain=[self.H], parent_of={self.H: self.w.pin},
                                  merges={self.H}, obligation='HP'))
        return pl.Coverage(ctx, self.X, segs, None, {'context': list(context_adj), 'hp': list(hp)}, []).run()

    def seg_name(self):
        return '%s..%s' % (self.H[:8], self.X[:8])

    def stage(self, M, records, cap, label, hit_records=(), ctx=None, pin_rules=None, coverage=None):
        refs = []
        for i, r in enumerate(records):
            r = dict(r, _ref={'path': 'records/r%d.json' % i, 'blob_sha256': util.sha256(util.canonical(r))})
            refs.append(r)
        ctx = ctx or self.ctx
        e = exmod.Execution(ctx, self.H, self.X, self.led, None, M, None, None, [], refs)
        e.candidate()
        if pin_rules is not None:
            e.pins(pin_rules)
        e.main_role(set(self.led['files']) | set(ctx.corpus(M)))
        # R6.RECON.23: the reconciled-state trial over the in-memory landing, with the neutral tree profiles
        trial = exmod.trial(e, [p for p in ctx.profiles.values() if p.kind == 'review' and p.applies_to == 'tree'],
                            [p for p in ctx.profiles.values() if p.kind == 'deny' and p.applies_to == 'tree'],
                            hit_records, pin_rules, coverage)
        have = {i['fingerprint'] for i in e.items}
        if coverage is not None:
            have |= {i['fingerprint'] for i in coverage.items}
        items = list(e.items) + [i for i in e.trial_items if i.get('tree') == 'landing' or i['fingerprint'] not in have]
        doc = control_records.stage_doc(items, operation='execution', side_changes=e.side_changes,
                                        dispositions=e.dispositions, reconciled_state_trial=trial)
        cap.rec.capture_doc('op C main role (recon_controls.py): %s' % label, doc)
        return doc


def failed(doc, path):
    return sorted({c for x in doc.get('side_changes') or [] if x.get('path') == path
                   for ev in x.get('record_conditions') or [] for c in ev.get('failed') or []})


def disp(doc, path):
    return next((d for d in doc.get('dispositions') or [] if d.get('path') == path), None)


def classes(doc):
    return sorted({i['class'] for i in doc.get('items') or []})


def name_last(cap, case, **bindings):
    cap.rec.name_last(case, bindings=bindings)


def landing_controls(cap):
    """Run the six exact R6.TREE.12–13 fixtures through the builder and landing checker."""
    out = cap.result_map()
    path = 'p.md'
    base = b'alpha\nbeta\ngamma\n'
    old, replacement = b'beta\n', b'BETA\n'
    start = base.index(old)
    edited = base[:start] + replacement + base[start + len(old):]
    added = base + b'delta\n'
    moved = old + base[:start] + base[start + len(old):]
    extra = 'landing-extra-change'
    conflict = 'landing-conflict-unresolved'
    fixtures = (
        ('neither side changed', base, base, base, extra),
        ('only X/C changed', edited, base, edited, extra),
        ('only M changed', base, added, added, 'landing-drops-main-change'),
        ('both changed to equal blobs', edited, edited, edited, extra),
        ('both changed to different blobs, ledgered path (a line prepended on M)',
         edited, b'zero\n' + base, b'zero\n' + edited, conflict),
        ('both changed to different blobs, ledgered path (the spliced line moved on M)',
         edited, moved, replacement + moved[len(old):], conflict),
    )
    clean_case = 'landing check of L carrying exactly that blob'
    duplicate_case = 'M carrying the splice\'s old bytes twice (M[p.md] = "beta\\nalpha\\nbeta\\ngamma\\n"): no composition exists, any L'
    for index, (label, candidate, main, expected, adverse_class) in enumerate(fixtures, 1):
        repo = Overlay()
        H = repo.add_commit({path: base}, [], 'landing base')
        C = repo.add_commit({path: candidate}, [H], 'landing candidate')
        M = repo.add_commit({path: main}, [H], 'landing main')
        led = ce.ledger(H, [(path, start, start + len(old), replacement.decode())], repo)
        sp = led['splices'][0]
        splice = {k: sp[k] for k in ('id', 'start', 'end', 'old_sha256', 'new_sha256')}

        def retain(case, main_id, landing, builder=False, refusal=None):
            items, compositions = [], []
            if not builder:
                execution = exmod.Execution(SimpleNamespace(repo=repo), H, C, led, M=main_id, L=landing, C=C)
                execution.landing()
                items, compositions = execution.items, execution.compositions
            fixture = {'path': path, 'H': repo.read(H, path).decode(), 'C': repo.read(C, path).decode(),
                       'M': repo.read(main_id, path).decode(), 'splices': [splice]}
            cap.rec.capture_doc(
                'landing builder' if builder else 'execution landing checker',
                control_records.stage_doc(
                    items, operation='compose_landing' if builder else 'execution.landing', fixture=fixture,
                    splice_bytes=sp['new_bytes'].decode(), roles={'H': H, 'C': C, 'M': main_id, 'L': landing},
                    landing={'bytes': repo.read(landing, path).decode(), 'parents': repo.parents(landing),
                             'git_blob': repo.blob_id(landing, path), 'mode': repo.mode(landing, path)},
                    landing_compositions=compositions, builder_refusal=refusal),
                case=case)
            return items

        built = exmod.compose_landing(repo, H, M, C, led, repo)
        retain('builder: the landing blob of p.md composed from the fixture (%s)' % label, M, built, builder=True)
        clean = retain(clean_case, M, built)
        wrong = expected[:-1] + b'!' if index <= 4 else expected.replace(replacement, b'BETB\n')
        mutant = repo.derive(M, {path: wrong}, parents=[M, C], subject='adverse landing')
        text = wrong.decode().replace('\n', '\\n')
        adverse = retain('landing check of L carrying that blob with one byte changed (%s)' % text, M, mutant)
        passed = (repo.read(built, path) == expected and not clean and
                  [(i['subject'], i['class']) for i in adverse] == [(path, adverse_class)])
        if index == 5:
            twice = repo.add_commit({path: old + base}, [H], 'landing main')
            refusal = None
            try:
                exmod.compose_landing(repo, H, twice, C, led, repo)
            except ValueError as exc:
                refusal = str(exc)
            L = repo.derive(twice, {path: candidate}, parents=[twice, C], subject='adverse landing')
            bad = retain(duplicate_case, twice, L, refusal=refusal)
            passed = passed and refusal is not None and [(i['subject'], i['class']) for i in bad] == [(path, conflict)]
        out['LC-%d' % index] = passed
    return out


def recon_controls(cap):
    out = cap.result_map()
    w = World()
    M = w.main({A: ('epsilon closing line.', 'epsilon closing line, edited on main.'),
                B: ('final row three.', 'final row three, edited on main.')})
    ra, rb = w.record(M, A), w.record(M, B)

    # RECON-MULTI
    d1 = w.stage(M, [ra, rb], cap, 'two records')
    name_last(cap, MULTI[0])
    one = dict(ra, paths=ra['paths'] + rb['paths'])
    d2 = w.stage(M, [one], cap, 'one record with two entries')
    name_last(cap, MULTI[1])
    d3 = w.stage(M, [ra], cap, 'second record removed')
    name_last(cap, MULTI[2])
    rb_bad = copy.deepcopy(rb)
    rb_bad['paths'][0]['m'] = '0' * 40
    d4 = w.stage(M, [ra, rb_bad], cap, 'second record failing RC2')
    name_last(cap, MULTI[3])
    M5 = w.repo.derive(M, {'misc/unclassified.txt': b'side\n'}, parents=[M], subject='unclassified side change')
    ra5, rb5 = w.record(M5, A), w.record(M5, B)
    d5 = w.stage(M5, [ra5, rb5], cap, 'unclassified non-corpus path')
    name_last(cap, MULTI[4])
    ok = not ({'base-drift', 'record-invalid'} & set(classes(d1) + classes(d2))) and \
        'RC10' in failed(d3, A) and 'base-drift' in classes(d3) and \
        'RC2' in failed(d4, B) and 'RC10' in failed(d4, A) and 'RC11' in failed(d5, A)
    out['RECON-MULTI'] = ok
    out['_RECON-MULTI'] = [classes(d) for d in (d1, d2, d3, d4, d5)]

    # RECON-ENUM
    w3 = World(three=True)
    M3 = w3.main({A: ('epsilon closing line.', 'epsilon edited.'), B: ('final row three.', 'final edited.'),
                  C_PATH: ('# heading three', '# heading three, edited')})
    r3a, r3b = w3.record(M3, A), w3.record(M3, B)
    e1 = w3.stage(M3, [r3a, r3b], cap, 'three drifted paths, two covered')
    name_last(cap, ENUM[0], uncovered_path=C_PATH)
    paths = sorted(d['path'] for d in e1['dispositions'])
    missing = dict(e1, dispositions=[d for d in e1['dispositions'] if d['path'] != C_PATH])
    extra = dict(e1, dispositions=e1['dispositions'] + [{'path': 'notes/unchanged.md', 'disposition': 'reconciled'}])
    p1, p2 = schema.disposition_problems(missing), schema.disposition_problems(extra)
    # case 5: an entry whose failed is a flat list of condition names, and one whose record is missing (R6.RECON.36)
    flat = copy.deepcopy(e1)
    flat['dispositions'][0]['failed'] = ['RC10']
    no_record = copy.deepcopy(e1)
    no_record['dispositions'][0].pop('record')
    p5 = sorted(set(schema.recon36_problems(flat)) | set(schema.recon36_problems(no_record)))
    p5_each = [schema.recon36_problems(flat), schema.recon36_problems(no_record)]
    for case, probs in ((ENUM[1], p1), (ENUM[2], p2), (ENUM[4], p5)):
        cap.rec.capture_doc('schema check of a mutated result (recon_controls.py)',
                            {'operation': 'schema check', 'schema_errors': probs, 'exit_status': None},
                            case=case, attested={'outcome': 'PREDICATE', 'schema_errors': probs})
    # amendment 12 E2: the two locally valid entries fail RC10 (their records' runs differ from this run), so all three
    # paths are base-drift; each covered path's `failed` names its covering record, the uncovered path's no record
    kinds = sorted((d['path'], d['disposition'], d.get('record'), json.dumps(d.get('failed'), sort_keys=True))
                   for d in e1['dispositions'])
    ref = {A: {'path': 'records/r0.json', 'blob_sha256': util.sha256(util.canonical(r3a))},
           B: {'path': 'records/r1.json', 'blob_sha256': util.sha256(util.canonical(r3b))}}

    def covered(d):
        f = d.get('failed')
        return d.get('record') is None and isinstance(f, list) and len(f) == 1 and isinstance(f[0], dict) and \
            f[0].get('record') == ref[d['path']] and 'RC10' in (f[0].get('conditions') or [])

    by_path = {d.get('path'): d for d in e1['dispositions']}
    listed_ok = len(e1['dispositions']) == 3 and sorted(by_path) == sorted([A, B, C_PATH]) and \
        all(d.get('disposition') == 'base-drift' for d in e1['dispositions']) and \
        covered(by_path[A]) and covered(by_path[B]) and by_path[C_PATH].get('record') is None and \
        by_path[C_PATH].get('failed') == [{'record': None, 'conditions': ['no-record']}]
    ok = not ENUM_NOT_BUILT and listed_ok and 'missing disposition' in p1 and 'disposition for an unchanged path' in p2 and \
        all(x == ['dispositions entry not of the R6.RECON.36 form'] for x in p5_each) and \
        not schema.recon36_problems(e1)
    cap.attest(ENUM[0], {'equals': ENUM_EQUALS} if listed_ok else {})
    out['RECON-ENUM'] = ok
    out['_RECON-ENUM'] = {'dispositions': kinds, 'missing': p1, 'extra': p2, 'flat_or_no_record': p5_each,
                          'not_built': [ENUM_NOT_BUILT]}

    # RECON-CORPUS
    w4 = World()
    M4 = w4.main({C_PATH: ('plain corpus text.', 'plain corpus text, edited on main.')})
    rc_ = w4.record(M4, C_PATH)
    c1 = w4.stage(M4, [rc_], cap, 'corpus entry')
    name_last(cap, CORPUS[0])
    res = [c1]
    for case, mut in ((CORPUS[1], lambda e: e.update(l='0' * 40)), (CORPUS[2], lambda e: e.update(x='0' * 40)),
                      (CORPUS[3], lambda e: e['ledger_binding'].update(files_entry_sha256='0' * 64))):
        r2 = copy.deepcopy(rc_)
        mut(r2['paths'][0])
        res.append(w4.stage(M4, [r2], cap, case))
        name_last(cap, case)
    res.append(w4.stage(M4, [], cap, 'no record'))
    name_last(cap, CORPUS[4])
    ok = not ({'base-drift', 'record-invalid'} & set(classes(c1))) and 'RC7' in failed(res[1], C_PATH) and \
        'RC8' in failed(res[2], C_PATH) and 'RC13' in failed(res[3], C_PATH) and 'base-drift' in classes(res[4])
    out['RECON-CORPUS'] = ok
    out['_RECON-CORPUS'] = [failed(d, C_PATH) for d in res]

    # RECON-CONFLICT
    w5 = World(two=False)
    w5.retain('alpha line one', 3)
    restored_M = w5.main({A: ('epsilon closing line.', 'epsilon closing line, edited on main.')})
    base_rec = w5.record(restored_M, A)
    cases = []

    def conflict(case, M_):
        r_ = w5.record(M_, A) or base_rec
        d_ = w5.stage(M_, [r_], cap, case)
        name_last(cap, case)
        cases.append((case, d_))
    conflict(CONFLICT[0], w5.main({A: ('beta line two stands here.', 'beta line two stands there.')}))
    ws = World(a_text=SENT_TEXT, two=False)
    Ms = ws.main({A: ('here, continued.', 'here, continued anew.')})
    d_s = ws.stage(Ms, [ws.record(Ms, A) or ws.record(ws.main({}), A)], cap, CONFLICT[1])
    name_last(cap, CONFLICT[1])
    cases.append((CONFLICT[1], d_s))
    conflict(CONFLICT[2], w5.main({A: ('alpha line one stands here.', 'alpha line one stands there.')}))
    conflict(CONFLICT[3], w5.main({A: ('epsilon closing line.', 'epsilon closing line.\n\nbeta line two stands here.')}))
    conflict(CONFLICT[4], w5.main({A: ('beta line two stands here.',
                                       'beta LINE 2 stands here.\n\nbeta line two elsewhere.')}))
    w5.stage(restored_M, [base_rec], cap, 'restored')
    name_last(cap, 'restored')
    out['RECON-CONFLICT'] = all('RC14' in failed(d_, A) and 'base-drift' in classes(d_) for _c, d_ in cases)
    out['_RECON-CONFLICT'] = {'failed': {c: failed(d_, A) for c, d_ in cases}}

    # RECON-RETAINED: a whole line at H, a multiline window, and a site whose earlier pin_line moved.
    second_line = World(two=False)
    second_line.retain('gamma line three stands here.\n\ndelta line four', 7)
    moved = World(a_text='Moved preface.\n\n' + ce.base_text, two=False, earlier=ce.base_text)
    moved.retain('alpha line one', 3)
    retained_cases = [
        (w5, w5.main({A: ('alpha line one stands here.', 'alpha line one stands there.')})),
        (w5, w5.main({A: ('epsilon closing line.', 'epsilon closing line.\n\nalpha line one stands here.')})),
        (second_line, second_line.main({A: ('delta line four stands here.', 'delta line four stands there.')})),
        (moved, moved.main({A: ('epsilon closing line.', 'epsilon edited.')})),
        (w5, restored_M),
    ]
    retained_results = []
    for caption, (world, main) in zip(RETAINED, retained_cases):
        rec = world.record(main, A)
        retained_results.append(world.stage(main, [rec], cap, caption))
        name_last(cap, caption)
    adverse = retained_results[:3]
    clean = retained_results[3:]
    out['RECON-RETAINED'] = all('RC14' in failed(doc, A) and 'base-drift' in classes(doc) and
                                (disp(doc, A) or {}).get('category') == 2 for doc in adverse) and \
        all(not {'base-drift', 'record-invalid'} & set(classes(doc)) for doc in clean)
    out['_RECON-RETAINED'] = [failed(doc, A) for doc in retained_results]

    # RECON-CATEGORY (both directions)
    k1 = w5.stage(restored_M, [base_rec], cap, 'category 1')
    name_last(cap, CATEGORY[0])
    Mk2 = w5.main({A: ('beta line two stands here.', 'beta line two stands there.')})
    k2 = w5.stage(Mk2, [w5.record(Mk2, A) or base_rec], cap, 'category 2 window')
    name_last(cap, CATEGORY[1])
    Mk3 = w5.main({A: ('beta line two', 'beta line deux')})
    k3 = w5.stage(Mk3, [base_rec], cap, 'category 2 span')
    name_last(cap, CATEGORY[2])
    d_k1 = disp(k1, A) or {}
    ok = d_k1.get('disposition') == 'reconciled' and d_k1.get('category') == 1 and \
        'RC14' in failed(k2, A) and (disp(k2, A) or {}).get('category') == 2 and \
        'RC4' in failed(k3, A) and 'RC14' in failed(k3, A) and (disp(k3, A) or {}).get('category') == 2
    cap.attest(CATEGORY[0], {'equals': "the path's disposition is reconciled, category 1"}
               if d_k1.get('category') == 1 and d_k1.get('disposition') == 'reconciled' else {})
    out['RECON-CATEGORY'] = ok

    # RECON-SCI runs as op C runs through the post-freeze route in postfreeze_controls.py

    # RECON-BLOCK runs as op C runs in postfreeze_controls.py.
    overlap_controls(cap, out)
    trial_controls(cap, out)
    return out


# RECON-OVERLAP (R6.RECON.24, R6.TREE.12): the category-2 resolution route, with the resolution schema of amendment 6
OVERLAP_SPLICE_LINE = 'beta line two stands here.\n'
OVERLAP_RESOLVED = b'beta line second stands here.\n'


def review_of(record, confirm=True, cover=True):
    """The review document a run reads with `record`: every item accepted, each resolution item with `confirms` equal
    to the resolution's window and resolved_sha256 (unless `confirm` is false), or absent (unless `cover`)."""
    from ledger_coverage.engine import records as rec_
    res = {'%s:resolution:%s' % (e['path'], x['splice']): x for e in record['paths'] for x in e.get('resolutions') or []}
    verdicts = []
    for i in rec_.item_ids(record):
        if i in res and not cover:
            continue
        v = {'item': i, 'verdict': 'accept', 'reason': 'control fixture'}
        if i in res and confirm:
            v['confirms'] = {k: res[i][k] for k in rcmod.confirms_fields}
        verdicts.append(v)
    return {'schema': rec_.review_schema, 'reviewer': 'control.reviewer', 'method': 'control: window and bytes read',
            'verdicts': verdicts}


def overlap_controls(cap, out):
    sid = 'S1'
    effect = dict(EFFECT, conclusions=[sid], assessment='control fixture: the resolution keeps the planned edit')

    def resolution_record(w, M, a, e, raw, eff=effect):
        return w.record_resolved(M, A, [(sid, a, e, raw)], eff)

    def run(w, M, r, case, review=True, **kw):
        r = copy.deepcopy(r)
        r['_review'] = review_of(r, **kw) if review else None
        d = w.stage(M, [r], cap, case)
        name_last(cap, case)
        return d

    docs = {}
    w = World(two=False)
    # case 1: M adds the splice's old bytes elsewhere; H's context window still occurs once at M
    M1 = w.main({A: ('epsilon closing line.', 'epsilon closing line, after beta line two.')})
    m1 = w.repo.read(M1, A)
    a1 = m1.index(OVERLAP_SPLICE_LINE.encode())
    r1 = resolution_record(w, M1, a1, a1 + len(OVERLAP_SPLICE_LINE), OVERLAP_RESOLVED)
    docs[1] = run(w, M1, r1, OVERLAP[0])
    no_res = copy.deepcopy(r1)
    no_res['paths'][0].pop('resolutions')
    docs[2] = run(w, M1, no_res, OVERLAP[1])
    docs[3] = run(w, M1, resolution_record(w, M1, a1, a1 + len(OVERLAP_SPLICE_LINE), b'beta line twa stands here.\n'),
                  OVERLAP[2])
    bad_l = copy.deepcopy(r1)
    composed = m1[:a1] + OVERLAP_RESOLVED + m1[a1 + len(OVERLAP_SPLICE_LINE):]
    other = composed.replace(b'epsilon closing', b'epsilon closinG')
    bad_l['paths'][0].update(l=rcmod.blob_id_of(other), l_sha256=util.sha256(other))
    docs[4] = run(w, M1, bad_l, OVERLAP[3])
    docs[5] = run(w, M1, resolution_record(w, M1, a1 - 1, a1 + len(OVERLAP_SPLICE_LINE), b'\n' + OVERLAP_RESOLVED),
                  OVERLAP[4])
    # case 6: M rewrites the splice's span; the writer's window is M's line
    M6 = w.main({A: ('beta line two stands here.', 'beta LINE two stands here.')})
    m6 = w.repo.read(M6, A)
    a6 = m6.index(b'beta LINE two stands here.\n')
    r6 = resolution_record(w, M6, a6, a6 + len(OVERLAP_SPLICE_LINE), OVERLAP_RESOLVED)
    docs[6] = run(w, M6, r6, OVERLAP[5])
    M7 = w.main({A: ('epsilon closing line.', 'epsilon closing line.\n\nbeta LINE two stands here.')})
    M7 = w.repo.derive(M7, {A: w.repo.read(M7, A).replace(b'beta line two stands', b'beta LINE two stands')},
                       parents=[M7], subject='main')
    m7 = w.repo.read(M7, A)
    a7 = m7.index(b'beta LINE two stands here.\n')
    docs[7] = run(w, M7, resolution_record(w, M7, a7, a7 + len(OVERLAP_SPLICE_LINE), OVERLAP_RESOLVED), OVERLAP[6])
    # case 8: H's context window occurs twice at M; a two-line window that occurs once
    M8 = w.main({A: ('epsilon closing line.', 'beta line two stands here.\n\nepsilon closing line.')})
    m8 = w.repo.read(M8, A)
    win8 = b'alpha line one stands here.\n\n' + OVERLAP_SPLICE_LINE.encode()
    a8 = m8.index(win8)
    docs[8] = run(w, M8, resolution_record(w, M8, a8, a8 + len(win8),
                                           b'alpha line one stands here.\n\n' + OVERLAP_RESOLVED), OVERLAP[7])
    docs[9] = run(w, M6, r6, OVERLAP[8], confirm=False)
    # case 10: a conflict on a retained site's line, with a resolution offered for it
    wr = World(two=False)
    wr.retain('alpha line one', 3)
    M10 = wr.main({A: ('alpha line one stands here.', 'alpha line one stands there.')})
    r10 = wr.record(M10, A, effect)
    m10 = wr.repo.read(M10, A)
    a10 = m10.index(b'alpha line one stands there.\n')
    raw10 = b'alpha line one stands here.\n'
    r10['paths'][0]['resolutions'] = [{'splice': 'retained-fixture', 'start_M': a10, 'end_M': a10 + len(raw10) + 1,
                                       'sha256': util.sha256(m10[a10:a10 + len(raw10) + 1]),
                                       'resolved': base64.b64encode(raw10).decode('ascii'),
                                       'resolved_sha256': util.sha256(raw10)}]
    docs[10] = run(wr, M10, r10, OVERLAP[9])
    docs[11] = run(w, M1, resolution_record(w, M1, a1, a1 + len(OVERLAP_SPLICE_LINE), OVERLAP_RESOLVED, EFFECT),
                   OVERLAP[10])
    docs[12] = run(w, M1, r1, OVERLAP[11], cover=False)

    def resolved(d):
        x = disp(d, A) or {}
        return x.get('disposition') == 'reconciled-resolved' and x.get('category') == 2 and \
            not {'base-drift', 'record-invalid'} & set(classes(d))
    for n in (1, 6, 8):
        if resolved(docs[n]):
            cap.attest(OVERLAP[n - 1], {'equals': "the path's disposition is reconciled-resolved, category 2"})
    want = {2: 'RC14', 3: 'RC14', 4: 'RC7', 5: 'RC14', 7: 'RC14', 10: 'RC14'}
    ok = all(resolved(docs[n]) for n in (1, 6, 8)) and \
        all(want[n] in failed(docs[n], A) and 'base-drift' in classes(docs[n]) for n in want) and \
        all('record-invalid' in classes(docs[n]) and 'base-drift' in classes(docs[n]) for n in (9, 10, 11, 12))
    out['RECON-OVERLAP'] = ok
    out['_RECON-OVERLAP'] = {n: {'classes': classes(d), 'failed': failed(d, A), 'disposition': disp(d, A)}
                             for n, d in docs.items()}



# RECON-TRIAL (R6.RECON.23, R6.RECON.21): the reconciled-state trial over the in-memory landing, every route of
# R6.RECON.23's table (amendment 12 D1 and D2 for cases 4 and 25). A case not built is named here and the row
# records FAIL.
TRIAL_NOT_BUILT = ()
ZETA = 'zeta is named here.'
PIN_PY = 'tools/check.py'
PIN_RULES = {'min_len': 20, 'skip_prefixes': [], 'ok': []}


def _with(text, old, new):
    assert text.count(old) == 1, old
    return text.replace(old, new)


def trial_controls(cap, out):
    docs = {}

    def run(n, w, M, paths=(A,), ctx=None, hit_records=(), pin_rules=None, context_adj=(), hp=(), **bindings):
        recs = [w.record(M, p) for p in paths]
        assert all(recs), n
        # op B's state at X (its coverage over the ledgered segment H..X), which the trial carries over
        cv = w.coverage(ctx, context_adj, hp)
        docs[n] = w.stage(M, recs, cap, TRIAL[n - 1], hit_records=hit_records, ctx=ctx, pin_rules=pin_rules,
                          coverage=cv)
        name_last(cap, TRIAL[n - 1], **bindings)
        return docs[n]

    # M's change in the positive cases adds a paragraph after the last line and edits no tracked site's line (a
    # site line M edits is a site whose op B verdict does not carry over, R6.RECON.23's route table)
    eps = ('epsilon closing line.', 'epsilon closing line.\n\nan added plain row on main.')
    # 1: two drifted ledgered paths, M's changes match no profile (positive)
    w = World()
    run(1, w, w.main({A: eps, B: ('final row three.', 'final row three, edited on main.')}), paths=(A, B))
    # 2, 7: a deny match outside every context window; 3: an unclassified review hit
    w = World(two=False)
    M2 = w.main({A: ('epsilon closing line.', 'epsilon closing line. Then zeta holds here.')})
    run(2, w, M2)
    run(3, w, w.main({A: ('epsilon closing line.', 'epsilon closing line, with zeta.')}))
    # 5: a second occurrence of a deny match that X already has once
    w5 = World(a_text=_with(ce.base_text, 'epsilon closing line.\n', 'epsilon closing line.\n\nzeta holds here.\n'),
               two=False)
    run(5, w5, w5.main({A: ('delta line four stands here.', 'delta line four stands here.\n\nzeta holds here.')}))
    # 6 and 28: a pin of the configuration whose literal lies near the splice in the ledgered target
    wp = World(two=False, extra={PIN_PY: b'PIN = "gamma line three stands here"\n'})
    run(6, wp, wp.main({A: ('gamma line three stands here.\n\n', '')}), pin_rules=PIN_RULES)
    run(28, wp, wp.main({A: eps}), pin_rules=PIN_RULES)
    # 7: RT-L2's drift state with every drifted path covered by an applying record and the trial failing
    run(7, w, M2)
    # 4: a mirror pair (B's splice mirrors A's); M edits A's image line outside the splice and leaves B's
    wm = World(two=False, b_text=ce.base_text, mirror=True)
    run(4, wm, wm.main({A: ('beta line two stands here.', 'beta line two stands here, edited on main.')}))
    # 8: an unresolved finding at X on a line that M moves
    w8 = World(a_text=_with(ce.base_text, 'epsilon closing line.', 'epsilon closing line, with zeta.'), two=False)
    run(8, w8, w8.main({A: ('delta line four stands here.', 'inserted line.\n\ndelta line four stands here.')}))
    # 12, 15, 29: a hit resolved at X by an allow rule
    za = _with(ce.base_text, 'gamma line three stands here.\n', 'gamma line three stands here.\n\n' + ZETA + '\n')
    wa = World(a_text=za, two=False)
    sents = wa.ctx.sentences(wa.X, A)
    k = [i for i, x in enumerate(sents) if x[0] == ZETA][0]
    allow = {'id': 'np-allow', 'kind': 'allow', 'profiles': ['np-review'], 'scope': {'files': [A]},
             'matcher': {'literal': 'zeta is named', 'context': ['gamma line'], 'negative': []},
             'context_required': False, 'max_instances': 1,
             'fingerprints': [{'file': A, 'sentence_sha256': util.sha256(ZETA.encode()),
                               'context_sha256': rulemod.sentence_context_sha(sents, k)}]}
    actx = wa.w.ctx(allow=[allow])
    moved = _with(_with(za, '\n\n' + ZETA + '\n', '\n'), 'epsilon closing line.\n',
                  'epsilon closing line.\n\n' + ZETA + '\n')
    run(12, wa, wa.repo.derive(wa.H, {A: moved.encode()}, parents=[wa.H], subject='main'), ctx=actx)
    run(15, wa, wa.main({A: eps}), ctx=actx)
    run(29, wa, wa.main({A: ('gamma line three stands here.', ZETA + '\n\ngamma line three stands here.')}), ctx=actx)
    # 13, 16, 22, 24: a hit resolved at X by a hit classification
    zh = _with(ce.base_text, 'epsilon closing line.\n', 'epsilon closing line.\n\n' + ZETA + '\n')
    wh = World(a_text=zh, two=False)
    hit = [{'file': A, 'line_sha256': util.sha256(ZETA.encode()), 'profiles': ['np-review'],
            '_ref': {'path': 'records/hits.json', 'blob_sha256': '0' * 64}}]
    M13 = wh.main({A: (ZETA, ZETA + '\n\nclosing copy:\n\n' + ZETA)})
    original = '%s:%d' % (A, wh.repo.read(M13, A).decode().split('\n').index(ZETA) + 1)
    run(13, wh, M13, hit_records=hit, original_line=original)
    run(16, wh, wh.main({A: ('delta line four stands here.', 'inserted line.\n\ndelta line four stands here.')}),
        hit_records=hit)
    wb = World(two=False, b_text=B_TEXT + '\n' + ZETA + '\n')
    hit_b = [dict(hit[0], file=B)]
    run(22, wb, wb.main({A: eps}), hit_records=hit_b)
    z2 = _with(ce.base_text, 'epsilon closing line.\n', 'epsilon closing line.\n\n' + ZETA[:-1] + ',\nand it '
               'continues on a second line.\n')
    w24 = World(a_text=z2, two=False)
    hit24 = [dict(hit[0], line_sha256=util.sha256((ZETA[:-1] + ',').encode()))]
    run(24, w24, w24.main({A: ('and it continues on a second line.', 'and it goes on, edited, on a second line.')}),
        hit_records=hit24)

    # 20, 21, 23, 31: a review hit on a tracked site's line, held at X by the site (R6.HIT.1)
    held = _with(ce.base_text, 'epsilon closing line.\n', 'epsilon closing line.\n\nzeta line stands here.\n\n'
                 'omega plain text.\n')
    ws = World(a_text=held, two=False)
    top = ('alpha line one stands here.', 'inserted plain row.\n\nalpha line one stands here.')
    run(20, ws, ws.main({A: top}))
    run(31, ws, ws.main({A: ('omega plain text.', 'omega plain text, edited.')}))
    run(23, ws, ws.main({A: ('omega plain text.', 'omega plain text.\n\nzeta line stands here.')}))
    # 21: the held line is the last line of the path; M removes its terminating LF, which is part of the site's
    # span (R6.ANCH.14): the site is located with its count unchanged, and its region bytes differ
    wl = World(a_text=_with(ce.base_text, 'epsilon closing line.\n', 'epsilon closing line.\n\nzeta line stands '
                                                                       'here.\n'), two=False)
    run(21, wl, wl.repo.derive(wl.H, {A: wl.repo.read(wl.H, A)[:-1]}, parents=[wl.H], subject='main'))
    # 9, 10, 19: a meaning-context site (gamma, line 7) whose context the splice on line 5 changes from H to X,
    # resolved by a context adjudication of op B's segment H..X; 30: an unadjudicated meaning-context site (epsilon)
    lines = ce.base_text.split('\n')
    sites = [(i + 1, 'sd' if l.startswith(('gamma', 'epsilon')) else 'sr') for i, l in enumerate(lines) if 'line' in l]
    wc = World(two=False, sites=sites)

    def adjudication(w, sid_line):
        cv0 = w.coverage()
        so = next(v for v in cv0.site_out.values() if v['site_id'].startswith('%s:%d@' % (A, sid_line)))
        lh = w.ctx.ft(w.H, A).lines
        lx = w.ctx.ft(w.X, A).lines
        st = next(x for x in cv0.states if x.site['site_id'] == so['site_id'])
        eff = set(st.site['effects'])
        e = {'id': 'adj-1', 'site_id': so['site_id'], 'segment': w.seg_name(),
             'from_context_sha256': util.context_hash_block(lh, sid_line - 1, sid_line),
             'to_context_sha256': util.context_hash_block(lx, st.start, st.start + 1), 'semantic_statement': 'kept',
             'author': 'control', '_ref': {'path': 'records/context.json', 'blob_sha256': '0' * 64}}
        sh = w.ctx.indicators.structure(eff, lh, sid_line - 1)
        if sh is not None:
            e.update(from_structure_sha256=sh, to_structure_sha256=w.ctx.indicators.structure(eff, lx, st.start))
        return e
    adj = adjudication(wc, 7)
    run(9, wc, wc.main({A: top}), context_adj=[adj])
    run(10, wc, wc.main({A: ('delta line four stands here.', 'delta line four, edited, stands here.\n\n'
                             'inserted plain row.')}), context_adj=[adj])
    run(19, wc, wc.main({A: ('epsilon closing line.', 'epsilon closing line.\n\ngamma line three stands here.')}),
        context_adj=[adj])
    run(30, wc, wc.main({A: ('delta line four stands here.', 'delta line four, edited, stands here.')}),
        context_adj=[adj])
    # 11, 18: a TABLE site (a table row, structure-table) whose structure context the splice changes from H to X
    # (the paragraph above the table), resolved by a context adjudication; M turns the neighbouring rows into plain
    # paragraphs and leaves the site's line byte-identical
    table = _with(ce.base_text, 'gamma line three stands here.\n', '| col a | col b |\n| row line x | v |\n'
                  '| row two | w |\n')
    tl = table.split('\n')
    for n, value in ((11, 'sd'), (18, 'sr')):
        wt = World(a_text=table, two=False,
                   sites=[(i + 1, value if l.startswith('| row line') else 'sr') for i, l in enumerate(tl) if 'line' in l])
        tadj = adjudication(wt, tl.index('| row line x | v |') + 1)
        run(n, wt, wt.main({A: ('| col a | col b |\n| row line x | v |\n| row two | w |',
                                'col a and col b.\n\n| row line x | v |\n\nrow two and w.')}), context_adj=[tadj])

    # 14, 17, 26, 27, 32: an HP site (delta, changed at the pinned merge H) resolved at X by its HP adjudication,
    # whose hit_classifications classify the review hit on its region line; the line ends a sentence that begins on
    # the line above (gamma), outside the region
    hp_e = _with(ce.base_text, 'gamma line three stands here.\n\n', 'gamma line three stands here,\n')
    hp_line = 'delta line four, with zeta, stands here.'
    hp_h = _with(hp_e, 'delta line four stands here.', hp_line)

    def hp_world(two=False, context=False):
        w = World(a_text=hp_h, earlier=hp_e, two=two)
        cv0 = w.coverage()
        st = next(x for x in cv0.states if x.hp)
        so = cv0.site_out[st.site['site_id']]
        rec = {'site_id': st.site['site_id'], 'carried': dict(st.site['carried']), 'steps': so['hp_steps'],
               'own_lines': [util.sha256(x) for x in st.block], 'semantic_classification': 'control: neutral text',
               'author': 'control', 'hit_classifications': [{'line_sha256': util.sha256(hp_line),
                                                              'profiles': ['np-review']}],
               '_ref': {'path': 'records/hp.json', 'blob_sha256': '0' * 64}}
        if context:
            # R6.HP.4 `context` (amendment 12, D2): the site's context hash at the pin and at H, with a statement
            lh = w.ctx.ft(w.H, A).lines
            i = w.ctx.ft(w.H, A).occurrences(st.block)[0]
            rec['context'] = {'from_context_sha256': st.site['pin_context_sha256'],
                              'to_context_sha256': util.context_hash_block(lh, i, i + len(st.block)),
                              'statement': 'control: the qualification is still stated'}
        return w, [rec]
    wh1, hp1 = hp_world()
    sentence_edit = ('gamma line three stands here,', 'gamma line three, edited, stands here,')
    # 14 without hit_classifications, so that only the site's own route decides it
    run(14, wh1, wh1.main({A: sentence_edit}), hp=[dict(hp1[0], hit_classifications=[])])
    run(32, wh1, wh1.main({A: sentence_edit}), hp=hp1)
    # 17 and 25: the HP adjudication binds the site's context (its pin and H context hashes)
    whc, hpc = hp_world(context=True)
    run(17, whc, whc.main({A: eps}), hp=hpc)
    # 25: M inserts a paragraph between the HP site's region and the line below it: the site's line is kept intact
    # and located, and its context hash at the landing differs from that at X
    run(25, whc, whc.main({A: ('epsilon closing line.', 'an inserted row on main.\n\nepsilon closing line.')}),
        hp=hpc)
    run(27, wh1, wh1.main({A: ('epsilon closing line.', 'epsilon closing line.\n\n' + hp_line)}), hp=hp1)
    wh2, hp2 = hp_world(two=True)
    run(26, wh2, wh2.main({B: ('final row three.', 'final row three, edited on main.')}), paths=(B,), hp=hp2)

    def failed_any(d):
        return sorted({c for sc in d.get('side_changes') or [] for ev in sc.get('record_conditions') or []
                       for c in ev.get('failed') or []})

    def validity(d, v, cls=None, subject=None):
        return any(i.get('resolution_validity') == v and (cls is None or i['class'] == cls) and
                   (subject is None or i.get('subject') == subject) for i in d.get('items') or [])

    def clean(d):
        return not {'base-drift', 'record-invalid', 'context-meaning-unverified'} & set(classes(d))
    state = {n: ('reconciled' if all(sc.get('reconciled') for sc in d.get('side_changes') or []
                                     if sc.get('class') == 'base-drift') else 'unresolved') for n, d in docs.items()}
    cap.attest(TRIAL[6], {'drift_state_in': [state[7]]})
    held = {
        1: clean(docs[1]), 8: clean(docs[8]), 15: clean(docs[15]), 16: clean(docs[16]), 22: clean(docs[22]),
        28: clean(docs[28]),
        7: state[7] == 'unresolved',
        12: 'reconciled-state' in failed_any(docs[12]) and validity(docs[12], 'does-not-hold'),
        13: 'reconciled-state' in failed_any(docs[13]) and validity(docs[13], 'does-not-hold', 'unclassified', original),
        24: 'context-meaning-unverified' in classes(docs[24]) and validity(docs[24], 'not-established'),
    }
    held[4] = 'reconciled-state' in failed_any(docs[4]) and 'base-drift' in classes(docs[4]) and \
        'mirror-mismatch' in classes(docs[4]) and any(
            i['class'] == 'base-drift' and i['subject'] == exmod.trial_condition and A in (i.get('paths') or [])
            for i in docs[4].get('items') or [])
    for n in (2, 3, 5, 6, 29):
        held[n] = 'reconciled-state' in failed_any(docs[n]) and 'base-drift' in classes(docs[n])
    for n in (9, 20, 31):
        held[n] = clean(docs[n])
    for n in (10, 21):
        held[n] = 'reconciled-state' in failed_any(docs[n]) and 'base-drift' in classes(docs[n]) and \
            validity(docs[n], 'does-not-hold')
    held[11] = 'context-meaning-unverified' in classes(docs[11]) and validity(docs[11], 'does-not-hold')
    held[30] = 'context-meaning-unverified' in classes(docs[30]) and validity(docs[30], 'does-not-hold')
    held[18] = {'context-structure-changed', 'base-drift'} <= set(classes(docs[18])) and \
        validity(docs[18], 'does-not-hold')
    for n in (17, 26):
        held[n] = clean(docs[n])
    held[25] = 'reconciled-state' in failed_any(docs[25]) and 'base-drift' in classes(docs[25]) and \
        validity(docs[25], 'does-not-hold')
    held[27] = 'reconciled-state' in failed_any(docs[27]) and 'base-drift' in classes(docs[27]) and \
        validity(docs[27], 'does-not-hold')
    for n in (14, 19, 23, 32):
        held[n] = 'context-meaning-unverified' in classes(docs[n]) and validity(docs[n], 'not-established')
    out['RECON-TRIAL'] = not TRIAL_NOT_BUILT and sorted(held) == list(range(1, len(TRIAL) + 1)) and \
        all(held.values())
    out['_RECON-TRIAL'] = {'built_cases_hold': all(held.values()), 'held': held, 'not_built': list(TRIAL_NOT_BUILT),
                           'failed': {n: failed_any(d) for n, d in docs.items()},
                           'classes': {n: classes(d) for n, d in docs.items()}}


TRIAL = [
    "two drifted ledgered corpus paths with applying records; M's changes add text no profile matches "
    '(positive)',
    "countercase: M's change adds, outside every context window, a sentence a deny profile matches",
    "countercase: M's change adds an unclassified hit of a review profile with applies_to tree",
    'countercase: M changes one file of a mirror pair and not the other (a run-level item naming the '
    'drifted file)',
    'countercase: M adds a second occurrence of a deny match that X already has once (multiplicity)',
    'countercase: M removes a literal that a pin of the configuration requires at X',
    'countercase: RT-L2 with every drifted path covered by an applying record and the reconciled-state '
    'trial failing',
    "a finding at X on a line that M's changes move (lines inserted above it): matched at the landing by "
    'its key, the line number excluded; no new finding (positive)',
    "a finding resolved at X by a context adjudication, on a line that M's changes move with its relevant"
    " context unchanged: matched by its key, and the adjudication's condition holds on the landing "
    'content, so it keeps its resolution (positive)',
    'countercase: a hit resolved at X by a context adjudication, whose line M moves and whose context M '
    "changes while the matched sentence stays the same: the adjudication's condition fails on the landing"
    ' content and the resolution is not preserved',
    'countercase (does not hold): a hit on a TABLE site whose meaning_context is true, resolved at X by a'
    ' context adjudication, where M turns the neighbouring table rows into plain paragraphs and leaves '
    "the site's own line byte-identical: the structure and context hashes are computed at the landing and"
    ' differ, so the adjudication does not hold, and R6.CTX.6 gives FAIL context-meaning-unverified',
    "countercase: a hit resolved at X by an allow rule, moved unchanged into a context where the rule's "
    'context matcher fails: the resolution is not kept',
    "countercase: a hit resolved at X by a hit classification whose line M duplicates: the record's "
    "uniqueness condition fails at the landing, so the original's resolution is not kept",
    'countercase: a site resolved at X by an HP adjudication whose byte-identical line is not located at '
    'the landing (M edits, on another line, part of a sentence that overlaps the line, so that its window'
    ' changes; the path is changed, and RC14 does not keep the line), so that its segment condition is '
    'not established',
    "a hit resolved at X by an allow rule, unchanged at the landing: its sentence and context, the rule's"
    ' scope, literal, context matcher and deny precedence all hold there and the fingerprint is used '
    'once, so it keeps its resolution (positive)',
    'a hit resolved at X by a hit classification whose line M moves with its window byte-identical, the '
    'window occurring exactly once at X and at the landing, the line unique in the landing tree and hit '
    'by the same profiles: it keeps its resolution (positive)',
    'a site resolved at X by an HP adjudication whose line RC14 keeps intact and whose bound context '
    'hashes hold at the landing: it keeps its resolution (positive)',
    'countercase (does not hold): the same TABLE construction for a site whose meaning_context is false: '
    'R6.CTX.6 gives REVIEW_REQUIRED context-structure-changed, unresolved at the landing',
    'countercase (cannot be established): a hit resolved at X by a context adjudication, where M adds a '
    "second copy of the site's line so that the site's position at the landing is not unique (R6.CTX.3, "
    'R6.ANCH.12, R6.ANCH.17) and its context cannot be computed: it fails closed',
    'a hit held at X by a tracked site (not an HP site) that M moves with its region lines byte-'
    'identical, its whole-line occurrence count, context and structure unchanged: it keeps its hold '
    '(positive)',
    'countercase: a hit held at X by a tracked site whose region M edits outside every splice window: the'
    ' region is located but its bytes differ, so the hold does not hold',
    'a hit resolved at X by a hit classification on a line of a path whose blob at the landing equals its'
    ' blob at X: it keeps its resolution (positive)',
    'countercase (cannot be established): a hit held at X by a tracked site whose bytes M copies '
    "elsewhere in the file: the site's whole-line occurrence count at the landing differs from its count "
    'at X (R6.ANCH.17), so its position is not established and the hold is not kept',
    'countercase (cannot be established): a hit resolved at X by a hit classification whose byte-'
    'identical line is not located at the landing (M edits, on another line, part of a sentence that '
    'overlaps the line, so that its window changes; the path is changed, and RC14 does not keep the '
    'line), so that its segment condition is not established',
    'countercase (does not hold): a site resolved at X by an HP adjudication whose line RC14 keeps intact'
    ' and whose bound context M changes: a context hash computed at the landing differs',
    "a hit in an HP region resolved at X by an entry of the HP adjudication's hit_classifications, its "
    'line unique in the landing tree and in a path whose blob at the landing equals its blob at X: it '
    'keeps its resolution (positive)',
    'countercase (does not hold): a hit in an HP region resolved at X by an entry of the HP '
    "adjudication's hit_classifications whose line M duplicates: the line is not unique at the landing",
    'a pin postcondition that holds at X and at the landing, M leaving the pinned literal in its target: '
    'no item (positive)',
    'countercase: M adds a second copy of a sentence resolved at X by an allow rule: the fingerprint '
    'serves one sentence only, so the second instance is not resolved at the landing',
    'countercase (does not hold): an unadjudicated meaning_context site whose neighbouring line M changes'
    ' while its own line is untouched: R6.CTX.6 decides the changed context at the landing',
    'a hit held at X by a tracked site in a drifted path, the site unmoved, its context, structure and '
    'whole-line occurrence count unchanged at the landing: it keeps its hold (positive)',
    'countercase (cannot be established): a hit in an HP region resolved at X by an entry of the HP '
    "adjudication's hit_classifications whose byte-identical line is not located at the landing (M edits,"
    ' on another line, part of a sentence that overlaps the line, so that its window changes; the path is'
    " changed, and RC14 does not keep the line), so that the entry's segment condition is not established",
]

SENT_TEXT = ('# heading one\n\nalpha line one stands here.\n\nbeta line two stands\nhere, continued.\n\n'
             'gamma line three stands here.\n')
MULTI = ['two ledgered paths in two files changed on M, each covered by its own reviewed reconciliation record bound to '
         'the run, every condition RC1-RC14 holding for each (positive)',
         'the same two paths covered by one reviewed record with two path entries, each with its own ledger_binding '
         '(positive)',
         'countercase: the same run with the second record removed',
         "countercase: the second record failing RC2 (its m differs from the path's blob at M)",
         'countercase: an unledgered non-corpus path changed on M left unclassified']
ENUM = ['three ledgered paths changed on M, two covered by locally valid entries and one by none',
        'countercase: the same result with one disposition removed',
        'countercase: the same result with a disposition for a path that does not differ between H and M',
        'the same result: each dispositions entry carries path, disposition, category, record, failed (one element per '
        'covering record, or no-record), conflicts and why; category3 carries findings, blocked and reassessments; '
        'inputs.classify_records entries carry the review, and inputs.record_base is present (R6.RECON.36) (positive)',
        'countercase: the same result with a dispositions entry whose failed is a flat list of condition names, or whose '
        'record is missing']
# cases 4, 6, 7 and 8 need a full op C result (category3, inputs) and the trial's site carry-over: not built here
ENUM_NOT_BUILT = (4, 6, 7, 8)
ENUM_EQUALS = ('the result lists exactly one disposition for each path that differs between H and M and is ledgered '
               'or corpus: three base-drift; for each of the two covered paths, `record` null and `failed` holding one '
               'element naming its covering record whose conditions include RC10; for the uncovered path, `failed` '
               '[{record: null, conditions: ["no-record"]}]; no other path has one')
CORPUS = ["a corpus path the ledger does not list, changed on M, covered by a reviewed record entry with no splices, l "
          "equal to m, x equal to the path's blob at H, and null ledger_binding values (positive)",
          'countercase: the same entry with l differing from m',
          "countercase: the same entry with x differing from the path's blob at H",
          'countercase: the same entry with a non-null ledger_binding value',
          'countercase: the same path with no record']
RETAINED = ["M changes a byte of the line holding a retained edit's text at H",
            "M adds a second copy of a retained site's line elsewhere in the file",
            "a retained edit whose text spans two lines; M changes a byte of the second line",
            "a retained site that moved between E and H (its site-map pin_line differs from its line at H), M not "
            "touching its line: the line at H is found from the retained text, with no E..H walk (positive)",
            "countercase: M changes bytes outside every context window and every retained site's line (positive)"]
CONFLICT = ["M changes a byte of the line holding a splice, outside the splice's span",
            "M changes a byte of a sentence (splitter version 2) that overlaps a splice's span, on another line",
            'M changes the line of a retained site of the path',
            "M adds a second copy of a splice's context window elsewhere in the file",
            "M changes the bytes of a splice's span and the old bytes occur once elsewhere at M"]
CATEGORY = ['a drifted ledgered path whose changes on M lie outside every context window and retained-site line, covered '
            'by an applying entry (positive: category 1, mechanical)',
            "countercase: the same path with a change on M inside a splice's context window and no resolution (category "
            "2, unresolved)",
            "countercase: the same path with a change on M to a splice's span, so that its old bytes do not occur at M "
            "(category 2, unresolved)"]
OVERLAP = [
    "a category-2 path whose entry carries a resolution for the conflicting splice: its window is the conflicting "
    "context window at M, its resolved bytes contain the splice's approved new bytes exactly once, l equals the "
    "composition outside the window, scientific_effect names the splice with verdict no-effect, and the review accepts "
    "the resolution and the scientific_effect (positive)",
    'countercase: the same entry without the resolution',
    "countercase: resolved bytes that do not contain the splice's new bytes",
    'countercase: l differing from the composition outside the resolution window',
    'countercase: a resolution window other than the conflicting context window',
    "a category-2 path whose change on M rewrote a splice's span (its old bytes no longer occur at M), resolved by a "
    "reviewed resolution whose window occurs once at M and whose resolved bytes carry the new bytes once; RC4 to RC6 "
    "read on the window and RC9 outside it (positive)",
    'countercase: a resolution window that occurs twice at M',
    "a splice whose H context window occurs twice at M (identical table rows), resolved through a writer-chosen window "
    "that occurs exactly once at M, confirmed by the review item (positive)",
    "countercase: a changed-span resolution whose writer-chosen window the review does not confirm (no review item that "
    "the window covers every changed byte and keeps or justifies each)",
    "countercase: a conflict on a retained site's line with a resolution offered for it (no resolution route)",
    'countercase: scientific_effect that does not name the overlapped splice',
    'countercase: a review whose verdicts do not cover the resolution']
SCI = ['a path entry without scientific_effect',
       'a scientific_effect whose conclusions name an id that is no edit id of the ledger',
       'a scientific_effect with an empty assessment or method',
       "a review record whose verdicts do not cover the entry's scientific_effect item, or do not accept it",
       "a review record whose reviewer equals the record's author",
       "a scientific_effect without verdict, or with verdict invalidates and no invalidated edit id, or an invalidated "
       "sha256 that differs from the edit-list entry's",
       "an executed path's entry whose method names no check re-run at the composed blob"]
