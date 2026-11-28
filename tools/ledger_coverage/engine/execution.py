"""Operation C: a candidate is exactly the scientific base plus the ledger; tree roles H, M, X, C, L (sec. 13)."""
import ast
import re
import warnings

from . import context as ctxmod
from . import outcome as oc
from . import reconcile as rc
from . import segments as sg
from . import util
from . import pipeline as pl
from .gitobj import Overlay, Unresolvable, on_first_parent_chain


# the splice or site id that opens a conflict RC14 states ('<id>: <why>')
_conflict_id = re.compile(r'(?s)(.*?): ')


def comment_strip(text):
    """Source with nested block comments /- -/ and line comments -- removed."""
    out, i, depth, n = [], 0, 0, len(text)
    while i < n:
        if text.startswith('/-', i):
            depth += 1
            i += 2
            continue
        if depth and text.startswith('-/', i):
            depth -= 1
            i += 2
            continue
        if depth:
            i += 1
            continue
        if text.startswith('--', i):
            j = text.find('\n', i)
            i = n if j < 0 else j
            continue
        out.append(text[i])
        i += 1
    return ''.join(out)


def py_literals(src, min_len):
    try:
        with warnings.catch_warnings():
            warnings.simplefilter('ignore')
            tree = ast.parse(src)
    except SyntaxError:
        return []
    return [(n.lineno, ' '.join(n.value.split())) for n in ast.walk(tree)
            if isinstance(n, ast.Constant) and isinstance(n.value, str) and len(n.value) >= min_len]


def norm(s):
    return ' '.join(s.split())


_literal_cache = {}


