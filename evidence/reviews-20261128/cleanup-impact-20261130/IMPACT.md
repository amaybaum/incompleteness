# Impact of the #1638 local cleanup: read-only assessment

Assessor: independent, read-only. Date 2026-11-30. Nothing was deleted. Writes were confined to
`SP/cleanup-impact/`. There were no GitHub writes, no fetches and no gc/prune. Git was used only for
`show`, `grep`, `cat-file`, `hash-object` without `-w`, `branch --contains` and `merge-base`.
SP = `<workspace>`.
The refs checked were `origin/main` = `f076f4c2`, `origin/tools/a1-evidence-reviews-20261128` = `52938705` and
`origin/tools/a1-ledger-coverage-r6` = `9104bc5e`. Thirty further origin refs whose names contain
evidence/fixture/a1/ledger were checked for deleted directory names.

**Terms.**
- **Demonstrated**: the deleted bytes or ids were regenerated, here or in a recorded review, and they matched a
  recorded digest, blob id or object id.
- **Assumed**: a recipe and its inputs survive, but no regeneration was compared against a record.

## 0. What was deleted (from `SP/cleanup-1638/inventory.json`)

The inventory has 1124 items: 945 DELETED and 179 KEPT. On disk, all 945 are gone and every KEPT path is present.

| Scope / kind | Deleted |
|---|---|
| B rebuilt-text-tree (X/H manuscript trees) | 48 (35 of them hold blobs not reachable from any origin ref) |
| A tool-mkdtemp-scratch-root | 830 |
| A gate-self-test-fixtures | 45 |
| A git-bare-repo (`preview.git`) | 13 |
| A git-worktree | 3: `coord2-ledgertool-design/review-stage1/repo`, plus the REPRO-PYVER fixture `clone` and `source` |
| A plain-tree-copy (`rv-corr2/tree`, `tree0`, `rv-perf/{before,after,v2/tree-*}`) | 6 |

**Fixture count.** `fixture-authors.tsv` inventories 26,519 fixture repositories:
- 25,835 lay under deleted roots and are gone;
- 684 lie under the 152 KEPT manifest-covered roots and are still present.

The deleted number is therefore 25,835, not 26,519. The path lists are in `deleted-paths.txt` and
`deleted-basenames.txt` (807 distinctive mkdtemp suffixes).

## 1. Manifests and other digest lists naming deleted paths

**Method.** I scanned all 22,053 `MANIFEST*`, `SHA256SUMS*` and `*.sha256` files in SP (`manifest-files.txt`,
script `bin/mancheck.py`). Every path token was resolved against the manifest's directory and against SP, and
tested for a deleted ancestor. Separately, I grepped every retained SP file for the 807 deleted suffixes
(`basename-citing-files.txt`, 2,768 files).

**MANIFEST.sha256 / SHA256SUMS: no deleted path listed.** The only hits were the worker's own working list
`cleanup-1638/manifests.txt`. The 152 KEPT roots remain intact.

**Gap 1, missed by the worker's manifest check: `evidence-digest.txt`.** These are digest lists of the
workflow-style "evidence digest" step, written by `run.sh`
(`find . -type f | sort | xargs sha256sum > evidence-digest.txt`). Eighteen of them list about 14,000 files each
(about 75% of their entries) inside deleted roots. All 18 are in the run families `v5-engine/{base,r1..r7,negn1,negn4}`,
`v3-evidence/{base-e9d7,run1,run2,neg/bk,neg/rdir}` and `v2-runners/{base,new,final}` (paths in
`evidence-digest-sha256.txt`). Those entries can no longer be checked against bytes. The entries that are not
deleted are all present.

Who cites them:
- The digests of these 18 files are cited only by local `*.log` and `timing/evidence-digest.sha256` files.
- No review, receipt or record on any checked origin ref cites them.
- No SP review cites them. The SP reviews that cite an evidence-digest sha256 (`rv-v5/review.md` `1305ca5b…`,
  `rv-int2/review.md` and its evidence-branch copy `integration-9104bc5e.md` `ce0a5680…`) cite other runs' copies.
  Those copies list no deleted path.

Reproducibility:
- Assumed at most, and not byte-reproducible by design. The listed paths contain mkdtemp random suffixes, so a
  rerun yields a different digest file.
- What is reproducible is the per-control evidence: see section 3.

**Control-evidence `manifest.json` (2,267 files, schema `oi-control-evidence/1`).** These name a deleted directory
only in `argv --out`. Their `files` digests cover 34,584 retained files: 34,582 match and 2 differ. The 2 that differ
are inside the negative-control copies `v3-evidence/neg/rdir` and `v5-engine/negn4`, which were mutated on purpose.
No `files` entry was deleted.

