"""Controls of design r6 rows that had no runner (amendments 1 and 6 and the named obligations of R6.ANCH.10,
R6.ANCH.12, R6.CTRL.11, R6.DELEG.3, R6.DELEG.14, R6.HIT.2, R6.PROF.10, R6.PROF.11, R6.REPRO.3 and R6.TREE.12).

Each control runs the tool on the synthetic configuration (synthetic_fixture.Syn) through the whole of sec. 6.3 on
the in-memory host (synthetic_fixture.Runner.cli), or, where the row names an in-process stage, the engine's own stage
on an in-memory tree. Every run is captured by conformance_controls' recorder and named as the expectation case it
is the evidence of; the gate decides each row from that evidence alone. A control whose subject needs an input this
tree does not hold (the fixed T1' tree, the tool-acceptance fixture, a second CPython minor version) records NOT RUN
with the missing input named. Called by conformance_controls.py with its `check` and `not_run`.
"""
import copy
import io
import json

from ledger_coverage.engine import segments as sgm, util
from ledger_coverage.adapters import synthetic_fixture as sf

SITE7 = 'Remark two notes a side fact.'


def jb(o):
    return sf.jb(o)


def sha(b):
    return util.sha256(b)


def classes(res):
    return sorted({i['class'] for i in (res or {}).get('items', [])})


def stop_class(res):
    return ((res or {}).get('stop') or {}).get('class')


# ---- CTX-INDICATOR (R6.CTX.8) ---------------------------------------------------------------------------------

def ctx_indicator(r, check):
    """A configuration that supersedes v1 and changes one meaning-context indicator definition, with no widening
    review: ERROR CONFIG_UNREVIEWED. Restored: the same superseding configuration with the preregistered indicator
    definitions (a non-widening supersession), run twice."""
    syn = sf.Syn()
    pd = sf.patch_doc(syn.H, [])
    base = {'patch_sha': sha(pd), 'files': {'syn/patch.json': pd}}
    c1, p1, h1, f1 = syn.build(base)
    sup = {'path': p1, 'blob_sha256': h1}
    d1 = p1.rsplit('/', 1)[0] + '/'
    v1_files = {p1: f1[p1], d1 + 'review.json': f1[d1 + 'review.json']}
    v1 = json.loads(f1[p1])
    changed = copy.deepcopy(v1['indicators'])
    # the LIST indicator's pattern narrowed: a changed definition of one indicator
    changed['definitions'][0]['patterns'] = [r'^\s*[-*]\s+']

    def v2(indicators):
        v = dict(base, version=2, supersedes=sup, config_path='syn/cfg2/config.json',
                 files=dict(base['files'], **v1_files))
        if indicators is not None:
            v['extra'] = {'indicators': indicators}
        c, p, h, _ = syn.build(v, at=c1)
        return r.cli(syn.repo, ['coverage', '--commit', syn.H, '--check', 'zc'], c, p, h)
    code, res = v2(changed)
    cb, rb = v2(None)
    cr, rr = v2(None)
    holds = (code, stop_class(res)) == (65, 'CONFIG_UNREVIEWED') and cb == cr and rb.get('items') == rr.get('items') \
        and not stop_class(rb)
    check('CTX-INDICATOR', 'a configuration whose definition of one meaning-context indicator differs from the '
          'configuration it supersedes, without a widening review: ERROR CONFIG_UNREVIEWED; restored: the same '
          'configuration with the preregistered definitions', 'exit 65 CONFIG_UNREVIEWED; restored equal to its baseline',
          {'changed': (code, stop_class(res), ((res or {}).get('stop') or {}).get('message', '')[:200]),
           'baseline': (cb, stop_class(rb), classes(rb)), 'restored': (cr, stop_class(rr), classes(rr))}, holds,
          cases=[('', {}), ('baseline', {}), ('restored', {})], baseline_of={'restored': 'baseline'})


# ---- HP-SEMCLASS and HP-RECORDS (R6.HP.5, R6.HP.14) -----------------------------------------------------------

