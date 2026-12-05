#!/bin/sh
# build_t1prime.sh: build the A1-EXIT trial commit T1' (PREREG §31.8, §31.12.1 N3).
#
#   sh build_t1prime.sh P T0PRIME ARTIFACT_ZIP EXPECTED_JSON [WORKDIR]
#
# P              the designated plan commit P** (40 lowercase hex), the same P as T0'.
# T0PRIME        the T0' commit id (40 lowercase hex).
# ARTIFACT_ZIP   T0''s a1exit-trial-verify artifact as downloaded from the host
#                (gh api repos/amaybaum/incompleteness/actions/artifacts/<id>/zip > a.zip).
# EXPECTED_JSON  the retained T0' record's expected.json (evidence-layout.md): its artifact.sha256 and
#                artifact.members digests are the reference. They must have been recorded from the host's artifact
#                digest before this script runs.
# WORKDIR        a new scratch directory (default ./t1prime-work-<T0'12>).
#
# T1' is a single-parent child of H whose tree is T0''s with the nine PDFs of the ledgered sources replaced by the
# CI-built PDFs of T0''s run (§31.8 "T1′"). The script verifies everything first (zip digest, member set, member
# digests, the run's result.json identity, build record and page counts, non-stale PDFs) and only then writes blobs and
# the commit object. It creates no ref and pushes nothing.
set -eu
umask 022
export LC_ALL=C TZ=UTC GIT_CONFIG_NOSYSTEM=1
unset GIT_INDEX_FILE GIT_DIR GIT_WORK_TREE 2>/dev/null || true

H=feca0cd4368d8845ea9570f77844df19098b81d8
REC=verification/audits/foundations/a1exit-deletion-20261121
NAME='Claude'
EMAIL='<commit identity e-mail>'
DATE=${T1P_DATE:-2026-11-29T13:00:00+0000}

die() { echo "build_t1prime: FAIL: $*" >&2; exit 1; }
hex40() { printf '%s' "$1" | grep -Eq '^[0-9a-f]{40}$'; }