**Preserved record on origin.**
- `origin/records/a1-retirement-preservation-20261124:…/copies-2/coord2-ledgertool-design/review-corr2/evidence/conformance-controls.json`
  names the deleted `rv-corr2/out/conf/conf-3wfpz4fq/…` 23 times, as `dir` locations.
- Each control's observations (markers, pre-run output, exit) are inline. This is a location reference only and has
  no digest dependency.
- That ref is not on `main`.

## 2. The 35 X-type trees with off-GitHub bytes

**Searches.**
- All three refs were grepped for the deleted tree paths and for the git blob ids in
  `cleanup-1638/missing-blobs.txt`. That file holds 50 blob ids that the worker's first-pass check found absent from
  the local store; it is the only record of the deleted trees' bytes.
- The sha256 values of rebuilt off-origin files were also searched for.
- The sibling files of every tree were searched for sha256 listings keyed by the tree.

**Results.**
- No MANIFEST lists any X tree.
- No blob id from `missing-blobs.txt` occurs on any ref.
- Reviews on `main` and on the evidence branch name the trees by path (for example `SP/rv-adj/X/`,
  `SP/rv-delta4/XF`, `rv-1468c/treeX`, `rv-1468d/treeX`, `rv-delta3/XF`/`HF`) as working outputs. Every one of
  them defines the tree by recipe: H = `feca0cd4` (on `main`) plus a pinned edit list (sha256 given, on
  `origin/research/a1exit-amendment-prep-20261128`).

**Two records cite X-tree file bytes by digest.**
1. `evidence/reviews-20261128/regression-recheck-1468-final-4620565c.md` (evidence branch) gives the X sha256 for
   4 files: appA `55a1593a…475b`, FULL `0b574f95…f9ea`, Structure `caab9aff…122e` and ch14 `ca16ae42…6971`.
   This is the deleted `rv-1468c/treeX`. **Demonstrated: 4/4 match.**
2. `evidence/reviews-20261128/d4-blinded-test-4620565c/key.json` (evidence branch) is the sealed key of the blinded
   D-4 test. It gives the sha256 of every file of `d4-test/`, including all 42 files of the deleted
   `d4-test/X-prime`.
   - The retained `d4-test/README.md` and `edits-test.json` match the key.
   - 17 X-prime files equal my rebuilt 432-record X, and 15 equal H. That makes 32/42 **demonstrated**.
   - The 10 planted or modified files are **assumed**. The recipe is retained: `SP/d4-work/plant.py` is
     deterministic on inspection (fixed plants, no randomness), and its inputs `d4-work/edits.json` (on origin) and H
     (on `main`) survive. It was not run, because of the three-sample cap.
   - The blinded test itself was completed. Both detector reviews are preserved beside the key.

**Rebuilds (3 samples, outputs in `rebuild/`).** Each sample was checked against the per-tree counts the worker
recorded: files, blobs off origin and blobs off the store.

| Tree | Recipe | Result |
|---|---|---|
| `rv-delta4/X` | `rv-delta4/scripts/build_x.py`; `edits.json` sha256 `6057bcd8…` = the §32.10 pin | 48 files, 5 off origin, 4 off the store; recorded 48/5/4. All 4 off-store blob ids are in `missing-blobs.txt`. |
| `rv-adj/X` | `rv-adj/build.py`; `edits.json` sha256 `84195977…` | 48 files plus the hand-copied `ch10` (H bytes, per `progress.md`) = recorded 49. 13 off origin and 12 off the store, as recorded. All 12 are in `missing-blobs.txt`. |
| `rv-1468c/treeX` | `delta.py` at `a9d827a7` (sha256 `801d48d1…`, = the pin) `--tree-out`, plan `edits.json` `84195977…` | Exit 0. `tree.out` byte-identical to the retained `rv-1468c/tree.out`. 42/12/12 as recorded; all 12 in `missing-blobs.txt`. The 4 review digests match. |

One cross-check fell out of the search: a rebuilt `rv-delta4/X` file has sha256 `8b19841b…`, which is the
`expected_sha256` of a file in `main:verification/audits/foundations/a1exit-deletion-20261121/ledger.json`.

**Classification of the 35** (recipes in `xtree-recipes.tsv`; H is on `main` in every case).
- **Demonstrated:**
  - `rv-adj/X`, `rv-delta4/X`, `rv-1468c/treeX` (the rebuilds above);
  - 32 of the 42 files of `d4-test/X-prime`.
- **Bytes pinned by GitHub digests, with the match recorded by the original review (not re-run here):**
  - `rv-delta5/X` and `Xfull`: every file equals the ledger's `expected_sha256` (`rv-delta5/review.md`);
  - `rv-final-477/X-e5` and `X-d2`, by the same check (`review.md` line 43).