class HpWorld:
    """The synthetic world with two pinned merges; the second changes the site at line 7 (`Remark two ...`), so the
    HP segment pin..H needs an adjudication of that site."""

    def __init__(self):
        s = self.syn = sf.Syn(two_merges=True)
        pd = sf.patch_doc(s.H, [])
        self.base = {'patch_sha': sha(pd), 'files': {'syn/patch.json': pd}, 'second_merge': True}
        fts = {}

        def dec(cm, pth):
            if (cm, pth) not in fts:
                fts[(cm, pth)] = sgm.FileText(s.repo.read(cm, pth), pth)
            return fts[(cm, pth)]
        _, steps, _, _ = sgm.walk_region(s.repo, [s.m1, s.H], {s.m1: s.pin, s.H: s.m1}, sf.DOC, [SITE7], dec)
        self.site = '%s:7@%s' % (sf.DOC, s.pin[:8])
        self.entry = {'site_id': self.site, 'steps': [{k: v for k, v in x.items() if k != 'post'} for x in steps],
                      'carried': {'row': 'r', 'code': 'c', 'owner': 'o'}, 'semantic_classification': 'restated',
                      'author': sf.WRITER}

    def record(self, **entry):
        e = dict(self.entry, **entry)
        e = {k: v for k, v in e.items() if v is not None}
        return {'schema': 'oi-hp-adjudication/1', 'record_id': 'syn-hp', 'author': sf.WRITER, 'supersedes': None,
                'sites': [e]}

    def build(self, hp_doc, extra_records=None):
        recs = {'syn/hp.json': hp_doc}
        recs.update(extra_records or {})
        return self.syn.build(dict(self.base, records_extra=recs))

    def coverage(self, r, built, hp_ref=None, classify=()):
        c, p, h, _ = built
        argv = ['coverage', '--commit', self.syn.H, '--check', 'zc', '--hp', hp_ref or '%s:syn/hp.json' % c]
        for x in classify:
            argv += ['--classify', x]
        return r.cli(self.syn.repo, argv, c, p, h)


def site_classes(res, site):
    return sorted({i['class'] for i in (res or {}).get('items', []) if i.get('subject') == site})


def hp_semclass(r, check):
    w = HpWorld()
    code, res = w.coverage(r, w.build(w.record(semantic_classification=None)))
    cb, rb = w.coverage(r, w.build(w.record()))
    cr, rr = w.coverage(r, w.build(w.record()))
    # the baseline resolves the site (no item names it); its other items (another site's context) are its own
    holds = code == 20 and 'record-invalid' in classes(res) and not site_classes(rb, w.site) and cb == cr and \
        rb['items'] == rr['items']
    check('HP-SEMCLASS', 'an HP adjudication without semantic_classification: FAIL record-invalid; restored: the '
          'same adjudication with its semantic_classification', 'FAIL record-invalid; restored equal to its baseline',
          {'without': (code, classes(res)), 'baseline': (cb, classes(rb)), 'restored': (cr, classes(rr))}, holds,
          cases=[('', {'site': w.site}), ('baseline', {}), ('restored', {})], baseline_of={'restored': 'baseline'})


HPR_SCHEMA = 'an HP record supplied with --hp that fails its schema'
HPR_FP = ('an HP record whose fingerprint for the site differs (its semantic_classification edited after '
          'fingerprinting)')
HPR_CLS = 'a record supplied with --classify that the configuration does not reference'


