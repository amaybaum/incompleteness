# REV-IV (#1741): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds the frozen plan (`PLAN.md`), the result (`RESULT.md`), the trace (`TRACE.md`), the recommendation state (`RECOMMENDATION.md`), the Lean file `lean/RevIV.lean` with its output, the trace, row-table, decision and review files under `comp/`, and the premise and result reviews (`REVIEW-PREMISE.md`, `REVIEW.md`, provenance in `REVIEW-PROVENANCE.md`).

Result. A trace of the corpus's statements that bear on bijectivity of the update (G) and a row table of 264 row-directions, each classed by what its strongest proof needs: no row is class A or A_X; the observational rows M15 and MT-rung6 force G0 under the owner's reading (b); `comp/rev4_decide.out` renders, over green controls, `OUTCOME: INCOMPLETE`, naming three U rows (MX-sel, GR-BD, DEP-R24-RIGID) and the three Layer-0 parts. New kernel results: routed readback (I1, I2) needs a return of the rooted map after the routed index, not G or W2s, and W4 with FI∞ does not suffice for a prior that is not of full support (`kc4_countermodel`); indivisibility forces a readback gap below the indivisibility horizon with no condition on the update (M13). This outcome stays as rendered. REV-IV-C completes the three U rows and the Layer-0 parts, and for the outcome its rendering supersedes `RECOMMENDATION.md`.

Scope. Finite carriers for every kernel statement. The record proposes no edit; it decides no retirement of item (iii), which the owner decided separately (#914 comment 7493547671). No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed.

## 2. Verification status

| Result | Evidence layer | Independently reviewed |
|-|-|-|
| `lean/RevIV.lean` (K-C4, K-W, K-EQ, P1, W-T; `RESULT.md` §2) | kernel-checked: compiled by the record's recipe, not built by CI | yes: the result reviewer reproduced the Lean rebuild (`REVIEW.md`, cycle 1) |
| The trace (`comp/trace_assign.tsv`, `TRACE.md`) | mechanical hit list with hand assignment; T5 sample checks | yes: T5 failed at two samples and passed after the corrections of §12 (cycles 1–3) |
| Row classes (264 row-directions) | kernel witnesses where named; otherwise paper or reading, per the layer field of `comp/rows.tsv`; rows resting on REV-DEP premises carry `premise:<id>` | yes: premise review (31 premises: 28 validated, 3 validated narrower) and result review (`classes ACCEPT`) |
| The decision script and its 29 test cases | exact computation over the committed inputs | yes: corrections accepted in cycles 2 and 3 |
| M15 and MT-rung6 | reading (b), the owner's ruling at #914 comment 7487438236; reading (a) is a conditional theorem resting on REV-OBS §5.3's reviewed paper step | yes |
| The H6 kernel check of the premise review for non-injective completions | the premise reviewer's run, not reproduced in this record (Lean line cap) | review evidence only; no row relies on it |

Paper-level derivations stay at the paper layer where they rest on kernel-checked counting results; the review is evidence of review, not independent mathematical verification, and preservation establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4); each obligation stays open until it is resolved.

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|-|-|-|-|-|
| The three U rows and Layer-0 (a)–(c) named by the outcome | U; not passed | classification and assessment | #1741 | REV-IV-C (MX-sel B, GR-BD C at FVB, DEP-R24-RIGID C at IL; Layer-0 a–c ACCEPT), landing in the same merge |
| Sharpness open: M7 at W1; M8 at FI∞ ∧ NR; M11 (H9) at W1; M12 at W2s (FI∞, W4 not addressed); I1 and I2 under the uniform hidden prior; M13's converse under a full-support hidden prior (exhaustive search only); M13 non-permutation ⇒ gap (kernel sharpness open); R3-PI at W4 (no sharpness countermodel) | sufficiency witnessed; sharpness open | a sharpness countermodel or a proof that a weaker condition suffices | #1741 | a kernel countermodel or theorem per row; until then the condition is stated as sufficient, not weakest |
| REV-DEP premises R14, H9, H10, R22, H5, used through the premise review | paper, validated in the premise review | kernel statements | #1741 | kernel theorems, or an owner decision that the reviewed paper layer suffices |
| The premise reviewer's H6 kernel check | review evidence, not reproduced | reproduction in a record | #1741 | a recorded compile of the generalized `HiddenMemory.lean`; no row relies on it |
| M15 and MT-rung6 under reading (a) | conditional theorem | none for reading (b); exact agreement at every horizon is a hypothesis, not an input | #1741 | no further work unless the owner's ruling changes |
| P2a and P2b (§7(b)) | candidates only, with no datum matched | a derivation that they follow from the revised premises and not under (iii), and a matched datum | #1741 | a reviewed derivation and an empirical comparison; nothing is presented as a prediction |
| DEP-H8, DEP-H11p, DEP-H12-4, DEP-R20a, DEP-R24-HIST | classed; no corpus statement | none | #1741 | nothing to propagate |
| T5 failed twice before the corrections of §12 | corrected trace, T5 green at cycle 3 | none | #1741 | recorded as the provenance of the trace used as the site list |
| `lean/RevIV.lean` is not built by CI | kernel, compiled by the record's recipe | a CI build | #1741 | moving the module into `OIBridge` with §A.35's registry update when a manuscript cites it, or a CI step that compiles the record |

