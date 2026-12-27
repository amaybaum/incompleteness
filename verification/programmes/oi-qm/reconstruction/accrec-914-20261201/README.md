# O-ACC / O-REC successor under #914 (accrec-914-20261201)

This is a preserved research record under AGENTS.md §A.46 item 8. Its accountable Issue is #914.

The unit asks one question: whether a reversible substratum rule can form a persistent measurement record under finite observation, meaning one retained tick of access followed by a persistent record. It has two parts:
- **Part A** proves three class-level statements on paper.
- **Part B** is one bounded exact computation. In Q = R_{2^16}, with background c = 2^15, a W2 signal arrives from distance 8 and should write into a designed two-site block that is held ready. The run tests whether that write happens at 8 placements fixed before evaluation.

The record establishes no premise and changes no manuscript, Lean module or registry. O-ACC and O-REC are unchanged.

## Files, in reading order

| File | Content |
| --- | --- |
| `QM-ACCREC-AUDIT.md` | Evidence and dependency audit of earlier units |
| `QM-ACCREC-PLAN.md` | The plan: question, definitions D1–D4, hypotheses, Part A statements, Part B data, controls and decision rule. Frozen at `6149ddd155260ecd5bd43c91a400319854969c14` |
| `QM-ACCREC-REVIEW.md` | Independent review of the plan: REJECT, then a re-review ACCEPT WITH NITS |
| `QM-ACCREC-RESULT.md`, `accrec_partb.py`, `accrec_partb_output.json` | First execution (`37f20899`): Part A proofs, and Part B VOID because K1 failed |
| `QM-ACCREC-AM1.md` | Amendment AM1. It replaces the incompatible wire background and signal with UNIV-2's |
| `QM-ACCREC-AM1-REVIEW.md` | Targeted independent check of AM1: ACCEPT WITH NITS |
| `QM-ACCREC-AM1-RESULT.md`, `accrec_partb_am1.py`, `accrec_partb_am1_output.json` | Part B replayed under AM1: NEGATIVE-SCOPED |
| `QM-ACCREC-RESULT-REVIEW.md` | Independent result review (model review): ACCEPT WITH NITS |

## Result and scope

**Part A.** Each statement is proved in one direction only. Part A uses nothing from Part B's data, controls or runs, as shown in AM1 §1, so the VOID is limited to Part B and Part A stands (#914 c.7309633700).
- **S-AFF.** An affine rule has no tick at which correlation on W (R1) and register attribution (DS) both hold. This is exact algebra.
- **S-COPY.** Take copy-form bijections whose fibres preserve the measure class of product Haar; R_q is one of them. Under a prior equivalent to product Haar, such a rule holds no exact current-slice record at two consecutive ticks. This rests on O-P2G D1–D2 (`o-p2g-914-20261130/REPORT.md`), which has model review only; its independent verification is outstanding.
- **S-THR.** In RZ at amplitude 1, a site that agrees between two runs can only start to differ if one run has a neighbour sum with |s| ≥ 2. This follows from UNIV-1 Lemma 2.1, one direction.

**Part B, first execution (`37f20899`): VOID.** The frozen data asked for two things at once: exactly UNIV-1's W2 background, and the mirror image of UNIV-1's signal. No configuration satisfies both, because the mirror image belongs to the opposite-chirality background (proof in `QM-ACCREC-RESULT.md` §4). K1 therefore failed at t₀, and no placement was scored. That result and its failed control are preserved unchanged.

**AM1.** The amendment replaces only the wire background and the signal. Both are quoted verbatim from UNIV-2 on `main`, and together they form UNIV-2's K0 configuration exactly. The question, definitions, placements, controls, budgets and decision rule are unchanged.

**Part B under AM1: NEGATIVE-SCOPED, over green controls.** All five controls returned their known answers: K1, K2, C-PASS, C-TRANS and C-NULL. Two placements were READY (δ = 2, k = 1 and 2), matching AM1's disclosed prediction. Both scored as CARRIER-RETAINED with the DESTRUCTIVE flag:
- R1 holds;
- R2 fails in the window [t₀+73, t₀+97];
- Departure fails;
- the wire keeps a residue.

