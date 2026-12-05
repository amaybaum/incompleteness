# Preservation of the BSM-2 result

**Accountable issue.** [#1059][issue]; related #914. **Guiding pull request.** [#1677][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan and report. The unit asks whether the zero-noise selector H-P4's physical meaning has independent physical support, whether its selection of product Haar is universal over the preregistered noise classes, whether it passes T, what it predicts beyond Haar, and how the selected law relates to record formation. The approximation-programme CK records on `main` (approx2) cite this record at `0ff05200`.

**Goal link (§A.47).** As stated in REPORT: #1059 (Foundational), part (b); #914 ranking item 3. The Born exponent is not addressed.

## Result and evidence layer

REPORT §0: "**Verdict (plan §9, first match): line 7, INCONCLUSIVE.**" Every core class other than NC-A and NC-A′ is INCONCLUSIVE as a class; decided subclasses are UNIVERSAL. Open steps U-B, U-C, U-D1 (q ≥ 5) and U-D2 are named there. Printed beside the line:
- **Q-T: T-FAIL** under both readings (E-int, E-ext), as disclosed in advance.
- **RC-3 fires:** G-2, G-3 and G-5 are CONTESTED.
- **Q-REC-2: DISJOINT-EPOCHS**; **Q-REC-3: ONE-LAW-PLUS-CONDITION** (two-sided reading).
- **Support:** mathematical CONSISTENT-AND-PRODUCTIVE (resting on IP-5 alone, rated a near-restatement in the skepticism pass); **physical ABSENT** overall; empirical OPEN. All 21 controls pass.

REPORT §13: it does not establish that any law is physical or that H-P4 is adopted; universality on any full core class other than NC-A and NC-A′; that a record forms or not; anything about the Born exponent, diffusivity of F or A3.

**Disclosed deviation, kept as stated** (#1059 c.7283687083): the physical-motivation checkpoint before the mathematics was not held as planned.

Evidence layers: model-written; paper argument [P-here], with cited kernel theorems and paper proofs on `main`; standard external results used as named and not read for this unit; independent non-author model review. Cells marked `*` rest on R1-INF, which has model review only. No computation, enumeration or Lean. No premise is adopted. The REPORT's Standing ("an independent result review is required before any use") was written before the result review.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `0680073bc963968ea0eb0c1dec80a2d17bc3c0e9` | `1548ba5aa1a884462815c5ce22971410a559f469721640ca3d394786adee230a` |
| PLAN.md | `0680073bc963968ea0eb0c1dec80a2d17bc3c0e9` | `b80ffd4aad89ec69f6cdc3f7b0f879dc5ef34a31a73b945cc0f2ed11c360c6f3` |
| REPORT.md | `926177857aed3bea4617728f29dec45bdca002d3` | `67427bb7996b152abcf532520a3f5e3a1547827f2103ee5c3d49a0fbf7f1dbfa` |

- Plan rev0 `9e26b9e6`: plan review. Rev1 `cd3c74ab`: delta check REVISE (A1, A2, B, nits). Rev2 `b1b833d0`: accepted with two nits; `0680073b` applies them.
- Report `c670a0f7`: result review REVISE (R1–R3, nits 1–7). Rev1 `28757ff3`: delta check REVISE (R4). Rev2 `0ff05200`: verdict and physical ABSENT unchanged. Rev3 `92617785`: wording narrowed in answer to the review of revision 2; no class or verdict changes.

The reviews of the plan revisions, of report `c670a0f7` and of `28757ff3` are recorded in PLAN, the REPORT's revision notes and the commit messages; their texts are unavailable (not on GitHub; checked: PR #1677 comments, reviews and review comments; #1059; #914; #1169). The independent non-author review of revision 2 (`28757ff3..0ff05200`) and its confirmation of revision 3 (`0ff05200..92617785`) are recorded at [#1677 c.7432470779][rev] (2026-12-05T05:14:02Z): ACCEPT WITH REQUIRED FIXES (wording only), then CONFIRMED. The approximation-programme records on `main` cite revision 2 at `0ff05200`, which this merge also makes reachable. A normal merge commit makes all eight commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Review of revision 2 and confirmation of revision 3 | Recorded: [c.7432470779][rev]. | [#1059][issue] | None. |
| UNIVERSAL subclasses; T-FAIL; Proposition R; the controls | Paper argument with independent model review; independent verification beyond model review is outstanding for established-claim use. | [#1059][issue] | A retained independent non-model proof check. |
| U-B, U-C, U-D1 (q ≥ 5), U-D2; Q-ED; Q-AGE; IP-1 | Open. | [#1059][issue] | Separately authorized work. |
| Cells resting on R1-INF (`*`) | Model review only. | [#1059][issue] | Independent verification of R1-INF. |
| Texts of the earlier reviews (plan revisions; `c670a0f7`, `28757ff3`) | Unavailable; their verdicts are recorded in PLAN, the revision notes and the commit messages. | [#1059][issue] | Retrieval into a review record, or an owner decision. |

## Dependency trace (§A.42 item 8)

The drafting snapshot is `main` at `c5f36e50`; `main` at `e720532a` merges with the branch without conflict and the merge adds only this directory. REPORT §12 carries the record's own trace; each row is confirmed here.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| BSM-1, O-ACC2, NR-1, cenv-screen, R1-INF, `papers/Main.md`, `papers/Substratum.md`, kernel declarations | Controls and cited cells | Support on `main` (R1-INF context only). |
| PLAN and EVIDENCE at `0680073b` | Rules executed | Support carried by this normal merge. |
| RECFORM-2 at `6796a9c3` (PR #1673) | SF-1 | Provenance; re-derived (K-SF1). |
| RECFORM-1 at `9ee5726e` (PR #1662) and RECFORM-2 record criteria | CONFLICT clause 2 | Gap avoided by narrowing: the label is stated for criteria given by strict finite-window inequalities. |
| #914 c.7282165377 (P8⁺) | CONDITIONAL-ON-DIFFUSIVITY labels | Provenance. |
| Owner records #1059 c.7282171743, c.7283687083 | Authority; acceptance | Provenance of authority. |
| Standard external results [O] | As named | External. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, coordinating session, 2026-11-30, recorded at #1059 c.7283687083 (2026-11-30T15:50:39Z); quoted in part:

> All previously stated scientific qualifications and procedural deviations remain recorded. No physical premise is adopted through these acceptances.

The record states: "Accepted: report revision 2 at `0ff05200` … Verdict INCONCLUSIVE; physical support for the selector ABSENT."

Wording fixes, owner `amaybaum`, #914 c.7432401153 (2026-12-05T05:08:30Z); quoted:

> Apply all three required wording fixes to #1677 and obtain targeted reviewer confirmation.

Preparation, owner `amaybaum`, #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation." and "Retain separate approval requirements for merges, closures and manuscript changes."

Landing this record adopts no premise; H-P4 is not adopted. The merge needs a separate recorded owner decision, recorded on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/1059
[pr]: https://github.com/amaybaum/incompleteness/pull/1677
[rev]: https://github.com/amaybaum/incompleteness/pull/1677#issuecomment-7432470779
