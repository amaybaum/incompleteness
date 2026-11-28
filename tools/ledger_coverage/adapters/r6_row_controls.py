"""Runners of design r6 rows that had no runner (amendments 1 and 6 and the named obligations of R6.ANCH.10,
R6.ANCH.12, R6.CTRL.11, R6.HIT.2, R6.REPRO.3, R6.DELEG.14 and R6.TREE.12).

Each control runs the tool on the synthetic configuration (synthetic_fixture.Syn) through the whole of sec. 6.3 on
the in-memory host (synthetic_fixture.Runner.cli), on the post-freeze world (postfreeze_controls.World), or, where
the row names an in-process stage, the engine's own stage on an in-memory tree. Every run is captured by the
calling runner's recorder and named as the expectation case it is the evidence of; the gate decides each row from
that evidence alone. A case whose fixture is not built here has no evidence and its control records FAIL, naming the
case. GROUPS are run by conformance_controls.py with its `check` and recorder; anchor_controls and out_adapters by
engine_controls.py; rt_shift and rt_m are helpers for a1_controls.py, which holds the A1 world at F.
"""
import copy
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

def ctx_indicator(r, check, rec):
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


def hp_semclass(r, check, rec):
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


def hp_records(r, check, rec):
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


# ---- OUT-ADAPTERS (R6.OUT.25), run by engine_controls' op-A record fixture --------------------------------------

OUTAD_POS = 'a run whose adapters read the Phase-0 and Phase-2 record directories (positive)'
OUTAD_NEG = 'the same run with one adapter input blob changed (countercase)'
OUTAD_ALL = json.dumps({'all': 'adapter inputs read', 'have': {'blob_hash_listed_in': 'adapters'}}, sort_keys=True)
OUTAD_EQ = "adapters differs from the first run only in the changed input's blob hash"


def _adapter_inputs(repo, argv):
    """{path: sha256} of the inputs the run's configuration pins for its adapters to read (each adapter's main input
    and its companions), read from the configuration the run names."""
    rev, path = argv[argv.index('--config') + 1].split(':', 1)
    cfg = json.loads(repo.read(rev, path))
    out = {}
    for spec in (cfg.get('adapters') or {}).values():
        if isinstance(spec, dict) and isinstance(spec.get('path'), str):
            out[spec['path']] = spec['blob_sha256']
            for c in spec.get('companion') or []:
                out[c['path']] = c['blob_sha256']
    return out


def _strings(v):
    if isinstance(v, str):
        return {v}
    if isinstance(v, dict):
        return set().union(*[_strings(x) for x in v.values()]) if v else set()
    if isinstance(v, list):
        return set().union(*[_strings(x) for x in v]) if v else set()
    return set()


def out_adapters(cap, repo, runs):
    """`runs`: [(case, result, argv)] of the positive run and the countercase. States, per case, what the two
    invariants of the row observe: every pinned adapter input's sha256 occurs in the result's `adapters` list; and the
    two `adapters` lists differ only by the changed input's hash."""
    detail = {}
    listed = {}
    for case, res, argv in runs:
        inputs = _adapter_inputs(repo, argv)
        got = _strings(res.get('adapters'))
        missing = sorted(p for p, h in inputs.items() if h not in got)
        listed[case] = (inputs, res.get('adapters'))
        detail[case] = {'inputs': inputs, 'not_listed': missing}
        cap.attest(case, {OUTAD_ALL: bool(inputs) and not missing})
    (i1, a1), (i2, a2) = listed[OUTAD_POS], listed[OUTAD_NEG]
    changed = [(i1[p], i2[p]) for p in i1 if p in i2 and i1[p] != i2[p]]
    only = len(changed) == 1 and a1 != a2 and \
        json.dumps(a1, sort_keys=True).replace(changed[0][0], changed[0][1]) == json.dumps(a2, sort_keys=True)
    cap.attest(OUTAD_NEG, {'equals': OUTAD_EQ if only else
                           ('the adapters lists are equal' if a1 == a2 else 'the adapters lists differ otherwise')})
    detail['changed_inputs'] = changed
    detail['only_the_changed_hash_differs'] = only
    return all(not d['not_listed'] for d in detail.values() if isinstance(d, dict) and 'not_listed' in d) and only, \
        detail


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


# ---- OUT-EXPLAIN (R6.OUT.22) ------------------------------------------------------------------------------------

EXPLAIN_FIELDS = ['subject id and kind', 'anchor and its hashes', 'provenance chain',
                  'rule id and rule blob hash, or null', "each matcher's result", 'resulting state']
EXPLAIN_POS = 'a run with a site, a hit, a file, a pin and an item, one item REVIEW_REQUIRED'
EXPLAIN_NEG = "the same result with one subject's explanation removed (countercase)"
EXPLAIN_ALL = json.dumps({'all': 'subjects', 'have': {'explanation': EXPLAIN_FIELDS}}, sort_keys=True)
EXPLAIN_RES = json.dumps({'all': 'items[decision=REVIEW_REQUIRED]',
                          'have': {'resolution_needed': 'record kind and fields'}}, sort_keys=True)
EXPLAIN_RULE = "each explanation's rule blob hash equals the sha256 of the rule file's blob"
# one explanation key per field of R6.OUT.22
EXPLAIN_KEYS = ('subject', 'anchor', 'provenance', 'rule', 'matchers', 'state')


def _subjects(res):
    """(kind, entry) of every subject the result reports: sites, hits, files (file_conformance), pins and items."""
    out = []
    for kind, key in (('site', 'sites'), ('hit', 'hits'), ('file', 'file_conformance'), ('pin', 'pins'),
                      ('item', 'items')):
        for x in (res or {}).get(key) or []:
            if isinstance(x, dict):
                out.append((kind, x))
    return out


def _rule_blob(repo, commit, rule):
    data = repo.read(commit, rule.get('path')) if isinstance(rule, dict) and rule.get('path') else None
    return sha(data) if data is not None else None


