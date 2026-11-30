# Preservation of the AOP-INTERFACE-2 result

**Accountable issue.** [#914][issue]. **Guiding pull request.** [#1682][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, stages, amendment, report and history. For each frozen mechanism, this unit decides the operation sets it induces, their relation to FP-4 and its weakenings, the survival of each frozen selection, and the PLAN §6 labels. [Report][report]

**Goal link (§A.47).** #914, as frozen: F2's extension clause (row 21), row 4, rows 6, 8 and 9, and row 20 with the O-INS, O-REC and O-PHASE rows.

## Result and evidence layer

The labels, quoted from REPORT §1: DIM-1 "**INCONCLUSIVE**"; Σ_MM "**INCONCLUSIVE**"; Σ_CDP "**no label**"; "**Unit label: INCONCLUSIVE.**" The deciding unknown is cell I-9 (Σ_MM, MM-4 group), open at Q-RED R-2 and R-3 and at its import check; C-a(cone) and C-a(sharp) decide the label-4 cells. Every label carries the prepared-input qualifier, C-a, C-b, Q-RED R-2 and R-3, AW-AIF2-1 and the owner's sentence that an unreachable favourable verdict within a bounded plan is not a general physical impossibility.

On FP-4, quoted from REPORT §3: "FP-4 is not a necessary explicit premise of Σ_MM (ELIM); it is derived (DERIV) from Requirement 5′ with measurement mixing, by MM's published Lemma 9. This does not eliminate FP-4's logical content, which is carried by Requirement 5′ with measurement mixing (owner, c.7287408800)." It is a relocation given MM-1 to MM-4, not shown to be a weakening. The corrected W-CONE criterion (F-6, DV-14): for a single-seed orbit under a boundary-transitive or dense-orbit group, W-CONE holds iff the seed vanishes at some boundary point, or, with IM-RAND, iff the seed attains 0 or 1 on the ball. REPORT §3: "**Verdict: not a gem; overall BORDERLINE**". REPORT §11 lists what the report does not establish.

**Superseded statements in S1 to S3.** S1, S2 and S3 stay exactly as committed. Statements in them are corrected in REPORT only, by DV-13 to DV-15, and REPORT governs:
- S2 §2's I-6 "unsharp seed" row, S3's F-6 and S3's C-a are corrected by DV-14 (C-a is split into C-a(cone) and C-a(sharp));
- I-9's import check (b) is reclassified from "passes" to "undetermined" by DV-13;
- F-2's classification NEW and the verdict "gem, thin" are corrected to BORDERLINE and "not a gem" by DV-15.

No S2 or S3 line on these points is current. Control C-PERM failed as frozen at S1; the failure is kept on record and is replaced by C-PERM-a and C-PERM-b under owner-approved amendment A1, which pass. Deviations DV-0 to DV-15 stand as disclosed.

Evidence layers: model-written; paper derivation and hand algebra; published sources confirmed as REPORT §10 records (MM, CDP, Barrett and JH from arXiv; Ozawa and Janotta–Lal through Crossref); kernel statements read at the drafting snapshot; independent non-author model review. No script and no Lean build. No premise is adopted, and specifically not the ball-shaped state space, sharp readout or full directional control.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `9ed622123ee92d417912f29baf67600b3f74b3e9` | `d4ffa1e16607fe0cd2a5248a22e33b0f12cad538ac67a57600d9af11e2ac0785` |
| [PLAN.md][plan] | `9ed622123ee92d417912f29baf67600b3f74b3e9` | `4c6c074f12949f0b2c1cfff4126f2806cc29bca1a1c0b48d380dd8aca9023cbf` |
| S1.md | `967c561e70874a80031c4789cc95fa607ec1ff69` | `20ad4588aeca66e75e50241bdb0bfd7475ad587f3cb27def1547de4935e731ec` |
| [amendments/A1-C-PERM.md][a1] | `7d608d8ceae634b8365128eaceade22cd77bbb08` | `a96e951be043f575dcbd1c31c6b064ff83122013900f1b2884f6827568c381c1` |
| S2.md | `8135ad016c2e997d149a02ee6ffe4c8168fff4ea` | `6edf11db334667011c30a1a4ed473151ee50d65b07e6a9d2a53f9e919aa3d9f5` |
| S3.md | `fea3de90e2925df954a5e5ba4b449ab2bc365dc4` | `dfa76eed46674af7254c4cf62f1c2ef2586a26f872f33f359f5a9de7dfd31781` |
| [REPORT.md][report] | `2b19aad19f3856c5d806ebcc952636399799a1eb` | `283e024e7aa6802ac87dd52b41a740cf9fe5fb790121b2fc67478d1168046a4e` |

- Plan rev2 at `6d733e56`; rev2.1 at `9ed62212`, applying the nits of the targeted re-review (ACCEPT-WITH-NITS).
- S1 at `967c561e`, where C-PERM failed as frozen. Amendment A1 at `6e7941d0`, confirmed by a non-author confirmer, CONFIRMED-WITH-NITS, nits applied at `7d608d8c`. [A1 confirmation][a1conf]
- S2 at `8135ad01`; S3 at `fea3de90`; REPORT at `e89f55c8`.
- The independent result review of `e89f55c8` returned REVISE: R-1 (the W-CONE criterion) and R-2 (F-2 overclaim), with nits N1–N5. The owner accepted the corrections; REPORT r1 at `1a20935a` records them as DV-14 and DV-15.
- The targeted confirmation of r1 returned CONFIRMED-WITH-NITS; its two wording nits are applied at `2b19aad1`, a three-line diff.

The full review texts, from plan rev0 to the confirmation of r1, are kept in [REVIEWS.md][reviews]. A normal merge commit makes the earlier report at `e89f55c8`, every stage and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| The labels, F-1 to F-8, Q-CTRL-1, DV-13 and DV-14 (including the counterexample), C-PERM-a and C-PERM-b | Paper derivations and published theorems confirmed against text, with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| I-9: Q-RED R-2, R-3 and import check (b) | Open. | [#914][issue] | Separately authorized work (leads L-1, L-2). |
| C-a(cone) and C-a(sharp) | Undetermined. | [#914][issue] | Lead L-4. |
| MM's remaining uses of Requirement 5 | Unlocated. | [#914][issue] | Lead L-3. |
| Stated-access phase ambiguity (C-b; OQ-R1) | Open scientific finding. | [#914][issue] | An owner decision on OQ-R1. |
| Physical justification of Requirement 5′ and measurement mixing against FP-4 (L-5; OQ-R2) | Open; motivation scored, not physical justification. | [#914][issue] | An owner decision on OQ-R2. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The drafting snapshot is `dac20314b45e5470e736f2ffa21fc9207cc31bb3`; the branch head merges `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Kernel statements and Main lines at the drafting snapshot (including TransitiveBody.lean:457, :602); the O-ACC2 record; native-source records | Controls, baseline, Q-RED R-1, Q-CTRL, witnesses, uniform qualifier | Support on `main`. |
| AOP-KIN r1 at `442fca84dbba22b142744d4e9301a6b4c3053b93` (PR #1678, open) | Motivation of the unit | Provenance. No definition, member list or verdict is taken from it; Requirement 5's and 5′'s scores are made in S3 from the primary sources. |
| COMP-2 r1 at `1306366a9d0e3052f80250fa3951a03f174b290d` | Marker AW-COMP2-1: read resolution must be stated | Provenance. |
| MM, CDP, Barrett, JH (arXiv); Ozawa, Janotta–Lal | F-1, F-2, F-3 and §0 confirmations | External published support. |
| Plan, A1, S1 to S3 and the report at their own commits, including the report at `e89f55c8` | Proofs, labels, corrections and scope | Support carried by this normal merge. |
| [Issue #914][issue] and the owner records on it | Authorization, scope, A1, corrections, acceptance | Provenance of authority. |
| [Draft PR #1682][pr] and its comments | Review history | Provenance of model review. The files are retained in Git. |

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-11-30. The corrections, recorded at #914 at 18:08:31 UTC; quoted verbatim in part. [Corrections][corr]

> Agreed. Both corrections are scientifically justified. Proceed with the targeted revision and independent re-review.

Acceptance, recorded at #914 at 18:17:07 UTC; quoted verbatim. [Acceptance][accept]

> Accept the result at `2b19aad1`, subject to the targeted independent re-review having confirmed the final corrections. Preserve the distinction between deriving FP-4 from other premises and genuinely eliminating its logical content, together with the corrected measurement-sharpness result. Release its lane after acceptance and pass the accepted findings to APPROX-2 and BRIDGE-2.

The condition is met: the targeted re-review returned CONFIRMED-WITH-NITS, nits applied at `2b19aad1`.

Preparation authorization, owner `amaybaum`, coordinating session, 2026-11-30, recorded on the guiding pull request; quoted verbatim in part. [Preparation][prep]

> Approved. Start preparing the four accepted research PRs in the proposed dependency order.

> * Preserve checkpoint ancestry through merge commits. No squash or rebase.
> * Preserve scientific verdicts, qualifications, procedural deviations and verification classifications.

> Landing these records does not adopt their provisional physical hypotheses into OI.
> Preparation is authorized; merging is not yet authorized.

The merge decision is recorded on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1682
[reviews]: REVIEWS.md
[a1conf]: https://github.com/amaybaum/incompleteness/pull/1682#issuecomment-7286931335
[corr]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7287408800
[accept]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7287619844
[prep]: https://github.com/amaybaum/incompleteness/pull/1682#issuecomment-7287942982
[plan]: https://github.com/amaybaum/incompleteness/blob/9ed622123ee92d417912f29baf67600b3f74b3e9/verification/programmes/oi-qm/reconstruction/aop-interface-2-914-20261130/PLAN.md#L1
[a1]: https://github.com/amaybaum/incompleteness/blob/7d608d8ceae634b8365128eaceade22cd77bbb08/verification/programmes/oi-qm/reconstruction/aop-interface-2-914-20261130/amendments/A1-C-PERM.md#L1
[report]: https://github.com/amaybaum/incompleteness/blob/2b19aad19f3856c5d806ebcc952636399799a1eb/verification/programmes/oi-qm/reconstruction/aop-interface-2-914-20261130/REPORT.md#L1