The verdict, verbatim:

> No ready listed placement gives a persistent record in Q at c. This is a negative for the listed data only; it is not an obstruction for R_q or for nonlinear rules.

**Findings on the scoring.** These are recorded as findings; nothing was repaired.
- **The DESTRUCTIVE flag cannot tell a destroyed block from a rewritten one.** The script sets the flag when the b = 1 block differs from its own reference orbit at any tick. At a READY placement the b = 0 block equals that orbit at every tick. So any block difference between the two runs sets the flag, including the difference R2 needs. In the implementation WRITE-HOLD therefore implies DESTRUCTIVE, and the plan's STATE-CHANGE label can never be reached. The flag says the block was written. It does not say the block left every quiescent orbit. This can be read from `accrec_partb_am1.py` (the `orb` / `DESTRUCTIVE` lines against the readiness precondition).
- **The frozen criteria are strict in three ways** (`QM-ACCREC-AM1-RESULT.md` §5):
  - (F1) Contact and Departure count every difference near W, so a persistent junction residue alone forces CARRIER-RETAINED.
  - (F2) The window is anchored at the end of contact. Here contact reaches the cap, so R2 is measured only after t₀+72.
  - (F3) R2 asks for a difference on the current slice at every tick.

  In addition, procedural check P4 did not cover the two scored runs (F4), and the per-site diagnostics were not recorded (F5).
- Four passages of `QM-ACCREC-AM1-RESULT.md` are narrowed to match the DESTRUCTIVE-flag finding: the flag row of §3.2, the second bullet of §4, F3 in §5, and the assessment in §5. They now say the block was changed, not that it left its orbit; that the flag does not decide whether the block was rewritten to the negated state, which the diagnostic D1/D2 addresses; and that the lack of a held record rests on R2's failure alone. The flag values and the verdict are unchanged.
- None of these findings changes the verdict. The negative holds for the frozen criteria and the listed data only.

## Verification status per claim (§A.46 item 4)

| Claim | Evidence level | Independent non-author review |
| --- | --- | --- |
| Plan and audit | Paper | Yes: `QM-ACCREC-REVIEW.md` (REJECT; re-review ACCEPT WITH NITS) |
| S-AFF, S-THR | Paper proofs ([P-here]) | Yes: `QM-ACCREC-RESULT-REVIEW.md` (model review; independent mathematical verification beyond model review outstanding, §A.46 item 8) |
| S-COPY | Paper hypothesis check, resting on O-P2G (model review only) | Paper part: Yes: `QM-ACCREC-RESULT-REVIEW.md` (model review; independent mathematical verification beyond model review outstanding, §A.46 item 8). O-P2G's own independent verification is outstanding |
| VOID of the first execution, and the chirality obstruction | Exact computation plus a paper proof | Yes: `QM-ACCREC-RESULT-REVIEW.md` (model review; independent mathematical verification beyond model review outstanding, §A.46 item 8) |
| AM1 (its data and its readiness prediction) | Paper | Yes: `QM-ACCREC-AM1-REVIEW.md`, ACCEPT WITH NITS. The nits were applied by the author and confirmed by `QM-ACCREC-RESULT-REVIEW.md` |
| NEGATIVE-SCOPED and the readiness table under AM1 | Exact computation, replay-matched | Yes: `QM-ACCREC-RESULT-REVIEW.md` (model review; independent mathematical verification beyond model review outstanding, §A.46 item 8) |
| The DESTRUCTIVE-flag finding, F1–F5 | Reading of the script and output | Yes: `QM-ACCREC-RESULT-REVIEW.md` (model review; independent mathematical verification beyond model review outstanding, §A.46 item 8) |

**Exact computations (§A.42 item 1).** Run each command in this directory with Python 3, standard library only:
- `python3 -I accrec_partb.py accrec_partb_output.json`
  - script SHA-256 `87c9569f1c37831c52b20fa600f9d2e36c2a738ca01278d6de13f4a6342ee8ab`
  - expected output SHA-256 `e9b00645a0514fad1eb729f79a979dbba7d24d58f6214f92b0370ec7d8eeae46`