def out_explain(r, check, rec):
    """A coverage run of the synthetic configuration over pin..H and the ledgered H..X, X adding a line that carries
    a review-profile hit (a REVIEW_REQUIRED item); then the same result with one subject's explanation removed,
    validated against the tool's JSON Schema (engine/schema.py)."""
    from ledger_coverage.engine import schema as schemamod
    syn = sf.Syn()
    edits = [('Closing words of the file.', ['Closing words of the file.', '', 'A beta word on an added line.'])]
    X, c, p, h = sf.y_world(syn, edits)
    code, res = r.cli(syn.repo, ['coverage', '--commit', X, '--check', 'zc', '--segment', '%s..%s' % (syn.pin, syn.H),
                                 '--segment', '%s..%s=%s:syn/patch.json' % (syn.H, X, c)], c, p, h)
    subj = _subjects(res)
    kinds = sorted({k for k, _ in subj})
    lacking = [(k, x.get('site_id') or x.get('subject') or x.get('file')) for k, x in subj
               if not (isinstance(x.get('explanation'), dict) and all(f in x['explanation'] for f in EXPLAIN_KEYS))]
    review = [i for i in (res or {}).get('items') or [] if i.get('decision') == 'REVIEW_REQUIRED']
    res_ok = bool(review) and all(isinstance(i.get('resolution_needed'), dict) and i['resolution_needed'].get('record')
                                  and i['resolution_needed'].get('fields') for i in review)
    rule_ok = bool(subj) and not lacking and all(
        x['explanation']['rule'] is None or (isinstance(x['explanation']['rule'], dict) and
                                             x['explanation']['rule'].get('blob_sha256') ==
                                             _rule_blob(syn.repo, c, x['explanation']['rule']))
        for _, x in subj)
    att = {EXPLAIN_ALL: bool(subj) and not lacking, EXPLAIN_RES: res_ok,
           'equal_field': EXPLAIN_RULE if rule_ok else 'not every subject carries an explanation with its rule'}
    # the countercase: one subject's explanation removed from the same result, which is then validated
    mutated = json.loads(json.dumps(res))
    removed = None
    for k, x in _subjects(mutated):
        if 'explanation' in x:
            del x['explanation']
            removed = (k, x.get('site_id') or x.get('subject'))
            break
    errors = schemamod.validate(mutated)
    named = [e for e in errors if 'explanation' in e]
    rec.capture_doc('schema validation of the mutated result (engine/schema.py)',
                    {'operation': 'schema-validation', 'removed': removed, 'errors': errors, 'result': mutated},
                    attested={'outcome': 'PREDICATE' if named else 'NO_SCHEMA_ERROR',
                              'schema_errors': ['missing explanation'] if named else errors})
    check('OUT-EXPLAIN', 'every subject carries an explanation (R6.OUT.22); its removal is a schema error',
          'all subjects explained, REVIEW items name resolution_needed, rule blob hashes equal; the mutated result '
          'fails the schema with a missing explanation',
          {'exit': code, 'subject_kinds': kinds, 'subjects': len(subj), 'lacking_explanation': lacking[:10],
           'review_items': len(review), 'resolution_needed': res_ok, 'removed': removed, 'schema_errors': errors[:5]},
          bool(subj) and not lacking and res_ok and rule_ok and bool(named),
          cases=[(EXPLAIN_POS, {}), (EXPLAIN_NEG, {})], attested={EXPLAIN_POS: att})


# ---- REPRO-PYVER (R6.CTRL.12, R6.REPRO.3) ---------------------------------------------------------------------

PYVER_ANCHORS = 'record_checks.anchors_sha256'
PYVER_ACROSS = 'two runs and two distinct CPython minor versions'


def _other_cpython():
    """An installed CPython 3 interpreter of another minor version than this one, or None."""
    import glob
    import subprocess
    import sys
    mine = '%d.%d' % sys.version_info[:2]
    for path in sorted(set(glob.glob('/usr/bin/python3.[0-9]*') + glob.glob('/usr/local/bin/python3.[0-9]*'))):
        if path.endswith('-config'):
            continue
        try:
            got = subprocess.run([path, '-I', '-S', '-c', 'import sys,platform;print("%d.%d" % sys.version_info[:2],'
                                  ' platform.python_implementation())'], capture_output=True, timeout=30)
        except (OSError, subprocess.SubprocessError):
            continue
        ver, _, impl = got.stdout.decode().strip().partition(' ')
        if got.returncode == 0 and impl == 'CPython' and ver != mine and ver >= '3.11':
            return path, ver
    return None, None


def repro_pyver(r, check, rec):
    """Op A on the synthetic record fixture in an on-disk clone, run from the clone's entry point once under this
    interpreter and once under another CPython minor version; the anchors' hash and the engine hash compared."""
    import os
    import subprocess
    import sys
    import tempfile
    other, other_ver = _other_cpython()
    if other is None:
        check('REPRO-PYVER', 'anchors equal under two CPython minor versions', 'HASH_EQUAL', 'no second CPython '
              'minor version is installed', False)
        return
    root = os.path.realpath(tempfile.mkdtemp(prefix='pyver-', dir=r.out_root))
    env = sf._fixture_env(tempfile.mkdtemp(prefix='pyver-scratch-', dir=root))
    repo, args = sf._small_git_world(tempfile.mkdtemp(prefix='pyver-world-', dir=root), env, record=True)
    entry = os.path.join(repo, 'tools', 'ledger_coverage.py')
    runs = []
    identities = {}
    # amendment 12 D5: per run, an interpreter-identity file written in this job by the executable the run's
    # retained argv names (argv[0])
    ident_code = ('import json, sys; open(sys.argv[1], "w").write(json.dumps({"implementation": '
                  'sys.implementation.name, "version_info": list(sys.version_info[:3]), "executable": sys.executable}, '
                  'sort_keys=True) + "\\n")')
    for n, (exe, ver) in enumerate(((sys.executable, '%d.%d' % sys.version_info[:2]), (other, other_ver)), 1):
        output = tempfile.mkdtemp(prefix='pyver-out-', dir=root)
        argv = [exe] + sf._harness_command(entry, repo, output, args)[1:]
        proc = subprocess.run(argv, cwd=repo, env=env, capture_output=True)
        run = rec.capture(argv, proc.returncode, output)
        ident = os.path.join(root, 'interpreter-%d.json' % n)
        subprocess.run([exe, '-I', '-S', '-c', ident_code, ident], cwd=repo, env=env, capture_output=True)
        if os.path.isfile(ident):
            with open(ident, 'rb') as f:
                identities['interpreter-%d.json' % n] = f.read()
        doc = json.loads(run['result'][1]) if run.get('result') else {}
        runs.append({'python': ver, 'exit': proc.returncode, 'stderr': proc.stderr.decode('utf-8', 'replace')[-400:],
                     'anchors_sha256': (doc.get('record_checks') or {}).get('anchors_sha256'),
                     'anchors': (doc.get('record_checks') or {}).get('anchors'),
                     'pin_findings': (doc.get('record_checks') or {}).get('pin_findings'),
                     'engine': (doc.get('engine') or {}).get('blob_sha256')})
    a, b = runs
    equal = a['anchors_sha256'] is not None and a['anchors_sha256'] == b['anchors_sha256'] and \
        a['python'] != b['python'] and a['engine'] is not None and a['engine'] == b['engine']
    att = {'outcome': 'HASH_EQUAL' if equal else 'HASH_DIFFERS', 'equal_field': PYVER_ANCHORS if equal else None,
           'equal_across': PYVER_ACROSS if equal else None}
    check('REPRO-PYVER', 'op A builds the same anchors under two CPython minor versions', 'record_checks.'
          'anchors_sha256 and engine.blob_sha256 equal across the two runs; no pin finding', runs,
          equal and a['pin_findings'] == [] == b['pin_findings'] and a['exit'] == b['exit'] == 0,
          cases=[('', {}), ('run2', {})], attested={'': att}, files=identities,
          procedure={'name': 'pyver', 'lib': 'hash', 'run_cases': ['', 'run2'],
                     'identities': ['interpreter-1.json', 'interpreter-2.json']})


