# Independent review: V5 engine commits of the A1 ledger coverage tool (PR #1577)

Reviewer: non-author session agent, read-only (no push, PR, comment, CI or GitHub write; no commit).
Subject: `tools/a1-v5-engine-20261128` = `67a38b20c8078fefb5a5d3e2dc90a6683f131171`, seven commits on the draft head
`9f7a4ed90928349c21564a5c68b4451ad37166d6`. Date 2026-11-28.

**Verdict: ACCEPT-WITH-NITS** for integration into the draft branch. One substantive finding (F1) must be resolved
before RECON-TRIAL may be counted PASS; it does not produce a false PASS at this head, because the row is hard-wired
FAIL while cases 4 and 25 are not built.

## 1. Scope

- `git diff --name-only 9f7a4ed9 67a38b20`: 13 files under `tools/ledger_coverage/**` plus
  `verification/audits/foundations/ledger-coverage-tool-20261123/rep/control-instance.json`. No `.github/` change.
  Design directory, EXPECTATIONS.json and REQUIREMENTS.json untouched.
- The `rep/control-instance.json` diff changes only `blob_sha256` lines. `tool.files` has 70 entries, no path twice,
  path set equal to `tools/ledger_coverage.py` plus `tools/ledger_coverage/**` at 67a38b20, and every SHA-256
  matches the blob at 67a38b20.

## 2. Changes against their requirements

**f67d300d, purity restatement: behaviour unchanged, no check hidden.**
- The conflict-id regex `(?s)(.*?): ` with `.match` is equivalent to `c.split(': ',1)[0] if ': ' in c`.
- The route name `hit-classification` becomes `classified`. It is an internal value: only execution.py reads it, and
  no record or expectation does. `TRIAL_CONDITION` becomes `trial_condition`, with the same value.
- Docstrings become comments. Nothing reads `__doc__` except control_gate's argparse, which is not engine code.
- Lower-casing `UTF-8` changes two form messages. No expectation compares them; their case reads class, not message.
- The RECON-36 message moves into a schema `rejection` annotation, which the subset validator ignores.
  - The message is byte-identical, and recon_controls and EXPECTATIONS still match it.
  - Nit N1: this adds a non-standard keyword only to move one literal out of linted code. It is within the rules
    (no allowance or lint change) but worth a line in the PR text.
- The staged purity check passes with the fixture: Z9-STAGED is PASS with `findings: []` and purity exits 0.

**3476bcf0, site carry-over (R6.RECON.23, R6.ANCH.12/14/17, R6.CTX.6).**
- The carry-over itself is correct:
  - a site is located by R6.ANCH.17's search from X to L with its count at X;
  - region bytes are compared LF-inclusive;
  - context and structure are compared, otherwise decided by `ctxmod.decide`;
  - an unchanged blob means kept.
- The held-hit route is fail-closed:
  - a held hit whose site is missing from the carry-over map defaults to `not-established`;
  - `kept` with an unresolved hit at L becomes `does-not-hold`;
  - with no op B state, nothing is held, which is the pre-change behaviour.