class Execution:
    def __init__(self, ctx, H, X, ledger, delegation=None, M=None, L=None, C=None, side_classes=None,
                 reconciliations=(), evidence=None, records_after_freeze=(), pin_ok=()):
        self.ctx = ctx
        self.repo = ctx.repo
        self.H, self.X, self.M, self.L, self.C = H, X, M, L, C or X
        self.compositions = []
        self.ledger = ledger
        self.delegation = delegation
        self.side_classes = side_classes or []
        self.reconciliations = list(reconciliations)
        self.evidence = evidence or {}
        self.items = []
        self.checks = []
        self.side_changes = []
        self.pin_ok = list(pin_ok)
        self.records_after_freeze = list(records_after_freeze)
        self.freeze = None
        # amendment r4 (O-9): {'freeze', 'cpath', 'authorized'}, set by an operation that evaluates M with F (A.4, A.7)
        self.record_dir_args = None
        self.rd = None

    def item(self, obligation, cls, subject, fp=None, **kw):
        self.items.append(oc.make_item(obligation, cls, subject, kw.pop('segment', None), fp, **kw))

    # ---- integrity: base and preconditions at H ----
    def integrity(self):
        led = self.ledger
        if led['base'] != self.H:
            raise oc.Stop(oc.error, 'SCIENTIFIC_BASE_MISMATCH', 'the ledger base is not the scientific base')
        bad = []
        for path, f in led['files'].items():
            d = self.repo.read(self.H, path)
            if d is None or util.sha256(d) != f['base_sha256']:
                bad.append('%s: base_sha256 differs at H' % path)
        for sp in led['splices']:
            d = self.repo.read(self.H, sp['file']) or b''
            if util.sha256(d[sp['start']:sp['end']]) != sp['old_sha256']:
                bad.append('%s: old_sha256 does not match its span at H' % sp['id'])
        if bad:
            raise oc.Stop(oc.error, 'LEDGER_INTEGRITY', bad[0], {'problems': bad[:50], 'count': len(bad)})
        self.checks.append({'name': 'preconditions-at-H', 'holds': True, 'splices': len(led['splices']),
                            'edit_units': len(led.get('edit_units', []))})

    # ---- candidate X ----
    def candidate(self, commit=None, parent=None):
        X = commit or self.X
        parent = parent or self.H
        ps = self.repo.parents(X)
        if ps != [parent]:
            self.item('RET', 'candidate-parent', X, {'parents': ps}, detail={'parents': ps, 'expected': parent})
        led = self.ledger
        hp, xp = self.repo.paths(self.H), self.repo.paths(X)
        deleg_paths = set(self.delegation.paths()) if self.delegation else set()
        record_prefixes = self.delegation.record_prefixes() if self.delegation else []
        by_file = {}
        for sp in led['splices']:
            by_file.setdefault(sp['file'], []).append(sp)
        conform = 0
        for path in sorted(set(hp) | set(xp)):
            if hp.get(path) == xp.get(path):
                continue
            if path in led['files']:
                if self.delegation and self.delegation.owns_ledgered(path):
                    continue
                h = self.repo.read(self.H, path) or b''
                expected = sg.apply_splices(h, by_file.get(path, []))
                x = self.repo.read(X, path)
                if x != expected:
                    self.item('RET', 'unauthorized-edit', path, {'expected_sha256': util.sha256(expected),
                                                                 'actual_sha256': util.sha256(x or b'')},
                              file=path, detail={'ranges': sg.diff_ranges(expected, x or b'')})
                else:
                    conform += 1
                continue
            if path in deleg_paths or any(path.startswith(p) for p in record_prefixes):
                continue
            self.item('RET', 'unauthorized-change', path, {'h': hp.get(path), 'x': xp.get(path)}, file=path)
        unchanged_ledgered = [p for p in led['files'] if hp.get(p) == xp.get(p)]
        for p in unchanged_ledgered:
            if by_file.get(p):
                self.item('RET', 'unauthorized-edit', p, {'expected': 'splices applied', 'actual': hp.get(p)},
                          file=p)
        self.checks.append({'name': 'ledgered-files-conform', 'conforming_changed_files': conform,
                            'ledgered_files': len(led['files'])})
        # splice postconditions: each new at its translated span
        for path, sps in by_file.items():
            x = self.repo.read(X, path) or b''
            ss = sorted(sps, key=lambda s: (s['start'], s['end']))
            for sp in ss:
                t = sg.translate(sp['start'], [o for o in ss if o is not sp])
                if x[t:t + len(sp['new_bytes'])] != sp['new_bytes'] and not \
                        (self.delegation and self.delegation.owns_ledgered(path)):
                    self.item('RET', 'unauthorized-edit', '%s@%s' % (sp['id'], path), {'splice': sp['id']},
                              file=path, splice=sp['id'])
        self.retained(X)
        self.mirrors()
        self.lean(X)

    def commits_after(self, chain, F=None):
        """B4: each commit after X on the chain to C, with its parent, classified path by path as X is against
        H: ledgered (H plus the splices), delegated (checked by its class at C) or record (admitted after F);
        anything else fails as unauthorized-change, naming the commit."""
        led = self.ledger
        by_file = {}
        for sp in led['splices']:
            by_file.setdefault(sp['file'], []).append(sp)
        deleg_paths = set(self.delegation.paths()) if self.delegation else set()
        record_prefixes = self.delegation.record_prefixes() if self.delegation else []
        report = []
        prev = self.X
        for c in chain:
            ps = self.repo.parents(c)
            if ps != [prev]:
                self.item('RET', 'candidate-parent', c, {'c': c, 'parents': ps})
            pp, cp = self.repo.paths(prev), self.repo.paths(c)
            row = {'commit': c, 'paths': []}
            for path in sorted(set(pp) | set(cp)):
                if pp.get(path) == cp.get(path):
                    continue
                cls = None
                if path in led['files']:
                    if self.delegation and self.delegation.owns_ledgered(path):
                        cls = 'delegated'
                    else:
                        want = sg.apply_splices(self.repo.read(self.H, path) or b'', by_file.get(path, []))
                        cls = 'ledgered' if self.repo.read(c, path) == want else None
                        if cls is None:
                            self.item('RET', 'unauthorized-edit', '%s@%s' % (path, c[:12]), {'commit': c},
                                      file=path, commit=c)
                            row['paths'].append({'path': path, 'class': 'unauthorized-edit'})
                            continue
                elif path in deleg_paths:
                    cls = 'delegated'
                else:
                    for d in record_prefixes:
                        if path.startswith(d + 'execution/') and (F is None or self.repo.blob_id(F, path) is None):
                            cls = 'record'
                if cls is None:
                    self.item('RET', 'unauthorized-change', '%s@%s' % (path, c[:12]), {'commit': c, 'path': path},
                              file=path, commit=c)
                    cls = 'unauthorized-change'
                row['paths'].append({'path': path, 'class': cls})
            report.append(row)
            prev = c
        self.checks.append({'name': 'commits-after-X', 'commits': report})

    def retained(self, X):
        sids = {sp['id'] for sp in self.ledger['splices']}
        for r in self.ledger['retained']:
            ok = r['id'] not in sids and r.get('text') is not None
            if ok:
                text = r['text'].encode('utf-8')
                h = self.repo.read(self.H, r['file']) or b''
                x = self.repo.read(X, r['file']) or b''
                ok = h.count(text) == 1 and x.count(text) == 1
            if not ok:
                self.item('RET', 'retained-changed', r['id'], {'site': r.get('site_ref')}, file=r.get('file'))

    def mirrors(self):
        sp = {s['id']: s for s in self.ledger['splices']}
        for m in self.ledger['mirrors']:
            a, b = sp.get(m['id']), sp.get(m['mirror_of'])
            if a is None or b is None or a['new_sha256'] != b['new_sha256'] or a['old_sha256'] != b['old_sha256']:
                self.item('RET', 'mirror-mismatch', m['id'], {'mirror_of': m['mirror_of']})

    def lean(self, X):
        for path in self.ledger['files']:
            if not path.endswith('.lean'):
                continue
            h = (self.repo.read(self.H, path) or b'').decode('utf-8', 'replace')
            x = (self.repo.read(X, path) or b'').decode('utf-8', 'replace')
            if comment_strip(h) != comment_strip(x):
                self.item('RET', 'lean-code-change', path, {'h': util.sha256(h), 'x': util.sha256(x)}, file=path)

    # ---- pins ----
    def pins(self, rules, X=None):
        X = X or self.X
        led = self.ledger
        files = [f for f in led['files'] if not f.endswith('.py')]
        before = {f: norm((self.repo.read(self.H, f) or b'').decode('utf-8', 'replace')) for f in files}
        after = {f: norm((self.repo.read(X, f) or b'').decode('utf-8', 'replace')) for f in files}
        grams = set()
        g = max(1, min(20, rules['min_len']))  # invariant: every pinned literal is at least g characters long
        for f in files:
            h = self.repo.read(self.H, f) or b''
            for sp in led['splices']:
                if sp['file'] == f:
                    seg = norm(h[max(0, sp['start'] - 100):sp['end'] + 100].decode('utf-8', 'replace'))
                    for i in range(max(1, len(seg) - g + 1)):
                        grams.add(seg[i:i + g])

        def near_splice(lit):
            # a literal overlapping a splice shares a 20-character window with the text around it
            return any(lit[i:i + g] in grams for i in range(max(1, len(lit) - g + 1)))
        pyfiles = [p for p in self.repo.paths(self.H) if p.endswith('.py')
                   and not p.startswith(tuple(rules['skip_prefixes']))]
        broken = []
        for pf in sorted(pyfiles):
            bid = self.repo.blob_id(self.H, pf)
            key = (bid, rules['min_len'])
            if key not in _literal_cache:
                src = (self.repo.read(self.H, pf) or b'').decode('utf-8', 'replace')
                _literal_cache[key] = py_literals(src, rules['min_len'])
            lits = _literal_cache[key]
            if not lits:
                continue
            changed = self.repo.blob_id(self.H, pf) != self.repo.blob_id(X, pf)
            new_lits = {l for _, l in py_literals((self.repo.read(X, pf) or b'').decode('utf-8', 'replace'),
                                                   rules['min_len'])} if changed else None
            for ln, lit in lits:
                if not near_splice(lit):
                    continue
                for f in files:
                    if lit not in before[f] or lit in after[f]:
                        continue
                    if new_lits is not None and lit not in new_lits:
                        continue
                    if any(pf == a and lit.startswith(b) for a, b in [(o['file'], o['prefix'])
                                                                      for o in rules['ok'] + self.pin_ok]):
                        continue
                    broken.append((pf, ln, lit, f))
        for pf, ln, lit, f in broken:
            self.item('RET', 'pin-broken', '%s:%d' % (pf, ln), {'literal': lit, 'target': f}, file=pf, line=ln,
                      target=f)
        for o in self.pin_ok:
            if self.freeze is None or not self.repo.is_ancestor(o.get('recorded_at', ''), self.freeze):
                self.item('RET', 'pin-broken', 'pin-ok %s' % o['file'], {'entry': o},
                          detail='a pin exemption recorded after the freeze')
        # updated pins must occur in their targets (the selection rules live in the ledger adapter)
        for g in led.get('guard_pins', []):
            pf = g['file']
            old = {l for _, l in py_literals((self.repo.read(self.H, pf) or b'').decode('utf-8', 'replace'),
                                             rules['min_len'])}
            new = [l for _, l in py_literals((self.repo.read(X, pf) or b'').decode('utf-8', 'replace'),
                                             rules['min_len']) if l not in old]
            mine = [l for l in new if any(x in l for x in g['pieces'])]
            if not mine:
                self.item('RET', 'pin-target-missing', g['id'], {'file': pf}, detail='no new literal found')
            for t in g.get('targets') or []:
                tt = norm((self.repo.read(X, t) or b'').decode('utf-8', 'replace'))
                for l in mine:
                    if l not in tt:
                        self.item('RET', 'pin-target-missing', '%s->%s' % (g['id'], t), {'literal': l})
        self.checks.append({'name': 'pins', 'python_files': len(pyfiles), 'broken': len(broken)})

    # ---- integration base M and landing L ----
    def main_role(self, ledgered_or_corpus, record_tree=None, record_path=None):
        M = self.M
        if not on_first_parent_chain(self.repo, self.H, M):
            raise oc.Stop(oc.error, 'MAIN_NOT_DESCENDANT', 'H is not on the first-parent chain of M')
        if record_tree is not None and self.repo.tree_id(M, record_path) != record_tree:
            raise oc.Stop(oc.error, 'RECORD_TREE_MISMATCH', 'the frozen record tree differs at M')
        hp, mp = self.repo.paths(self.H), self.repo.paths(M)
        # side-change entries compare by (mode, blob id): a change of mode alone with the same blob is a side change
        # (R6.PUR.12; a symbolic link at M is `not a regular file`, a regular-to-regular flip is classified as usual)
        he = {p_: e_ for p_, e_ in self.repo.entries(self.H).items() if e_[0] != '160000'}
        me = {p_: e_ for p_, e_ in self.repo.entries(M).items() if e_[0] != '160000'}
        chain = []
        c = M
        while c != self.H:
            chain.append(c)
            c = self.repo.parents(c)[0]
        chain.reverse()
        self.rd = rd = self._record_directory(ledgered_or_corpus)
        if rd is not None and rd.active:
            # A.5: an independent, mandatory invariant, issued whatever any other route decides about the path
            for path, why in sorted(rd.unequal.items()):
                self.item('MAIN', 'side-change-unclassified', path,
                          {'f': rd.entry(path, rd.F), 'm': rd.entry(path, M)}, file=path, why=why,
                          rule='record-directory completeness')
        # amendment 3: one run-level assessment of every entry for the drifted ledgered or corpus paths (RC10 and
        # RC11 read over the locally valid entries), and one disposition per such path (R6.RECON.22)
        drifted = {p for p in set(hp) | set(mp) if he.get(p) != me.get(p) and p in ledgered_or_corpus}
        retained = rc.retained_windows(self.repo, self.H, self.ledger, drifted)
        self.assessment = rc.assess(self.repo, self.ctx, self.H, M, self.X, self.ledger, self.reconciliations,
                                    self.side_classes, getattr(self, 'record_refs', {}), rd, drifted, retained)
        self.dispositions = []
        invalid_forms = set()
        for path in sorted(set(hp) | set(mp)):
            if he.get(path) == me.get(path):
                continue
            made = None
            prev = self.H
            for c in chain:
                if self.repo.entries(c).get(path) != self.repo.entries(prev).get(path):
                    made = c
                prev = c
            # the modes at H and M: the evidence of why a mode-only change counts as a change
            entry = {'path': path, 'h': hp.get(path), 'm': mp.get(path), 'commit': made,
                     'h_mode': (he.get(path) or (None,))[0], 'm_mode': (me.get(path) or (None,))[0]}
            if path in ledgered_or_corpus:
                a = self.assessment.get(path) or {'evaluations': [], 'applies': None, 'form': []}
                rec, ev = a['applies'], a['evaluations']
                entry['class'] = 'base-drift'
                entry['reconciled'] = bool(rec)
                entry['record_conditions'] = ev
                for r_, e_, form in a['form']:
                    key = ((r_.get('_ref') or {}).get('path'), e_.get('path'))
                    if form and key not in invalid_forms:
                        invalid_forms.add(key)
                        self.item('RECORD', 'record-invalid', '%s:%s' % key, {'why': form[0]},
                                  detail='scientific_effect: %s' % '; '.join(form))
                conflict = rc.path_conflicts(self.repo, self.ctx, self.H, M, path, self.ledger, retained.get(path, ())) \
                    if path in (self.ledger.get('files') or {}) or path in retained else []
                # R6.RECON.22, R6.RECON.24: an applying entry of a category-2 path applies through its resolutions
                # R6.RECON.36: `category` null where R6.RECON.22 assigns none; `failed` one {record, conditions} per
                # covering record, or the single no-record element; `conflicts` the splice and site ids; `why` a
                # diagnostic
                disp = {'path': path, 'disposition': ('reconciled-resolved' if conflict else 'reconciled') if rec
                        else 'base-drift',
                        'category': 2 if conflict else (1 if rec else None),
                        'record': (rec or {}).get('_ref'),
                        'failed': [{'record': e.get('record'), 'conditions': list(e['failed'])} for e in ev] or
                        [{'record': None, 'conditions': ['no-record']}],
                        'conflicts': sorted({m_.group(1) for m_ in map(_conflict_id.match, conflict) if m_}),
                        'why': '; '.join(conflict) if conflict else None}
                if not rec and not ev:
                    disp['why'] = 'no admitted record covers the path'
                self.dispositions.append(disp)
                if not rec:
                    self.item('MAIN', 'base-drift', path, {'h': hp.get(path), 'm': mp.get(path)}, file=path,
                              commit=made, failed_conditions=[e['failed'] for e in ev])
                for e in ev:
                    if 'RC12' in e['failed']:
                        self.item('RECORD', 'record-invalid', '%s:%s' % ((e.get('record') or {}).get('path'), path),
                                  {'why': 'RC12'}, detail='the record states decisions it changes on X (RC12)')
            else:
                cls, why = self._side_class(path)
                entry['class'] = cls
                if cls == rc.record_directory_class:
                    entry['record_directory'] = dict(rd.equal[path])
                if cls is None:
                    if rd is not None and rd.active:
                        entry['why'] = why
                    # an unequal path of the record directory already carries A.5's item
                    if not (rd is not None and rd.active and path in rd.unequal):
                        self.item('MAIN', 'side-change-unclassified', path, {'h': hp.get(path), 'm': mp.get(path)},
                                  file=path, commit=made, why=why, h_mode=entry['h_mode'], m_mode=entry['m_mode'])
            self.side_changes.append(entry)
        # R6.PUR.12 (SIDE-NONREG): a submodule entry is not a blob entry, so the blob comparison above does not list
        # it; a submodule side change (added, removed or moved to another commit, at a path that is no blob entry at
        # either end) is never read as file content and is REVIEW_REQUIRED side-change-unclassified, `not a regular
        # file`, inside or outside the plan's record directory
        def gitlinks(c_):
            return {p_: e_[1] for p_, e_ in self.repo.entries(c_).items() if e_[0] == '160000'}
        gh, gm = gitlinks(self.H), gitlinks(M)
        for path in sorted(set(gh) | set(gm)):
            if gh.get(path) == gm.get(path) or path in hp or path in mp:
                continue
            made = None
            prev = self.H
            for c in chain:
                if gitlinks(c).get(path) != gitlinks(prev).get(path):
                    made = c
                prev = c
            self.side_changes.append({'path': path, 'h': gh.get(path), 'm': gm.get(path), 'commit': made,
                                      'class': None, 'why': 'not a regular file'})
            if not (rd is not None and rd.active and path in rd.unequal):
                self.item('MAIN', 'side-change-unclassified', path, {'h': gh.get(path), 'm': gm.get(path)},
                          file=path, commit=made, why='not a regular file')

    def _record_directory(self, ledgered_or_corpus):
        """Amendment r4, A.4 and A.7: the record-directory context, built once per M role when the operation
        evaluates M with F; None otherwise (the rule and A.5 are then not evaluated)."""
        a = self.record_dir_args
        if not a or not a.get('freeze') or not a.get('cpath'):
            return None
        in_corpus = getattr(self.ctx, 'in_corpus', None) or (lambda p: False)
        ledgered = set(self.ledger['files']) | set(ledgered_or_corpus)
        return rc.RecordDirectory(self.repo, self.H, a['freeze'], self.M, a['cpath'], a['authorized'], ledgered, in_corpus,
                                  self.side_classes)

    def _side_class(self, path):
        """S3: a path matches a class only if its blob at M equals the class pin; amendment r4, A.6."""
        return rc.side_class(self.repo, self.M, path, self.side_classes, getattr(self, 'record_refs', {}), self.rd)

    def _reconciled(self, path):
        """(entry, evaluations): the record entry that applies (every condition holds, S5), or None."""
        evs = []
        for r in self.reconciliations:
            for e in r.get('paths', []):
                if e.get('path') != path:
                    continue
                ev = rc.evaluate(self.repo, self.ctx, self.H, self.M, self.X, self.ledger, r, e, self.side_classes,
                                 getattr(self, 'record_refs', {}), self.rd)
                ev['record'] = r.get('_ref')
                evs.append(ev)
                if not ev['failed']:
                    return dict(e, _ref=r.get('_ref')), evs
        return None, evs

    def resolved_splices(self, path):
        # {splice id: (start_M, end_M, bytes)} of the applying entry's resolutions for a category-2 path
        # (R6.RECON.24), read from the main role's assessment; {} without one.
        a = (getattr(self, 'assessment', None) or {}).get(path) or {}
        e = a.get('applies')
        if not e or not e.get('resolutions'):
            return {}
        h, m = self.repo.read(self.H, path) or b'', self.repo.read(self.M, path) or b''
        sps = [s for s in self.ledger['splices'] if s['file'] == path]
        corpus = self.ctx is not None and getattr(self.ctx, 'in_corpus', None) is not None and self.ctx.in_corpus(path)
        win = rc.context_windows(h, sps, corpus, rc.file_sentences(self.ctx, self.H, path) if corpus else None)
        chk = rc.resolutions_check(h, m, sps, win, e['resolutions'])
        return chk['resolved'] if not chk['form'] and not chk['rc14'] else {}

    def composition(self, path, splices):
        # The composition of R6.TREE.12 for a ledgered path: the resolved composition for a path with an applying
        # category-2 resolution, otherwise M's bytes with the splices at their M-translated offsets.
        resolved = self.resolved_splices(path)
        if resolved:
            comp, pieces = rc.resolved_compose(self.repo, self.H, self.M, path, splices, resolved)
            return comp, pieces
        return rc.compose(self.repo, self.H, self.M, path, splices)

    def landing(self, generated_rx=None):
        L, M, C = self.L, self.M, self.C
        ps = self.repo.parents(L)
        if len(ps) != 2 or ps[1] != C:
            self.item('MAIN', 'landing-parents', L, {'parents': ps}, detail={'parents': ps})
            return
        if ps[0] != M:
            self.item('MAIN', 'landing-first-parent-not-M', L, {'first': ps[0], 'm': M})
            return
        hp, mp, cp, lp = (self.repo.paths(x) for x in (self.H, M, C, L))
        led = self.ledger
        by_file = {}
        for sp in led['splices']:
            by_file.setdefault(sp['file'], []).append(sp)
        for path in sorted(set(hp) | set(mp) | set(cp) | set(lp)):
            h, m, c, l = hp.get(path), mp.get(path), cp.get(path), lp.get(path)
            dX, dM = c != h, m != h
            if not dX and not dM:
                if l != h:
                    self.item('MAIN', 'landing-extra-change', path, {'l': l, 'h': h}, file=path)
            elif dX and not dM:
                if l != c:
                    self.item('MAIN', 'landing-extra-change' if l != h else 'landing-extra-change', path,
                              {'l': l, 'c': c}, file=path, detail='the landing does not carry the execution change')
            elif dM and not dX:
                if l != m:
                    self.item('MAIN', 'landing-drops-main-change', path, {'l': l, 'm': m}, file=path)
            else:
                if c == m:
                    if l != m:
                        self.item('MAIN', 'landing-extra-change', path, {'l': l, 'm': m}, file=path)
                    continue
                if path in led['files']:
                    # S6: the composition is evaluated for every path, with or without a record; a record's l is
                    # only a prediction checked against it
                    comp, _ = self.composition(path, by_file.get(path, []))
                    comp_id = rc.blob_id_of(comp) if comp is not None else None
                    self.compositions.append({'path': path, 'composed_blob': comp_id, 'l': l})
                    recs = [(r, e) for r in self.reconciliations for e in r.get('paths', []) if e.get('path') == path]
                    for r, e in recs:
                        if e.get('l') != comp_id:
                            self.item('RECORD', 'record-invalid', '%s:%s' % ((r.get('_ref') or {}).get('path'), path),
                                      {'l': e.get('l'), 'composed': comp_id}, file=path,
                                      detail='the record\'s l differs from the composition (the record\'s RC7)')
                    if comp is not None and l is not None and l == comp_id:
                        continue
                if generated_rx is not None and generated_rx.search(path):
                    self.item('MAIN', 'delegated-evidence-missing', path, {'l': l}, file=path,
                              detail='generated artifact conflict: regenerate from the landing sources')
                    continue
                self.item('MAIN', 'landing-conflict-unresolved', path, {'l': l, 'm': m, 'c': c}, file=path)