# ---- CONFIG-REFS (R6.RECON.33, R6.CFG.4) -----------------------------------------------------------------------

CFG_POS = ('a configuration whose records entries each carry a kind of the enumeration with a record of the mapped '
           'schema, roles.side_change_classes also listed in records with the same blob, retirement {name, issue}, '
           'executed_suffixes holding the design floor and .js added (positive)')
CFG_SUFFIX = 'countercase: executed_suffixes lacking .py, or set to [".none"] (it must contain the design floor)'
CFG_KIND = 'countercase: a records entry of a kind outside the enumeration'
CFG_SCHEMA = "countercase: a records entry whose record has a schema other than its kind's"
CFG_ROLE = 'countercase: roles.side_change_classes not listed in records, or listed with another blob'
CFG_RET = 'countercase: retirement.issue a string, or retirement without name'
CFG_DEFAULT = 'countercase: a check carrying default_for (a key outside R6.CFG.4)'
CFG_TOP = 'countercase: a configuration with a top-level notes or sites key'
CFG_USAGE = 'countercase: an op B or op D run without --check'
FLOOR = ['.py', '.lean', '.yml', '.yaml', '.sh']


def config_refs(r, check, rec):
    """Each case is one coverage run of a configuration built on the synthetic one with every records entry of an
    enumerated kind (its reviews, kind review, and one side-change class record, kind side-change-classes, that
    roles.side_change_classes names), retirement {name, issue} with an integer issue and executed_suffixes."""
    syn = sf.Syn()
    pd = sf.patch_doc(syn.H, [])
    classes_path = 'syn/side-classes.json'
    cls_doc = {'schema': 'oi-side-change-classes/1', 'record_id': 'syn-classes', 'author': sf.WRITER,
               'supersedes': None, 'classes': [{'id': 'notes', 'prefixes': ['syn/note.txt'],
                                                 'pins': [{'path': 'syn/note.txt',
                                                           'blob_sha256': sha(b'merge one\n')}]}]}
    hits_doc = {'schema': 'oi-hit-classification/1', 'record_id': 'syn-hits', 'author': sf.WRITER,
                'supersedes': None, 'classifications': []}

    def run(case, suffixes=FLOOR + ['.js'], kind=None, cls_ref=True, cls_listed=True, retirement=None, check_key=None,
            top=None, argv_tail=('--check', 'zc')):
        files = {'syn/patch.json': pd, classes_path: jb(cls_doc)}
        ref = {'path': classes_path, 'blob_sha256': sha(files[classes_path])}
        records = []
        if cls_listed:
            listed = dict(ref) if cls_listed is True else dict(ref, blob_sha256=cls_listed)
            records.append(dict(kind='side-change-classes', **listed))
        records.extend(syn.chain(files, classes_path, sf.REVIEWER))
        if kind is not None:
            # one further reference: (kind, schema of the record it names)
            files['syn/extra-record.json'] = jb(hits_doc)
            records.append({'kind': kind, 'path': 'syn/extra-record.json',
                            'blob_sha256': sha(files['syn/extra-record.json'])})
            records.extend(syn.chain(files, 'syn/extra-record.json', sf.REVIEWER))
        extra = {'retirement': retirement or {'name': 'synthetic', 'issue': 1593},
                 'roles': {'scientific_base': syn.H, 'pin': syn.pin, 'side_change_classes': ref if cls_ref else None}}
        if suffixes is not None:
            extra['executed_suffixes'] = suffixes
        extra.update(top or {})
        v = {'patch_sha': sha(pd), 'files': files, 'add_records': records, 'extra': extra}
        if check_key:
            c0, p0, _, _ = syn.build(dict(v))
            checks = json.loads(syn.repo.read(c0, p0))['checks']
            v['extra'] = dict(extra, checks=[dict(checks[0], **check_key)])
        c, p, h, _ = syn.build(v)
        code, res = r.cli(syn.repo, ['coverage', '--commit', syn.H] + list(argv_tail), c, p, h)
        return case, code, res

    runs = [run(CFG_POS),
            run(CFG_SUFFIX, suffixes=['.lean', '.yml', '.yaml', '.sh', '.js']), run(None, suffixes=['.none']),
            run(CFG_KIND, kind='owner-authorization'),
            run(CFG_SCHEMA, kind='hp-adjudication'),
            run(CFG_ROLE, cls_listed=False), run(None, cls_listed='0' * 64),
            run(CFG_RET, retirement={'name': 'synthetic', 'issue': '1593'}), run(None, retirement={'issue': 1593}),
            run(CFG_DEFAULT, check_key={'default_for': 'coverage'}),
            run(CFG_TOP, top={'notes': 'a note'}), run(None, top={'sites': []}),
            run(CFG_USAGE, argv_tail=())]
    got = {}
    for i, (case, code, res) in enumerate(runs):
        got['%02d %s' % (i, case or '(further variant of the case before)')] = (
            code, stop_class(res), ((res or {}).get('stop') or {}).get('message', '')[:160])
    pos = runs[0]
    holds = pos[1] in (0, 10, 20) and not stop_class(pos[2]) and \
        all((c, stop_class(x)) == (65, 'CONFIG_INVALID') for _, c, x in runs[1:-1]) and runs[-1][1] == 64
    check('CONFIG-REFS', 'R6.RECON.33: enumerated record kinds and their schemas, roles.side_change_classes listed '
          'with its blob, retirement {name, issue}, executed_suffixes with the floor; unknown keys refused; no default '
          'check', 'the positive configuration runs without a stop; each countercase ERROR CONFIG_INVALID; no '
          '--check USAGE', got, holds, cases=[(c, {}) if c else None for c, _, _ in runs])


