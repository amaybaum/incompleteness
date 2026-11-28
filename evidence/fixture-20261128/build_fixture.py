#!/usr/bin/env python3
"""RECONSTRUCTED tool-acceptance fixture of the A1 ledger coverage tool (PR #1577, task V1).

Builds, in a PRIVATE bare repository whose only link to the shared store is a read-only alternate, the synthetic
commits of the tool-acceptance fixture that .github/workflows/ledger-coverage.yml (job `suite`, job=tool-acceptance)
takes as F (= S), CFG and m (= M_rep):

    MAIN (9be526b6, origin/main) ---\
                                      T_fix  (the workflow's own preview merge: parents MAIN, TOOL; fixed identity)
    TOOL (e9d75a32, tool candidate) -/   |
                                         B   (preparation base: the two designated roots; custody archive present)
                                        / \\
                                       S   M_rep
    S     = B + transition descriptor, root reviews, CFG (retirement-config.json), execution-control-config.json
    M_rep = B's tree, first parent B (a distinct representative-main commit)

Every input is named by exact commit id and path. Author/committer identity and dates are fixed, so a rebuild gives
identical commit ids. No ref is written in the shared store; the private repository gets refs/fixture/* only.

This is NOT the lost original fixture. It is a reconstruction from the adopted requirements; see README.md for the
derivation of every byte and for the interpretations and open decisions.

Usage: python3 -I build_fixture.py --repo PRIVATE.git --alternate SHARED/.git/objects [--main ID] [--tool ID]
       [--out bindings.json]   (defaults: --main 9be526b6..., --tool e9d75a32...)
"""
import argparse
import hashlib
import json
import os
import subprocess
import sys
import tempfile

MAIN = '9be526b6458c53bb7801d094227ec27503121269'
TOOL = 'e9d75a323dee65ce62a67562be78f2cf6bc97f9a'
T1P = '14ac71b4b0a0c0aa2d7068d6799a73f474097060'  # recorded_at of the allow rules copied from w1-w2-allow-v3.json
AUDIT = 'verification/audits/foundations/ledger-coverage-tool-20261123/'
REC_DIR = 'verification/audits/foundations/a1exit-deletion-20261121/'  # record_authority.authorized_record_directories[0]
TEMPLATE = AUDIT + 'rep/control-instance.json'
# the lineage head of the GR.md:58 hit classification (README of the tool audit directory); a1_controls.hit_record_path
# requires the assessed configuration to pin exactly one hit-classification record (template notes: "The assessed
# configuration supplies the records for controls that read its scope.")
HIT_RECORD = AUDIT + 'records/gr58-hit-classification-v3.json'
ALLOW_SOURCE = AUDIT + 'rules/w1-w2-allow-v3.json'
CUSTODY = 'verification/audits/foundations/a1exit-staging-amendment-20261126/CUSTODY.json'
WORKFLOW = '.github/workflows/ledger-coverage.yml'
# record_authority.transition_roles (tool authority at TOOL)
CLASS_ROOT = AUDIT + 'records/a1-staging-class-root.json'
CLASS_ID, CLASS_SCHEMA = 'a1-staging-tool-landing', 'oi-side-change-classes/1'
ALLOW_ROOT = REC_DIR + 'a1-staging-allow-root.json'
ALLOW_ID, ALLOW_SCHEMA = 'a1-staging-w1-w2', 'oi-term-rules/2'
DESCRIPTOR = REC_DIR + 'a1-staging-transition.json'
DESCRIPTOR_SCHEMA = 'oi-a1-staging-transition/1'
CFG = REC_DIR + 'retirement-config.json'
EXEC_CFG = REC_DIR + 'execution-control-config.json'
REVIEW_DIR = REC_DIR + 'reviews/'
# R6.PLACE.8 with M8-11 (gate LANDING_PREFIXES + the r6 design directory, rep_instance.LANDING_PREFIXES)
PERMITTED_PREFIXES = ('tools/', AUDIT, 'verification/audits/foundations/a1exit-design-r6-20261125/',
                      'verification/audits/foundations/a1exit-staging-amendment-20261126/',
                      'verification/audits/foundations/a1exit-adjudication-design-20261126/')
