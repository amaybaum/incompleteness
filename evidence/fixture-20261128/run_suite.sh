#!/usr/bin/env bash
# RECONSTRUCTED local replay of .github/workflows/ledger-coverage.yml, job `suite`, job=tool-acceptance, at the tool
# candidate e9d75a32, over the RECONSTRUCTED fixture of build_fixture.py. Adapted from
# SP/a11-baseline-aa62f5a4/run.sh (target commit changed; object isolation added; A1 controls with --skip-sweeps).
# Usage: run_suite.sh WT OUT F CFG M
# Objects: every git process reads the shared store and the fixture repository as alternates and writes only to
# the private directory OUT/../run-objects (GIT_OBJECT_DIRECTORY), never to the shared store.
set -u
WT=$1; O=$2; F=$3; CFG=$4; M=$5
V=$(cd "$(dirname "$0")" && pwd)
EXP=verification/audits/foundations/a1exit-design-r6-20261125/EXPECTATIONS.json
REQ=verification/audits/foundations/a1exit-design-r6-20261125/REQUIREMENTS.json
A=verification/audits/foundations/ledger-coverage-tool-20261123
cd "$WT" || exit 99
mkdir -p "$O"
HEAD=$(git rev-parse HEAD)
[ "$HEAD" = e9d75a323dee65ce62a67562be78f2cf6bc97f9a ] || { echo "HEAD $HEAD is not the target"; exit 98; }
[ -z "$(git status --porcelain)" ] || { echo "worktree not clean"; exit 97; }
SHARED=$(cd "$(git rev-parse --git-common-dir)" && pwd)/objects
export GIT_OBJECT_DIRECTORY=$O/../run-objects
export GIT_ALTERNATE_OBJECT_DIRECTORIES=$SHARED:$V/repo.git/objects
mkdir -p "$GIT_OBJECT_DIRECTORY"
TS=$O/../timing; mkdir -p "$TS"; : > "$TS/steps.tsv"
step() {
  local n=$1; shift
  local t0=$(date +%s.%N)
  /usr/bin/time -v -o "$TS/$n.time" "$@" > "$TS/$n.stdout" 2> "$TS/$n.stderr"
  local rc=$?
  local t1=$(date +%s.%N)
  echo "$rc" > "$O/$n.exit"
  printf '%s\texit=%s\twall=%.1fs\tpeakRSS_kB=%s\n' "$n" "$rc" "$(echo "$t1 - $t0" | bc)" \
    "$(awk -F': ' '/Maximum resident/{print $2}' "$TS/$n.time")" | tee -a "$TS/steps.tsv"
}
# suite guard (workflow inline program, reproduced: tool.files of F:CFG against the checkout; writes staged config)
step suite-guard env F="$F" CFG="$CFG" OUTCFG="$O/../staged-config.json" python3 -I -S -B -c '
import sys, os, stat, json, hashlib, subprocess, re
F, C = os.environ["F"], os.environ["CFG"]
if not re.fullmatch("[0-9a-f]{40}", F) or not C: sys.exit("SUITE GUARD FAIL F/CFG")
r = subprocess.run(["git", "--no-replace-objects", "cat-file", "blob", F + ":" + C], capture_output=True)
if r.returncode: sys.exit("SUITE GUARD FAIL the configuration is not readable at F")
pins = dict((e["path"], e["blob_sha256"]) for e in json.loads(r.stdout)["tool"]["files"])
seen = {}
def walk(p):
    st = os.lstat(p)
    if stat.S_ISDIR(st.st_mode):
        for n in sorted(os.listdir(p)): walk(p + "/" + n)
    elif stat.S_ISREG(st.st_mode):
        seen[p] = hashlib.sha256(open(p, "rb").read()).hexdigest()
    else: sys.exit("SUITE GUARD FAIL non-regular " + p)