[ $# -ge 4 ] || die "usage: build_t1prime.sh P T0PRIME ARTIFACT_ZIP EXPECTED_JSON [WORKDIR]"
P=$1; T0=$2; ZIP=$3; EXP=$4
hex40 "$P" || die "P must be a full commit id"
hex40 "$T0" || die "T0PRIME must be a full commit id"
[ -f "$ZIP" ] || die "artifact zip $ZIP not found"
[ -f "$EXP" ] || die "expected.json $EXP not found"
REPO=$(git rev-parse --show-toplevel) || die "not inside a git checkout"
G() { git -C "$REPO" "$@"; }
WORK=${5:-$PWD/t1prime-work-$(printf '%s' "$T0" | cut -c1-12)}
[ ! -e "$WORK" ] || die "WORKDIR $WORK exists; give a new path"
command -v pdfinfo >/dev/null || die "pdfinfo not found (poppler-utils)"

# 1. T0' is the trial built from P: a single-parent child of H carrying P's record directory.
[ "$(G rev-parse --verify -q "$T0^{commit}")" = "$T0" ] || die "T0' is not in the object store"
[ "$(G rev-list --parents -n 1 "$T0")" = "$T0 $H" ] || die "T0' is not a single-parent child of H"
[ "$(G rev-parse "$T0:$REC")" = "$(G rev-parse "$P:$REC")" ] || die "T0''s record directory is not P's"

mkdir -p "$WORK"
# 2. Verify, in memory, before anything is written. The PDF set is the ledgered sources' PDFs at P (nine).
G show "$P:$REC/ledger.json" > "$WORK/ledger.json"
python3 -I - "$ZIP" "$EXP" "$WORK/ledger.json" "$T0" "$P" "$REPO" "$WORK/verified.json" <<'PY' || die "artifact verification failed; nothing written"
import hashlib, io, json, os, re, subprocess, sys, tempfile, zipfile
zpath, epath, lpath, t0, plan, repo, outp = sys.argv[1:8]
sha = lambda b: hashlib.sha256(b).hexdigest()
bad = []
zb = open(zpath, 'rb').read()
exp = json.load(open(epath))
art = exp.get('artifact') or {}
led = json.load(open(lpath))
BOOK = 'book/The-Incompleteness-of-Observation-FULL'
pdfs = sorted({f[:-3] + '.pdf' for f in led['files'] if re.match(r'^papers/[^/]+\.md$', f)} |
              ({BOOK + '.pdf'} if BOOK + '.md' in led['files'] else set()))
if len(pdfs) != 10:
    bad.append('the plan ledgers %d PDF sources, not ten: %s' % (len(pdfs), pdfs))
if not re.fullmatch(r'[0-9a-f]{64}', str(art.get('sha256', ''))) or sha(zb) != art.get('sha256'):
    bad.append('artifact.zip sha256 %s is not expected.json artifact.sha256 %r' % (sha(zb), art.get('sha256')))
if len(zb) != art.get('size_in_bytes'):
    bad.append('artifact.zip size %d is not expected.json artifact.size_in_bytes %r' % (len(zb), art.get('size_in_bytes')))
if exp.get('trial_sha') != t0 or exp.get('plan_sha') != plan:
    bad.append('expected.json records trial %r / plan %r, not T0\' / P' % (exp.get('trial_sha'), exp.get('plan_sha')))
try:
    z = zipfile.ZipFile(io.BytesIO(zb))
    m = {}
    for i in z.infolist():
        n = i.filename
        if n.startswith('/') or '..' in n.split('/') or '\\' in n:
            bad.append('unsafe member name %r' % n)
        if n in m:
            bad.append('duplicate member %r' % n)
        m[n] = z.read(i)
except Exception as e:
    print('FAIL artifact.zip does not open:', e); sys.exit(1)
want_members = art.get('members') or {}
if sorted(m) != sorted(want_members):
    bad.append('member list differs from expected.json')
for n, d in sorted(want_members.items()):
    if n in m and sha(m[n]) != d:
        bad.append('member %s sha256 differs from expected.json' % n)
built = sorted(n[len('build/'):] for n in m if n.startswith('build/'))
if built != pdfs:
    bad.append('built PDFs in the artifact %s are not the ten ledgered PDFs %s' % (built, pdfs))
# The run that built them: T0''s dispatch, build succeeded, the nine rows of the build record.
try:
    r = json.loads(m['out/result.json'])
except Exception as e:
    r = {}; bad.append('out/result.json unreadable: %s' % e)
for k, v in (('trial_sha', t0), ('plan_sha', plan), ('run_attempt', '1')):
    if r.get(k) != v:
        bad.append('result.json %s %r, expected %r' % (k, r.get(k), v))
if (r.get('steps') or {}).get('build', {}).get('outcome') != 'success':
    bad.append('result.json: the build step did not succeed')
if r.get('tex_files_differing') != []:
    bad.append('result.json tex_files_differing %r, expected []' % (r.get('tex_files_differing'),))
if m.get('out/build.rc', b'').strip() != b'0':
    bad.append('out/build.rc is not 0')
rows = {}
for line in m.get('out/pdf-pages.tsv', b'').decode('utf-8', 'replace').splitlines():
    c = line.split('\t')
    if len(c) != 2 or not c[1].isdigit() or c[0] in rows:
        bad.append('malformed or duplicate pdf-pages.tsv row %r' % line); continue
    rows[c[0]] = int(c[1])
if sorted(rows) != pdfs:
    bad.append('pdf-pages.tsv rows %s are not the ten PDFs' % sorted(rows))
if r.get('pdf_pages') != rows:
    bad.append('result.json pdf_pages differs from pdf-pages.tsv')
out = {}
with tempfile.TemporaryDirectory() as d:
    for p in pdfs:
        b = m.get('build/' + p)
        if b is None:
            continue
        if not b.startswith(b'%PDF-'):
            bad.append('%s: not a PDF' % p); continue
        committed = subprocess.run(['git', '-C', repo, 'show', '%s:%s' % (t0, p)], capture_output=True).stdout
        if b == committed:
            bad.append('%s: byte-identical to T0\'s committed PDF (stale)' % p)
        q = os.path.join(d, 'x.pdf'); open(q, 'wb').write(b)
        info = subprocess.run(['pdfinfo', q], capture_output=True, text=True).stdout
        mm = re.search(r'^Pages:\s+(\d+)', info, re.M)
        if not mm or int(mm.group(1)) != rows.get(p):
            bad.append('%s: pdfinfo pages %s, build record %s' % (p, mm and mm.group(1), rows.get(p)))
        out[p] = sha(b)
for x in bad:
    print('FAIL', x)
if bad:
    sys.exit(1)
json.dump({'artifact_sha256': sha(zb), 'pdfs': out}, open(outp, 'w'), indent=1, sort_keys=True)
print('verified: artifact %s, ten PDFs: %s' % (sha(zb)[:12], ', '.join(sorted(out))))
PY

# 3. Only now write: the nine blobs, a tree from T0''s tree in a private index, and the commit.
IDX="$WORK/index"
GIT_INDEX_FILE="$IDX" G read-tree "$T0"
python3 -I - "$ZIP" "$WORK/verified.json" "$REPO" "$T0" "$IDX" <<'PY' || die "writing the PDF blobs failed"
import hashlib, io, json, os, subprocess, sys, zipfile
zpath, vpath, repo, t0, idx = sys.argv[1:6]
v = json.load(open(vpath))
z = zipfile.ZipFile(io.BytesIO(open(zpath, 'rb').read()))
env = dict(os.environ, GIT_INDEX_FILE=idx)
for p, d in sorted(v['pdfs'].items()):
    b = z.read('build/' + p)
    if hashlib.sha256(b).hexdigest() != d:
        print('FAIL %s changed between verification and write' % p); sys.exit(1)
    mode = subprocess.run(['git', '-C', repo, 'ls-tree', t0, '--', p], capture_output=True, text=True, check=True).stdout.split()
    if not mode or mode[0] != '100644':
        print('FAIL %s is not a regular file in T0\'' % p); sys.exit(1)
    oid = subprocess.run(['git', '-C', repo, 'hash-object', '-w', '--stdin'], input=b, capture_output=True, check=True).stdout.decode().strip()
    subprocess.run(['git', '-C', repo, 'update-index', '--cacheinfo', '100644,%s,%s' % (oid, p)], env=env, check=True)
PY
T=$(GIT_INDEX_FILE="$IDX" G write-tree)
T012=$(printf '%s' "$T0" | cut -c1-8); P12=$(printf '%s' "$P" | cut -c1-8)
MSG="$WORK/message.txt"
cat > "$MSG" <<EOF
Trial T1″: T0″ with the ten CI-built PDFs (PREREG §31.8, §32.1)

The tree of T0″ ($T012, built from plan F $P12) with the ten PDFs of the
ledgered sources replaced by those of T0″'s a1exit-trial-verify run. No other
path differs from T0″. The parent is exactly the ledger base H feca0cd4.

This is a disposable trial commit. It is not for merge and applies nothing to
main. Dispatch awaits owner authorization: a1exit-trial-verify.yml from main with
trial_sha=T1″ and plan_sha=F, and verify.yml on a branch whose head is exactly T1″.

Co-Authored-By: Claude Opus 5.5 <<commit identity e-mail>>
Claude-Session: https://claude.ai/code/session_013T6pfKuv5mi3MXtKjH2tZb
EOF
C=$(GIT_AUTHOR_NAME="$NAME" GIT_AUTHOR_EMAIL="$EMAIL" GIT_AUTHOR_DATE="$DATE" \
    GIT_COMMITTER_NAME="$NAME" GIT_COMMITTER_EMAIL="$EMAIL" GIT_COMMITTER_DATE="$DATE" \
    G -c commit.gpgSign=false commit-tree --no-gpg-sign "$T" -p "$H" -F "$MSG") || die "commit-tree failed"

# 4. Post-conditions: parent H; exactly the nine PDFs differ from T0'; each blob has the verified digest.
[ "$(G rev-list --parents -n 1 "$C")" = "$C $H" ] || die "T1' is not a single-parent child of H"
G diff-tree -r --name-only "$T0" "$C" | sort > "$WORK/diff.txt"
python3 -I - "$WORK/diff.txt" "$WORK/verified.json" "$REPO" "$C" <<'PY' || die "T1' post-conditions fail"
import hashlib, json, subprocess, sys
diff = [l for l in open(sys.argv[1]).read().splitlines() if l]
v = json.load(open(sys.argv[2]))['pdfs']
bad = [] if diff == sorted(v) else ['diff-tree T0\' T1\' lists %s' % diff]
for p, d in v.items():
    b = subprocess.run(['git', '-C', sys.argv[3], 'show', '%s:%s' % (sys.argv[4], p)], capture_output=True, check=True).stdout
    if hashlib.sha256(b).hexdigest() != d:
        bad.append('%s blob digest differs' % p)
for x in bad:
    print('FAIL', x)
sys.exit(1 if bad else 0)
PY
cat > "$WORK/t1prime.env" <<EOF
P=$P
H=$H
T0PRIME=$T0
T1PRIME=$C
T1PRIME_TREE=$T
DATE=$DATE
EOF
echo "T1' $C (tree $T, parent $H, from T0' $T0, plan $P, date $DATE)"