- **F1 (substantive): the op B site-verdict route is only partly fail-closed.** In `trial()`, a site whose outcome
  is `does-not-hold` or `not-established` produces a landing item only in three cases: R6.CTX.6 decided a class, the
  site is adjudicated, or a held hit is affected. A tracked, non-HP, unadjudicated site with no review hit on its
  lines is otherwise dropped silently, and the trial stays clean. Reviewer probe
  `SP/rv-v5/probe/p1.py`, on the 67a38b20 worktree:
  - *count differs:* in RECON-TRIAL case 23's world, M duplicates the non-hit site line `alpha line one stands
    here.`. The site state is `not-established`, but `classes []` and `failed []`. Case 23 itself, with the hit-held
    line, fails correctly.
  - *region differs:* M removes the LF of the last line, a non-hit site. The site state is `does-not-hold`, but
    `classes []`.

  R6.RECON.23's route table gives the row "op B site verdict at X" the same outcomes as a site hold: does not hold
  means resolved anew with `resolution_validity: does-not-hold`, and not established means FAIL
  `context-meaning-unverified`. Its prose also says that for any other site "a hold or resolution that depends on
  its verdict is not established". Either the engine emits an item for every non-kept op B verdict, or the owner
  rules that only dependents fail. Without one of the two, the route is fail-open for verdicts nothing depends on.
  The RECON-TRIAL cases do not exercise it.
- Fail-closed by construction: RECON-TRIAL stays FAIL (`out['RECON-TRIAL'] = False`, cases 4 and 25 not built).

**3d16ffb0, HP routes and the op B KeyError fix (R6.HP.*).**
- An HP site is kept only when its region occurs once at X and at L and every region line is located (byte-identical
  window). A bound `context` gives `not-established` rather than an evaluation.
  - This is fail-closed. It over-fails the design's "kept" outcome when the bound hashes are equal (case 25), which
    the commit message states.
- `trial_hp_entries` limits `hit_classifications` to the site's region lines (R6.HIT.2).
- KeyError fix: the context check is now skipped for HP sites in the ledgered-file branch. This is consistent with
  the unledgered segment, `_search` and the unchanged-file branch, which already skip HP sites. Before the fix the
  run crashed, so no PASS is lost.
  - Observation O1: no segment after E..H decides an HP site's context. That is pre-existing and not introduced
    here, but R6.HP.13's "assigned to the segment in which its change occurred" may warrant an owner note.

**af161df7, VD-3 and VD-2 (R6.ANCH.10, R6.ANCH.12).**
- These match the requirement text:
  - a changed count is `duplicated`;
  - with an equal count, the site resolves only if the context-matching occurrences are exactly one, at the
    translated line, with the recorded ordinal; otherwise it is `ambiguous`;
  - an adjudicated HP site in a non-conforming or unledgered-change file takes `_search`.
- The ordinal default of 1 is the same as in the existing R6.ANCH.17 code, and the pipeline always sets the ordinal.
- **Negative check 1 (reviewer):** with segments.py and pipeline.py swapped back to their pre-commit versions in a
  copy of the 67a38b20 tree, `anchor_controls` gives VD3-COUNT, VD3-CONTEXT and VD2-HP-SEARCH all False. The
  site-class lists are empty, against `duplicated` and `ambiguous` at 67a38b20, where all three are True.

**71ad8da6, H1 and H4 (Amendment 10 in category 3; R6.REC.6).**
- H1:
  - `route_commit` binds REV only for the single review in the record's directory of REV's tree that names the exact
    reference. Every other review keeps the roots' acceptance.
  - `records.revision_problems` already enforced REV's single parent and REV's tree bytes.
- H4, recon_route: every review in the scanned set naming the reference now enters `lint_chain`. This is a
  strengthening, as R6.REC.6 requires.
- H4, category 3 `_reviewed`: "exactly one" becomes "at least one, each checked" (form, dissent, chain lint).
  - Under R6.REC.6 a second accepting review in the same directory is not a failure, and a rejecting one still fails
    through its verdict. This is correct, not a weakening.
  - The added filter `kind == 'review'` excludes widening reviews, as records.py already does elsewhere.
  - Other-directory reviews stay excluded here per the adopted expectation P-REPAIR-REVIEW-OTHER-DIRECTORY.
    Observation O2: this sits in tension with R6.REC.6's "any directory" sentence, but it is the adopted expectation.
- Removing A6-FORM-2 from ENGINE_HOOKS is stricter.
- Nit N2: `Cumulative.route_records = {}` is a mutable class attribute. It is only read, and cli sets an instance
  value.

**a92fab77, RDIR-25 (R6.SYN.3) and REPRO-PYVER (R6.CTRL.12, R6.REPRO.3).**
- RDIR-25: the rule's meaning is unchanged. The added `freeze_missing` condition can only turn PASS into FAIL. With
  every record present the dependency set is as before.
  - In this run `missing_records` is absent. RDIR-25 FAILs on its dependencies: RECON-FIELDS, RECON-SCHEMA and
    REVIEW-SCHEMA are FAIL.
  - Nit N3: a same-module row whose record sits in another job would be reported missing. That is fail-closed, and
    it does not occur here.
- REPRO-PYVER now compares `record_checks.anchors_sha256` across the retained results. It PASSes in the combined
  run (section 3.4).

**67a38b20, RT-SHIFT/RT-M wiring and the RT-SHIFT selector (R6.CTRL.11).**
- The selector takes every result site of `papers/Main.md` and the FULL book file, requires at least one, and
  requires each to have state `moved` and `line_delta` 1. That is what the expectation's subject requires.
  - Nit N4: "at least one site per file" would be the tighter reading.
- **Negative check 2 (reviewer):**
  - Setup: one `papers/Main.md` site's `line_delta` set to 0 in a hard-linked copy of the run, with the manifest
    hash updated, and the gate re-run.
  - Result: the gate adds `site condition {... 'line_delta': 1} fails for ['papers/Main.md:111@e837e3db']`. With
    the real evidence, all 269 sites (93 Main, 176 FULL) are `moved` with delta 1, and no site finding.
- **Finding F2 (wiring; outside the engine diff):** RT-SHIFT is not "the same coverage run" as RT-E.
  - `r6_row_controls.rt_shift` adds `--segment E..E'`. That brings in 209 TERMS deny-match FAILs across the corpus
    (Structure.md, Substratum.md, the book chapters and others; rules DR-1/4/5), which RT-E (no segment) does not
    have.
  - RT-SHIFT therefore FAILs (exit 20) for two reasons: the fixture's 3 `record-invalid` items (no review record for
    dr-deny-v1, register-infinity-params-v1 and resid-v1, shared with RT-E), and these deny matches. It would likely
    still FAIL on a clean fixture.
  - Needed: a decision on how RT-SHIFT obtains `moved` sites without the segment's tree deny evaluation, or an
    expectation reading.