def hp_records(r, check):
    w = HpWorld()
    out = {}
    # (1) the record without its required supersedes field, referenced and reviewed as it stands
    bad = w.record()
    del bad['supersedes']
    code, res = w.coverage(r, w.build(bad))
    out[HPR_SCHEMA] = (code, classes(res))
    # (2) the referenced record's semantic_classification edited after its blob was pinned and reviewed: the edited
    # blob, supplied with --hp, carries no fingerprint the configuration admits
    built = w.build(w.record())
    c = built[0]
    edited = jb(w.record(semantic_classification='restated, edited after fingerprinting'))
    c_edit = w.syn.repo.derive(c, {'syn/hp.json': edited}, parents=[c], subject='edited record')
    code2, res2 = w.coverage(r, built, hp_ref='%s:syn/hp.json' % c_edit)
    out[HPR_FP] = (code2, site_classes(res2, w.site), classes(res2))
    # (3) a hit classification record supplied with --classify that the configuration does not reference
    hits = {'schema': 'oi-hit-classification/1', 'record_id': 'syn-hits-unref', 'author': sf.WRITER,
            'supersedes': None, 'classifications': []}
    c_h = w.syn.repo.derive(c, {'syn/hits-unref.json': jb(hits)}, parents=[c], subject='unreferenced record')
    code3, res3 = w.coverage(r, built, classify=['%s:syn/hits-unref.json' % c_h])
    out[HPR_CLS] = (code3, classes(res3))
    cb, rb = w.coverage(r, built)
    cr, rr = w.coverage(r, built)
    out['baseline'], out['restored'] = (cb, classes(rb)), (cr, classes(rr))
    holds = code == 20 and 'record-invalid' in out[HPR_SCHEMA][1] and code2 == 20 and \
        'hp-unadjudicated' in out[HPR_FP][1] and code3 == 20 and 'record-invalid' in out[HPR_CLS][1] and \
        not site_classes(rb, w.site) and cb == cr and rb['items'] == rr['items']
    check('HP-RECORDS', 'HP records supplied with --hp or --classify are admitted under the chain and lint; a schema '
          'failure or an unreferenced record is record-invalid; an edited fingerprint leaves the site unadjudicated',
          'three FAIL cases; restored equal to its baseline', out, holds,
          cases=[(HPR_SCHEMA, {}), (HPR_FP, {'site': w.site}), (HPR_CLS, {}), ('baseline', {}), ('restored', {})],
          baseline_of={'restored': 'baseline'})


# ---- VD3-COUNT, VD3-CONTEXT, VD2-HP-SEARCH (R6.ANCH.10, R6.ANCH.12, R6.CTRL.13) on the engine's neutral world -----

DUP = '# h\n\nfirst ctx\nsame line here\nend one\n\nsecond ctx\nsame line here\nend two\n'
VD2_NONCONF = 'an adjudicated HP site in a ledgered segment whose file does not conform'
VD2_UNLEDGERED = 'an adjudicated HP site in a ledgered segment whose file has an unledgered change'


def _vd2_coverage(ce, w, commit, segs, adj):
    """One coverage stage of the pipeline, retained with its sites. Each site also carries two facts derived from
    the same document: `searched`, whether the site has a status for the last (ledgered) segment, which only the
    segment's evaluation of the site appends; and `site_level_item`, whether an item of that segment names it."""
    from ledger_coverage.engine import pipeline as pl
    from ledger_coverage.engine.cli import site_state
    ctx = w.ctx()
    cv = pl.Coverage(ctx, commit, segs, None, adj, []).run()
    last = segs[-1]['name']
    sites = []
    for sid, so in sorted(cv.site_out.items()):
        sites.append(dict(so, state=site_state(so),
                          searched=any(x.get('segment') == last for x in so['statuses']),
                          site_level_item=any(i.get('subject') == sid and i.get('segment') == last
                                              for i in cv.items)))
    ce._stage('coverage', list(cv.items), sites=sites)
    return cv, list(cv.items)