class LandingCompositionError(ValueError):
    """The ledgered landing has no verified byte composition."""


def compose_landing(repo, H, M, C, ledger, overlay, composition=None):
    """Build an in-memory landing, or refuse a ledgered conflict without a verified composition. `composition`
    (path, splices) -> (bytes or None, why) replaces the plain composition (the resolved composition of a path with an
    applying category-2 resolution, Execution.composition)."""
    hp, mp, cp = repo.paths(H), repo.paths(M), repo.paths(C)
    changes = {}
    by_file = {}
    for sp in ledger['splices']:
        by_file.setdefault(sp['file'], []).append(sp)
    for path in sorted(set(hp) | set(mp) | set(cp)):
        h, m, c = hp.get(path), mp.get(path), cp.get(path)
        if c != h and m == h:
            changes[path] = repo.read(C, path)
        elif c != h and m != h and c != m:
            if path in ledger['files']:
                want, why = (composition or (lambda p_, s_: rc.compose(repo, H, M, p_, s_)))(path, by_file.get(path, []))
                if want is None:
                    raise LandingCompositionError('%s: %s' % (path, why))
                changes[path] = want
            else:
                changes[path] = repo.read(C, path)
    return overlay.derive(M, changes, parents=[M, C], subject='in-memory landing')


# ---- the reconciled-state trial ----------------------------------------------------------------------------
# The reconciled-state trial (design r6 R6.RECON.23, as amended by amendments 3 and 6).
# 
# When a ledgered or corpus path differs between H and M, the run evaluates, besides X (or C), the landing L, or for a
# prediction the in-memory landing (R6.TREE.15) built from M and C: op D's evaluation with the configuration's deny
# profiles and its review profiles whose applies_to is tree, over the corpus, and the pin postconditions anew.
# Findings at the landing are matched with those at X by identity (a key of their content, counted with multiplicity)
# and, separately, by the validity of their resolution, which is established again on the landing tree.
# 
# Routes evaluated here: deny matches (never resolved), review hits resolved by hit classifications (file, line_sha256,
# uniqueness in the tree, profiles, and the line located at the landing) and by allow rules (steps 1 to 4 of R6.RULE.4,
# each fingerprint used once), the pin postconditions (anew), and, when op B's state at X is given, op B's site
# verdicts, site holds and context adjudications under the carry-over condition (trial_sites). Records of any other
# kind keep no resolution at the landing (R6.RECON.23: "A record of any other kind keeps no resolution at the
# landing").