# identity strings of the tool's own fixture parties (tools/ledger_coverage/adapters/identity_fixture.py)
WRITER, REVIEWER, WIDENER = 'session.fixture-writer', 'session.fixture-reviewer', 'session.fixture-widener'
PREVIEW_ID = ('A1 tool preview', 'preview@invalid.invalid', '1700000000 +0000', 'A1 tool preview')
FIX_NAME, FIX_MAIL = 'A1 tool-acceptance fixture (RECONSTRUCTED)', 'fixture@invalid.invalid'
DATES = {'B': '1700000100 +0000', 'S': '1700000200 +0000', 'M_rep': '1700000300 +0000'}
MARK = 'RECONSTRUCTED synthetic tool-acceptance fixture (PR #1577 task V1); not recovered original evidence.'


def sha(b):
    return hashlib.sha256(b).hexdigest()


def dump(doc):
    # the serialization of rep_instance._dump
    return (json.dumps(doc, indent=1, ensure_ascii=False) + '\n').encode('utf-8')


class Git:
    def __init__(self, gitdir):
        self.env = {'GIT_DIR': gitdir, 'PATH': os.environ.get('PATH', '/usr/bin:/bin'), 'HOME': '/nonexistent',
                    'GIT_CONFIG_NOSYSTEM': '1', 'GIT_CONFIG_GLOBAL': '/dev/null', 'LC_ALL': 'C', 'TZ': 'UTC'}

    def __call__(self, *args, inp=None, env=None):
        r = subprocess.run(['git', '--no-replace-objects', *args], input=inp, capture_output=True,
                           env=dict(self.env, **(env or {})))
        if r.returncode:
            raise SystemExit('git %s failed: %s' % (' '.join(args), r.stderr.decode()[-800:]))
        return r.stdout

    def text(self, *args, **kw):
        return self(*args, **kw).decode().strip()

    def blob(self, rev, path):
        return self('cat-file', 'blob', '%s:%s' % (rev, path))

    def put(self, data):
        return self.text('hash-object', '-w', '--stdin', inp=data)

    def tree_with(self, base_tree, files):
        with tempfile.TemporaryDirectory() as d:
            env = {'GIT_INDEX_FILE': os.path.join(d, 'index')}
            self('read-tree', base_tree, env=env)
            for path, data in sorted(files.items()):
                self('update-index', '--add', '--cacheinfo', '100644,%s,%s' % (self.put(data), path), env=env)
            return self.text('write-tree', env=env)

    def commit(self, tree, parents, msg, who):
        name, mail, date = who
        env = {'GIT_AUTHOR_NAME': name, 'GIT_AUTHOR_EMAIL': mail, 'GIT_AUTHOR_DATE': date,
               'GIT_COMMITTER_NAME': name, 'GIT_COMMITTER_EMAIL': mail, 'GIT_COMMITTER_DATE': date}
        args = ['commit-tree', tree]
        for p in parents:
            args += ['-p', p]
        return self.text(*args, '-m', msg, env=env)


def ref(path, data):
    return {'path': path, 'blob_sha256': sha(data)}


def fill(v, roles):
    """rep_instance.fill's walk: drop `fill`, keep the other keys, then add path and blob_sha256 of the role."""
    if isinstance(v, dict):
        out = {k: fill(x, roles) for k, x in v.items() if k != 'fill'}
        if 'fill' in v:
            out.update(roles[v['fill']])
        return out
    if isinstance(v, list):
        return [fill(x, roles) for x in v]
    return v


def review(path, data, reviewer, revision, items, kind='review', method=None):
    doc = {'schema': 'oi-review-record/1', 'kind': kind, 'reviewer': reviewer,
           'reviewed': ref(path, data)}
    if kind == 'widening':
        doc['replaces'] = None  # staging r2 sec. 2: explicit null only for the designated first allow-rule record
    doc.update({'method': method or ('RECONSTRUCTED fixture review: read the exact blob at %s:%s' % (revision, path)),
                'revision': revision,
                'verdicts': [{'item': i, 'verdict': 'accept', 'reason': 'synthetic fixture party (no real review)'}
                             for i in items],
                'independence': {'not_author': True, 'depends_on': []}})
    return dump(doc)