def anchor_controls(cap):
    """Rows of the two anchor defects (R6.CTRL.29), each on a ledgered segment of the neutral in-memory world."""
    from ledger_coverage.engine import controls_engine as ce
    out = cap.result_map()
    ce.capture_hook = cap
    try:
        # VD3-COUNT: a pin-duplicated site (pin_count 2) whose count changes: a splice adds a third occurrence above
        # it, outside its span; the translated line holds the site's bytes
        w = ce.World(DUP, sites=[(4, 'sr'), (8, 'sr')])
        site = '%s:4@%s' % (ce.doc_path, w.pin[:8])
        led = ce.ledger(w.pin, [(ce.doc_path, 0, 0, 'same line here\n')], w.repo)
        x = w.child(w.pin, 'same line here\n' + DUP)
        cv, it = w.coverage(x, [ce.seg(w.pin, x, 'ledgered', ledger=led)], hits=False)
        ce._case('', site=site)
        got = sorted({i['class'] for i in it if i['subject'] == site})
        out['VD3-COUNT'] = 'duplicated' in got
        out['_VD3-COUNT'] = {'site_classes': got, 'classes': ce.classes(it)}
        # VD3-CONTEXT: the same site with an equal count whose context changes: a splice rewrites the line above it
        a = ce.off(DUP, 'first ctx')
        led = ce.ledger(w.pin, [(ce.doc_path, a, a + len('first ctx'), 'first context')], w.repo)
        x = w.child(w.pin, DUP.replace('first ctx', 'first context'))
        cv, it = w.coverage(x, [ce.seg(w.pin, x, 'ledgered', ledger=led)], hits=False)
        ce._case('', site=site)
        got = sorted({i['class'] for i in it if i['subject'] == site})
        out['VD3-CONTEXT'] = 'ambiguous' in got
        out['_VD3-CONTEXT'] = {'site_classes': got, 'classes': ce.classes(it)}
        # VD2-HP-SEARCH: pin -> m1 = H changes the site at line 5 in a pinned merge; its adjudication matches the
        # walk; H..X is ledgered, and X changes the adjudicated site's own line outside the ledger
        detail = {}
        for case in (VD2_NONCONF, VD2_UNLEDGERED):
            w = ce.World(extra={ce.other_path: b'other file line one.\n'})
            t1 = ce.base_text.replace('beta line two', 'beta line revised')
            m1 = w.child(w.pin, t1, subject='merge one')
            hp = ce.seg(w.pin, m1, 'hp', chain=[m1], parent_of={m1: w.pin}, merges={m1}, obligation='HP')
            site = '%s:5@%s' % (ce.doc_path, w.pin[:8])
            entry = {'site_id': site, 'steps': ce.walk_steps(w, m1, hp, 5),
                     'carried': {'row': 'row-x', 'code': 'code-x', 'owner': 'owner-x'},
                     'semantic_classification': 'stated', 'author': 'session.fixture-eng-writer',
                     '_ref': {'path': 'verification/fixture/hp-adjudication.json'}}
            changed = t1.replace('beta line revised stands here.', 'beta line revised stands elsewhere.')
            if case == VD2_NONCONF:
                # the ledger splices doc's line 9; X carries that splice and the unledgered change of the site line
                a = ce.off(t1, 'delta line four')
                led = ce.ledger(m1, [(ce.doc_path, a, a + len('delta line four'), 'delta line 4')], w.repo)
                x = w.child(m1, changed.replace('delta line four', 'delta line 4'))
            else:
                # the ledger splices the other file only; doc's change is unledgered
                led = ce.ledger(m1, [(ce.other_path, 0, len('other file line one.'), 'other file line 1.')], w.repo)
                x = w.child(m1, changed, files={ce.other_path: b'other file line 1.\n'})
            segs = [dict(hp, name='%s..%s' % (w.pin[:8], m1[:8])),
                    dict(ce.seg(m1, x, 'ledgered', ledger=led), name='%s..%s' % (m1[:8], x[:8]))]
            cv, it = _vd2_coverage(ce, w, x, segs, {'hp': [entry]})
            ce._case(case, site=site)
            so = cv.site_out[site]
            detail[case] = {'adjudicated': bool(so.get('provenance_adjudicated')), 'statuses': so['statuses'],
                            'searched': any(x_.get('segment') == segs[-1]['name'] for x_ in so['statuses']),
                            'site_items': sorted({i['class'] for i in it if i['subject'] == site}),
                            'classes': ce.classes(it)}
        out['VD2-HP-SEARCH'] = all(d['searched'] and d['site_items'] for d in detail.values())
        out['_VD2-HP-SEARCH'] = detail
    finally:
        ce.capture_hook = None
    return out


GROUPS = [('CTX-INDICATOR', ctx_indicator), ('HP-SEMCLASS', hp_semclass), ('HP-RECORDS', hp_records)]
IDS = [g[0] for g in GROUPS]