trial_condition = 'reconciled-state'


def _trial_findings(ctx, tree, review, deny, hit_records, held=None):
    # [finding] of op D's evaluation at one tree: every review hit (resolved or not) and every deny match; `held` the
    # lines op B's sites hold on that tree (R6.HIT.1). A finding: {key, file, line, resolved, route, item}.
    tm = pl.Terms(ctx, tree, review, deny, hit_records=hit_records, chain_segments=None)
    tm.deny()
    tm.review(held=held)
    by_subject = {}
    for i in tm.items:
        by_subject.setdefault((i.get('subject'), i.get('class')), i)
    out = []
    for h in tm.hits:
        line = ctx.ft(tree, h['file']).lines[h['line'] - 1]
        route = None
        if h.get('state') == 'PASS':
            route = 'held' if h.get('held_by') is not None else \
                'classified' if h.get('classified_by') is not None else 'allow'
        item = None
        if h.get('state') == 'REVIEW_REQUIRED' or (h.get('state') == 'FAIL' and h.get('cls') != 'deny-match'):
            item = by_subject.get(('%s:%d' % (h['file'], h['line']), h.get('cls')))
        out.append({'key': ('review-hit', h['file'], tuple(h['profiles']), util.sha256(line)), 'file': h['file'],
                    'line': h['line'], 'resolved': h.get('state') == 'PASS', 'route': route, 'item': item,
                    'deny_line': h.get('cls') == 'deny-match', 'held_by': h.get('held_by')})
    for i in tm.items:
        if i.get('class') != 'deny-match' or i.get('level') not in ('line', 'sentence'):
            continue
        lines = ctx.ft(tree, i['file']).lines
        text = lines[i['line'] - 1] if i['level'] == 'line' else \
            next((s for s, a, b in ctx.sentences(tree, i['file']) if a == i['line'] and b == i['last_line']), None)
        out.append({'key': ('deny-match', i['file'], i.get('rule_id'), i['level'], util.sha256(text or '')),
                    'file': i['file'], 'line': i['line'], 'resolved': False, 'route': None, 'item': i})
    return out, tm