- RT-M is PASS (1 added unauthorized-edit).

## 3. Measurement: first full 619-row run with the accepted reconstructed fixture

### 3.1 Recipe

- Fixture build:
  - `SP/v1-fixture/build_fixture.py` is byte-identical to the durable copy at
    `evidence/fixture-20261128/build_fixture.py` on `tools/a1-evidence-fixture-20261128` (sha256 `d8372499…4151`).
  - Built into a private bare repo with the shared store as alternate: `--main 9be526b6… --tool 67a38b20…`.
  - Outputs: T_fix `0ff448db`, B `69b9d4d6`, S `ba41d0db`, M_rep `aa0c1d5e`; the landing delta has 104 paths.
- Suite run:
  - From a detached worktree at 67a38b20 with `SP/v1-fixture/run_suite.sh`, adapted. The HEAD check targets
    67a38b20, the fixture alternate is the new repo, and the preview merge goes through `--git-dir` of a private
    bare repo. Every git write went to the private `run-objects` directory.
  - The `objects/info/alternates` write failed harmlessly, because `GIT_OBJECT_DIRECTORY` was exported. The preview
    equals `0ff448db`, the same id as T_fix.
- Inputs: F = S, CFG = `a1exit-deletion-20261121/retirement-config.json`, M = M_rep, a1_controls with
  `--skip-sweeps`, and the gate with `--fixed-config`.

### 3.2 Exit statuses

| Runner | Exit |
|---|---|
| suite-guard | 0 |
| self-test | 0 |
| engine | 0 |
| purity | 0 |
| synthetic | 0 |
| conformance | 0 |
| obl29 | 0 |
| custody | 0 |
| adjudication | 0 |
| staging | 0 |
| sessions | 0 |
| a1-conformance | 0 |
| a1-controls | **1** (as in V1 run3) |
| gate | **20** |

The evidence digest's own sha256 is `1305ca5b4adb427085433fcb18140ef5c7dea6dd4436d66a4661fb65cfbe78a9`.

### 3.3 Gate result

- Verdict GATE_FAIL. Over the 619 adopted rows: **PASS 380, NOT RUN 193, FAIL 46.**
- Four extra group ids, each FAIL `unexpected-id`: GV-CACHE-group, GV-group, O3-group, REPRO-PYVER-group.
- Purity: Z9-STAGED PASS, 0 findings.

### 3.4 Harness artifact: 19 FAIL rows

19 of the 46 FAIL rows come from the procedure exporting `GIT_OBJECT_DIRECTORY` for every step, which breaks the
conformance and synthetic controls' own clones (`clone failed`, `.git/objects` absent):

- EI8, EI11, EI14, EI15
- G4, G5, G6, G9
- GV-CACHE, GV-CACHE-AFTER-READ, GV-CACHE-IMMUTABLE, GV-CACHE-KEY, GV3, GV4, GV5, GV6, GV6-disk
- OUT-CONFINED, REPRO-PYVER

They are FAIL identically in V1 run3 and PASS in the fixture-independent r7 at the same tool commit.

A supplementary gate (`final/combined/`) checks this: r7's F-independent records at 67a38b20 together with this
run's purity, a1-conformance and a1-controls records.
- Result: 619 rows, **PASS 398 / NOT RUN 194 / FAIL 27**, no extra ids.
- Exactly those 19 rows change: 18 to PASS, EI14 to NOT RUN.

### 3.5 Remaining 27 FAIL rows, by category

- **No record (CI-only or not built), `missing-id`:** SW1, SW2 (CI-only sweeps), DELEG-REGEN, PROF-LANDING-LIST,
  PROF-PARAMS-LINT, RESOLUTION-SCHEMA.
