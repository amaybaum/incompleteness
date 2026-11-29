# Consolidated G2 readiness assessment: candidate e5fa0b46

**Bound to.**
- Candidate: `research/a1exit-amendment-prep-20261128` at `e5fa0b4648997e8fbacc0459c352f4d82721479d` (477 records, 475 splices in 49 files).
- Pins (§32.10): edits.json `fe3218f5f5493aa18bcfa1221b690947fb0f6a4587ca31544c22a65c5614eafc`; ledger.json `d3baa034851045696de5e5111ac8f3cd5fdf90c62abd4726caeb94238ec2f4e0`; edits_check.py `1a8cd875…`; preserve_check.py `0764a0bc…`; guards_check.py `19385cf7…`; item2i_check.py `e5f99ef6…`; stale-edit-records.json `1afb334a…`; t0_jobs `8c5edab3…`.
- H = `feca0cd4368d8845ea9570f77844df19098b81d8`; P = `4c79be642ca631573f06b444903be75ec4f5e2b6`.
- Evidence: `tools/a1-evidence-reviews-20261128` at `c0f10fafb8396c61b36010110dd42f1ed7458fa1`, under `evidence/reviews-20261128/` (paths below are relative to it).

**Recommendation: READY.** All ten requirements are satisfied, with no unresolved blocking finding. READY authorizes nothing: freeze, F designation, trials, execution and merging remain subject to the owner's explicit G2 decision.

## The ten requirements

| # | Requirement | Required | Outcome | Evidence | Unresolved | Satisfied |
|---|---|---|---|---|---|---|
| 1 | Q1/Q1b checker corrections | Independent ACCEPT | ACCEPT-WITH-NITS (edits_check, preserve_check, guards_check); ACCEPT (item2i_check) | `joint-review-a65793a0.md` (checkers at `a65793a0`); `item2i-implementation-review-2a13ffd7/rereview.md` (at `4620565c`, sha256 `e5f99ef6…`). The pinned checker blobs at e5fa0b46 equal those reviewed versions. | K1, K2 optional nits | Yes |
| 2 | Scientific corrections (Q2 onward) | Independent ACCEPT | Each correction set accepted; final consolidated review PASS-WITH-NOTES | `q7-correction-review-486ce9eb.md`, `q8-records-review-f68aac32.md`, `q10-q11-combined-review-6a0e2015.md`, `q13-review-cc56f363.md`, `q14-review-36902b97.md`, `q15-confirmation-9a8267e5.md`; `scientific-final-e5fa0b46/review.md` | N-A to N-E, non-blocking | Yes |
| 3 | Scientific delta re-review | PASS | PASS-WITH-NOTES on the complete 477-record set, accepted by the owner | `scientific-final-e5fa0b46/review.md` (items 1–5); validity of the reused d2c8d803 reviews established by byte identity outside the four corrected lines | N-A to N-E | Yes |
| 4 | #1468 re-check at H | PASS | Exit 0, CLEAN; PASS-WITH-NOTES | `scientific-final-e5fa0b46/r1468/recheck.json`, `drift.json`, `delta.json`; review item 6 | Notes N1, N3–N7 carried, non-blocking | Yes |
| 5 | Negative controls (seven, extended to 37) | All correctly rejected | All 37 rejected for their intended reason (named finding and count) | `mechanical-verification-e5fa0b46/negative-controls.json` | None | Yes |
| 6 | Unchanged-tree (paired positive) controls | PASS | PC-1 to PC-5, VR-3, GC-H pass; `--tree X --mutants` 0 findings | `mechanical-verification-e5fa0b46/negative-controls.json`, `runs.json` | None | Yes |
| 7 | Site-map reconstruction and classification | PASS | Map rebuilt (M `9eccbcf8…`); item2i_check exit 0, clauses (a)–(e) hold; clause (f) confirmed by a non-author for all 150 admitted and 12 listed entries; 51 static MAP findings each matched to a disposition | `mechanical-verification-e5fa0b46/item2i-result.json`, `item2i-f-list.json`, `runs.json`; `scientific-final-e5fa0b46/clause-f.json`, `rederive.json`; `sitemap-classification-a65793a0/review.md` | None | Yes |
| 8 | E..H provenance review | PASS | PASS-WITH-NOTES; all 521 commits accounted for; findings F1 and F2 dispositioned by Q1 and Q1b (§32.2) | `eh-provenance-feca0cd4.md` | None | Yes |
| 9 | Baseline binding | Exactly feca0cd4 | H bound in §32.1; ledger built and `--verify-ledger` identical at feca0cd4 | `h-check-feca0cd4.md`; `mechanical-verification-e5fa0b46/runs.json` | None | Yes |
| 10 | Final plan and checker versions | Exactly pinned | All 8 §32.10 rows equal their committed blobs; `--verify-pins` exit 0; PREREG-s32.diff append-only | `mechanical-verification-e5fa0b46/runs.json` | None | Yes |