def _trial_line_span(data, line):
    """(start, end) byte offsets of 1-based line `line` of `data`, the end after its LF."""
    starts = [0] + [k + 1 for k, c in enumerate(data) if c == 0x0a]
    a = starts[line - 1]
    e = starts[line] if line < len(starts) else len(data)
    return a, e


def trial_located(ctx, X, L, path, x_line, l_line):
    # Whether the line at X is located at the landing at `l_line` (R6.RECON.23): (i) the path's blob at L equals
    # its blob at X and the line keeps its position; or (ii) its window, built as RC14 (a) builds a splice's context
    # window with the line in place of the span, occurs exactly once in X's blob and exactly once in L's blob, with the
    # same bytes, its position at L being that occurrence. RC14's own keep (iii) is not used here: without it a line
    # is not located, which fails closed.
    repo = ctx.repo
    if repo.blob_id(X, path) == repo.blob_id(L, path):
        return x_line == l_line
    x = repo.read(X, path) or b''
    lb = repo.read(L, path) or b''
    a, e = _trial_line_span(x, x_line)
    pseudo = {'id': 'line', 'start': a, 'end': max(a, e - 1) if e > a else a}
    corpus = ctx.in_corpus(path)
    _sp, ws, we = rc.context_windows(x, [pseudo], corpus, rc.file_sentences(ctx, X, path) if corpus else None)[0]
    win = x[ws:we]
    if rc.occurrences(x, win) != [ws]:
        return False
    occ = rc.occurrences(lb, win)
    if len(occ) != 1:
        return False
    return lb.count(b'\n', 0, occ[0] + (a - ws)) + 1 == l_line


def _site_items(cv, sid):
    return [i for i in cv.items if i.get('subject') == sid]