# ---- LC-7 (R6.TREE.12), DELEG-RECDIR (R6.DELEG.14) and HIT-REPLACEMENT (R6.HIT.2) ----------------------------------

LC7_C = ('derived artifact gen.txt (in the configuration\'s derived set) changed on both sides: H "v0\\n", C "v1\\n", '
         'M "v2\\n"; L carrying C\'s bytes')
LC7_M = "the same with L carrying M's bytes"
# the entry point's generated-artifact argument of the landing check (cli.op_execution: `ex.landing(...)`); the
# configuration has no field that names a derived set, so the tool decides gen.txt by this argument alone
LANDING_GENERATED = r'\.(tex|pdf)$'


def lc7(r, check, rec):
    """The landing check (execution.Execution.landing) on an in-memory H, C, M and L for a derived artifact changed on
    both sides; gen.txt is not a ledgered path."""
    import re
    from types import SimpleNamespace
    from ledger_coverage.engine import controls_engine as ce, execution as exmod, gitobj
    from ledger_coverage.adapters import control_records
    repo = gitobj.Overlay(None)
    H = repo.add_commit({'gen.txt': b'v0\n', 'src.md': b'source\n'}, [], 'H')
    C = repo.add_commit({'gen.txt': b'v1\n', 'src.md': b'source\n'}, [H], 'C')
    M = repo.add_commit({'gen.txt': b'v2\n', 'src.md': b'source\n'}, [H], 'M')
    led = ce.ledger(H, [], repo)
    got = {}
    for case, blob in ((LC7_C, b'v1\n'), (LC7_M, b'v2\n')):
        L = repo.derive(M, {'gen.txt': blob}, parents=[M, C], subject='landing')
        ex = exmod.Execution(SimpleNamespace(repo=repo), H, C, led, M=M, L=L, C=C)
        ex.landing(re.compile(LANDING_GENERATED))
        rec.capture_doc('execution landing checker (engine/execution.py)', control_records.stage_doc(
            ex.items, operation='execution.landing', roles={'H': H, 'C': C, 'M': M, 'L': L},
            landing={'path': 'gen.txt', 'bytes': blob.decode(), 'parents': repo.parents(L)},
            landing_compositions=ex.compositions, generated_argument=LANDING_GENERATED))
        got[case] = [(i['obligation'], i['class'], i['decision']) for i in ex.items]
    want = [('MAIN', 'delegated-evidence-missing', 'REVIEW_REQUIRED')]
    check('LC-7', 'a derived artifact changed on both sides is REVIEW_REQUIRED delegated-evidence-missing (MAIN) for '
          'every candidate L', 'each landing: exactly one MAIN REVIEW_REQUIRED delegated-evidence-missing', got,
          all(v == want for v in got.values()), cases=[(LC7_C, {}), (LC7_M, {})])


RECDIR_BAD = ['a path under the record directory whose blob at the evaluated tree differs from F',
              'an addition outside the subdirectory execution/ of the record directory',
              'an addition under execution/ that the contract does not enumerate']
RECDIR_POS = ('additions under execution/ limited to the files the contract enumerates (A1: execution/RESULT.md and '
              'the two result.json files) (positive)')
RECDIR = 'syn/plan/'
# the contract's enumeration of the files execution/ may add (A1: execution/RESULT.md and the two result.json files),
# stated in the class's params
RECDIR_FILES = ['execution/RESULT.md', 'execution/coverage/result.json', 'execution/execution/result.json']


def deleg_recdir(r, check, rec):
    """The delegation contract's class record-dir (adapters/deleg_record_dir.py, admitted by its blob as the
    configuration admits a class adapter) verified natively by engine/delegation.py at an evaluated tree X against F."""
    from ledger_coverage.engine import config as cfgmod, delegation as delmod, gitobj
    from ledger_coverage.adapters import control_records
    mod_path = sf.AD + 'deleg_record_dir.py'
    module = sf.module_bytes('deleg_record_dir.py')
    repo = gitobj.Overlay(None)
    plan = {RECDIR + 'PREREG.md': b'# plan\n', RECDIR + 'records.json': b'{}\n'}
    F = repo.add_commit(dict(plan, **{mod_path: module}), [], 'F')
    mod, _ = cfgmod.admit_module(repo, F, {'adapter': 'record-dir', 'adapter_version': 2,
                                            'module': {'path': mod_path, 'blob_sha256': sha(module)}}, 'delegation')
    doc = {'schema': delmod.delegation_schema, 'classes': [
        {'id': 'record-dir', 'adapter': 'record-dir', 'kind': 'record-dir', 'paths': [RECDIR],
         'params': {'execution_files': RECDIR_FILES}, 'evidence': []}]}
    dele = delmod.Delegation(doc, {'record-dir': mod})
    trees = [(RECDIR_BAD[0], {RECDIR + 'records.json': b'{"changed": true}\n'}),
             (RECDIR_BAD[1], {RECDIR + 'notes.md': b'added outside execution/\n'}),
             (RECDIR_BAD[2], {RECDIR + 'execution/extra.txt': b'not enumerated\n'}),
             (RECDIR_POS, {RECDIR + p: b'result\n' for p in RECDIR_FILES})]
    got = {}
    for case, change in trees:
        X = repo.derive(F, change, parents=[F], subject='evaluated tree')
        items, report = dele.verify(repo, {'freeze': F, 'candidate': X}, None, {'splices': []})
        rec.capture_doc('delegation record-dir (engine/delegation.py)', control_records.stage_doc(
            items, operation='execution delegation', roles={'F': F, 'X': X}, delegation=report,
            changed_paths=sorted(change)))
        got[case] = sorted({i['class'] for i in items})
    holds = all('delegated-evidence-invalid' in got[c] for c in RECDIR_BAD) and \
        'delegated-evidence-invalid' not in got[RECDIR_POS]
    check('DELEG-RECDIR', 'record-dir: the record directory equals F; additions only under execution/ and only the '
          'enumerated files', 'three FAIL delegated-evidence-invalid; the enumerated additions none', got, holds,
          cases=[(c, {}) for c, _ in trees])


