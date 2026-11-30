# G3 readiness assessment: trials of F = f0fc684e

**Bound to.**
- F = `f0fc684e19319f1ed8a725c84d2d7cc415f97fbd`, head of `research/a1exit-deletion-20261121`, designated at #1477 comment 7262344943.
- H = `feca0cd4368d8845ea9570f77844df19098b81d8`, the ledger base.
- W = `41aeeec3fe99c3ff7b90a3891bd77c8792a2064c`, the workflow base and current `main`.
- T0″ = `fdff4cdb55ca799c3f143a96ff6e587424d1843c` and T1″ = `8c7a5baf8e99126207f3a36c4ba5174dc3cbbcdf`, each a single-parent child of H.
- Evidence: `tools/a1-evidence-reviews-20261128` at `4602b9cc93093c9c54493fdb48400ad94ed1ca51`, under `evidence/reviews-20261128/` (`trials-f0fc684e/`, `prefreeze-f0fc684e/`).

**Recommendation: READY for the G3 decision**, subject to the conditions under "Before or during execution". READY authorizes nothing; execution and landing are G3's.

## Trial results

| Item | Required | Outcome | Evidence |
|---|---|---|---|
| Pre-freeze gate at F | every item passes | passed in full | #1169 comment 7262324873 |
| T0″, run 46308464183 (trial workflow from `main` at W) | run valid; `preserve` fails only with `--pdf-compare` findings for ledgered PDFs; `guards` skipped; result and upload written | RUN VALID; TRIAL EXPECTED: 12 allowed content findings on the ten ledgered PDFs, Juno built (17 pages) | `trials-f0fc684e/T0dd/` |
| T1″ build | single-parent child of H; T0″'s tree with the ledgered PDFs replaced by T0″'s CI build | built twice, identical ids; differs from T0″ in exactly the ten PDFs | `trials-f0fc684e/T0dd/` |
| T1″, run 46312190640 (trial workflow) | every step and job passes | RUN VALID; TRIAL EXPECTED: 16 of 16 steps, `--pdf-compare` 0 findings, `guards_check --mutants` 64 of 64 | `trials-f0fc684e/T1dd/` |
| T1″, run 46312192635 (`verify.yml` on the T1″ ref) | head exactly T1″; every job and step passes but preregistered skips | TRIAL EXPECTED: 41 of 41 jobs; the one skip is the preregistered KTRANS-SEP-2 marker; release gate, Lean kernel check, Mathlib bridge and PRESERVE-INDUCT-1 axiom reports pass | `trials-f0fc684e/T1dd/` |
| PDF identity (§31.12.18 item 7) | checked, not assumed | text and page counts equal for all ten across T0″'s build, T1″'s committed PDFs and T1″'s build; bytes differ per rebuild | `T1dd/out/pdf-identity.json` |
| FULL.pdf (§31.8, #1539) | an independent check that it prints the corrected statement | CONFIRMED: page 69 prints the corrected Theorem 24(i) wording; the superseded wording appears nowhere; a discriminating control (`53c6601a`'s FULL.pdf) prints the old wording | `trials-f0fc684e/review-fullpdf-46312190640.md` |

## Evidence integrity

- Every verdict is read from exit statuses and the host's run and jobs records (§A.44); artifact digests equal the host's.
- **Limitation:** the `--verify-run` result file names the plan, base and ledger but not the run or trial commit, so it is byte-identical for T0″ and T1″. Each verdict is bound to its run by the recorded command, which names the run, and by the retained host records and `result.json`, each with its sha256.
- Bulk binaries (artifact zips, PDFs, raw logs) are kept by digest only; the CI artifacts expire on the host's schedule.
- The earlier candidates' failures and their corrections are preserved: `f1d87823` (REJECT; B1–B3) and its gate evidence under `prefreeze-f1d87823/`.

## Instruction compliance since G2

- Inspection push of `f1d87823`: the trigger check did not gate the push; executed procedural violation, no consequence (`inspection-push-deviation-20261129.md`).
- Freeze push of F: the pre-push check omitted `pull_request` triggers; ordinary PR CI run 46308269046 on #1477; documented, non-blocking by owner ruling; not trial evidence (`freeze-push-deviation-20261129.md`). The corrected check has been applied to every push since.
- One local check ran under an expectation set in the coordinating brief rather than the plan (T1″'s `--pdf-compare` against the same build it was copied from); it failed closed by the checker's stale rule, as designed. The plan's own T1″ check is the CI run, which passed.

## Findings to record

- **§31.8's FULL.pdf premise is false at H.** FULL.pdf was rebuilt on `main` after #1494 (`8887fd75`, `916730c9`), so H already prints the corrected wording; #1539 is still open although its gap was closed before H. §31.8 is frozen text and stays as it is; closing #1539 is an owner decision.
- `preserve_check.py`'s `--workflow-base` default is still §31's `413b0bb8`; W was passed explicitly in every check, and an omission fails closed.

## Before or during execution (G3)

- **D11, the Lean signature review:** the CI parts of D11 (kernel and Mathlib builds, axiom reports) passed in T1″'s `verify.yml` run, but its reviewer step is outstanding. A reviewer reads the signature of every kernel id that a J row cites as finiteness-independent and confirms that no theorem takes the `A1` predicate as a hypothesis.
- **D8–D10 as preregistered:**
  - X is a single-parent child of H, equal to T1″'s tree plus `execution/`;
  - §11 items 1–14 as amended, with `preserve_check --commit X --plan F`;
  - the findings and deletion check;
  - `--base M` with M re-resolved;
  - `git diff M L` equal to `git diff H X`;
  - the plan PR merged first or with L;
  - post-merge verification of TeX, PDFs and FULL.pdf.
- **`main` has moved from H to W** by the workflow file only, which is not ledgered, so `--base M` is expected to hold. The merge freeze stays in force until landing.

## Standing

The original verification tool (#1577) and connector Issue creation remain suspended. Deferred and tracked: the N2 Issue, S1–S3, #1468's delta note and #1638. Retirement execution and merging remain unauthorized pending the owner's G3 decision.
