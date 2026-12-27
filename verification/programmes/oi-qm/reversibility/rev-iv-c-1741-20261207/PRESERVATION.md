# REV-IV-C (#1741): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds the frozen plan (`PLAN.md`), the result (`RESULT.md`), the Lean file `lean/RevIVC.lean` with its output, the row table, decision-script copy, enumerations, screen and review files under `comp/`, and the independent result review (`REVIEW.md`, provenance in `REVIEW-PROVENANCE.md`).

Result. The three U rows of REV-IV are classed: MX-sel (Main §3.3, Remark on the selection of the identification) B, need G; GR-BD (GR boundary-only lemma) C at FVB, an off-menu condition strictly between G and G0; DEP-R24-RIGID (`ObservableRigidity`) C at IL, measure preservation, with the compact-orbit hypothesis kept. Layer-0 (a), (b) and (c) carry the reviewer's ACCEPT. Over green controls the decision script renders `OUTCOME: RECOMMEND-RETIRE`, a recommendation resting on a pure removal with the empirical-content accounting of `RESULT.md` §5(b) in place of an independent prediction. The completed table has 264 row-directions: A 0, A_X 0, B 42, C 28, D 192, O 2, U 0.

Scope. Finite carriers for MX-sel and GR-BD; DEP-R24-RIGID on a measurable carrier with the original theorems' other hypotheses. The recommendation retires no posit; the owner approved retirement of item (iii) separately (#914 comment 7493547671). No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed. REV-IV's INCOMPLETE outcome is not rewritten: this record supplies the outcome on the completed table.

## 2. Verification status

| Result | Evidence layer | Independently reviewed |
|-|-|-|
| MX-sel: `mxData_eq_iff`, K-MX1 (both directions), the Remark's iff (one theorem per direction), `mx_spec_bijective`, `mx2_support`, `mx_countermodel` | kernel-checked: compiled by the record's recipe, not built by CI | yes (`REVIEW.md`) |
| MX-sel enumeration (E+) and independent brute force (E×) | exhaustive exact computation in integer arithmetic | yes |
| GR-BD: `bd_count_of_fvb` (counting form of bound (b)), `fvb_of_injective`, `bd_fvb_model`, `bd1_countermodel`, `bd2_countermodel` | kernel-checked | yes |
| GR-BD: bound (b) in ℓ¹ form from the counting bound | paper: the averaging over the uniform hidden prior, unchanged from GR | yes, checked by the reviewer; it stays a paper derivation |
| DEP-R24-RIGID: the three forward theorems, the specializations, `rigid_model`, `rigid_g0_countermodel` (positivity, `|V| = 2`, failure of measure preservation and of near-returns) | kernel-checked | yes |
| DEP-R24-RIGID: the compactness hypothesis for `rigid_g0_countermodel`; the infinite-carrier control of §3 | paper | yes, checked by the reviewer; not kernel-checked |
| The (W) screen of the RIGID sections | mechanical screen (`comp/rigid_screen.py`) | yes |
| Layer-0 (a), (b), (c) and the rendering | the writer's assessment, the reviewer's verdicts in `comp/review_result.tsv`, and the decision-script copy (five changes to REV-IV's script, diff recorded) | yes |

The classes are mathematical results about the stated conditions; none adds physical justification or empirical support for FVB or IL. Paper-level steps are not raised to the kernel layer because the counting results they average are kernel-checked. The review is evidence of review, not independent mathematical verification, and preservation establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4); each obligation stays open until it is resolved.

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|-|-|-|-|-|
| GR-BD's ℓ¹ averaging step | reviewed paper derivation | kernel statement of bound (b) in ℓ¹ form | #1741 | a kernel theorem, or an owner decision that the reviewed paper layer suffices |
| RIGID's compactness hypothesis for the G0 countermodel, and the infinite-carrier control | reviewed paper | a formalization in which the hypothesis can be stated for a map that is not measure-preserving; a kernel form of the control | #1741 | a kernel statement |
| `lean/RevIVC.lean` is not built by CI | kernel, compiled by the record's recipe | a CI build | #1741 | moving the declarations into `OIBridge` with §A.35's registry update when a manuscript cites them, or a CI step that compiles the record |
| Classes resting on REV-IV's review and premise texts | reviewed; texts landed in REV-IV's record | none beyond REV-IV's remediation plan | #1741 | REV-IV, landing in the same merge |
| P2a and P2b (§5(b)(v)) | candidates only, with no datum matched | a derivation and a matched datum | #1741 | as in REV-IV's remediation plan; nothing is presented as a prediction |
| Owner questions of §8 | decided at #914 comment 7493547671: the (viii) clause stated conditionally on bijectivity; FVB in place of global injectivity in the GR lemma; retirement of item (iii) approved | the manuscript changes | #1741 | the manuscript propagation under its own approval |