def trial_sites(ctx, cv, X, L):
    # Op B's site state at X carried to the landing (R6.RECON.23, its Validity and carry-over paragraphs). `cv` is
    # op B's coverage run at X. For each tracked site op B resolves at X without an item, not an HP site: the site is
    # located at L as op B locates it (R6.ANCH.17's exact search from X to L, the whole-line occurrence count at L
    # equal to that at X, R6.ANCH.12's duplicate rule), its region bytes (its lines with their terminating LF,
    # R6.ANCH.14) are byte-identical there, and its context and structure hashes equal those at X or the changed
    # context is decided by R6.CTX.6 with the run's context adjudications. Returns {site_id: {outcome, file, x_line,
    # l_line, cls, adjudicated, held}}, the outcome kept, does-not-hold or not-established.
    out = {}
    if cv is None:
        return out
    seg = cv.segments[-1] if cv.segments else None
    held_sites = set(pl.held_lines(cv.states).values())
    repo = ctx.repo
    for st in cv.states:
        s = st.site
        sid = s['site_id']
        if st.hp and st.resolved and st.block and getattr(st, 'adjudicated', False) and not _site_items(cv, sid):
            out[sid] = _trial_hp_site(ctx, cv, st, X, L)
            continue
        if not st.resolved or not st.block or st.hp or _site_items(cv, sid):
            continue
        n = len(st.block)
        # adjudicated: a context adjudication of the run names the site and op B's last segment (R6.CTX.7)
        rec = {'file': st.file, 'x_line': st.start + 1, 'l_line': None, 'cls': None, 'held': sid in held_sites,
               'adjudicated': any(a.get('site_id') == sid and a.get('segment') == (seg or {}).get('name')
                                  for a in cv.context_adj)}
        out[sid] = rec
        if repo.blob_id(X, st.file) == repo.blob_id(L, st.file):
            rec.update(outcome='kept', l_line=st.start + 1)
            continue
        fx, fl = ctx.ft(X, st.file), ctx.ft(L, st.file)
        cx = util.context_hash_block(fx.lines, st.start, st.start + n)
        probe = sg.SiteState(s, st.file, st.start, st.block, len(fx.occurrences(st.block)))
        status, _cls, _det = sg.search_relocate(probe, fx, fl, cx)
        if status == 'unresolved':
            # the count differs, or no single occurrence keeps the context and the ordinal: the site's position at L
            # is not established (R6.ANCH.17, R6.ANCH.12)
            rec.update(outcome='not-established')
            continue
        p = probe.start
        rec['l_line'] = p + 1
        span_x = fx.data[fx.spans[st.start][0]:fx.spans[st.start + n - 1][1]]
        span_l = fl.data[fl.spans[p][0]:fl.spans[p + n - 1][1]]
        if span_x != span_l:
            rec.update(outcome='does-not-hold')
            continue
        cl = util.context_hash_block(fl.lines, p, p + n)
        eff = set(s['effects'])
        sx = ctx.indicators.structure(eff, fx.lines, st.start)
        sl = ctx.indicators.structure(eff, fl.lines, p)
        if cl == cx and sl == sx:
            rec.update(outcome='kept')
            continue
        # a changed context is decided at the landing by R6.CTX.6, from the context at the start of op B's last
        # segment, with the run's context adjudications
        frm = (seg or {}).get('ctx_from', {}).get(sid)
        from_ctx, from_struct = frm if frm is not None else (cx, sx)
        if from_struct is None:
            from_struct = sx
        cls, _d = ctxmod.decide(s, from_ctx, cl, from_struct, sl, cv.context_adj, (seg or {}).get('name'))
        rec.update(outcome='does-not-hold' if cls else 'kept', cls=cls)
    return out


def _trial_hp_site(ctx, cv, st, X, L):
    # An HP site its adjudication resolves at X (R6.HP.4, R6.HP.6), carried to the landing (R6.RECON.23, the HP
    # adjudication route): the segment and step conditions read at X carry over only when the site's region lines are
    # located at the landing (trial_located) and byte-identical there, its region occurring exactly once at X and at
    # L; a context the record binds (amendment 12 D2) holds at the landing when the site's context and structure at
    # its located position equal those at X or a context adjudication matches the change, and otherwise does not.
    rec = {'file': st.file, 'x_line': st.start + 1, 'l_line': None, 'cls': None, 'held': False, 'adjudicated': True,
           'hp': True}
    if ctx.repo.blob_id(X, st.file) == ctx.repo.blob_id(L, st.file):
        rec.update(outcome='kept', l_line=st.start + 1)
        return rec
    fx, fl = ctx.ft(X, st.file), ctx.ft(L, st.file)
    ox, ol = fx.occurrences(st.block), fl.occurrences(st.block)
    if len(ox) != 1 or len(ol) != 1:
        rec.update(outcome='not-established')
        return rec
    rec['l_line'] = ol[0] + 1
    if not all(trial_located(ctx, X, L, st.file, st.start + 1 + k, ol[0] + 1 + k) for k in range(len(st.block))):
        rec.update(outcome='not-established')
        return rec
    bound = (cv.hp_records.get(st.site['site_id']) or {}).get('context')
    if not bound:
        rec.update(outcome='kept')
        return rec
    # a bound context (R6.HP.4 `context`, amendment 12 D2): its hashes were checked against the walk at X (they are
    # E..H facts M cannot change); the site's context and, for a LIST or TABLE site, its structure at its located
    # position equal those at X, or a context adjudication of op B's last segment matches the change; otherwise the
    # HP adjudication does not hold
    n, p = len(st.block), ol[0]
    s = st.site
    eff = set(s['effects'])
    cx, cl = util.context_hash_block(fx.lines, st.start, st.start + n), util.context_hash_block(fl.lines, p, p + n)
    sx, sl = ctx.indicators.structure(eff, fx.lines, st.start), ctx.indicators.structure(eff, fl.lines, p)
    if cx == cl and sx == sl:
        rec.update(outcome='kept')
        return rec
    seg = (cv.segments[-1] if cv.segments else {}).get('name')
    adj = [a for a in cv.context_adj if a.get('site_id') == s['site_id'] and a.get('segment') == seg
           and a.get('from_context_sha256') == cx and a.get('to_context_sha256') == cl
           and (sx is None or (a.get('from_structure_sha256') == sx and a.get('to_structure_sha256') == sl))]
    rec.update(outcome='kept' if adj else 'does-not-hold')
    return rec


def trial_hp_entries(cv, X):
    # The entries of the hit_classifications of the HP adjudications that resolve sites at X (R6.HP.4), each
    # evaluated as a hit classification (R6.HIT.2, R6.RECON.23); an entry applies to the lines of its site's region.
    out = []
    if cv is None:
        return out
    for st in cv.states:
        if not (st.hp and st.resolved and st.block and getattr(st, 'adjudicated', False)):
            continue
        r = cv.hp_records.get(st.site['site_id']) or {}
        region = {util.sha256(x) for x in st.block}
        for e in r.get('hit_classifications') or []:
            if isinstance(e, dict) and e.get('line_sha256') in region:
                out.append(dict(e, file=st.file, _ref=r.get('_ref')))
    return out


def trial_evaluate(ex, X, L, review, deny, hit_records, cv=None):
    # Matches the findings at L with those at X. Returns (x_items, new) where x_items are the unresolved items of
    # the evaluation at X and new is [(finding at L, resolution_validity or None)] of the findings that count as new.
    # With op B's state at X (`cv`), the hits op B's sites hold at X are resolved there, and at L only those of sites
    # whose carry-over holds (trial_sites); the sites' own outcomes are kept in ex.trial_site_state.
    ctx = ex.ctx
    sites = trial_sites(ctx, cv, X, L)
    ex.trial_site_state = sites
    held_x = pl.held_lines(cv.states) if cv is not None else None
    held_l = None
    if cv is not None:
        held_l = {}
        for st in cv.states:
            r = sites.get(st.site['site_id'])
            if r is not None and r['held'] and r['outcome'] == 'kept':
                for k in range(len(st.block)):
                    held_l[(st.file, r['l_line'] + k)] = st.site['site_id']
    hit_records = list(hit_records) + trial_hp_entries(cv, X)
    fx, _ = _trial_findings(ctx, X, review, deny, hit_records, held_x)
    fl, _ = _trial_findings(ctx, L, review, deny, hit_records, held_l)
    x_items = [f['item'] for f in fx if f['item'] is not None and f['key'][0] == 'review-hit']
    group = {}
    for f in fx:
        group.setdefault(f['key'], ([], []))[0].append(f)
    for f in fl:
        group.setdefault(f['key'], ([], []))[1].append(f)
    new = []
    for key, (xs, ls) in sorted(group.items(), key=lambda kv: repr(kv[0])):
        xs.sort(key=lambda f: f['line'])
        ls.sort(key=lambda f: f['line'])
        n = min(len(xs), len(ls))
        for xf, lf in zip(xs[:n], ls[:n]):
            if not xf['resolved']:
                continue
            if not lf['resolved']:
                v = 'does-not-hold'
                if xf['route'] == 'held':
                    # a hold carries over only with its site (R6.HIT.1, R6.RECON.23)
                    v = (sites.get(xf['held_by']) or {}).get('outcome', 'not-established')
                    v = 'does-not-hold' if v == 'kept' else v
                new.append((lf, v))
            elif xf['route'] == 'classified' and \
                    not trial_located(ctx, X, L, lf['file'], xf['line'], lf['line']):
                new.append((lf, 'not-established'))
        for lf in ls[n:]:
            if not lf['resolved']:
                new.append((lf, None))
    return x_items, new


