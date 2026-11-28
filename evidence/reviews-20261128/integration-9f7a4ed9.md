# Independent review: local integration int/a11-20261128 at 9f7a4ed90928349c21564a5c68b4451ad37166d6

Reviewer: non-author, read-only. Base for comparison: e9d75a323dee65ce62a67562be78f2cf6bc97f9a.
Worktree: SP/rv-int/wt (detached at 9f7a4ed9). Runs: SP/rv-int/run1, negative checks SP/rv-int/neg{A,B,C}.

## Verdict: ACCEPT-WITH-NITS

Nothing blocking was found: no weakening was demonstrated and no counterexample reproduced. The nits are listed below.

## 1. Scope of the diff e9d75a32..9f7a4ed9
- 17 paths. All are under tools/ledger_coverage/ (16) or the tool audit directory (only rep/control-instance.json),
  plus .github/workflows/ledger-coverage.yml. No other workflow changed.
- verification/audits/foundations/a1exit-design-r6-20261125/: 0 paths changed, so EXPECTATIONS.json and
  REQUIREMENTS.json are byte-identical to e9d75a32.

## 2. Correctness and non-weakening
- Gate (control_gate.py): only 3 lines were removed, and each is replaced by an equivalent or stricter form.
  _landing_scope_problem is the old predicate refactored. The landing scope is now also computed when TT14 is
  among the rows, which is stricter. The visit order adds the freeze_controls to RDIR-25's dependencies.
- (a) RDIR-25: the invariant holds iff the dependency set is non-empty, every dependency is gate PASS and the
  attested value is true.
  The limitation is real. negA: with POSTF-1's record deleted, RDIR-25's set drops from 21 to 20, and the gate
  FAILs POSTF-1 missing-id (GATE_FAIL).
  negB: with POSTF-1's status corrupted, it appears as FAIL in RDIR-25's set.
  Because the gate PASSes only when every expectation row PASSes, the limitation cannot produce a gate PASS.
  It is not a weakening of any verdict (nit N1).
- (b) ENGINE_HOOKS (A6-FORM-2, A6-LIN-8): these two cases make no verdict green.
  - The workflow step runs with `set +e` and only writes obl29.exit. The gate reads records, not .exit files.
  - The cases keep FAIL status, and FINDING-FORM and FINDING-LINEAGE are FAIL at the gate.
  - stdout lists them as awaiting_engine.
  Nothing is hidden from any verdict (N2).
- (c) TT14 is attested from the gate's own landing check: the landing gives None, and the landing with an edit
  path added gives base-drift. negC: without --tool-base/--tool-preview, TT14 FAILs (raw-evidence-missing).
  In any phase other than tool-acceptance it is unattested, so it fails closed (N3).
  SW1/SW2: per-site predicates and counts are computed from the retained base and per-site results. The gate's
  new-FAIL count over the whole mutant result is stricter than the runner's own check. compare_by is checked
  against the expectation's value and not measured (N3). Both rows are F-dependent and here FAIL missing-id.
- (d) R6.RECON.24 (resolution route, reconcile.py):
  - Form checks reject any resolution that deviates.
  - The confirmation requires exactly one review verdict, `accept`, with `confirms` equal to the window and the
    resolved bytes.
  - A record read without a review document confirms nothing: `_review` is None unless exactly one review matches.
  - The route is fail-closed.

  R6.RECON.23 (reconciled-state trial, execution.py):
  - A finding at L that is unresolved, or unresolved where X was resolved, counts as new.
  - A hit-classification resolution whose line cannot be located gives not-established.
  - New findings block the path (base-drift), or the run at run level.
  - A landing that cannot be composed blocks every drifted path.
  - Unresolved items at X are carried into the result.
  - Trial items are only added to items, never removed.

  The stated gap (site holds and adjudications are not carried into op C) makes those hits unresolved. That gives
  extra findings, not a false PASS, so the fail-closed claim is confirmed by reading the code.
  RECON-TRIAL stays FAIL (15 of 32 cases built).
- (e) V2's four PASS rows are CTX-INDICATOR, HP-SEMCLASS, HP-RECORDS and REPRO-PYVER, and they are PASS at the
  gate. The negative checks exist in SP/v2-runners/neg and patch the measured property. REPRO-PYVER fails closed
  when no second CPython is present. Here it ran under 3.13 and 3.11. N4 is a gap in the evidence check.