HITR_NEW = ('a hit in a ledgered replacement image whose profile pattern is absent from the FROM region, with no record '
            'or rule')
HITR_OLD = ('a hit in a ledgered replacement image whose profile pattern is present in the FROM region, with no record '
            'or rule')


def hit_replacement(r, check, rec):
    """Op C on the synthetic configuration, X replacing one unsited line by a ledgered splice whose image carries a
    review-profile hit: `beta` (absent from the FROM line) and `Axiom Z` (present in it)."""
    syn = sf.Syn()
    got = {}
    for case, edit in ((HITR_NEW, ('Closing words of the file.', ['Closing words with a beta word.'])),
                       (HITR_OLD, ('Axiom Z is the named premise of the synthetic world.',
                                   ['Axiom Z is restated in the synthetic world.']))):
        X, c, p, h = sf.y_world(syn, [edit])
        code, res = sf.run_exec(r, syn, X, c, p, h)
        got[case] = (code, classes(res))
    holds = 'new-pattern-in-replacement' in got[HITR_NEW][1] and 'unclassified-in-replacement' in got[HITR_OLD][1] \
        and all(v[0] == 10 for v in got.values())
    check('HIT-REPLACEMENT', 'R6.HIT.2: op C decides a hit in a replacement image by the FROM region',
          'REVIEW_REQUIRED new-pattern-in-replacement; REVIEW_REQUIRED unclassified-in-replacement', got, holds,
          cases=[(HITR_NEW, {}), (HITR_OLD, {})])


# ---- RECON-FIELDS and REVIEW-SCHEMA (R6.RECON.30, R6.RECON.31, R6.RECON.21): op C on the post-freeze world -------

def _pfc():
    from ledger_coverage.adapters import postfreeze_controls as pfc
    return pfc


def _disposition(res, path):
    """'<disposition>, category <n>' of the path in the result's dispositions, or None."""
    d = [x for x in (res or {}).get('dispositions') or [] if x.get('path') == path]
    return '%s, category %s' % (d[0].get('disposition'), d[0].get('category')) if len(d) == 1 else None


def _failed(res):
    return sorted({str(x) for sc in (res or {}).get('side_changes') or [] for ev in sc.get('record_conditions') or []
                   for x in ev.get('failed') or []})


RF_POS = ('a mode-only change of a ledgered path on M (100644 to 100755), the commit listed in side_change_commits and '
          'every other condition holding (positive)')
RF_EMPTY = 'countercase: the same mode-only change with side_change_commits empty'
RF_DELETED = 'countercase: a ledgered path deleted at M'
RF_X = "countercase: x naming the path's blob at C where C differs from X"
RF_NOT_BUILT = [
    'a no-effect entry whose conclusions name an edit removed by a revised plan, read against the configuration it '
    'names (positive: no form failure)',
    "countercase: an entry for a path with a suffix of the configuration's executed_suffixes whose method does not "
    'contain the l blob id',
    'countercase: an entry for a path a delegation class covers whose method does not contain the l blob id',
    'an entry for an executed path outside the suffix floor (an extensionless script a workflow runs) whose method names '
    'the check re-run at l, accepted by the review (positive)']


def recon_fields(r, check, rec):
    """Cases 1 to 4 on the post-freeze world: M changes only the ledgered file's mode, or deletes it; the drafted
    record (engine/reconcile.py draft) as the case states. Cases 5 to 8 need a revised plan, an executed ledgered path
    and a delegated ledgered path in the synthetic ledger, which this fixture does not build: they are not run, and the
    control fails until they are."""
    pfc = _pfc()
    got, cases = {}, []

    def mode_world():
        w = pfc.World(r)
        w.M = w.repo.derive(w.syn.H, {sf.DOC: ('exec', w.repo.read(w.syn.H, sf.DOC))}, parents=[w.syn.H],
                            subject='mode-only change on main')
        return w

    def run(case, w, doc):
        rev, path, _ = w.standard(doc)
        code, res = w.run(['%s:%s' % (rev, path)])
        got[case] = {'exit': code, 'classes': classes(res), 'failed': _failed(res),
                     'disposition': _disposition(res, sf.DOC)}
        cases.append((case, {}))
        return res
    w = mode_world()
    res = run(RF_POS, w, w.record())
    rec.pending[-1]['attested'] = {'equals': "the path's disposition is reconciled, category 1"
                                   if _disposition(res, sf.DOC) == 'reconciled, category 1' else _disposition(res, sf.DOC)}
    w = mode_world()
    doc = w.record()
    doc['paths'][0]['side_change_commits'] = []
    run(RF_EMPTY, w, doc)
    w = pfc.World(r)
    doc = w.record()
    w.M = w.repo.derive(w.M, {sf.DOC: None}, parents=[w.M], subject='ledgered path deleted on main')
    doc['M'] = w.M
    doc['paths'][0]['side_change_commits'] = doc['paths'][0]['side_change_commits'] + [w.M]
    run(RF_DELETED, w, doc)
    w = pfc.World(r)
    doc = w.record()
    C = w.repo.derive(w.X, {sf.DOC: w.repo.read(w.X, sf.DOC) + b'\nA line added after X.\n'}, parents=[w.X],
                      subject='C')
    doc['paths'][0]['x'] = w.repo.blob_id(C, sf.DOC)
    doc['paths'][0]['x_sha256'] = sha(w.repo.read(C, sf.DOC))
    run(RF_X, w, doc)
    holds = (not {'base-drift', 'record-invalid'} & set(got[RF_POS]['classes']) and
             got[RF_POS]['disposition'] == 'reconciled, category 1' and
             'base-drift' in got[RF_EMPTY]['classes'] and 'RC1' in got[RF_EMPTY]['failed'] and
             'base-drift' in got[RF_DELETED]['classes'] and 'RC2' in got[RF_DELETED]['failed'] and
             'base-drift' in got[RF_X]['classes'] and 'RC8' in got[RF_X]['failed'])
    got['not run (fixture not built)'] = RF_NOT_BUILT
    check('RECON-FIELDS', 'R6.RECON.30 entry fields: side_change_commits (RC1), m (RC2), x (RC8), the executed-path '
          'method rule', 'cases 1 to 4 as stated; cases 5 to 8 run', got, False if RF_NOT_BUILT else holds, cases=cases)


