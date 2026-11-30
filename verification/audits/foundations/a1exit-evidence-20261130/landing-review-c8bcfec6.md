# A1 retirement: independent landing review of X and L

Independent, non-author landing reviewer, 2026-11-30. Read-only: no push, comment, merge or dispatch; `gh api` reads
only. Nothing deleted. Python ran as `python3 -I -B`. I used one disposable repository in this folder (`pc/`, `git init`
with alternates to the repository's object store and a copy of its `shallow` file) to run F's `preserve_check.py`. Its
temporary worktrees were made in this folder, not in the main checkout. I did not read `SP/exec-X`.

Goal link (§A.47): A1 retirement (#1169, #1477). This review decides whether L may land under §32.7 items 2–3 and the
§25.2 row "Independent review of the executed diff". It authorizes nothing.

## Binding

| Object | Id | Checked |
|---|---|---|
| F | `f0fc684e19319f1ed8a725c84d2d7cc415f97fbd` | `edits.json` sha256 `fe3218f5…`, `ledger.json` `d3baa034…` (= §32.10 pins); still #1477's head |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` | ledger `base` |
| M | `41aeeec3fe99c3ff7b90a3891bd77c8792a2064c` | `main` at review time (`gh api …/commits/main`); `git diff H M` = `.github/workflows/a1exit-trial-verify.yml` only |
| X | `5968531f157f33455dbf3ea419f2c94e839cd2ea` | single parent H; `git diff T1″ X` (T1″ = `8c7a5baf…`) adds only the 16 files under `execution/` |
| L | `c8bcfec68e8f5aeec1fe5a9efd811b3abd1e0049` | parents M, X; `git diff X L` = the workflow file only (M's copy) |
| Evidence | `tools/a1-evidence-reviews-20261128` at `252e28e4754e5977c1c06a0d1ccfa63e946eec46` (= branch head) | |

## Verdicts

| Item | Verdict |
|---|---|
| Task 1. Findings check, §32.7 item 3 | **PASS**: no deleted or renamed path carries a finding |
| Task 2 (a). The 49 ledgered files | **PASS**: 48 byte-identical to the reviewed X(e5fa0b46). `LEDGER.json` differs only in the 7 fingerprints that §32.4 provides for |
| Task 2 (b). The rest of `git diff H X` | **PASS** |
| Task 2 (c). Execution record | **PASS-WITH-NITS** for content and register. The §A.42 item 8 trace finds **three gaps** (G-1) |
| Task 2 (d). §32.7 item 2 | **PASS**: the two diffs are byte-identical |
| **Overall** | **ACCEPT-WITH-NITS**. Landing is **blocked only by G-1** until the owner records how it is closed |

## Task 1. Findings check (§32.7 item 3)

### Comments since F

F was designated in #1477 comment 7262344943 (2026-11-29T20:46:19Z). Below is every comment posted on #1477 (issue
comments, plus PR review comments and reviews, of which there are none) and on #1169 from that time on. I add the
gate record that came 91 s before the designation, because the designation relies on it.

| Comment | Author, time | Content | Findings and disposition |
|---|---|---|---|
| #1169 7262324873 | `amaybaum`, 20:44:48Z | Pre-freeze gate at `f0fc684e`: passed | No finding against F. The reconciliation against P\* is recorded only (B4). Disposition: basis of the designation |
| #1477 7262344943 | `amaybaum`, 20:46:19Z | F designated | **Deviation**: the pre-push check considered `push` triggers only, and the push started a `pull_request` run (46308269046). Disposition: recorded as a deviation; ordinary PR CI, not trial evidence. Nothing further is owed |
| #1477 7266495982 | `amaybaum`, 2026-11-30T01:51:14Z | **G3** | **Finding §31.8**: its FULL.pdf premise is false at H. Disposition: recorded without modifying the frozen plan; #1539 to be closed if its criteria are met. D11 must run first; there is a stop rule; no new requirements |
| #1477 7266549218 | `amaybaum`, 01:55:02Z | **L-order** | **Conflict** between §32.7 item 4 and item 2. Disposition: authorized deviation, with L first and #1477 merged right after; F's reachability and the absence of tree change verified afterwards |
| #1477 7266589395 | `amaybaum`, 01:57:52Z | **L-mech** | **Ruleset conflict** (strict up-to-date rule, PR-only changes). Disposition: two authorized deviations. GitHub's merge commit has parents M and L and the same tree as L; update merge U on #1477 with a tree equal to the landed `main` |
| #1477 7267326066 | `amaybaum`, 02:47:53Z | **X1–X2** | **Two failed results** at T1″: `edits_check.py --commit` exit 1 (458 of 477 "old string not unique"), and `preserve_check.py --base M` exit 1 (workflow file). Disposition: authorized deviations. §11 item 1 is established by `preserve_check --commit X --plan F`, the `--simulate` residual scan and `--repo-scan --final`. The `--base M` check is applied to L. The failed outputs are kept |

No other comment exists on either thread in that window. Every finding has a disposition by owner record. X's record
carries the X1–X2 results (both failed outputs are kept as `edits_check-commit.txt` and
`preserve_check-commit-base-M.json`). The §31.8 finding and the L-order/L-mech deviations belong after X, so the
post-merge receipt carries them. X need not carry them.

### `git log --diff-filter=DR --name-status F..M -- verification/ papers/ book/`

F..M has 504 commits, because F's branch forked at `1c7eedc4`. The command lists **23 deletions, 0 renames**, in four
commits. Each commit is an ancestor of H, was merged before H, and was authored 2026-11-23 to 25, before F:

| Commit | Paths deleted |
|---|---|
| `c59ed38d` (A1 design r6 landing tree, owner decision #1169 c.7173759648 / 2026-11-25T20:29:25Z) | 18 files under `verification/audits/foundations/a1exit-design-r6-20261125/`: CHECKS.txt, CONFORMANCE.md, CORRECTION-REPORT{,-round3,-round4,-round5}.md, DECISIONS.md, EXPECTATION-SOURCES.json, EXPECTATIONS-REPORT.md, EXPECTATIONS-draft.json, FINAL-REPORT.md, GATE-draft.md, INTEGRATION-REPORT.md, MAPPING-CHECK.txt, OUTLINE.md, RE2-ROWS.md, RESIDUAL-2.md, RESIDUAL.md. All are reachable at `0a6d2bcd`, which is on `main` |
| `3184c7f9` | `verification/audits/foundations/ledger-coverage-tool-20261123/workflow/ledger-coverage.yml` (moved to `.github/workflows/`) |
| `f8f13fcb` | `…/ledger-coverage-tool-20261123/{evidence/stage1-controls.json, freeze/freeze-ledger.json, workflow-draft/ledger-coverage.yml}` |
| `6babcea4` | `…/ledger-coverage-tool-20261123/a1exit-retirement-config.json` |

None of the 23 paths is named in any finding posted since F; I grepped every comment above for the directory names and
file names. Some pre-F comments on #1169 (2026-11-16 to 25) mention these paths. They are the design-review and
adoption records for those files. They remain append-only host comments, and the r6 removal was itself owner-adopted.
No path deleted or renamed in F..M carried a finding. **The landing does not stop.**

## Task 2 (a). The 49 ledgered files

The consolidated review `scientific-final-e5fa0b46/review.md` built X(e5fa0b46) from H by the byte splices of the
ledger at e5fa0b46. That ledger and edit list have the same sha256 as F's (`d3baa034…`, `fe3218f5…`; I checked both
blobs at e5fa0b46 and at F).

I rebuilt each ledgered file independently from H with F's `ledger.json` (`scripts/rebuild.py`). The script checks
every `base_sha256`, `old_sha256` and `new_sha256` and that no splices overlap, then compares with X. Result: 49 files,
475 splices.
- **48 files are byte-identical** to the rebuilt files, and so to the files the consolidated review assessed.
- **`verification/coverage/LEDGER.json`** differs from the splice-only rebuild in exactly 7 `fingerprint` values. The
  entries are `MAIN:L-3`, `SM:L-1c-canonical-projection-resummed-kernel`,
  `SM:P-4b-symmetric-point-custodial-scalarity-component`, `SM:T-19`, `STRUCTURE:P-9.5`, `SUBSTRATUM:T-23` and
  `SUBSTRATUM:C-effective-finiteness-gauge-class-transfer`. These are the seven of §32.4, re-affirmed in the execution
  commit as §26.2's fingerprint row provides. Everything else in the file is byte-identical. These are census hashes,
  not manuscript text.

So the consolidated review's **PASS-WITH-NOTES applies unchanged** to the manuscript content of X. Its notes (N-A, N-B
and the carried notes) remain notes; none was reopened (G3).

## Task 2 (b). The rest of `git diff H X`

`git diff --name-status H X` has 96 entries: 70 modified and 26 added. No file is deleted, renamed or changed in mode.

| Group | Files | Provided by | Check |
|---|---|---|---|
| Ledgered sources | 49 M | ledger (§25.2, §32) | (a) above |
| Regenerated TeX | 10 M: `papers/{Complexity,Computation,GR,Juno,Main,Methodology,SM,Structure,Substratum}.tex`, FULL.tex | §26.2, with Complexity (D387, §31.8/#1543) and Juno (D419/D427, §32) added as ledgered sources | I rebuilt all ten from X's sources with pandoc 3.1.3 and `build.sh`'s recipe and `% source-sha256:` stamp: **all 10 byte-identical** |
| PDFs | 10 M, the same ten | §26.2/§26.3 (CI-built) | Each blob's sha256 equals `pdf-stats.json`'s T1″ row. Each `pdfinfo` page count equals the recorded one. X's PDFs are T1″'s, and T1″ carried the PDFs of run 46312190640 (G3 basis) |
| SC-42 result | 1 M, `sc42-integration-result.json` | §26.2, §11 item 13 | sha256 `669d4419…` = `sc42.json`'s committed and regenerated digests. 1996 predicates all `ok: true`, verdict PASS. The diff only re-labels or adds `predicate` strings for the edited mirror lines |
| Plan record directory | 10 A | §26.4 (record directory equals the plan's) | `git ls-tree` of the directory at X, less `execution/`, is identical to F's |
| Execution record | 16 A, `execution/` | §25.2 "Landing"/"Evidence" | (c) below |

Independent re-runs with F's `preserve_check.py` (sha256 `0764a0bc…` = §32.10 pin), from my disposable repository:
- `--commit X --plan F`: **exit 0**, all four checks pass, 0 findings (`pc-X.json`, `pc-X.txt`). This is the check
  X1–X2 item 1 names, run on X itself rather than T1″.
- `--commit L --plan F --base M`: **exit 0**, all four checks pass (`pc-L-baseM.json`, `pc-L-baseM.txt`). This is
  §32.7 item 1 as X1–X2 item 2 applies it.

Every change in `git diff H X` is one that §25.2, §26.2 or §32 provides for. No other change exists.

## Task 2 (c). The execution record

**Content against the structured outputs.** I checked each row of RESULT.md against its file:
- `edits_check-commit.txt` RESULT FAIL. The pins and repo-scan outputs PASS, with 0 unresolved and 0 unexplained.
- The `--simulate` output PASS, with 6 residual pointer lines allowed and 0 findings in each class.
- `--static` FAIL, from 7 MAP pointer sites, with the exit status recorded only.
- `preserve_check-commit.json` passes; the `--base M` JSON fails with the single stated discrepancy.
- `guards_check-mutants.json` passes.
- `sc42.json`: all five runs exit 0 and all five comparisons succeed.
- `record-splice-map.json`: 477 records and 475 splices; D032 and D039 retained; no mismatch; no splice without a record.
- `simulated-text.json`: the 10 PDFs are the only papers/book differences; LEDGER.json differs only in the 7
  fingerprints.
- `coverage_check.txt` OK.
- The page and median table equals `pdf-stats.json`.

The quote of X1–X2 is verbatim, "quoted in part", and carries the right author and time. The account of the two retained
failures matches the owner record. The item 7 reuse matches `prefreeze-f0fc684e/pfg2/result.md`. Nothing is stated that
its output does not show, except nit N-1.

**Register.** Neutral throughout. No local path, e-mail, model id, session id or signed URL (grepped every file under
`execution/`).

**Nits (non-blocking).**
- **N-1.** RESULT.md's "Build" paragraph says the build log of run 46312190640 "reports every PDF built and no dropped
  glyph, and its TeX equals the committed TeX (`tex_files_differing` empty)". It cites `pdf-stats.json`, which has no
  such field and does not record the log facts. The TeX half is re-established from `main` (my rebuild: 10 of 10
  identical). "No dropped glyph" rests on the run alone. The fix would be to cite the run's structured record, or to
  state the recipe (`sh ./build.sh … ; sh ./build.sh --book` on X).
- **N-2.** The record names no regeneration command for items 3 and 10 (§A.42 item 1). Both can be re-established from
  `main` by `sh ./build.sh` and by `verify.yml` on L, but the record does not say so.

### §A.42 item 8 trace

After L and #1477 land, F, X, L, H and M are on `main`. T1″ (`8c7a5baf`) is not an ancestor of L, and `f1d87823` is
not an ancestor of F. The evidence branch does not land.

| Reference in RESULT.md | Claim | Classification |
|---|---|---|
| #1477 comment 7267326066 (X1–X2), quoted with author and time | authority for the two deviations | provenance (owner record, §A.42 item 7) |
| T1″ `8c7a5baf…` (tree `88605218…`), the tested head | every §11 output "measured at T1″" | support on `main`, with the difference stated: X's tree is T1″'s plus `execution/`. Confirmed: `preserve_check --commit X --plan F` exits 0 at X |
| Run 46312190640 (`a1exit-trial-verify.yml`, T1″) | item 3: the ten PDFs built on the pinned toolchain; page counts; no dropped glyph | page counts and PDFs: support on `main` (committed blobs and `pdf-stats.json`). The run id is provenance. "No dropped glyph" and the RUN VALID judgement: see G-1(c) |
| Run 46312192635 (`verify.yml`, T1″) | item 10: Lean kernel check, Mathlib bridge and every `verify.yml` job green | the run is provenance and cannot be the sole support (§A.42 item 2). Re-establishable by the required checks on L, but no such record is on `main`: see G-1(c) |
| `tools/a1-evidence-reviews-20261128` @ `252e28e4`, `scientific-final-e5fa0b46/review.md` | **item 2 (ii)**: the non-author classification PASS | **support off `main`: gap G-1(a)** |
| `evidence/reviews-20261128/prefreeze-f0fc684e/` at the same commit; plan head `f1d87823` | **item 7**: rule 1 of the §32.5 greps (4 false positives, 0 count hits, 8 of 8 controls) | **support off `main`: gap G-1(b)** |
| Items 3 and 10 "judged with `preserve_check.py --verify-run`, `--expect-trial T1`, `--expect-verify` of F: RUN VALID" (the judgement records are in `g3-assessment-f0fc684e.md` on the evidence branch) | the validity of the two CI runs | **support off `main`: gap G-1(c)** |
| W/M, H, F | the bases | on `main` |

**G-1 (blocking for the landing as specified, not a defect of the executed diff).** Three of RESULT.md's claims rest on
content held only on `tools/a1-evidence-reviews-20261128`:
- (a) item 2 (ii);
- (b) item 7;
- (c) the RUN VALID judgements behind items 3 and 10, and "no dropped glyph".

§A.42 item 8 requires such a gap to be closed no later than the record lands, or to land only by a recorded owner
decision that a record on `main` quotes and that names the unsupported claim. Keeping the branch does not close it.
F's own §32.8 already lists the same evidence files (classification, adjudication and reviews D428–D487) as "a gap
until … lands on `main`, no later than the records". Those land when #1477 merges. Neither G3, L-order, L-mech nor
X1–X2 addresses the gap, and I found no other owner record that does.

It cannot be closed inside L: adding files to L would break §32.7 item 2. The O-4 merge freeze bars an unrelated merge
before L. So closing it needs an owner decision. It could authorize landing the cited evidence files on `main`, as a
named merge before or together with #1477's U, or record a §A.42 item 8 exception that names these claims. Either
leaves X, L and the diff equality untouched. This is retention, not a new verification requirement, and it reopens no
finding.

## Task 2 (d). §32.7 item 2

| Diff | sha256 |
|---|---|
| `git diff --binary --full-index M L` | `c26e30dac47487f54257762243c9b9ca0ea865f6db1baef6751a13598b5de968` |
| `git diff --binary --full-index H X` | `c26e30dac47487f54257762243c9b9ca0ea865f6db1baef6751a13598b5de968` |

The two diffs are byte-identical (10,802,156 bytes). L has parents M (first) and X.

## Outside this review's scope, noted for the caller

- **D11.** G3 and L-order require D11 before landing. No D11 record is on #1477 or #1169 since F, or on the evidence
  branch at its head `252e28e4`. Confirm that it is complete and recorded.
- **After L:** the L-mech conditions (GitHub's merge has the same tree as L; U's tree equals the landed `main`; F
  reachable) and the post-merge verification. F is not yet an ancestor of L; this is expected before #1477 merges.

## Files in this folder

- `review.md`: this review.
- `c1477.jsonl`, `c1169.jsonl`: the comment lists read.
- `scripts/rebuild.py`: independent rebuild of the ledgered files.
- `ledgercmp/`: the LEDGER.json comparison.
- `texbuild/`: the TeX rebuilds.
- `pc-X.{json,txt}`, `pc-L-baseM.{json,txt}`: the `preserve_check.py` runs.
- `xtree/`: archive of X's papers and book.
- `pc/`: the disposable repository.
