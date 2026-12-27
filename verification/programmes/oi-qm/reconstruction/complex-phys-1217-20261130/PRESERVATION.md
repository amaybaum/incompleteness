# Preservation of the COMPLEX-PHYS result

**Accountable issue.** [#1217][issue]. **Guiding pull request.** [#1683][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, amendment, report and history. This unit decides, on paper, whether a physically meaningful property (reversible oscillation, composition, phase relationships or energy) selects complex structure, keeping mathematical availability apart from physical selection and addressing the null-mode obstruction. [Report][report]

**Goal link (§A.47).** #1217 (Foundational) and NQ1 of #1211, as frozen: a complex structure on the real lift must "cover the null modes, or exclude them on independent grounds", and "a complex structure that is mathematically available is not one derived from OI". Through #914 the unit bears on KF-C and on Main's open kinematics clause.

## Result and evidence layer

The verdict, quoted from REPORT §11: "**Verdict line.** **SELECTED-MODULO** at Λ-C (two sets; three-fold way), under amendment A1."
- SELECTED-MODULO(Σ_EOBS, Λ-C, three-fold way, M = ∅): observability of energy selects complex QT over real and quaternionic QT of every finite N, by a published theorem; eligible at PARTIAL through FP-2.
- SELECTED-MODULO(Σ_COMP, Λ-C, three-fold way, M = {SF}): local tomography with same-theory composition selects complex QT at two qubits by exact counting, "provided a same-theory composite is a single factor (SF)"; eligible at PARTIAL through PK-LOC, FP-3's same-theory clause and FP-2.
- At Λ-L, J_F is available but no frozen candidate selects it. Neither selecting principle is supplied by the present access (CX-EOBS NOT-SUPPLIED; CX-COMP OPEN). "Not a derivation of complex quantum mechanics from OI, and not a no-go" for principles outside the list, sources outside the bound, or extended interfaces. The null-mode obstruction on OI's lift is untouched.

The remaining premises stay explicit and are not adopted: FP-2, FP-3's same-theory clause, SF, RT, AW-CPHYS-1 and AW-CPHYS-2. SF was added to M by result-review nit 1, as the reviewer's own remedy, and the owner confirmed it. Rule 3's unreachability for any finite-dimensional Λ-C set is disclosed in §11 as a property of the reused scores fixed in advance. REPORT §12: "**Gem**", on the four NEW findings; all results are on the consistency axis. REPORT §13 lists what the report does not establish.

**Failed control kept on record.** At E1 (`c83868f2`), K-IMP case FIELD+ (Λ-C) failed as frozen: the failure lies in the frozen case, not in any candidate. REPORT §§1–4 keep the E1 record unchanged. Amendment A1-RESTATES-FIELD-SCOPE, under owner option (a), applies RESTATES-FIELD only where its terms are defined; under it all seven K-IMP cases pass, and an INAPPLICABLE alternative counts as untested, never as excluded. K-REUSE found that EVIDENCE §2 abbreviates the PK-LOC row; the report uses the verbatim text.

Evidence layers: model-written; hand algebra (M-HERE); published theorems confirmed against their text (M-PUB); inputs from COMPLEX-CARRIER-1 on `main`, partially verified and model-reviewed; independent non-author model review. No computation, script or Lean build. Sources not confirmed are not used.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `76ff9eecb22827d4201cdd6116b5a8e07ac6ff39` | `8609f497e90dd6aeeca32e84279229efac7a580f0e02cea5efd39d1de1aa8889` |
| [PLAN.md][plan] | `76ff9eecb22827d4201cdd6116b5a8e07ac6ff39` | `a6108f7857c7bdc23a1f8890bd770010415b43bbbc16524cd0683d21c56fe87a` |
| [amendments/A1-RESTATES-FIELD-SCOPE.md][a1] | `9485a4860bdd20803918108a5fd825219cd8d854` | `3a49a1b55539ff05da5a26f84836e7d3369fba935068ede9721a671c199aae4a` |
| [REPORT.md][report] | `b5cd7e721ba0913ba165770b564e3ecd6688b3a8` | `dfdbd8512e850fc642250000633db4c7d95ac78daa19cde7bf7cbdc4b0b8d91c` |

- Plan rev1 at `b30d7ab6`; rev2 at `76ff9eec`, accepted by the independent non-author plan review.
- REPORT E1 at `c83868f2`, where K-IMP FIELD+ (Λ-C) failed as frozen. [E1 record][e1] Amendment A1 at `962e5304`; targeted independent confirmation with nits; N1–N3 applied at `9485a486`.
- E2 at `dde8b336`. The independent result review returned ACCEPT-WITH-NITS; nits 1–7 are applied at `b5cd7e72`, leaving §§1–4 and the first match unchanged.

The full review texts, from plan rev0 to the result review, are kept in [REVIEWS.md][reviews]. A normal merge commit makes the E1 report, every revision and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| The controls, AV-H, AV-C, the Q-SEL cells, Q-NULL and the four NEW findings | Hand algebra and published theorems confirmed against text, with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1217][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| Cells reused from AOP-KIN; LIN and the §5.1 instability from A5-PHYS | Support on `main` (see the trace), at the standing those records state: independent mathematical verification beyond model review is outstanding for established-claim use. | [#914][i914], [#1049][i1049] | As those records' remediation plans state. K-REUSE needs no re-run, since AOP-KIN landed unchanged. |
| Physical availability in OI of CX-EOBS (Q4 NOT-SUPPLIED) and CX-COMP (Q4 OPEN) | Open at Λ-C. | [#1217][issue] | Separately authorized work; lead L-3 bears on it (#914 rows 6, 8, 9). |
| CX-PHASE's Q1 reading; CX-COMP's full-class cells for spin factors and polytopes; general GPTs beyond BMU-1 to BMU-3 | Undetermined or untested; the first match is unchanged either way. | [#1217][issue] | Separately authorized work. |
| The null-mode obstruction on OI's lift (COMPLEX-CARRIER-1 Proposition 3) | Stands; no candidate removes or handles it. | [#1217][issue] | Separately authorized work. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The drafting snapshot is `dac20314b45e5470e736f2ffa21fc9207cc31bb3`; the branch head merges `main` at `76fe81dd60bdc7a6e7f8fb92a686c03b057d84fb`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| COMPLEX-CARRIER-1 REPORT-r2 | Q-AV inputs, Λ-L cells, Q-NULL, K-OSC and K-NULL | Support on `main`; partially verified, model-reviewed. |
| AOP-KIN r1 at `442fca84dbba22b142744d4e9301a6b4c3053b93` (PR #1678) | Reused scheme and scores: PK-LOC, PK-CONT, PK-SYM, FP-1 to FP-5, CP-SUBS, the I-1 list, E-NET; K-IMP cases IMPORT+ and FIELD−; the eligibility of both selecting sets | Support on `main`, landed by merge `bd7345afef55ce1c358689b2eab59a8e8315c9b1` (#1678). Its EVIDENCE.md, PLAN.md and REPORT.md on `main` are identical to those at `442fca84`; the landing adds only PRESERVATION.md and REVIEWS.md. |
| A5-PHYS rev1.1 at `5990f8fa27616e2d2675bfdc1553d502354bcbe7` (PR #1690) | LIN status on Λ-L cells; §5.1 instability (CX-OSC Q3) | Support on `main`, landed by merge `8d9499a2d54fdf01f966b7bc98b887e5404402bf` (#1690). Its EVIDENCE.md, PLAN.md and REPORT.md on `main` are identical to those at `5990f8fa`; the landing adds only PRESERVATION.md and REVIEWS.md. |
| arXiv:1403.4147v4; arXiv:1005.4870; arXiv:1606.09331 | CX-EOBS, co-premise scores, K-RLOC, the CX-COMP pressure test | External published support, confirmed as REPORT §§4 and 14 state. |
| Plan, amendment and report at their own commits | Controls, cells, verdict and scope | Support carried by this normal merge. |
| [Issue #1217][issue]; owner records on #914 | Authorization, A1, acceptance | Provenance of authority. |
| [Draft PR #1683][pr] and its comments | Review history | Provenance of model review. The files are retained in Git. |

The record's own landing dependency (PLAN OQ-6; REPORT Status) is that this unit "does not land before AOP-KIN's and A5-PHYS's accepted records are on `main`". Both are on `main` at `455796cd6495a6fe5b539d3acd51a4d436d32f20`, through merges `bd7345af` (#1678) and `8d9499a2` (#1690), with their accepted files unchanged, so this dependency is met.

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-11-30. Execution, recorded at #914 at 17:38:24 UTC; quoted verbatim in part. [Execution][exec]

> COMPLEX-PHYS: Preserve its existing landing dependencies.

Acceptance, recorded at #914 at 18:23:50 UTC; quoted verbatim. [Acceptance][accept]

> I explicitly confirm acceptance of COMPLEX-PHYS at `b5cd7e72`, with its SELECTED-MODULO verdict and all previously stated qualifications. Release its lane and pass the accepted findings to BRIDGE-2.

The same record applies the acceptance with the premises FP-2, FP-3's same-theory clause, SF, RT, AW-CPHYS-1 and AW-CPHYS-2 kept explicit and none adopted.

Preparation authorization, owner `amaybaum`, coordinating session, 2026-11-30, recorded on the guiding pull request; quoted verbatim in part. [Preparation][prep]

> Approved. Start preparing the four accepted research PRs in the proposed dependency order.

> * Preserve checkpoint ancestry through merge commits. No squash or rebase.
> * Preserve scientific verdicts, qualifications, procedural deviations and verification classifications.

> Landing these records does not adopt their provisional physical hypotheses into OI.
> Preparation is authorized; merging is not yet authorized.

The merge decision is recorded on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/1217
[i914]: https://github.com/amaybaum/incompleteness/issues/914
[i1049]: https://github.com/amaybaum/incompleteness/issues/1049
[pr]: https://github.com/amaybaum/incompleteness/pull/1683
[reviews]: REVIEWS.md
[e1]: https://github.com/amaybaum/incompleteness/pull/1683#issuecomment-7286781598
[exec]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7286622061
[accept]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7287788745
[prep]: https://github.com/amaybaum/incompleteness/pull/1683#issuecomment-7287943506
[plan]: https://github.com/amaybaum/incompleteness/blob/76ff9eecb22827d4201cdd6116b5a8e07ac6ff39/verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/PLAN.md#L1
[a1]: https://github.com/amaybaum/incompleteness/blob/9485a4860bdd20803918108a5fd825219cd8d854/verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/amendments/A1-RESTATES-FIELD-SCOPE.md#L1
[report]: https://github.com/amaybaum/incompleteness/blob/b5cd7e721ba0913ba165770b564e3ecd6688b3a8/verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/REPORT.md#L1