def trial_landing(ex):
    # The landing the trial evaluates: the run's L, or the in-memory landing composed from M and C (R6.TREE.15).
    if ex.L is not None:
        return ex.L, None
    repo = ex.repo
    overlay = repo if hasattr(repo, 'derive') else Overlay(repo)
    try:
        return compose_landing(repo, ex.H, ex.M, ex.C, ex.ledger, overlay, composition=ex.composition), None
    except ValueError as exc:
        return None, str(exc)


def _image_lines(data, off, n):
    # the full lines of `data` that hold the n bytes at `off` (the line holding `off` for an empty image), without
    # the last line's terminating LF
    a = data.rfind(b'\n', 0, off) + 1
    e = data.find(b'\n', off + max(n - 1, 0))
    return data[a:len(data) if e < 0 else e]


def _landing_images(ex, L, path, splices):
    # {splice id: (offset at the landing, image bytes)} of a ledgered path's splices at their M-translated offsets
    # (R6.TREE.12, R6.TREE.13), or None when no composition exists for the path
    repo = ex.repo
    h, m, c = (repo.blob_id(t, path) for t in (ex.H, ex.M, ex.C))
    if not (c != h and m != h and c != m):
        # no conflict at the path: the landing takes C's blob, and the images sit at their translated offsets at C
        x = repo.read(ex.C, path) or b''
        ss = sorted(splices, key=lambda s: (s['start'], s['end']))
        return {sp['id']: (sg.translate(sp['start'], [o for o in ss if o is not sp]), sp['new_bytes']) for sp in ss}
    comp, placed = ex.composition(path, splices)
    if comp is None:
        return None
    out, shift = {}, 0
    for pc in sorted(placed, key=lambda q: q[1]):
        sp, a, e = pc[0], pc[1], pc[2]
        new = pc[3] if len(pc) > 3 else sp['new_bytes']
        out[sp['id']] = (a + shift, new)
        shift += len(new) - (e - a)
    return out


def trial_postconditions(ex, L):
    # [(item, paths)] of R6.TREE.9's postconditions other than the pins, evaluated on the landing for the ledgered
    # paths (R6.RECON.23 (b)): each splice's image at its M-translated offset, the retained edits, the Lean code
    # against H's (R6.CLASS.8: a Lean file of the evaluated tree that differs from H outside comments, so a code change
    # M makes in a ledgered Lean file fails), and mirror identity in the relational form of the trial
    led = ex.ledger
    repo = ex.repo
    by_file = {}
    for sp in led['splices']:
        by_file.setdefault(sp['file'], []).append(sp)
    out = []
    at_x, at_l = {}, {}
    for path, sps in sorted(by_file.items()):
        x = repo.read(ex.C, path) or b''
        lb = repo.read(L, path) or b''
        ss = sorted(sps, key=lambda s: (s['start'], s['end']))
        imgs = _landing_images(ex, L, path, sps)
        for sp in ss:
            t = sg.translate(sp['start'], [o for o in ss if o is not sp])
            at_x[sp['id']] = _image_lines(x, t, len(sp['new_bytes']))
            if imgs is None or sp['id'] not in imgs:
                at_l[sp['id']] = None
                continue
            off, new = imgs[sp['id']]
            at_l[sp['id']] = _image_lines(lb, off, len(new))
            if lb[off:off + len(new)] != new:
                out.append((oc.make_item('RET', 'unauthorized-edit', '%s@%s' % (sp['id'], path), None,
                                         {'splice': sp['id']}, file=path, splice=sp['id']), [path]))
    rl = Execution(ex.ctx, ex.H, L, led)
    rl.retained(L)
    for i in rl.items:
        out.append((i, [i.get('file') or i['subject']]))
    for path in led['files']:
        if path.endswith('.lean'):
            h = (repo.read(ex.H, path) or b'').decode('utf-8', 'replace')
            lt = (repo.read(L, path) or b'').decode('utf-8', 'replace')
            if comment_strip(h) != comment_strip(lt):
                out.append((oc.make_item('RET', 'lean-code-change', path, None,
                                         {'h': util.sha256(h), 'l': util.sha256(lt), 'tree': 'landing'}, file=path),
                            [path]))
    files = {s['id']: s['file'] for s in led['splices']}
    for mi in led['mirrors']:
        a, b = mi['id'], mi['mirror_of']
        if a not in at_x or b not in at_x or at_x[a] != at_x[b]:
            continue  # a pair already different at X gives no item here (op C reports it at X)
        if at_l.get(a) is None or at_l.get(b) is None or at_l[a] != at_l[b]:
            out.append((oc.make_item('RET', 'mirror-mismatch', a, None, {'mirror_of': b, 'tree': 'landing'},
                                     why='the mirror pair\'s image lines are identical at X and differ at the landing',
                                     files=sorted({files[a], files[b]})), sorted({files[a], files[b]})))
    return out