walk("tools/ledger_coverage.py"); walk("tools/ledger_coverage")
if not pins or set(seen) != set(pins): sys.exit("SUITE GUARD FAIL path set differs %r" % sorted(set(seen) ^ set(pins)))
bad = [p for p in pins if seen[p] != pins[p]]
if bad: sys.exit("SUITE GUARD FAIL sha256 differs %r" % bad)
open(os.environ["OUTCFG"], "wb").write(r.stdout)
print("SUITE GUARD OK %d files" % len(seen))'
step self-test   python3 -I -S -B tools/ledger_coverage.py self-test --out "$O/self-test"
step engine      python3 -I -S -B tools/ledger_coverage/adapters/engine_controls.py "$O/engine"
step purity      python3 -I -B tools/ledger_coverage/adapters/staged_purity_lint.py --repo . --config "$F:$CFG" \
                   --staged-config "$O/../staged-config.json" --out "$O/purity"
step synthetic   python3 -I -B tools/ledger_coverage/adapters/synthetic_fixture.py "$O/synthetic" .
step conformance python3 -I -B tools/ledger_coverage/adapters/conformance_controls.py "$O/conformance"
step obl29       python3 -I -B tools/ledger_coverage/adapters/obl29_controls.py "$O/obl29"
step custody     python3 -I -B tools/ledger_coverage/adapters/custody_controls.py "$O/custody"
step adjudication python3 -I -B tools/ledger_coverage/adapters/adjudication_controls.py "$O/adjudication"
step staging     python3 -I -B tools/ledger_coverage/adapters/staging_controls.py "$O/staging"
step sessions    python3 -I -B tools/ledger_coverage/adapters/sessions_controls.py "$O/sessions"
step a1-conformance python3 -I -B tools/ledger_coverage/adapters/a1_conformance.py --repo . --config "$F:$CFG" \
    --tool-revision "$HEAD" --tool-acceptance --out "$O/a1-conformance"
D="${CFG%/*}/a1-staging-transition.json"
digest=$(git --no-replace-objects cat-file blob "$F:$D" | sha256sum)
step a1-controls python3 -I -B tools/ledger_coverage/adapters/a1_controls.py --repo . --config "$F:$CFG" --main "$M" \
    --rep-template "$HEAD:$A/rep/control-instance.json" --rep-snapshot "$F" --rep-descriptor-sha256 "${digest%% *}" \
    --tool-candidate "$HEAD" --skip-sweeps --out "$O/a1-controls"
set --
for r in engine purity synthetic conformance obl29 custody adjudication staging sessions a1-conformance a1-controls; do
  if [ -f "$O/$r/control-records.json" ]; then set -- "$@" --records "$O/$r/control-records.json"; fi
done
TOOL_BASE=$(git --no-replace-objects rev-parse --verify 'refs/remotes/origin/main^{commit}')
TREE=$(git --no-replace-objects merge-tree --write-tree "$TOOL_BASE" "$HEAD")
PREVIEW=$(GIT_AUTHOR_DATE='1700000000 +0000' GIT_COMMITTER_DATE='1700000000 +0000' git --no-replace-objects \
  -c user.name='A1 tool preview' -c user.email=preview@invalid.invalid \
  commit-tree "$TREE" -p "$TOOL_BASE" -p "$HEAD" -m 'A1 tool preview')
echo "TOOL_BASE=$TOOL_BASE TREE=$TREE PREVIEW=$PREVIEW" | tee "$TS/preview.txt"
step gate python3 -I -S -B tools/ledger_coverage/gate/control_gate.py --expectations "$EXP" --requirements "$REQ" "$@" \
  --tool-candidate "$HEAD" --fixed-config "$F:$CFG" --repo . --tool-base "$TOOL_BASE" --tool-preview "$PREVIEW" \
  --out "$O/gate"
( cd "$O" && find . -type f ! -name evidence-digest.txt -print0 | sort -z | xargs -0 sha256sum > evidence-digest.txt
  sha256sum evidence-digest.txt ) | tee "$TS/evidence-digest.sha256"