- **Tool obligations still open; FAIL in r7 and in V1 run3 alike:**
  - CONFIG-REFS, SUPERSEDES-RESOLVE (no_stop), DELEG-RECDIR, REVIEW-SCHEMA (countercase passes).
  - FINDING-LINEAGE, HIT-REPLACEMENT (delegated-evidence-missing in place of new-pattern), LC-7 (FAIL vs
    REVIEW_REQUIRED).
  - OUT-ADAPTERS, OUT-EXPLAIN, O3-FILTER.
  - RECON-ENUM, RECON-FIELDS, RECON-SCHEMA (raw evidence missing).
  - RECON-TRIAL (cases 4 and 25 not built; see F1).
- **Fixture-dependent (a1-controls under the reconstructed fixture):**
  - RT-SHIFT (F2 plus 3 record-invalid), RT-I7A (operand binding), S11-7 (an added record-invalid).
  - S1r (FAIL vs REVIEW_REQUIRED, with record-invalid, rule-stale and unclassified).
  - V3-countercontrol (ERROR 65 vs FAIL), REPRO-DOUBLE (double runs absent).
- **Derived:** RDIR-25, from its FAIL dependencies RECON-FIELDS, RECON-SCHEMA and REVIEW-SCHEMA.

### 3.6 Row comparison against V1 run3 (e9d75a32, same procedure)

- 14 rows go FAIL to PASS, and none go PASS to FAIL: BLOCK-KEY, CTX-INDICATOR, FINDING-FORM, FINDING-KEYS,
  HP-RECORDS, HP-SEMCLASS, REASSESS-KEYS, RECON-OVERLAP, RT-M, RTL2-BIND, TT14, VD2-HP-SEARCH, VD3-CONTEXT,
  VD3-COUNT.
- 14 rows keep their status with different findings: CONFIG-REFS, DELEG-RECDIR, FINDING-LINEAGE, HIT-REPLACEMENT,
  LC-7, OUT-ADAPTERS, OUT-EXPLAIN, RDIR-25, RECON-FIELDS, RECON-SCHEMA, REPRO-PYVER, REVIEW-SCHEMA, RT-SHIFT,
  SUPERSEDES-RESOLVE.
- REPRO-PYVER-group is new, from the same harness artifact.

### 3.7 Row comparison against the fixture-independent r7 (67a38b20)

| Change | Rows | Cause |
|---|---|---|
| FAIL to PASS | 61 | fixture rows now evaluated |
| FAIL to NOT RUN | 80 | fixture rows now evaluated |
| PASS to FAIL | 18 | all harness artifacts (section 3.4) |
| NOT RUN to FAIL | 1 | EI14, harness |

No other row changes status. Full lists are in `final/compare.txt`.

## 4. Findings and nits

| Id | Kind | Content |
|---|---|---|
| F1 | substantive, before RECON-TRIAL may PASS | An op B site verdict that does not carry over gives no landing item unless a class is decided, the site is adjudicated or a held hit is affected. A count change or region change of a no-hit, unadjudicated site passes silently (probe p1.py). Fix, or record an owner reading of the route table versus "a hold or resolution that depends on its verdict". |
| F2 | wiring (r6_row_controls, wired by 67a38b20) | RT-SHIFT runs with `--segment E..E'`, unlike RT-E, and picks up 209 tree deny matches. RT-SHIFT is not the paired run R6.CTRL.11 describes. |
| N1 | nit | A schema `rejection` annotation was added only to move a literal. |
| N2 | nit | Mutable class attribute `Cumulative.route_records`. |
| N3 | nit | RDIR-25 `freeze_missing` flags a same-module row recorded in another job (fail-closed). |
| N4 | nit | The RT-SHIFT selector does not require a site in each of the two files. |
| O1, O2 | observations | HP-site context after E..H is not decided (pre-existing); the category-3 repair-review directory restriction against R6.REC.6. |

No verification requirement is weakened, and no allowance or lint changed. Every change is fail-closed or a
strengthening, except the gap F1 states.

## 5. Kept files (SP/rv-v5/final/)

| File | sha256 |
|---|---|
| gate-result.json | `36c193d0af0f8c1cc1a4bbec32a531ed0d99cf52b47940b7041e81dc949cea5b` |
| rows.tsv | `e16d995fa87a153ee7d459a2a628c303e34f3cd83ed217131ddb420f19927613` |
| evidence-digest.txt | `1305ca5b4adb427085433fcb18140ef5c7dea6dd4436d66a4661fb65cfbe78a9` |
| bindings.json | `6b78afe68585ed3014babcd53574db2ca3a5e8a1792327ecb2af224c7e8e4ff5` |
| combined/gate-result.json | `babb7e93…30b6` |
| combined/rows.tsv | `2adf1f3f…2459` |

Also kept: `compare.txt`, `fail-details.txt`, `run3rows.tsv`, `steps.tsv`, and the probes in `SP/rv-v5/probe/`.