## The five conclusions

1. **Scientific correctness: PASS WITH NOTES** (owner-accepted). The independent consolidated review accepts the final candidate, establishes the validity of every reused conclusion, and finds the retirement complete and correct, including cross-document equivalence across papers, chapters and FULL mirrors. Notes N-A to N-E stand with their justifications.
2. **Mechanical correctness: PASS.** Every mandatory §32.6 check exits 0 at H, including item2i_check and `--simulate`, which failed at 47ab8c0d and d2c8d803. All 37 negative controls are rejected for their intended reason, and every paired positive passes, PC-5 included. Two independent item2i_check runs agree on every entry and on the clause (f) set. Evaluator acceptance (item2i_check `e5f99ef6…`, ACCEPT at 4620565c) is distinct from its application to this candidate (exit 0 at e5fa0b46).
3. **Reconciliation completeness: PASS.** All 258 drift entries have a justified disposition, none open: 158 moved, 12 re-cut, 4 same bytes with the line changed, 4 withdrawn, 80 added. The 255 entries of d2c8d803 are all present; the three new ones are D485–D487.
4. **Evidence integrity: PASS.**
   - Every result is bound to the exact pins above, and each preserved copy carries its original and copy sha256.
   - The superseded candidates' failures are preserved without reinterpretation: the original scientific delta FAIL; the 12ee265f re-review FAIL; at 47ab8c0d, delta FAIL (F1), item 2 (ii) FAIL (D-1) and two failed checks; at d2c8d803, delta FAIL (G1), item 2 (ii) FAIL (D-2) and two failed checks (`mechanical-verification-d2c8d803/`); the n1 REVISE and the item2i REJECT verdicts; and the joint review's plan REJECT.
   - Limitation: X and the simulated F are reconstructions; F is not designated. Lean and CI, and the findings and history audit at landing (G1 item 5), belong to the stages after G2 and have not been run.
5. **Instruction compliance: deviations disclosed.**
   - Executed deletion 1: the item2i_check writer ran `rm -rf __pycache__` in its own worktree, against "delete nothing". No evidence was lost.
   - Executed deletion 2: the 458-record pin writer deleted its scratch copy `out/pc-plan.py`, against "delete nothing". No evidence was lost.
   - Refused attempt, not a deletion: the Q13 reviewer's `rm -f /dev/null` was refused by the permission system; nothing was deleted.
   - §A.49 stop on #1639 (the connector stripped the footer): halted and recorded; owner disposition Q9.
   - The five extra fixes: independently found to involve no deviation. Fixes 2, 4 and 5 are authorized (G1 item 3, Q15); fixes 1 and 3 are drafting records outside the amendment (`g1-item3-extra-fixes-e5fa0b46.md`).
   - Owner disposition: Q10 recorded the two executed deletions as violations but did not dispose of them. Their consequences are resolved and they do not bear on any G2 requirement. An explicit owner disposition of both, in the G2 decision, is recommended to close them; it is not a readiness condition.

## Deferred, tracked, not G2 conditions

- The N2 Issue (including ch03:34), pending restoration of connector Issue creation.
- S1–S3, and the S2 additions to #1639's scope.
- #1468's own delta note (N3).
- #1638 cleanup after retirement.

## Standing restrictions

The original verification tool (#1577) and connector Issue creation remain suspended. #1640 is deferred and untouched. Freeze, trials, retirement execution and merging remain unauthorized.