RV_POS = ('a review record with reviewer, reviewed {path, blob_sha256} matching the record, method naming a full object '
          'id, and verdicts {item, verdict, reason} covering the item ids of the table, for each reviewed kind of the '
          'table (an HP record by sites[].site_id; a context or hit-classification record by each element\'s id) '
          '(positive)')
RV_REASON = 'countercase: a verdict entry without reason, or with a key outside the table'
RV_PATH = "countercase: reviewed naming the record's blob under another path"
RV_METHOD = 'countercase: method naming no full object id'
RV_ITEMS = ('countercase: verdicts whose item strings are not the item ids of the table (for example "entry 1", or an '
            'HP review keyed by entries)')
RV_DIR = 'countercase: a reconciliation record without a review in its own directory, its only review lying in another directory'
RV_WIDE_POS = ('a widening review of kind widening with replaces naming the superseded blob and one verdict for each item '
               'id of the difference rule, all accept (positive)')
RV_WIDE_KIND = 'countercase: a widening review without kind widening, or without replaces'
RV_WIDE_ITEM = 'countercase: a widening review that omits the item field:<key> of a changed top-level key'
RV_WIDE_CFG = 'countercase: a configuration carrying a widening_review key'


def review_schema(r, check, rec):
    """The review of a reconciliation record on the post-freeze world (op C), one run per case; the widening cases
    on the synthetic configuration's widened allow rule file (op D, terms)."""
    from ledger_coverage.engine import records as recmod
    from ledger_coverage.adapters.identity_fixture import review_record
    pfc = _pfc()
    got, cases = {}, []

    def review(w, path, data, mutate=None, reviewed_path=None):
        doc = json.loads(data)
        rv = {'schema': recmod.review_schema, 'reviewer': sf.REVIEWER,
              'reviewed': {'path': reviewed_path or path, 'blob_sha256': sha(data)},
              'method': 'read every object the record names, at main %s' % w.M,
              'verdicts': [{'item': i, 'verdict': 'accept', 'reason': 'recomputed from git objects'}
                           for i in recmod.item_ids(doc)]}
        rv = review_record(rv)
        if mutate:
            # applied to the constructed review, so that the fixture defaults (a verdict's reason) do not undo it
            mutate(rv, w)
        return jb(rv)

    def run(case, mutate=None, reviewed_path=None, review_dir=None):
        w = pfc.World(r)
        data = jb(w.record())
        path = pfc.RD + 'rec.json'
        rp = (review_dir or pfc.RD) + 'rec.review.json'
        rev = w.rev({path: data, rp: review(w, path, data, mutate, reviewed_path)})
        code, res = w.run(['%s:%s' % (rev, path)])
        got[case or 'the same countercase: a verdict key outside the table'] = {
            'exit': code, 'classes': classes(res), 'record_invalid': pfc.invalid(res, path)}
        cases.append((case, {}) if case else None)
    run(RV_POS)
    run(RV_REASON, lambda rv, w: rv['verdicts'][0].pop('reason'))
    run(None, lambda rv, w: rv['verdicts'][0].update(note='a key outside the table'))
    run(RV_PATH, reviewed_path=pfc.RD + 'other.json')
    # the method countercase is bound to the record base here, so that the record commit does not complete its method
    run(RV_METHOD, lambda rv, w: rv.update(method='read every object the record names', revision=w.M))
    run(RV_ITEMS, lambda rv, w: rv['verdicts'][0].update(item='entry 1'))
    run(RV_DIR, review_dir=pfc.RD2)
    # widening reviews: the synthetic allow rule file widened to a second file, with its widening review
    syn = sf.Syn()
    pd = sf.patch_doc(syn.H, [])
    base = {'patch_sha': sha(pd), 'files': {'syn/patch.json': pd}, 'allow_widened': True, 'widening_review': True}

    def wide(case, **v):
        c, p, h, _ = syn.build(dict(base, **v))
        code, res = r.cli(syn.repo, ['terms', '--commit', syn.H], c, p, h)
        got[case] = {'exit': code, 'classes': classes(res), 'stop': stop_class(res)}
        cases.append((case, {}) if case else None)
    wide(RV_WIDE_POS)
    wide(RV_WIDE_KIND, widening_replaces=None)
    wide(RV_WIDE_ITEM, widening_items=[])
    wide(RV_WIDE_CFG, widening_review_cfg={'path': 'syn/rules-allow-v2.widen.json'})
    bad = [RV_REASON, RV_PATH, RV_METHOD, RV_ITEMS, RV_DIR]
    holds = (not {'base-drift', 'record-invalid'} & set(got[RV_POS]['classes']) and
             all({'base-drift', 'record-invalid'} <= set(got[c]['classes']) for c in bad) and
             not {'base-drift', 'record-invalid'} & set(got[RV_WIDE_POS]['classes']) and not got[RV_WIDE_POS]['stop'] and
             'record-invalid' in got[RV_WIDE_KIND]['classes'] and 'record-invalid' in got[RV_WIDE_ITEM]['classes'] and
             (got[RV_WIDE_CFG]['exit'], got[RV_WIDE_CFG]['stop']) == (65, 'CONFIG_INVALID'))
    check('REVIEW-SCHEMA', 'R6.RECON.31 review records and widening reviews', 'positives without record-invalid; each '
          'countercase record-invalid (and base-drift for the reconciliation review); widening_review in the '
          'configuration ERROR CONFIG_INVALID', got, holds, cases=cases)


RS_CASES = [
    'a record that conforms to every key table of R6.RECON.30 and to the conditions stated beside them (positive)',
    'countercase: changes_decisions_on_X missing, null, {} or ""',
    'countercase: an offset written 5.0, or true, in a splice, a protected range or a resolution',
    'countercase: a splice translation "shift"',
    'countercase: a record of schema oi-reconciliation/1 read by the run',
    'countercase: two entries with one path',
    'countercase: an entry whose splices list holds an element for a splice the ledger does not have for the path',
    "countercase: an entry whose splices list holds the path's splices in another order than the ledger's",
    'countercase: a splice translation given as an integer other than start_M - start_H',
    "an equal-length change on M before a splice, the splice's translation 0 (positive)",
    'countercase: the same change with translation "identity" (the prefix agreement fails)']