## 4. Off-`main` reference trace (§A.42 item 8)

Every commit below is an ancestor of the integration head and becomes reachable from `main` in the integration merge.

| Reference | Claim it is attached to | Class |
|-|-|-|
| REV-IV record at `c9db9687c1398a37bf44222075cdf6e8b1502bf3` | `comp/rows.tsv` (261 lines reused), the decision script, the review files, the trace outputs, `RevIV.lean`, the classes, menu, decision rule and Layer-0 text | support on `main`: lands in the same merge, before this record in the chain |
| REV-FR, REV-MIN, REV-OBS, REV-RED, REV-III records (`6944afc7…`, `98fe7c7e…`, `cc82efdc…`, `2ac7986f…`, `fe4e53e9…`) | imported definitions; REV-IV's classes and controls | support on `main`: they land in the same merge |
| REV-IV's premise and result review texts | `P` and `classes` in `comp/review_result.tsv`; `premise:R24-RIGID` | support on `main`: `REVIEW-PREMISE.md` and `REVIEW.md` in REV-IV's record |
| This unit's review text | `classes-U`, `layer0-a`, `layer0-b`, `layer0-c`; the (W) rows; the reading of `rigid_g0_countermodel` | support on `main`: `REVIEW.md`, landed in this record |
| `4678b93c13b48a8b18c0fec1f6641209379b09bd`, `77e653ff1d9b36fd85ed2cd425da1972fa570120`, `2fbec1153bda74ac66d2540e8b464c424b2d6411` | the reviewed heads; the commit recording `layer0-b`, at which `comp/rev4c_decide.out` was rendered | support on `main` at the merge |
| `3bc7a92607d793196d4be94d2a38f09d34bff0d4`, `71d084bbc1d8443720f2d7053e5b380eecebf364`, `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`, REV-DEP at `6555041d15499d4b73f5cf20cab097211e95c652` | the text of the three sites; `ObservableRigidity` and the lemmas reused; menu definitions | support on `main` |
| branch `research/rev-iv-c-1741-20261207` | execution location | provenance |
| #914 comment 7491298943; #1741 comment 7491371557 | freeze, execution, option (b), script copy, reviewer; quoted in Standing | provenance (authority) |
| #914 comments 7489559802, 7489646124, 7484157532, 7484392683 | the plan's authority and Layer-0 rulings, quoted in `PLAN.md` | provenance |
| #914 comment 7493547671 | the owner's decisions on the §8 questions | provenance (authority) |

No reference is support off `main` once the integration merge lands. The rows of `RESULT.md` §10 that class REV-IV, the predecessors and the review texts as off `main` describe the state before that merge.

## 5. Rationale for preservation

The record is a substantive, nonredundant scoped result: the classification of the three rows REV-IV left open, with new kernel results (MX-sel needs G; GR-BD needs only FVB; the `ObservableRigidity` theorems need only measure preservation), the completed row table and the Layer-0 assessment on which the owner's retirement decision and the manuscript propagation rest. Preparation follows the owner's approval of the integration plan at #914 comment 7495103686 (`amaybaum`, 2026-12-07T20:26:01Z): "REV-IV-C supplies the final retirement recommendation without rewriting those historical outcomes." The merge needs a separate owner approval naming this record (§A.46 item 8, §A.50 item 1).