- `python3 -I accrec_partb_am1.py accrec_partb_am1_output.json`
  - script SHA-256 `abf1b00035ffa7f6b68401d36d32ab4807b000c55802b4e1c516aaaead1609bf`
  - expected output SHA-256 `2212c7d928123ab172499848c2209b7675ccc5b1031f136743938f44b90b5c39`

Each output was reproduced byte for byte by a second run.

## Remediation plan for open gaps (§A.46 item 4)

All open gaps are accountable to #914. A remediation plan authorizes no work.

| Gap | Current evidence | Missing verification | What resolves it |
| --- | --- | --- | --- |
| Result review of Part A and of both Part B results | **Closed.** `QM-ACCREC-RESULT-REVIEW.md`, ACCEPT WITH NITS (model review) | Independent mathematical verification beyond model review (§A.46 item 8) | Closed for the review requirement of plan §9 and §A.46 item 8; the S-COPY row below stays open |
| S-COPY's dependence on O-P2G | O-P2G model-reviewed | Independent verification of O-P2G D1–D2 | That verification. If it fails, S-COPY is narrowed or withdrawn |
| Failure mechanism at the READY placements: was the block destroyed or rewritten? (DESTRUCTIVE flag, F1–F5) | Clause booleans only | Per-site and per-tick diagnostics, and P4 on the scored runs | The diagnostic (#914 c.7310849591). D1, a re-observation of the two READY runs, and D2, a paper analysis of the mechanism, are approved after independent acceptance of the diagnostic plan. D3, one pre-fixed alternative register, is deferred until D2 identifies the mechanism. The NEGATIVE-SCOPED verdict is preserved whatever they show |
| H-RDY (designed ready block; pin cost at least 64 bits, plus H-BG and the wire) | Satisfied at 2 of 8 placements under AM1 (exact) | Necessity, justification, and derivation or elimination | Untested here. Sourcing belongs to O-RDY and #866. H-RDY remains a named provisional hypothesis and is not adopted |
| H-RDY-AP (an anti-phase register at the same sites, posited for D3) | Hand expectation only | Everything. It is not run | Kept as a provisional candidate and not adopted as a physical premise (c.7310849591). It is tested only if D3 is approved |
| O-ACC, O-REC | Unchanged | — | Not moved by any outcome of this unit (plan §6) |

## Preservation rationale and authorizations

**Why the record is preserved.** It contains three things that are not redundant:
- a negative over green controls for a travelling carrier writing into a held block in Q, scoped to the listed data;
- a documented calibration failure and the amendment that corrected it;
- three one-direction paper statements, together with scoring findings that bear on any later write test in Q.

The planned diagnostic (D1, D2) needs these files on `main`.

**Owner authorizations** (`amaybaum`, quoted from #914):
- **c.7307357374 (2026-12-01T09:53:30Z):** "Proceed with the O-ACC/O-REC successor plan, including paper-only drafting and one independent review before my freeze decision." … "Minimize verification and procedural complexity. No manuscript changes, new verification machinery or experiments are authorized at this stage."
- **c.7309075191 (2026-12-01T11:02:08Z):** "Approve freezing the independently reviewed and revised plan, with the following rulings: – OQ-3: Approve Part A and separately authorize Part B's bounded, reproducible exact computation of the 19 deterministic runs. Do not develop general-purpose verification machinery. – OQ-4: Execute under #914 and coordinate with #1032 to avoid duplication. – OQ-2: Accept H-RDY as a named provisional hypothesis under §A.29. Investigate its necessity, sufficiency, physical justification and possible derivation or elimination." "Do not interpret a positive conditional result as establishing O-ACC or O-REC."
- **c.7309633700 (2026-12-01T11:25:54Z):** "Limit the VOID verdict to Part B, provided Part A is mathematically independent of the failed calibration." "Preserve the original failed control and its documented outcome." "Authorize drafting a minimal amendment to the incompatible frozen Part B data. Preserve the scientific question, controls and verdict criteria." "Obtain targeted independent confirmation of the amendment before replaying Part B."
- **c.7310007950 (2026-12-01T11:42:03Z):** "Approve AM1 and the Part B replay, subject to targeted independent confirmation that the amendment corrects the calibration defect without changing the scientific question or verdict criteria." "Preserve the original VOID result and failed control." "Retain Part A's independent results."
- **c.7310849591 (2026-12-01T12:14:25Z):** "Approve D1 and D2 after independent plan acceptance." "Defer D3 until D2 identifies the failure mechanism. Retain H-RDY-AP as a provisional candidate without adopting it as a physical premise." "Prioritize landing the completed O-ACC/O-REC research record on main, subject to the existing review and merge requirements." "Preserve the original NEGATIVE-SCOPED verdict."

Each comment records the owner's confirmation, given in the coordinating session on 2026-12-01.

## Off-`main` references (§A.42 item 8)

The unit's commits `6149ddd1`, `37f20899`, `dcd980c2`, `8cd56490` and `cdc695d6` all lie on the unit's branch, which ends at `cdc695d6`. They become reachable from `main` once this record lands by a merge commit. A squash or rebase landing would leave the claims that cite them (the frozen plan, the execution, and the script at `8cd56490`) without support on `main`.

| Reference | Used by | Classification |
| --- | --- | --- |
| #914 c.7307357374, c.7309075191, c.7309633700, c.7310007950, c.7310849591 | Authorization, scope and method | Provenance (owner records), quoted above |
| #914 c.6566997020 (D-07(a), K-8, K-16) | Plan D1–D2, the RR-AVAILABLE label | Provenance. The rulings are quoted in the plan with author and time |
| #914 c.6563412926, c.6563413141, c.6563978459; #1032 body | Obligation text and the #1032 mapping (audit, plan §10) | Provenance. No claim uses their content as support |
| #914 c.6941836991 | Earlier unit's hard stop (audit, plan OQ-2) | Provenance (a relayed comment) |
| COMP-2, `0cb7eab1` (branch `research/comp2-1220-20261130`, not on `main`) | Context for S-AFF and S-THR | Provenance. Both statements are proved in `QM-ACCREC-RESULT.md` without it. The audit's §2 rows that summarize off-`main` records are labelled [off], and no result uses them |
| STRING-2, `0f882924` (branch `research/string2-1556-20261130`, not on `main`) | Context in the audit | Provenance. Not used as a premise |
| PR and Issue numbers of earlier units (#1357, #1653, #1650, #1023, #1425, #1417, #1432, #1444, #1691, #1682, #1681) | Audit §2–§3 | Support on `main`, through each unit's record path cited in the audit (`o-acc-native-record-20261117`, `o-acc2-914-20261130`, `o-p2g-914-20261130`, `measurement-record-formation`, `deliver-1-20261119`, `prep-regress-1-20261119`, `univ-1-20261119`, `univ-2-20261120`, `a5-feas-1049-20261130`, `aop-interface-2-914-20261130`, `bridge2-1211-20261130`, `o-ret-routes-20261103`). The numbers themselves are provenance |
| #1377, #1186, #1177, and the source screens | Audit §2 background on where earlier routes stopped | Provenance. No claim of this unit uses their content |
| #866, #873, #1049, #1062, #1211, #1220, #1556, #1694, #1032 | Coordination boundaries (audit §4, plan §10) | Provenance |
| PR #1696; branch `research/accrec-914-20261201` | Where the unit was drafted and reviewed | Provenance |
| Diagnostic plan `QM-ACCREC-DIAG-PLAN.md` at `b55fe292` (not in this landing) | Remediation row only | Provenance. The DESTRUCTIVE-flag finding stated here rests on `accrec_partb_am1.py`, which is on `main` once this lands |
| UNIV-2 blobs `bb582df0`, `966474fa`, and base `29e3f44b` | AM1 data | Support on `main` |