RS_NOT_BUILT = [
    'a review record, a reassessment, an edit-id migration record and a side-change class record, each conforming to '
    'its key tables of R6.RECON.31, R6.RECON.32 and R6.RECON.34 (positive, one record per kind)',
    'countercase (conformance mutants): each mutant of CONFORMANCE-MUTANTS.json (sha256 '
    '2420f2042525b99fcc615d174257d6395535dc6712893991787738f014f4a486), applied (R6.RECON.29) to the positive record '
    'of its kind, run separately and recorded with its id (table, key path, violation); the recorded ids equal the '
    'list']
RS_EDITS = [('# synthetic', ['# synthetic', '', 'Preface line one.']),
            ('Intro to the list:', ['Intro to the list, revised:'])]


def recon_schema(r, check, rec):
    """The drafted reconciliation record of a two-splice ledger (the post-freeze world with two edits), and each
    countercase applied to it, one op C run per case. The records of the other kinds and the 950 conformance mutants
    are not built here: those two cases are not run, and the control fails until they are."""
    pfc = _pfc()
    got, cases = {}, []

    def run(case, mutate=None, world=None):
        w = world or pfc.World(r, edits=RS_EDITS)
        doc = w.record()
        if mutate:
            mutate(doc)
        rev, path, _ = w.standard(doc)
        code, res = w.run(['%s:%s' % (rev, path)])
        got[case] = {'exit': code, 'classes': classes(res), 'failed': _failed(res),
                     'disposition': _disposition(res, sf.DOC)}
        cases.append((case, {}))
        return res

    def splice(doc, k=0):
        return doc['paths'][0]['splices'][k]
    run(RS_CASES[0])
    run(RS_CASES[1], lambda d: d.pop('changes_decisions_on_X'))
    run(RS_CASES[2], lambda d: splice(d, 1).update(end_H=float(splice(d, 1)['end_H'])))
    run(RS_CASES[3], lambda d: splice(d).update(translation='shift'))
    run(RS_CASES[4], lambda d: d.update(schema='oi-reconciliation/1'))
    run(RS_CASES[5], lambda d: d['paths'].append(copy.deepcopy(d['paths'][0])))
    run(RS_CASES[6], lambda d: d['paths'][0]['splices'].append(dict(splice(d, 1), id='E9')))
    run(RS_CASES[7], lambda d: d['paths'][0]['splices'].reverse())
    run(RS_CASES[8], lambda d: splice(d, 1).update(translation=7))
    # an equal-length change on M before the second splice ('# synthetic' -> '# SYNTHETIC')

    def eq_world():
        w = pfc.World(r, edits=RS_EDITS[1:])
        h = w.repo.read(w.syn.H, sf.DOC)
        w.M = w.repo.derive(w.syn.H, {sf.DOC: h.replace(b'# synthetic', b'# SYNTHETIC')}, parents=[w.syn.H],
                            subject='an equal-length change on main before the splice')
        return w
    run(RS_CASES[9], lambda d: splice(d).update(translation=0), world=eq_world())
    run(RS_CASES[10], lambda d: splice(d).update(translation='identity'), world=eq_world())
    bad = RS_CASES[1:9]
    holds = (not {'base-drift', 'record-invalid'} & set(got[RS_CASES[0]]['classes']) and
             all({'base-drift', 'record-invalid'} <= set(got[c]['classes']) for c in bad[:-1]) and
             'base-drift' in got[RS_CASES[8]]['classes'] and 'RC5' in got[RS_CASES[8]]['failed'] and
             got[RS_CASES[9]]['disposition'] == 'reconciled, category 1' and
             not {'base-drift', 'record-invalid'} & set(got[RS_CASES[9]]['classes']) and
             'RC5' in got[RS_CASES[10]]['failed'])
    got['not run (fixture not built)'] = RS_NOT_BUILT
    check('RECON-SCHEMA', 'R6.RECON.29-34 key tables of the reconciliation record', 'positives clean; each '
          'countercase record-invalid and base-drift (RC5 for a wrong translation); the other kinds and the '
          'conformance mutants run', got, False if RS_NOT_BUILT else holds, cases=cases,
          attested={RS_CASES[9]: {'equals': "the path's disposition is reconciled, category 1"
                                  if got[RS_CASES[9]]['disposition'] == 'reconciled, category 1'
                                  else got[RS_CASES[9]]['disposition']}})


# ---- SUPERSEDES-RESOLVE (R6.RECON.33, R6.REC.7, R6.REC.17) --------------------------------------------------------

SUP_POS = ("a configuration version 2 whose supersedes names version 1, which is no longer at its path at F: version 1 "
           "resolves at the newest commit on F's first-parent chain whose tree holds that path with that blob (positive)")
SUP_CFG = "countercase: a configuration supersedes blob that no commit on F's first-parent chain holds at that path"
SUP_REC = "countercase: a record's supersedes naming a record blob that no commit on the chain holds at that path"
SUP_NOT_BUILT = [
    'a finding made under version 1 binds version 2, resolved in that way, which carries the edit',
    "a harness run (RT-L2) whose record's scientific_effect.configuration names the control-supplied draft "
    'configuration: it resolves to that configuration (positive)',
    'countercase: a harness run whose record names a configuration that is neither the draft configuration nor held '
    "on REV's first-parent chain"]


