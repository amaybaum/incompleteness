#!/usr/bin/env python3
"""Evaluator of §32.3 item 2 (i) of the A1 retirement plan. Standard library only; it writes no manuscript.

It implements the criterion that owner decision Q6 (#1477 comment 7252791074) adopts: the text of `revised-spec.md` on
`tools/a1-evidence-reviews-20261128` at d280fa4a563e4eb8cec6441bc5a3a8bb6be61bb8, sha256
d7a636aba3b76a74aaa6977a9855df8d9ec4be4879e0994b0c93891a3d0b6a99, as PREREG.md §32.3 (i) carries it. Clauses (a)-(e)
are evaluated here; clause (f), the independent verification, is the reviewer's, and the result lists what it needs.

Usage, in a disposable clone at H after `ledger_check.py build` has written the rebuilt site map M, with this file
and the plan's record directory at their relative paths (§32.6 rules 1-5):

  python3 -I -B verification/audits/foundations/a1exit-deletion-20261121/item2i_check.py --plan F --out RESULT.json

F is the plan commit, a full 40-hex commit id. RESULT.json receives one entry per site or finding, each with its
clause, its disposition and the evidence for it. The exit status decides (§A.44): 0 exactly when clauses (a)-(e)
hold, 1 when any entry fails, 2 when the evaluation could not complete. Printed output is diagnostic only.

Inputs, each read as `git show <commit>:<path>` except M:
  M                     verification/audits/foundations/a1exit-ledger-20261120/sitemap.json in the working tree
  frozen site map       the same path at F
  rows.json             verification/audits/foundations/a1exit-ledger-20261120/rows.json at H
  F's edits.json        <record directory>/edits.json at F
  F's stale records     <record directory>/stale-edit-records.json at F
  P's edits.json        verification/audits/foundations/a1exit-deletion-20261121/edits.json at P
  texts                 at the pin (M's `pin` field) and at H
"""
import argparse, hashlib, importlib.util, json, os, re, subprocess, sys

sys.dont_write_bytecode = True

SPEC_SHA256 = 'd7a636aba3b76a74aaa6977a9855df8d9ec4be4879e0994b0c93891a3d0b6a99'
H = 'feca0cd4368d8845ea9570f77844df19098b81d8'
P = '4c79be642ca631573f06b444903be75ec4f5e2b6'
LEDGER_PIN = 'e837e3dbaa605efc867a213f3345cee14c36d8f5'

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..', '..'))
REC = os.path.relpath(HERE, ROOT).replace(os.sep, '/')
LEDGER_DIR = 'verification/audits/foundations/a1exit-ledger-20261120'
SITEMAP_PATH = LEDGER_DIR + '/sitemap.json'
ROWS_PATH = LEDGER_DIR + '/rows.json'
P_EDITS_PATH = 'verification/audits/foundations/a1exit-deletion-20261121/edits.json'
D_IDS = ('D184', 'D185', 'D255', 'D256', 'D404', 'D405', 'D406', 'D407', 'D408', 'D409')  # G1 item 4
A1_WORD = re.compile(r'\bA1\b')
FULL_ID = re.compile(r'^[0-9a-f]{40}$')
OVERRIDE_KEY = re.compile(r'^([^:]+):([1-9][0-9]*)$')
MISMATCH = 'override anchor mismatch'
MISMATCH_AT = re.compile(r'^override anchor mismatch at (\S+)')
NO_EDIT = re.compile(r'^ptr site (.+):(-?[0-9]+) has no edit$')
UNMAPPED_BASE = 10 ** 9  # an unmapped key (f, H, h) is passed to sitemap_check as the line -(UNMAPPED_BASE + h)


def sha(b):
    return hashlib.sha256(b).hexdigest()


def git(*args):
    return subprocess.run(['git', '-C', ROOT] + list(args), capture_output=True)