- **Assumed, with script and edit records retained:**
  - `rv-q1011/X` and `Xall`; `rv-q7/X0` and `X`; `rv-q8/X` and `XF`; `rv-delta4/XF`; `rv-delta3/X` and `XF`;
  - `rv-hslope/X`; `rv-sweep/X`; `d4-work/X`; `rv-q14/X477` and `X474`; `rv-2ii-b/X`;
  - `rv-1468b/treeX`, `rv-1468d/treeX`, `rv-1468e/treeX`; `rv-sitemap/treeH` and `treeX`.
- **Assumed, recipe only in a neighbouring directory:**
  - `rv-delta4/x432/X` (the review says `rv-delta4/scripts/build_x.py` was used);
  - `rv-q14/q15/X477b` (`rv-q14/scripts/build477.py`);
  - `rv-2ii/work/X` (`rv-2ii/build_x.py`);
  - `rv-delta2/work/X` and `XA` (`rv-delta2/build_x.py`);
  - `rv-delta5/w471/X` (`rv-delta5/scripts/build.py`);
  - `d4-work/Xp` and the planted part of `d4-test/X-prime` (`d4-work/plant.py`).

  Some of these trees' edit inputs are held only in SP, not on GitHub: `edits-477*.json`, `splices_X.json`,
  `records.json`, `edits-test.json`, `final-edits.json` and `x432/edits.json`.

Recorded results that depend on these trees are line-level facts: for example "X differs from X432 at exactly
37 lines" and "`diff -r X477 q15/X477b` gives exactly one line". They are re-checkable only by rebuilding.

## 3. The fixtures

**Do retained results record fixture object ids?** Yes.
- 1,556 distinct 40-hex ids in retained result files are absent from the local object store
  (`result-ids-absent.txt`). They occur in:
  - `control-result.json` and `caseNN.control-result.json`;
  - 483 `conformance-controls.json`, 37 `a1-controls.json`, 29 `gate-result.json` and 270 `results.json`;
  - `custody-controls.json` and `obl29-controls.json`.
- The evidence `manifest.json` `argv` fields name 487 commit ids (`--freeze`, `--commit`, `--segment`). Of these, 484
  are absent from the store. The other 3 (`e837e3db`, `53c6601a`, `67a38b20`) are real repository commits.
- The deleted fixtures were therefore **evidence-bearing**: the retained verdicts name objects that existed only in
  them.

**Bytes and objects lost.** About 25,835 fixture repositories. In addition, the 13 `preview.git` stores held the only
copies of the PREVIEW merge commits and trees recorded in `timing/preview.txt` and `gate-result.json`. There are 11
distinct PREVIEW ids, among them `3a770da4` (e9d7) and `694a8fba` (9f7a); all are absent from the shared store. The
worker's "no unique commits" test read refs only, and these stores had no refs.

**Is the generator deterministic?** By source, on `origin/tools/a1-ledger-coverage-r6`:
- `conformance_controls.py` has `GIT_ENV` / `gitb` and `Disk`;
- `gate_selftest.py` lines 176–178 and `conformance_controls.py` lines 3242–3244 are the other fixed-environment
  sites;
- all of them fix the author and committer name, email and date (`2026-01-01T00:00:00Z`) and write objects with
  `hash-object`, `mktree` and `commit-tree` from in-memory worlds;
- `synthetic_fixture._small_git_world` builds through `gitb`;
- mkdtemp suffixes affect directory names, not object content;
- `run.sh` builds PREVIEW with a fixed date and identity (`1700000000 +0000`, "A1 tool preview") from `TOOL_BASE`
  and the tool candidate;
- every candidate (`9f7a4ed9`, `f67d300d`, `3476bcf0`, `3d16ffb0`, `af161df7`, `71ad8da6`, `67a38b20`, `e9d75a32`,
  `6cd117ad`, `93aa3cd8`) is in the store and on `origin/tools/a1-f2-fixture-evidence-20261128`;
- the tool on `main` hard-codes expected fixture blob ids (for example `86d79863…` in `a1_conformance.py` N10/N11).

**Empirical check, from retained data only.** Of the 1,252 absent ids seen in suites, 1,239 recur in two or more
independently run suites (different times, different mkdtemp roots). Pairwise comparison of per-file id sets:

| Pair | Files equal |
|---|---|
| `v5-engine/base` vs `r1` | 1080/1080 |
| `v2-runners/new` vs `final` | 1034/1034 |
| `v3-evidence/run1` vs `run2` | 952/953 |
| `v5-engine/r5` vs `r6` | 1079/1080 |

The only per-run differences are the gate self-test or PREVIEW ids. Those depend on the engine candidate under test,
and they are equal where the candidate is equal: base = r1 = 9f7a gives PREVIEW `694a8fba` in both. The evidence
branch's `fixture.md` records a byte-identical rebuild of the fixture with recipe `build_fixture.py` (`d8372499…`,
retained in `SP/v1-fixture`), and PREVIEW `3a770da4` equal to V1 run3's.