def supersedes_resolve(r, check, rec):
    """Coverage runs of the synthetic configuration: version 2 supersedes version 1, which the commit holding version
    2 deletes (it is held on the first-parent chain below), or names a blob no commit holds; and a hit classification
    record whose supersedes names a blob no commit holds. The finding and harness (RT-L2) cases are not built here: they
    are not run, and the control fails until they are."""
    syn = sf.Syn()
    pd = sf.patch_doc(syn.H, [])
    base = {'patch_sha': sha(pd), 'files': {'syn/patch.json': pd}}
    c1, p1, h1, f1 = syn.build(base)
    d1 = p1.rsplit('/', 1)[0] + '/'
    got, cases = {}, []

    def run(case, sup, files, records=None):
        v = dict(base, version=2, supersedes=sup, config_path='syn/cfg2/config.json',
                 files=dict(base['files'], **files), records_extra=records or {})
        c, p, h, _ = syn.build(v, at=c1)
        # a referenced record is read by the run when it is supplied with --classify
        read = [x for p_ in sorted(records or {}) for x in ('--classify', '%s:%s' % (c, p_))]
        code, res = r.cli(syn.repo, ['coverage', '--commit', syn.H, '--check', 'zc'] + read, c, p, h)
        got[case] = {'exit': code, 'stop': stop_class(res), 'classes': classes(res),
                     'message': ((res or {}).get('stop') or {}).get('message', '')[:160]}
        cases.append((case, {}))
    # version 1 deleted at its path in the commits that hold version 2 (it lies at c1, on their first-parent chain)
    run(SUP_POS, {'path': p1, 'blob_sha256': h1}, {p1: None, d1 + 'review.json': None})
    run(SUP_CFG, {'path': p1, 'blob_sha256': '0' * 64}, {})
    hits = {'schema': 'oi-hit-classification/1', 'record_id': 'syn-hits', 'author': sf.WRITER,
            'supersedes': {'path': 'syn/hits.json', 'blob_sha256': '1' * 64}, 'classifications': []}
    run(SUP_REC, {'path': p1, 'blob_sha256': h1}, {}, records={'syn/hits.json': hits})
    holds = (not got[SUP_POS]['stop'] and (got[SUP_CFG]['exit'], got[SUP_CFG]['stop']) == (65, 'CONFIG_INVALID') and
             'record-invalid' in got[SUP_REC]['classes'])
    got['not run (fixture not built)'] = SUP_NOT_BUILT
    check('SUPERSEDES-RESOLVE', 'R6.REC.17: a reference resolves on the first-parent chain; an unheld blob is refused',
          'the positive without a stop; ERROR CONFIG_INVALID; FAIL record-invalid; the finding and harness cases run',
          got, False if SUP_NOT_BUILT else holds, cases=cases)


# ---- RT-SHIFT and RT-M (R6.CTRL.11): helpers for a1_controls.py, which holds the A1 world at F ------------------

RT_FILES = ('papers/Main.md', 'book/The-Incompleteness-of-Observation-FULL.md')


def rt_shift(a, E):
    """RT-SHIFT: RT-E's coverage run (the same arguments: no --segment, so op B's one segment runs from the pin E to
    the named commit, R6.PIPE.6) on E with one blank line prepended in memory to papers/Main.md and the FULL book file.
    `a` is a1_controls' A1 context (its repo overlay, `run` and `record`)."""
    shifted = a.repo.derive(E, {f: b'\n' + a.repo.read(E, f) for f in RT_FILES}, parents=[E],
                            subject='RT-SHIFT: one blank line prepended')
    code, res, t = a.run(['coverage', '--commit', shifted, '--check', 'item2'], case='')
    sites = [s for s in res.get('sites', []) if s.get('file') in RT_FILES]
    bad = [s['site_id'] for s in sites if s.get('state') != 'moved' or s.get('line_delta') != 1]
    a.record('RT-SHIFT', code == 0 and bool(sites) and not bad, 'PASS; every site in papers/Main.md and the FULL book '
             'file moved by 1', {'exit': code, 'sites': len(sites), 'not_moved_by_1': bad[:10],
                                 'site_counts': res.get('site_counts'), 'seconds': t})


def _m1(repo, H, x, path, sites):
    """v1's mutation M1 on X's file: one word changed inside the ledgered file outside every splice and not on a site.
    The line chosen is the first line of X that no site's current lines cover, that occurs exactly once at H and once
    at X (so no splice image holds it) and that carries a word of at least five letters; the word is reversed."""
    import re
    held = {n for s in sites if (s.get('current') or {}).get('file') == path
            for n in range(s['current']['lines'][0], s['current']['lines'][1] + 1)}
    hl = repo.read(H, path).decode('utf-8').split('\n')
    xl = repo.read(x, path).decode('utf-8').split('\n')
    for n, line in enumerate(xl, 1):
        m = re.search(r'\b[A-Za-z]{5,}\b', line)
        if n in held or not m or xl.count(line) != 1 or hl.count(line) != 1:
            continue
        xl[n - 1] = line[:m.start()] + m.group(0)[::-1] + line[m.end():]
        return n, '\n'.join(xl).encode('utf-8')
    return None, None


def rt_m(a, H, x, argv, baseline_run, baseline):
    """RT-M: RT-T0's run (argv, at X = x) with M1 applied in memory to papers/Main.md, against the retained unmutated
    run `baseline_run` (its result `baseline`): FAIL with exactly one added unauthorized-edit."""
    n, mutated = _m1(a.repo, H, x, RT_FILES[0], baseline.get('sites', []))
    if n is None:
        a.record('RT-M', False, 'FAIL with exactly one added unauthorized-edit', {'why': 'no line for M1'})
        return
    xm = a.repo.derive(x, {RT_FILES[0]: mutated}, parents=a.repo.parents(x), subject='RT-M: mutation M1')
    code, res, t = a.run([xm if v == x else v.replace(x, xm) for v in argv], case='', baseline=baseline_run,
                         mutation=[{'path': RT_FILES[0], 'line': n, 'mutation': 'M1'}])

    def count(doc):
        return sum(1 for i in doc.get('items', []) if i.get('class') == 'unauthorized-edit')
    added = count(res) - count(baseline)
    a.rec.pending[-1]['attested'] = {'added_relative_to_unmutated': {'items[class=unauthorized-edit]': added}}
    a.record('RT-M', code == 20 and added == 1, 'FAIL with exactly one added unauthorized-edit',
             {'exit': code, 'line': n, 'added_unauthorized_edit': added, 'seconds': t})


GROUPS = [('CTX-INDICATOR', ctx_indicator), ('HP-SEMCLASS', hp_semclass), ('HP-RECORDS', hp_records),
          ('OUT-EXPLAIN', out_explain), ('REPRO-PYVER', repro_pyver),
          ('CONFIG-REFS', config_refs), ('LC-7', lc7), ('DELEG-RECDIR', deleg_recdir),
          ('HIT-REPLACEMENT', hit_replacement), ('RECON-FIELDS', recon_fields),
          ('REVIEW-SCHEMA', review_schema), ('RECON-SCHEMA', recon_schema),
          ('SUPERSEDES-RESOLVE', supersedes_resolve)]
IDS = [g[0] for g in GROUPS]