## 4. Off-`main` reference trace (§A.42 item 8)

Every commit below is an ancestor of the integration head and becomes reachable from `main` in the integration merge.

| Reference | Claim it is attached to | Class |
|-|-|-|
| REV-FR, REV-MIN, REV-OBS, REV-RED and REV-III records at `6944afc7d96158f105254bc2f5eb9b2617385b59`, `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f`, `cc82efdcbcba86034b88e9763451846feceb9b76`, `2ac7986f765d852fc538364405b8f24c578d58f9`, `fe4e53e90633245e411da68fa297e9e3676cbf92` | witnesses and classes as in `RESULT.md` §10 | support on `main`: they land in the same merge, before this record in the chain |
| `REVIEW-PREMISE.md`, `REVIEW.md` | the classes from premise verdicts (`comp/review_premise.tsv`), P and classes (`comp/review_result.tsv`), T5 (`comp/review_T5.tsv`) | support on `main`: landed in this record |
| `728e5eba956875320ed2a86bcc53c7ae507777d6`, `0c0530a4f7ddee972fb9399925586b3bf93c0281`, `ab1b1393c45092902163d7d266e7a449de2409bd`, `c9db9687c1398a37bf44222075cdf6e8b1502bf3` | the reviewed heads; the commit applying the third cycle's fix | support on `main` at the merge |
| REV-IV-C record at `bb0a0b987ac8f1925809544587ca405870ca3a51` | completion of the U rows and Layer-0 (Standing) | support on `main`: lands in the same merge |
| `3bc7a92607d793196d4be94d2a38f09d34bff0d4`, `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`, REV-DEP at `6555041d15499d4b73f5cf20cab097211e95c652` | the text traced; the `OIBridge` declarations; the REV-DEP premises | support on `main` |
| branch `research/rev-iv-1741-20261207` | execution location | provenance |
| #914 comments 7483443612, 7484157532, 7484392683, 7484828933; #1741 comment 7484850186 | owner direction, rulings, execution authority, freeze (`PLAN.md` carries the plan's text) | provenance |
| #914 comment 7487438236 (`amaybaum`, 2026-12-07T15:44:44Z) | the M15 reading (b), quoted in `RESULT.md` §5 | provenance (authority) |
| #1741 comments 7486922361, 7488436113 | stop report; results post | provenance |
| `7c63e668b77f4af374f3391d4d4f95fdd1a56162` (REV-CORR) | the correction on `main` of the cross-document findings of `RESULT.md` §8 at `papers/Introduction.md`, `book/ch02-substratum.md` and FULL | support on `main` |

No reference is support off `main` once the integration merge lands. The rows of `RESULT.md` §10 that class the predecessors and the review texts as off `main` describe the state before that merge.

## 5. Rationale for preservation

The record is a substantive, nonredundant scoped result: the trace and row table that the manuscript propagation uses as its site list, the new kernel results for I1, I2 and M13, and the historical INCOMPLETE outcome. REV-IV-C reuses 261 lines of its row table, its decision script, review files, trace outputs and Lean module. Preparation follows the owner's approval of the integration plan at #914 comment 7495103686 (`amaybaum`, 2026-12-07T20:26:01Z): "Preserve historical verdicts, including REV-III's circular KEEP and REV-IV's INCOMPLETE. REV-IV-C supplies the final retirement recommendation without rewriting those historical outcomes." The merge needs a separate owner approval naming this record (§A.46 item 8, §A.50 item 1).