class Objects:
    """Texts read as `git show <commit>:<path>`; None when the path is absent from the commit's tree."""

    def __init__(self):
        self.cache, self.blobs = {}, {}

    def raw(self, commit, path):
        k = (commit, path)
        if k not in self.cache:
            r = git('show', '%s:%s' % (commit, path))
            if r.returncode == 0:
                self.cache[k] = r.stdout
                b = git('rev-parse', '%s:%s' % (commit, path))
                self.blobs[k] = b.stdout.decode().strip() if b.returncode == 0 else None
            else:
                ls = git('ls-tree', commit, '--', path)
                if ls.returncode != 0 or ls.stdout.strip():
                    raise RuntimeError('cannot read %s at %s' % (path, commit))
                self.cache[k], self.blobs[k] = None, None
        return self.cache[k]

    def text(self, commit, path):
        b = self.raw(commit, path)
        return None if b is None else b.decode('utf-8')

    def blob(self, commit, path):
        self.raw(commit, path)
        return self.blobs[(commit, path)]


def load_edits_check():
    path = os.path.join(HERE, 'edits_check.py')
    spec = importlib.util.spec_from_file_location('edits_check', path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    with open(path, 'rb') as f:
        return mod, f.read()


def read_pins(prereg):
    """The digest table of the last "Record pins" subsection of PREREG.md."""
    heads = [m.start() for m in re.finditer(r'^### \d+\.\d+ Record pins\b', prereg, re.M)]
    if not heads:
        return {}
    i = heads[-1]
    j = prereg.find('\n#', i + 5)
    return dict(re.findall(r'^\| `([\w.-]+)` \| `([0-9a-f]{64})` \|', prereg[i:j if j > 0 else None], re.M))


class Evaluation:
    def __init__(self, plan, objs, ec, out):
        self.F, self.o, self.ec, self.out = plan, objs, ec, out
        self.entries = []
        self.maps = {}

    # ---- result ---------------------------------------------------------------------------------------------

    def add(self, clause, disposition, subject, **evidence):
        assert disposition in ('fail', 'admitted', 'listed', 'pass', 'recorded')
        self.entries.append({'clause': clause, 'disposition': disposition, 'subject': subject, 'evidence': evidence})

    # ---- terms ----------------------------------------------------------------------------------------------

    def pin_text(self, f):
        return self.o.text(self.pin, f)

    def h_text(self, f):
        return self.o.text(H, f)

    def L(self, f):
        """L_f: H line numbers to pin line numbers; empty if f is absent at the pin or at H."""
        if f not in self.maps:
            a, b = self.pin_text(f), self.h_text(f)
            self.maps[f] = {} if a is None or b is None else self.ec.line_map(a, b)
        return self.maps[f]

    def maps_back(self, f, h):
        v = self.L(f).get(h)
        return v

    def unmapped(self, f, h):
        return self.L(f).get(h) is None

    def counterparts(self, f, p):
        return sorted(h for h, q in self.L(f).items() if q is not None and q == p)

    def corresponds(self, f, h, p):
        return h is not None and p is not None and self.L(f).get(h) == p and self.counterparts(f, p) == [h]

    def h_line(self, f, h):
        """Line h of f at H; raises when it does not exist (the clause then fails closed)."""
        t = self.h_text(f)
        if t is None or not isinstance(h, int) or isinstance(h, bool) or h < 1:
            raise LookupError('no line %r of %s at H' % (h, f))
        lines = t.split('\n')
        if h > len(lines):
            raise LookupError('no line %r of %s at H' % (h, f))
        return lines[h - 1]

    def pointer(self, line):
        return bool(self.ec.PTR.search(line) or A1_WORD.search(line))

    def frozen_sites(self, f, p):
        return [s for s in self.frozen['sites'] if s.get('file') == f and s.get('line') == p]

    def frozen_code(self, f, p):
        """The code of the frozen site with key (f, p): (exists, code). Two frozen sites with one key raise."""
        ss = self.frozen_sites(f, p)
        if len(ss) > 1:
            raise LookupError('the frozen map has %d sites at %s:%s' % (len(ss), f, p))
        return (True, ss[0].get('code')) if ss else (False, None)

    @staticmethod
    def span(text, old):
        """The H lines of old when it is located once in text, else None."""
        if text is None or not isinstance(old, str) or text.count(old) != 1:
            return None
        s = text.index(old)
        return text[:s].count('\n') + 1, text[:s + len(old) - 1].count('\n') + 1

    # ---- inputs ---------------------------------------------------------------------------------------------

    def load(self, ec_bytes):
        o, F = self.o, self.F
        ok = True
        with open(os.path.join(ROOT, SITEMAP_PATH), 'rb') as f:
            mb = f.read()
        self.M = json.loads(mb.decode('utf-8'))
        self.frozen = json.loads(o.text(F, SITEMAP_PATH))
        self.rows = json.loads(o.text(H, ROWS_PATH))
        self.data = json.loads(o.text(F, REC + '/edits.json'))
        self.stale = json.loads(o.text(F, REC + '/stale-edit-records.json'))
        self.pdata = json.loads(o.text(P, P_EDITS_PATH))
        self.pin = self.M.get('pin')
        self.inputs = {
            'F': F, 'H': H, 'P': P, 'record_directory': REC, 'spec_sha256': SPEC_SHA256,
            'M': {'path': SITEMAP_PATH, 'sha256': sha(mb), 'pin': self.pin},
            'frozen_site_map': {'commit': F, 'path': SITEMAP_PATH, 'blob': o.blob(F, SITEMAP_PATH)},
            'rows': {'commit': H, 'path': ROWS_PATH, 'blob': o.blob(H, ROWS_PATH)},
            'edits': {'commit': F, 'path': REC + '/edits.json', 'blob': o.blob(F, REC + '/edits.json')},
            'stale_edit_records': {'commit': F, 'path': REC + '/stale-edit-records.json',
                                   'blob': o.blob(F, REC + '/stale-edit-records.json')},
            'p_edits': {'commit': P, 'path': P_EDITS_PATH, 'blob': o.blob(P, P_EDITS_PATH)},
        }
        # Preconditions: the inputs are the ones the criterion names.
        self.add('input', 'pass' if self.pin == LEDGER_PIN else 'fail', 'M pin', found=self.pin, required=LEDGER_PIN)
        ok = ok and self.pin == LEDGER_PIN
        # ledger_check.py's manuscript_digest, over papers/*.md and then book/*.md of H, each in name order
        listed = git('ls-tree', '-z', H, 'papers/', 'book/').stdout.decode('utf-8').split('\0')
        names = [x.split('\t', 1)[1] for x in listed if '\t' in x and x.split(' ')[1] == 'blob']
        files = [d + '/' + n for d in ('papers', 'book')
                 for n in sorted(x.split('/', 1)[1] for x in names if x.startswith(d + '/') and x.endswith('.md'))]
        hd = hashlib.sha256()
        for rel in files:
            hd.update(rel.encode() + b'\0' + o.raw(H, rel) + b'\0')
        good = self.M.get('manuscript_digest') == hd.hexdigest()
        self.add('input', 'pass' if good else 'fail', 'M built at H', found=self.M.get('manuscript_digest'),
                 at_H=hd.hexdigest())
        ok = ok and good
        prereg = o.text(F, REC + '/PREREG.md') or ''
        pins = read_pins(prereg)
        own = open(os.path.abspath(__file__), 'rb').read()
        for name, b in (('edits_check.py', ec_bytes), ('item2i_check.py', own),
                        ('stale-edit-records.json', o.raw(F, REC + '/stale-edit-records.json'))):
            fb = o.raw(F, REC + '/' + name)
            good = fb is not None and fb == b and pins.get(name) == sha(b)
            self.add('input', 'pass' if good else 'fail', 'pin of %s' % name, sha256=sha(b),
                     pinned=pins.get(name), equals_copy_at_F=fb is not None and fb == b)
            ok = ok and good
        if not isinstance(self.M.get('sites'), list) or not isinstance(self.frozen.get('sites'), list) \
                or not isinstance(self.stale, list) or not isinstance(self.data.get('edits'), list):
            self.add('input', 'fail', 'input shapes')
            ok = False
        return ok

    # ---- (a) ------------------------------------------------------------------------------------------------

    def clause_a(self):
        data, ec = self.data, self.ec
        db = data.get('drafting_base')
        if db != H:
            self.add('a', 'fail', 'drafting_base', found=db, required=H)
        inf, reg, caps, ids = ec.static_new(data)
        for name, lst in (('static_new.inf', inf), ('static_new.reg', reg), ('static_new.caps', caps),
                          ('static_new.ids', ids), ('preservation', ec.preservation(data)),
                          ('mirror_parity', ec.mirror_parity(data))):
            for x in lst:
                self.add('a', 'fail', name, finding=list(x) if isinstance(x, tuple) else x)
        if db is None:
            self.add('a', 'fail', 'lean_check', finding='no drafting_base: the reader cannot be formed')
        else:
            def read(path):
                return self.o.text(db, path)
            for x in ec.lean_check(data, read):
                self.add('a', 'fail', 'lean_check', finding=x)
        r = subprocess.run([sys.executable, '-I', '-B', os.path.join(HERE, 'edits_check.py'), '--static'], cwd=ROOT,
                           stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        self.add('a', 'recorded', 'edits_check.py --static exit status', exit_status=r.returncode,
                 note='recorded; does not decide item 2 (i)')

    # ---- (b) ------------------------------------------------------------------------------------------------

    def clause_b(self):
        self.ptr_pin = set()     # (f, p): pin lines that are ptr
        self.unmapped_keys = {}  # (f, h) -> encoded line
        rekeyed = {}             # (f, p) -> [site index]
        for i, s in enumerate(self.M['sites']):
            if s.get('code') != 'ptr':
                continue
            f, h = s.get('file'), s.get('line')
            subj = '%s:%s' % (f, h)
            if h is None or not isinstance(h, int) or isinstance(h, bool):
                self.add('b', 'fail', subj, reason='ptr site of M with no line', p0_id=s.get('p0_id'))
                continue
            if self.unmapped(f, h):
                self.unmapped_keys[(f, h)] = -(UNMAPPED_BASE + h)
                self.add('b', 'pass', subj, key=[f, 'H', h], p0_id=s.get('p0_id'),
                         note='unmapped; re-keyed to (f, H, h) for (d)')
            else:
                p = self.L(f)[h]
                rekeyed.setdefault((f, p), []).append((i, h, s.get('p0_id')))
        for (f, p), lst in sorted(rekeyed.items()):
            if len(lst) > 1:
                for i, h, pid in lst:
                    self.add('b', 'fail', '%s:%s' % (f, h), reason='re-keys to a pin line another ptr site of M '
                             're-keys to', pin_line=p, sites=[['%s:%s' % (f, x[1]), x[2]] for x in lst])
            else:
                i, h, pid = lst[0]
                self.add('b', 'pass', '%s:%s' % (f, h), key=[f, p], p0_id=pid)
            self.ptr_pin.add((f, p))

    # ---- (c) ------------------------------------------------------------------------------------------------

    def clause_c(self):
        ov = self.rows.get('site_overrides', {})
        for k in sorted(ov):
            if not OVERRIDE_KEY.match(k):
                self.add('c', 'fail', k, reason='site_overrides key not of the form <file>:<line>')
        p0_frozen = {}
        for s in self.frozen['sites']:
            p0_frozen.setdefault(s.get('p0_id'), []).append(s)
        for s in self.M['sites']:
            reason = s.get('reason') or ''
            f, h = s.get('file'), s.get('line')
            subj = '%s:%s' % (f, h)
            try:
                if isinstance(reason, str) and reason.startswith(MISMATCH):
                    self.mismatch(s, ov, p0_frozen)
                elif self.step3_applies(s, ov):
                    self.step3(s)
            except Exception as e:  # fail closed
                self.add('c', 'fail', subj, reason='not evaluable: %s' % e, p0_id=s.get('p0_id'))

    def mismatch(self, s, ov, p0_frozen):
        reason = s.get('reason')
        fs, h = s.get('file'), s.get('line')
        subj = '%s:%s' % (fs, h)
        m = MISMATCH_AT.match(reason) if reason.startswith(MISMATCH + ' at ') else None
        if not m:
            self.add('c1', 'fail', subj, reason='mismatch reason names no key K', site_reason=reason)
            return
        K = m.group(1)
        km = OVERRIDE_KEY.match(K)
        if not km or K not in ov:
            self.add('c1', 'fail', subj, reason='K is not a site_overrides key read as a pin line', K=K)
            return
        f, p = km.group(1), int(km.group(2))
        A = ov[K].get('anchor')
        # step 1
        exists, code = self.frozen_code(f, p)
        if not exists:
            self.add('c1', 'fail', subj, K=K, reason='the frozen map has no site at (f, p)')
        elif not isinstance(A, str):
            self.add('c1', 'fail', subj, K=K, reason='the override has no anchor', anchor=A)
        else:
            t = self.h_text(f)
            carrying = [i for i, l in enumerate(t.split('\n'), 1) if A in l] if t is not None else []
            ev = dict(K=K, anchor=A, H_lines_carrying_anchor=carrying, frozen_code=code,
                      pin_blob=self.o.blob(self.pin, f), H_blob=self.o.blob(H, f),
                      H_counterparts_of_p=self.counterparts(f, p))
            if len(carrying) == 1 and self.corresponds(f, carrying[0], p):
                self.add('c1', 'admitted', '%s:%d' % (f, p), disposition_text='the frozen site keeps its frozen '
                         'code', H_line=carrying[0], H_line_text=self.h_line(f, carrying[0]), **ev)
                if code == 'ptr':
                    self.ptr_pin.add((f, p))
            elif code == 'ptr':
                self.add('c1', 'fail', '%s:%d' % (f, p), reason='anchor not on one line corresponding to p, and '
                         'the frozen code is ptr', **ev)
            else:
                pt = self.pin_text(f)
                self.add('c1', 'listed', '%s:%d' % (f, p), reason='anchor not on one line corresponding to p',
                         pin_line_text=pt.split('\n')[p - 1] if pt is not None and p <= len(pt.split('\n')) else None,
                         H_lines_text={str(i): self.h_line(f, i) for i in self.counterparts(f, p) + carrying}, **ev)
        # step 2
        pid = s.get('p0_id')
        if pid in ('new', 'p2-census'):
            line = self.h_line(fs, h)
            if self.pointer(line):
                self.add('c2', 'fail', subj, p0_id=pid, reason='its line at H matches a pointer pattern',
                         H_line_text=line)
            else:
                self.add('c2', 'listed', subj, p0_id=pid, H_line_text=line, H_blob=self.o.blob(H, fs))
        elif pid == 'extra':
            self.add('c2', 'recorded', subj, p0_id=pid, note='the site is the override\'s own key; c1 disposes of it',
                     K=K)
        else:
            cands = p0_frozen.get(pid, [])
            if not cands:
                self.add('c2', 'fail', subj, p0_id=pid, reason='the frozen map has no site with that p0_id')
                return
            if len(cands) > 1:
                self.add('c2', 'fail', subj, p0_id=pid, reason='the frozen map has several sites with that p0_id')
                return
            s0 = cands[0]
            ev = dict(p0_id=pid, s0_file=s0.get('file'), s0_line=s0.get('line'), s0_code=s0.get('code'),
                      pin_blob=self.o.blob(self.pin, fs), H_blob=self.o.blob(H, fs))
            l0 = s0.get('line')
            if l0 is not None and s0.get('file') == fs and isinstance(h, int) and self.corresponds(fs, h, l0):
                self.add('c2', 'admitted', subj, disposition_text='s0 keeps its frozen code at its line',
                         H_counterparts_of_s0_line=self.counterparts(fs, l0), **ev)
                if s0.get('code') == 'ptr':
                    self.ptr_pin.add((fs, l0))
            elif s0.get('code') == 'ptr':
                self.add('c2', 'fail', subj, reason='h does not correspond to s0\'s line, and s0 is ptr', **ev)
            else:
                self.add('c2', 'listed', subj, reason='h does not correspond to s0\'s line',
                         H_line_text=self.h_line(fs, h) if isinstance(h, int) else None, **ev)

    def step3_applies(self, s, ov):
        f, h = s.get('file'), s.get('line')
        reason = s.get('reason')
        if h is not None and ('%s:%s' % (f, h)) in ov and not (isinstance(reason, str) and reason.startswith(MISMATCH)):
            return True
        return s.get('p0_id') == 'new' and reason != 'unclassified new site'

    def step3(self, s):
        f, h = s.get('file'), s.get('line')
        subj = '%s:%s' % (f, h)
        if not isinstance(h, int) or isinstance(h, bool):
            self.add('c3', 'fail', subj, reason='no H line', p0_id=s.get('p0_id'))
            return
        exists, fcode = self.frozen_code(f, h)
        line = self.h_line(f, h)
        ev = dict(p0_id=s.get('p0_id'), received_code=s.get('code'), received_row=s.get('row'),
                  site_reason=s.get('reason'), frozen_code=fcode, H_counterparts_of_pin_line=self.counterparts(f, h),
                  maps_back_to=self.maps_back(f, h), pin_blob=self.o.blob(self.pin, f), H_blob=self.o.blob(H, f))
        if self.corresponds(f, h, h):
            self.add('c3', 'admitted', subj, disposition_text='H line h corresponds to pin line h', **ev)
            return
        why = []
        if s.get('code') == 'ptr':
            why.append('the code it received is ptr')
        if fcode == 'ptr':
            why.append('the frozen code at (f, h) is ptr')
        if self.pointer(line):
            why.append('its line at H matches a pointer pattern')
        if why:
            self.add('c3', 'fail', subj, reason='H line h does not correspond to pin line h; ' + '; '.join(why),
                     H_line_text=line, **ev)
        else:
            self.add('c3', 'listed', subj, reason='H line h does not correspond to pin line h', H_line_text=line,
                     **ev)

    # ---- (d) ------------------------------------------------------------------------------------------------

    def clause_d(self):
        sites = [{'file': f, 'line': p, 'code': 'ptr'} for f, p in sorted(self.ptr_pin)]
        sites += [{'file': f, 'line': k, 'code': 'ptr'} for (f, h), k in sorted(self.unmapped_keys.items())]
        smap = {'schema': 'item 2 (i) (d) map', 'pin': self.pin, 'sites': sites}
        path = self.out + '.d-map.json'  # the map passed to sitemap_check, kept beside the result
        with open(path, 'w', encoding='utf-8') as f:
            json.dump(smap, f, indent=1, ensure_ascii=False)
            f.write('\n')
        saved = self.ec.SITEMAP
        self.ec.SITEMAP = path
        try:
            n, ok_n, bad = self.ec.sitemap_check(self.data, lambda p: self.o.text(self.pin, p),
                                                 lambda p: self.o.text(H, p))
        finally:
            self.ec.SITEMAP = saved
        with open(path, 'rb') as f:
            self.d_map = {'path': os.path.basename(path), 'sha256': sha(f.read())}
        decode = {k: (f, h) for (f, h), k in self.unmapped_keys.items()}
        for x in bad:
            m = NO_EDIT.match(x)
            if not m:
                self.add('d', 'fail', x, finding=x)
                continue
            f, p = m.group(1), int(m.group(2))
            if p < 0:
                fh = decode.get(p)
                self.add('d', 'fail', x, finding=x, key=[fh[0], 'H', fh[1]] if fh else None,
                         reason='an unmapped key is not a pin line')
                continue
            self.admit_d(x, f, p)
        reported = set()
        for x in bad:
            m = NO_EDIT.match(x)
            if m and int(m.group(2)) < 0:
                reported.add((m.group(1), int(m.group(2))))
        for (f, h), k in sorted(self.unmapped_keys.items()):
            if (f, k) not in reported:
                self.add('d', 'fail', 'ptr site %s:%d has no edit' % (f, k), key=[f, 'H', h],
                         reason='an unmapped key (f, H, h) is covered by no edit')

    def admit_d(self, x, f, p):
        cps = self.counterparts(f, p)
        ev = {'finding': x, 'pin_line': p, 'H_counterparts': cps, 'pin_blob': self.o.blob(self.pin, f),
              'H_blob': self.o.blob(H, f), 'P_edits_blob': self.o.blob(P, P_EDITS_PATH)}
        if len(cps) != 1:
            self.add('d', 'fail', x, reason='pin line p has not exactly one H counterpart', **ev)
            return
        h = cps[0]
        line = self.h_line(f, h)
        pin_t = self.pin_text(f)
        meeting, checked = [], []
        for r in self.stale:
            c = {'id': r.get('id')}
            c['id_listed'] = r.get('id') in D_IDS
            c['withdraw'] = r.get('action') == 'withdraw'
            c['file'] = r.get('file') == f
            prec = [e for e in self.pdata.get('edits', []) if e.get('id') == r.get('id')]
            c['P_kind_ptr'] = len(prec) == 1 and prec[0].get('kind') == 'ptr'
            old, new = r.get('old_P'), r.get('new_P')
            sp = self.span(pin_t, old)
            c['old_P_once_at_pin_on_p'] = sp is not None and sp == (p, p)
            c['h_carries_new_P'] = isinstance(new, str) and new in line
            c['h_lacks_old_P'] = isinstance(old, str) and old not in line
            checked.append(c)
            if all(v for k, v in c.items() if k != 'id'):
                meeting.append(r.get('id'))
        ev.update(H_line=h, H_line_text=line, records_meeting=meeting,
                  conditions=[c for c in checked if c['id_listed']])
        ptr_hit, repo_hit = bool(self.ec.PTR.search(line)), bool(self.ec.REPO_PAT.search(line))
        ev.update(h_matches_PTR=ptr_hit, h_matches_REPO_PAT=repo_hit)
        if len(meeting) == 1 and not ptr_hit and not repo_hit:
            self.add('d', 'admitted', x, record=meeting[0], **ev)
        else:
            self.add('d', 'fail', x, reason='the admission conditions do not all hold', **ev)

    # ---- (e) ------------------------------------------------------------------------------------------------

    def clause_e(self):
        spans = {}
        for e in self.data['edits']:
            t = self.h_text(e.get('file')) if isinstance(e.get('file'), str) else None
            for k in ('old', 'old_step2'):
                if k in e:
                    sp = self.span(t, e[k])
                    if sp:
                        spans.setdefault(e['file'], []).append((sp, e.get('id'), k))
        for s in self.M['sites']:
            if s.get('reason') != 'unclassified new site':
                continue
            f, h = s.get('file'), s.get('line')
            subj = '%s:%s' % (f, h)
            try:
                line = self.h_line(f, h)
            except Exception as e:  # fail closed
                self.add('e', 'fail', subj, reason='not evaluable: %s' % e)
                continue
            cover = [[i, k, a, b] for (a, b), i, k in spans.get(f, []) if a <= h <= b]
            ev = dict(p0_id=s.get('p0_id'), H_line_text=line, covering_spans=cover, H_blob=self.o.blob(H, f))
            if self.pointer(line) and not cover:
                self.add('e', 'fail', subj, reason='pointer pattern, and no edit span includes the line', **ev)
            else:
                self.add('e', 'listed', subj, **ev)


def main():
    ap = argparse.ArgumentParser(description='Evaluator of §32.3 item 2 (i).')
    ap.add_argument('--plan', required=True, help='the plan commit F, a full 40-hex id')
    ap.add_argument('--out', required=True, help='the structured result file')
    a = ap.parse_args()
    result = {'schema': 'a1exit item 2 (i) result v1', 'spec_sha256': SPEC_SHA256, 'plan': a.plan, 'entries': []}
    status = 2
    try:
        if not FULL_ID.match(a.plan) or git('rev-parse', '--verify', '--quiet', a.plan + '^{commit}').stdout.decode() \
                .strip() != a.plan:
            raise SystemExit('--plan must be the full id of a commit')
        ec, ec_bytes = load_edits_check()
        ev = Evaluation(a.plan, Objects(), ec, os.path.abspath(a.out))
        if not ev.load(ec_bytes):
            result.update(inputs=ev.inputs, entries=ev.entries)
            status = 1
        else:
            for name in ('clause_a', 'clause_b', 'clause_c', 'clause_d', 'clause_e'):
                try:
                    getattr(ev, name)()
                except Exception as e:  # fail closed
                    ev.add(name[-1], 'fail', 'clause', reason='not evaluable: %s: %s' % (type(e).__name__, e))
            failed = [i for i, x in enumerate(ev.entries) if x['disposition'] == 'fail']
            result.update(inputs=ev.inputs, d_map=getattr(ev, 'd_map', None), entries=ev.entries,
                          failing_entries=failed,
                          for_clause_f={
                              'admitted': [i for i, x in enumerate(ev.entries) if x['disposition'] == 'admitted'],
                              'listed': [i for i, x in enumerate(ev.entries) if x['disposition'] == 'listed']})
            status = 1 if failed else 0
    except BaseException as e:  # fail closed: any other stop is an incomplete evaluation
        result['error'] = '%s: %s' % (type(e).__name__, e)
        status = 2
    result['exit_status'] = status
    result['clauses_a_to_e_hold'] = status == 0
    tmp = a.out + '.tmp'
    with open(tmp, 'w', encoding='utf-8') as f:
        json.dump(result, f, indent=1, ensure_ascii=False, sort_keys=True)
        f.write('\n')
    os.replace(tmp, a.out)
    print('item 2 (i) clauses (a)-(e): %s (exit %d); result %s' % ('hold' if status == 0 else 'do not hold', status,
                                                                  a.out))
    return status


if __name__ == '__main__':
    sys.exit(main())