**Classification.**
- Commit and tree identity is **demonstrated reproducible** in the sense that independent generations produced
  identical ids, and two (e9d7 and 9f7a) were rebuilt in a recorded review.
- That a regeneration today reproduces any particular deleted id is **assumed**. Per the brief, none was regenerated.
- The non-object bytes in the deleted roots (stdout/stderr, `.git/index`, logs and similar) are not reproducible
  byte-for-byte. Only `evidence-digest.txt` lists them.

**GitHub dependence.** No fixture-only id occurs on any checked origin ref. The 12-character hits on `main` and r6
are placeholders (`3333…`, `9999…`, `abab…`), unrelated objects, or the pinned `86d79863…`. The evidence branch's
`fixture.md` cites `3a770da4` and `694a8fba` with its own rebuild.

## 4. The refused-rm retry

Recorded in `SP/cleanup-1638/scopeB-rm.log`:
- The first pass deleted 42 trees and logged SKIP for 6.
- A second pass then logged DELETED for those 6: `rv-q8/XF`, `rv-delta5/H`, `rv-delta5/Xfull`, `rv-landing/xtree`,
  `rv-sitemap/treeH` and `rv-sitemap/treeX`.
- All 6 are in `scopeB-delete.txt` (the 48-item Scope B list). The log has 48 distinct entries and no path outside
  that list.
- Four of the 6 hold off-GitHub bytes: `rv-q8/XF` 7, `rv-delta5/Xfull` 4, `rv-sitemap/treeH` 1 and
  `rv-sitemap/treeX` 11.
- The log does not record which 26 of the 48 were authorized.

## 5. Actual evidence loss

1. **Bytes with no other copy:**
   - the off-GitHub files of the 35 X trees (50 blob ids absent from the local store; others survive only on local
     branches);
   - about 25,835 fixture repositories;
   - 11 PREVIEW commit/tree object sets;
   - every deleted file listed in the 18 `evidence-digest.txt` files.
2. **Records whose digests can no longer be checked against bytes:**
   - the 10 planted `d4-test/X-prime` files in the sealed blinded-test key (evidence branch);
   - about 14,000 entries in each of the 18 local `evidence-digest.txt` files (no review or GitHub record cites
     these).
3. **Records that name deleted ids or paths:**
   - retained control results and manifests (fixture commit ids, `--out` paths);
   - reviews on `main` and the evidence branch (X-tree paths);
   - one preserved record (`conf-3wfpz4fq` dirs).
4. **No loss found for these:**
   - no MANIFEST or SHA256SUMS of a sealed package lists a deleted file;
   - no receipt or record on `main` cites a deleted file's digest;
   - every verdict and control file a manifest lists is retained and matches.

## 6. Remaining uncertainty

- **X trees.** 31 of the 35 were not rebuilt here: 27 assumed, 4 with a ledger-digest match recorded only by their
  original review. The planted part of X-prime is also assumed.
  `missing-blobs.txt` records the union of off-store blob ids, not a per-tree map, so even a rebuild is checked
  against counts and union membership, not per-file identity.
- **Short digests.** The searches matched 8–16-character abbreviated digests as well as full ones. A citation in some
  other form (a prefix shorter than 8, or a digest of a concatenation) could have been missed.
- **Unreachable objects.** `review-stage1/repo` (a `cp -a` of the shared `.git`) and the `preview.git` stores were
  judged from refs. Unreachable objects in them were not inventoried before deletion, beyond the PREVIEW ids recorded
  in `preview.txt`.
- **Searches not done.** SP files under repository checkouts (`wt/`, `repo/`) were excluded from the note greps.
  Origin refs other than the three named and the 30 evidence/fixture/a1/ledger refs were not grepped.

## 7. Conclusion

- No scientific result, receipt or `main` record depends on the exact bytes or object ids of the deleted
  artifacts in a way that is now unrecoverable. No sealed MANIFEST lists a deleted file.
- The deletions did destroy evidence-bearing material:
  - the fixtures whose commit ids the retained control results name;
  - the PREVIEW objects;
  - 35 trees with bytes found nowhere else;
  - most of the entries of 18 local evidence digests.
- Two evidence-branch records cite deleted tree bytes by digest:
  - one is fully re-established by rebuild (`rv-1468c/treeX`, 4/4);
  - the other, the D-4 blinded-test key, is re-established for 32/42 files. The 10 planted files rest on a retained,
    deterministic but unexecuted recipe.
- Reproducibility of fixture ids is supported by source and by cross-run equality, but not regenerated after the
  deletion. Reproducibility of the remaining X trees is assumed.