def trial(ex, review, deny, hit_records=(), pin_rules=None, coverage=None, op_b_missing=None):
    # The trial of one op C run with M, after its main role. Adds its items to ex.trial_items and the condition
    # `reconciled-state` to every drifted path's disposition while a new finding stands; returns the trial report.
    # `coverage`: op B's coverage run at the evaluated tree, whose site verdicts, holds and context adjudications
    # carry over only under R6.RECON.23's condition (trial_sites).
    ex.trial_items = []
    drifted = [d['path'] for d in getattr(ex, 'dispositions', [])]
    if not drifted:
        return None
    L, why = trial_landing(ex)
    report = {'landing': L, 'evaluated': ex.C, 'drifted': drifted}
    if L is None:
        report['not_established'] = 'no landing can be composed: %s' % why
        _trial_block(ex, drifted, drifted, report['not_established'])
        return report
    if op_b_missing:
        # amendment 12 D3's condition: without op B's verdicts at X on R6.PLAN.4's inputs, no hold or resolution that
        # depends on them can be established; which ones depend is itself unknown, so every drifted path fails
        report['not_established'] = op_b_missing
        item = oc.make_item('TERMS', 'context-meaning-unverified', 'op B at X', None, {'tree': 'landing'},
                            why=op_b_missing)
        item['tree'] = 'landing'
        item['resolution_validity'] = 'not-established'
        ex.trial_items.append(item)
        ex.trial_items.append(oc.make_item('MAIN', 'base-drift', trial_condition, None, {'paths': sorted(drifted)},
                                           why=op_b_missing, paths=sorted(drifted), drifted=sorted(drifted),
                                           failed_conditions=[[trial_condition]]))
        _trial_block(ex, drifted, drifted, op_b_missing)
        return report
    x_items, new = trial_evaluate(ex, ex.C, L, review, deny, hit_records, coverage)
    ex.trial_items += [dict(i) for i in x_items]
    hit_paths, run_level = set(), []
    out_new = []
    # op B's site verdicts at X that do not carry over: a changed context that R6.CTX.6 decides against the site at
    # the landing (does not hold), and a context adjudication's resolution whose site is not located, or whose region
    # differs, at the landing
    for sid, r in sorted((getattr(ex, 'trial_site_state', None) or {}).items()):
        if r['outcome'] == 'kept':
            continue
        cls = r['cls']
        if r.get('hp'):
            cls = 'context-meaning-unverified'
        elif cls is None and r['adjudicated']:
            meaning = coverage.site_out[sid]['meaning_context']
            cls = 'context-meaning-unverified' if meaning or r['outcome'] == 'not-established' \
                else 'context-structure-changed'
        elif cls is None:
            # the route table's row "op B site verdict at X" for every tracked site, whatever depends on it: a
            # position not established is FAIL context-meaning-unverified; a located site whose region bytes differ
            # is resolved anew, and op B's search gives a changed site line the class unauthorized-change
            cls = 'context-meaning-unverified' if r['outcome'] == 'not-established' else 'unauthorized-change'
        item = oc.make_item('TERMS', cls, sid, None, {'site': sid, 'tree': 'landing'}, file=r['file'],
                            line=r['l_line'] or r['x_line'],
                            why='the site verdict of op B at X does not carry over to the landing')
        item['tree'] = 'landing'
        item['resolution_validity'] = r['outcome']
        ex.trial_items.append(item)
        out_new.append({'site_id': sid, 'file': r['file'], 'class': cls, 'resolution_validity': r['outcome']})
        (hit_paths.add(r['file']) if r['file'] in drifted else run_level.append(r['file']))
    for f, validity in new:
        item = dict(f['item']) if f['item'] is not None else None
        if validity == 'not-established':
            item = oc.make_item('TERMS', 'context-meaning-unverified', '%s:%d' % (f['file'], f['line']), None,
                                {'key': list(f['key'][:3]), 'tree': 'landing'}, file=f['file'], line=f['line'],
                                why='the resolution at X cannot be established on the landing: the line is not '
                                    'located')
        elif item is None:
            item = oc.make_item('TERMS', 'unclassified', '%s:%d' % (f['file'], f['line']), None,
                                {'key': list(f['key'][:3]), 'tree': 'landing'}, file=f['file'], line=f['line'])
        item['tree'] = 'landing'
        if validity is not None:
            item['resolution_validity'] = validity
        ex.trial_items.append(item)
        out_new.append({'file': f['file'], 'line': f['line'], 'class': item['class'], 'resolution_validity': validity})
        (hit_paths.add(f['file']) if f['file'] in drifted else run_level.append(f['file']))
    # the pin postconditions, anew at the landing (R6.ANCH.19): a pin item at L that X does not have is new
    if pin_rules is not None:
        at_l = Execution(ex.ctx, ex.H, L, ex.ledger, pin_ok=ex.pin_ok)
        at_l.freeze = ex.freeze
        at_l.pins(pin_rules)
        have = {(i['class'], i['subject'], i['fingerprint']) for i in ex.items
                if i['class'] in ('pin-broken', 'pin-target-missing')}
        for i in at_l.items:
            if (i['class'], i['subject'], i['fingerprint']) not in have:
                i = dict(i, tree='landing')
                ex.trial_items.append(i)
                out_new.append({'subject': i['subject'], 'class': i['class'], 'resolution_validity': None})
                # a pin item lies in its check file: a change to its target makes it run-level (R6.RECON.23)
                path = i.get('file') or i['subject']
                (hit_paths.add(path) if path in drifted else run_level.append(path))
    # the other postconditions op C evaluates at X (R6.TREE.9), anew at the landing for the ledgered paths: each
    # splice's image at its M-translated offset, the retained edits, the Lean code, and mirror identity (the
    # relational form: a pair whose image lines are identical at X and differ at the landing); an item at the
    # landing that X does not have is new
    have = {(i['class'], i['subject'], i['fingerprint']) for i in ex.items}
    for i, paths in trial_postconditions(ex, L):
        if (i['class'], i['subject'], i['fingerprint']) in have:
            continue
        i = dict(i, tree='landing')
        ex.trial_items.append(i)
        out_new.append({'subject': i['subject'], 'class': i['class'], 'resolution_validity': None})
        for path in paths:
            (hit_paths.add(path) if path in drifted and i['class'] != 'mirror-mismatch' else run_level.append(path))
    report['new'] = out_new
    if run_level:
        ex.trial_items.append(oc.make_item('MAIN', 'base-drift', trial_condition, None, {'paths': sorted(drifted)},
                                           why='a new finding at the landing in a path that does not differ',
                                           paths=sorted(set(run_level)), drifted=sorted(drifted),
                                           failed_conditions=[[trial_condition]]))
        _trial_block(ex, drifted, drifted, 'a run-level finding at the landing')
    elif hit_paths:
        _trial_block(ex, drifted, sorted(hit_paths), 'a new finding at the landing in the path')
    return report


def _trial_block(ex, drifted, paths, why):
    """`reconciled-state` fails for each of `paths`: its disposition is base-drift naming the condition."""
    for d in ex.dispositions:
        if d['path'] not in paths:
            continue
        was = d['disposition']
        d['failed'] = [dict(f, conditions=list(f['conditions']) + [trial_condition]) for f in d['failed']]
        if was in ('reconciled', 'reconciled-resolved'):
            d['disposition'] = 'base-drift'
            d['record'] = None
            ex.trial_items.append(oc.make_item('MAIN', 'base-drift', d['path'], None, {'condition': trial_condition},
                                               file=d['path'], failed_conditions=[[trial_condition]], why=why))
        d['why'] = d.get('why') or why
    for sc in ex.side_changes:
        if sc.get('path') not in paths or sc.get('class') != 'base-drift':
            continue
        evs = sc.setdefault('record_conditions', [])
        if evs:
            for ev in evs:
                ev['failed'] = list(ev.get('failed') or []) + [trial_condition]
        else:
            evs.append({'record': None, 'failed': [trial_condition], 'holds': {}})
        sc['reconciled'] = False