def build(gitdir, alternate, main=None, tool=None):
    global MAIN, TOOL
    MAIN, TOOL = main or MAIN, tool or TOOL
    os.makedirs(gitdir, exist_ok=True)
    if not os.path.exists(os.path.join(gitdir, 'HEAD')):
        subprocess.run(['git', 'init', '-q', '--bare', gitdir], check=True)
    with open(os.path.join(gitdir, 'objects', 'info', 'alternates'), 'w') as f:
        f.write(alternate.rstrip('/') + '\n')
    g = Git(gitdir)
    for c in (MAIN, TOOL, T1P):
        assert g.text('cat-file', '-t', c) == 'commit', c

    # 1. T_fix: the preview merge exactly as the workflow's control gate step builds it
    tree = g.text('merge-tree', '--write-tree', MAIN, TOOL)
    name, mail, date, msg = PREVIEW_ID
    T_fix = g.commit(tree, [MAIN, TOOL], msg, (name, mail, date))
    delta = []
    for line in g.text('diff-tree', '-r', '--no-renames', MAIN, T_fix).splitlines():
        meta, path = line.split('\t', 1)
        _, new_mode, _, new_oid, status = meta.split()
        if status not in ('A', 'M') or new_mode not in ('100644', '100755'):
            raise SystemExit('the landing delta has a non-regular or deleted entry at %s' % path)
        if path != WORKFLOW and not path.startswith(PERMITTED_PREFIXES):
            raise SystemExit('the landing delta leaves the permitted scope at %s' % path)
        delta.append((path, new_oid))
    pins = [{'path': p, 'blob_sha256': sha(g('cat-file', 'blob', oid))} for p, oid in sorted(delta)]
    # R6.RECON.34 class record key table: each prefix is a `path` (no trailing slash; staging r2: a normalized scope)
    prefixes = [p.rstrip('/') for p in PERMITTED_PREFIXES if any(q.startswith(p) for q, _ in delta)]

    # 2. B: the two designated roots (staging r2 sec. 2, record_authority.transition_roles)
    class_root = dump({'schema': CLASS_SCHEMA, 'record_id': CLASS_ID, 'supersedes': None, 'author': WRITER,
                       'classes': [{'id': 'tool-landing', 'prefixes': prefixes, 'pins': pins}]})
    allow_src = json.loads(g.blob(TOOL, ALLOW_SOURCE))
    allow_doc = {'schema': ALLOW_SCHEMA, 'record_id': ALLOW_ID, 'status': MARK + ' Rules W1-b, W1-c, W1-d, W2-a and '
                 'W2-b copied unchanged from %s at %s.' % (ALLOW_SOURCE, TOOL), 'supersedes': None,
                 'recorded_at': allow_src['recorded_at'], 'author': WRITER, 'rules': allow_src['rules']}
    assert [r['id'] for r in allow_doc['rules']] == ['W1-b', 'W1-c', 'W1-d', 'W2-a', 'W2-b']
    allow_root = dump(allow_doc)
    B_tree = g.tree_with(g.text('rev-parse', T_fix + '^{tree}'), {CLASS_ROOT: class_root, ALLOW_ROOT: allow_root})
    B = g.commit(B_tree, [T_fix], 'RECONSTRUCTED fixture B: preparation base with the class and allow roots\n\n' + MARK,
                 (FIX_NAME, FIX_MAIL, DATES['B']))

    # 3. S: descriptor, root reviews, CFG and the execution control configuration
    custody = g.blob(B, CUSTODY)
    croot, aroot = ref(CLASS_ROOT, class_root), ref(ALLOW_ROOT, allow_root)
    descriptor = dump({'schema': DESCRIPTOR_SCHEMA, 'base': B, 'custody': ref(CUSTODY, custody),
                       'class_root': croot, 'allow_root': aroot})
    rules = allow_doc['rules']
    rv_class = review(CLASS_ROOT, class_root, REVIEWER, B, ['tool-landing'])
    rv_allow = review(ALLOW_ROOT, allow_root, REVIEWER, B, [r['id'] for r in rules])
    rv_widen = review(ALLOW_ROOT, allow_root, WIDENER, B,
                      ['%s:new allow rule without supersedes' % r['id'] for r in rules], kind='widening')
    reviews = {REVIEW_DIR + 'a1-staging-class-root.review.json': rv_class,
               REVIEW_DIR + 'a1-staging-allow-root.review.json': rv_allow,
               REVIEW_DIR + 'a1-staging-allow-root.widening.json': rv_widen}
    template_raw = g.blob(TOOL, TEMPLATE)
    template = json.loads(template_raw)
    cfg = fill(template, {'class-tip-at-M': croot, 'allow-tip-at-S': aroot})
    hit = g.blob(TOOL, HIT_RECORD)
    cfg['records'] = cfg['records'] + [{'kind': 'hit-classification', 'path': HIT_RECORD, 'blob_sha256': sha(hit)}]
    cfg['records'] = cfg['records'] + [{'kind': 'review', 'path': p, 'blob_sha256': sha(b)}
                                       for p, b in sorted(reviews.items())]
    cfg_raw = dump(cfg)
    exec_cfg = json.loads(cfg_raw)
    repo_source = next(p['source'] for p in exec_cfg['profiles'] if p['name'] == 'repo')
    exec_cfg['adapters']['ledger']['companion'].append(
        dict({k: repo_source[k] for k in ('commit', 'path', 'blob_sha256')}, role='checker'))
    exec_raw = dump(exec_cfg)
    s_files = dict(reviews)
    s_files.update({DESCRIPTOR: descriptor, CFG: cfg_raw, EXEC_CFG: exec_raw})
    S = g.commit(g.tree_with(B_tree, s_files), [B],
                 'RECONSTRUCTED fixture S: record snapshot with descriptor, reviews and configurations\n\n' + MARK,
                 (FIX_NAME, FIX_MAIL, DATES['S']))

    # 4. M_rep: a distinct representative-main commit on B's first-parent line, B's tree
    M_rep = g.commit(B_tree, [B], 'RECONSTRUCTED fixture M_rep: representative main anchor after B\n\n' + MARK,
                     (FIX_NAME, FIX_MAIL, DATES['M_rep']))
    for n, c in (('T_fix', T_fix), ('B', B), ('S', S), ('M_rep', M_rep)):
        g('update-ref', 'refs/fixture/' + n, c)
    files = {CLASS_ROOT: class_root, ALLOW_ROOT: allow_root, DESCRIPTOR: descriptor, CFG: cfg_raw, EXEC_CFG: exec_raw,
             **reviews}
    out = {'reconstructed': True, 'note': MARK,
           'inputs': {'main': MAIN, 'tool_candidate': TOOL, 'template': {'commit': TOOL, 'path': TEMPLATE,
                                                                        'blob_sha256': sha(template_raw)},
                      'allow_source': {'commit': TOOL, 'path': ALLOW_SOURCE},
                      'custody': {'commit': B, **ref(CUSTODY, custody)}},
           'commits': {n: {'id': c, 'tree': g.text('rev-parse', c + '^{tree}'),
                           'parents': g.text('rev-parse', c + '^@').split()}
                       for n, c in (('T_fix', T_fix), ('B', B), ('S', S), ('M_rep', M_rep))},
           'roles': {'F': S, 'S': S, 'B': B, 'M_rep': M_rep, 'T_fix': T_fix, 'CFG': CFG,
                     'descriptor': ref(DESCRIPTOR, descriptor), 'descriptor_sha256': sha(descriptor),
                     'class_root': croot, 'allow_root': aroot,
                     'template_sha256': sha(template_raw), 'landing_delta_paths': len(pins),
                     'class_prefixes': prefixes},
           'files': {p: {'blob_sha256': sha(b), 'git_blob': g.text('hash-object', '--stdin', inp=b)}
                     for p, b in sorted(files.items())}}
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--repo', required=True)
    ap.add_argument('--alternate', required=True)
    ap.add_argument('--out')
    ap.add_argument('--main', default=MAIN, help='tool base (origin/main), full id')
    ap.add_argument('--tool', default=TOOL, help='tool candidate under test, full id; CFG tool.files come from its template')
    a = ap.parse_args()
    out = build(os.path.abspath(a.repo), os.path.abspath(a.alternate), a.main, a.tool)
    text = json.dumps(out, indent=1, sort_keys=True) + '\n'
    if a.out:
        with open(a.out, 'w') as f:
            f.write(text)
    sys.stdout.write(text)


if __name__ == '__main__':
    main()