## 3. F-1 (owner decision #1477 comment 7239387841 item 6)
Five arm lines changed:
- item1-terms and item7-amended now pass `--classify "$F:$D/hit-classifications.json"`.
- The item3..13 group, item14 and item14-landing now pass `--delegation "$F:$D/delegation.json"`.

This conforms to R6.PLACE.6 (the plan's delegation.json and hit-classifications.json live in the record directory)
and R6.PLAN.5 (`execution ... --delegation F:delegation.json`). R6.PLACE.5 is satisfied: the records stay in the
plan's directory.

item2-coverage (line 130) is byte-unchanged, keeping the gr58 v3 `--classify` followed by the two B.2 `--classify`
arguments, so I2-1 is intact. item11 is unchanged.

No row of EXPECTATIONS.json or REQUIREMENTS.json mentions delegation-draft, gr58-hit-classification, item1-terms,
item7-amended or item14-landing (0 hits), so no expectation encodes the changed arms.

## 4. Pins
- rep/control-instance.json tool.files has 70 entries, sorted, with no duplicates. It equals the set of the 70 tracked
  files tools/ledger_coverage.py and tools/ledger_coverage/**.
- All 70 sha256 values match the tree, and so does tool.workflow (ledger-coverage.yml).
- r6_row_controls.py is newly pinned.
- records/side-change-classes-v21.json (UNREVIEWED DRAFT) is stale: 34 of its 89 tool-landing pins already
  mismatched at e9d75a32, and 35 mismatch at 9f7a4ed9.
- It also leaves 17 current tool files unpinned, among them obl29_controls.py, r6_row_controls.py and custody.py.
- Nothing F-independent reads it: the gate's _rep_class_pins reads the fixture's class tip at F (class-tip-at-M
  fill).
- It therefore blocks nothing in this integration or in the F-independent suite.
- It must be superseded (v22, pinning the final tool image) before the fixture snapshot or candidate F, which is
  still before the tool landing. Otherwise the F-dependent class-pin controls will FAIL.

## 5. Re-run at 9f7a4ed9 (SP/rv-int/run.sh, a copy of SP/int-run/run.sh)
- All steps exit 0. The gate exits 20 (GATE_FAIL): 333 PASS / 172 FAIL / 114 NOT RUN.
- rows.tsv sha256 5ba5a5ee931cdbdcd75b1b0618901849583ebcdb1604dc40e1117d8e2edbab3a and gate-result.json sha256
  9ffa0a25213d2cf7f078134d9a6f4366a1ac56c2cdf81ced446c603b703e1406 are byte-identical to SP/int-run/run1.
- The explanation for RDIR-25 is confirmed. Its set has 21 controls: 18 PASS, and RECON-FIELDS, RECON-SCHEMA and
  REVIEW-SCHEMA FAIL. Those three are V2's partial runners, which now record `execution --main --freeze` cases in
  the conformance job. The row's findings are declarative-mismatch and status-actual-inconsistent.
- My own negative checks were negA and negB (RDIR-25) and negC (TT14). Each changes only the expected rows.

## Nits (non-blocking)
- N1 RDIR-25's set is derived from the records present and their argv. A sturdier form would fix the set from the
  expectation rows, or require every dependency to be present. RDIR-25 also cannot PASS until the V2 partial runners
  are complete. That is fail-closed, but whether they are "conformance controls" in the sense of R6.SYN.3 is
  worth a sentence in the PR.
- N2 ENGINE_HOOKS is a standing exemption list. Remove entries when the engine changes land.
- N3 TT14 is unattested outside tool-acceptance; confirm candidate-F does not expect it PASS. SW compare_by is
  checked against the expectation value only.
- N4 REPRO-PYVER: the gate's `hash` library (pre-existing) compares only engine.blob_sha256. Equality of
  anchors_sha256 and the distinct minor versions are taken from the runner's attestation and record actual. The
  retained case01/case02 results do contain anchors_sha256, so the gate could compare them.
- N5 The fixture-level harness still builds `--delegation <crev>:$A/delegation-draft.json`
  (a1_controls.exec_args :1328, a1_conformance :864). This is not a workflow arm, so it is outside F-1. Check it
  against the fixture's record directory at fixture time.
- N6 side-change-classes-v21 is stale, as in section 4.
