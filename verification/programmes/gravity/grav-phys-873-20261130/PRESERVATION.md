# Preservation of the GRAV-PHYS result

**Accountable issues.** [#873][i873] and [#1245][i1245]. **Guiding pull request.** [#1685][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, checkpoints, verdict and addendum. This unit decides, on paper, whether any of four analysed principles fixes the source-side energy reference (G-REF) or a deep-to-boundary influence bound (G-BD) without upstream import, and, if none does, which inputs would decide them. [Verdict][verdict] · [Addendum][addendum]

**Goal link (§A.47).** #1245 (High, owner-ranked) and #873 (High, provisional), as frozen in PLAN §6: a reproducible statement of which inputs (LAT-EXP, Q-P3, MIX-ROUTE, the boundary-capacity conditions) decide the energy reference and the deep-to-boundary bound.

## Result and evidence layer

The headlines, quoted from VERDICT-S5: "**Headline G-REF: OPEN-STEP.**" and "**Headline G-BD: OPEN-STEP + NO-CONSUMER.**" Each verdict carries decision N (E3 is not used) and the boundary-capacity dependency, and concerns the principles in PLAN §2, at the drafting snapshot, under the named conditions. In the owner's words (#914 c.7286622061): "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility."

Demonstrated within the targets, as VERDICT-S5 §§1–2 state them: the value of λ is NO-SELECTION for every value of LAT-EXP in (i)–(iii), and (iv) is not tested; H-EQ is negative in every Q-P3 branch (REJECTED-EMPIRICAL if no real E exists, which is not a claim that the framework predicts Λ = 0 overall; REFORMULATION if E exists); H-NULL, H-EP and H-BI are NO-SELECTION; the uniform law is REJECTED; product laws above the threshold p_min ≤ (31/K)·ln(1/(1−δ)) are REJECTED; H-CONE-EM and H-BX are REJECTED. "Productivity test (§A.31): met, through the fork finding alone." The fork finding is NEW (conditional); the other two NEW findings keep their §A.31 classes but do not meet the frozen test's wording.

**Scope of two rejections.** The rejections of the uniform law and of H-CONE-EM rest on GR:128's linear criterion and on the linear update at Main:298, and hold for the exact linear rule only. PLAN and CHECKPOINT-S3 state this scope; the label lines of VERDICT-S5 do not repeat it. The headlines (G-REF: OPEN-STEP; G-BD: OPEN-STEP + NO-CONSUMER) are unaffected. This scope statement follows the independent review of the A5 dependency audit (#1049) and was approved by the owner as a clarification that changes no accepted conclusion.

Kept on record as stated: the four coordinator readings disclosed to the result reviewer (VERDICT-S5, "Readings disclosed"), and the departures from the plan's preregistered expectations (VERDICT-S5 §3), the plan staying frozen at `7e581335`.

**Addendum.** ADDENDUM-SUBCAP replaces the open SUB-CAP dependency by SUBSTATE-1's conditional conclusions (RESULT §3), by reading only. "No label and no headline changes." Finite boundary entropy is not established, the gravitational investigation is not reopened, and H2, H4 and the finite-partition condition are named conditions only. The addendum was authorized at #1014 c.7287618500 and was not separately reviewed.

Evidence layers: model-written; paper derivation and hand algebra [EA-here], each hand-checked correct by the independent result review; literature at the levels confirmed in CHECKPOINT-S2 (CK-C); kernel statements read on `main`; independent non-author model review. No computation and no Lean build. No premise is adopted.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `7e581335b93eb2a964f0b96b523cfa94b9719e98` | `635d2be9dc94f394db985c7225d0be19843ce80fd445a56b8a8fb4c68f79da05` |
| [PLAN.md][plan] | `7e581335b93eb2a964f0b96b523cfa94b9719e98` | `96162bd0845a0ba3a6acd8e93e48bef9c190bec7e5d85657e53eda1410408621` |
| CHECKPOINT-S2.md | `d8a0e52ad413a647c1a5f0595a9cbf80db4a39b8` | `0a3a8a0c9a8234289861a7eb5495acea3eda399bad3a8e2afc5a931acd28eac7` |
| CHECKPOINT-S3.md | `ed388f2fece97672a095b3f3e343c803295490c2` | `ad49bed3e6fa4aaa3db1aaca52970d73c97bd32732f8f8db4a729b09b9e617dd` |
| CHECKPOINT-S4.md | `17cef481ef5930a597e684f9b12191bddcf55ccb` | `1a7cce25aa2d1aaa5e483d61b484643400ce0cdec76d120953585969ce855b08` |
| [VERDICT-S5.md][verdict] | `17cef481ef5930a597e684f9b12191bddcf55ccb` | `600313086fcfde224b8f2cdb5a005c075b46f7fb90e1d1884519b0ab40ff825c` |
| [amendments/ADDENDUM-SUBCAP.md][addendum] | `b35d62a91d30c651d51874eed994b4d8027d4ca3` | `9d0ac9f10db7f6dbe8eda0e0b09da610a32c31b5294c05c597c5ca1d11415d94` |

- Plan rev1 at `c5ed179a`; rev2 at `7e581335` accepted by the independent non-author plan reviewer, ACCEPT-WITH-NITS. [Plan review][planrev]
- S2 at `d8a0e52a`; S3 at `ed388f2f` (every control GREEN); S4 at `47b877a6`; VERDICT-S5 at `a7296bc9`.
- S6: the independent result review of `a7296bc9` returned ACCEPT-WITH-NITS. Nits N1–N5 are wording only and are applied at `17cef481`, which changes no label or headline. [Result review][resrev]
- Owner acceptance at `17cef481`; then the addendum at `b35d62a9`.

The full review texts, from plan rev0 to S6, are kept in [REVIEWS.md][reviews]. A normal merge commit makes the evidence review, the plan, the checkpoints, the verdict, the addendum and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| The fork (w = k/3; λ′g under U), H-EQ conservation, C-ZERO, the product-law threshold, the S3 controls and D-IMP | Paper derivations with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#873][i873], [#1245][i1245] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| LAT-EXP (the lattice–expansion relation) | Named open input. | [#873][i873], [#1245][i1245] | LAT-EXP, planning only (#873 c.7287260174). |
| A real additive invariant beyond N for the exact rule | Open (VERDICT-S5 §4). | [#873][i873] | ENERGY-INV, planning only (#873 c.7287260174). |
| Q-P3 (a real additive conserved E for the rounded rule) | Planning-only lane. | [#873][i873] | Separately authorized work. |
| The pushforward (Markov) condition; deep-law selection | Open; not settled by hand. | [#1245][i1245] | Separately authorized work. |
| Conditions (a) or (b) for a deep-sector temperature (addendum) | Neither is established. | [#1014][i1014] | As SUBSTATE-1's record states. |
| L10 (measure-form H-BD); E3 | L10 open; E3 closed under decision N. | [#1245][i1245] | Separately authorized work; an owner decision for E3. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The drafting snapshot is `dac20314b45e5470e736f2ffa21fc9207cc31bb3`; the branch head merges `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`, at which no cited line moved (ADDENDUM §5).

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| SM, Main, GR and Substratum lines; the H-BD derive record and its collar restatement `a063286f`; P7B; the kernel declarations cited in CHECKPOINT-S2 | Every derivation in S4; NO-CONSUMER; the slope route | Support on `main`. |
| SUBSTATE-1 RESULT §3 at `e2fbc164faf241989d47dad3eb6b42a0e2486755` (PR #1684) | The conditional conclusions that replace SUB-CAP | Support off `main` until #1684 lands. **This pull request lands no earlier than #1684.** |
| SUBSTATE-1 plan at `778aff64` and `3c1cc1be` | Ownership split | Provenance; reachable from `main` once #1684 lands. |
| G3 `31c181ff`; MIX-PHYS `13929ede`; G3-HCOUNT `95a02691`; G3-OFFDS `9b84dbe9` | Framing, scheduling, the H-BI merge | Provenance; each used item is restated in the plan, and H-EQ rests on SM:122 and Sub:407. |
| F07 and BvB86 | C-REL | External literature at the confirmed levels (CHECKPOINT-S2). |
| Plan, checkpoints, verdict and addendum at their own commits | Derivations, labels, headlines, scope | Support carried by this normal merge. |
| Owner records on #873, #914, #1014 and #1245, including the scoped #1169 lift for GRAV-PHYS only ([#873 c.7285834372][lift]) | Authority, restrictions, acceptance | Provenance of authority. |
| [Draft PR #1685][pr] and its review comments | Review history | Provenance of model review. The files are retained in Git. |

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-11-30, recorded at #873 at 18:03:09 UTC; acceptance quoted verbatim. [Acceptance][accept]

> Accept GRAV-PHYS at `17cef481`, adopt no new premise and release lane 6.

> E3 remains closed under decision N. H-GROW remains excluded, and the general #1169 restriction remains in force.

The addendum, recorded at #1014 at 18:17:04 UTC; quoted verbatim. [Addendum authorization][addauth]

> Proceed with the previously authorized limited addendum. Replace the open boundary-capacity dependency with SUBSTATE-1's actual conditional conclusions. Do not treat finite boundary entropy as established or reopen the gravitational investigation.

Preparation authorization, owner `amaybaum`, coordinating session, 2026-11-30, recorded on the guiding pull request; quoted verbatim in part. [Preparation][prep]

> Approved. Start preparing the four accepted research PRs in the proposed dependency order.

> * Preserve checkpoint ancestry through merge commits. No squash or rebase.
> * Preserve scientific verdicts, qualifications, procedural deviations and verification classifications.

> Landing these records does not adopt their provisional physical hypotheses into OI.
> Preparation is authorized; merging is not yet authorized.

The merge decision is recorded on the guiding pull request when given (§A.46 item 8).

[i873]: https://github.com/amaybaum/incompleteness/issues/873
[i1245]: https://github.com/amaybaum/incompleteness/issues/1245
[i1014]: https://github.com/amaybaum/incompleteness/issues/1014
[pr]: https://github.com/amaybaum/incompleteness/pull/1685
[reviews]: REVIEWS.md
[planrev]: https://github.com/amaybaum/incompleteness/pull/1685#issuecomment-7285906526
[resrev]: https://github.com/amaybaum/incompleteness/pull/1685#issuecomment-7287123774
[lift]: https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7285834372
[accept]: https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7287260174
[addauth]: https://github.com/amaybaum/incompleteness/issues/1014#issuecomment-7287618500
[prep]: https://github.com/amaybaum/incompleteness/pull/1685#issuecomment-7287942439
[plan]: https://github.com/amaybaum/incompleteness/blob/7e581335b93eb2a964f0b96b523cfa94b9719e98/verification/programmes/gravity/grav-phys-873-20261130/PLAN.md#L1
[verdict]: https://github.com/amaybaum/incompleteness/blob/17cef481ef5930a597e684f9b12191bddcf55ccb/verification/programmes/gravity/grav-phys-873-20261130/VERDICT-S5.md#L1
[addendum]: https://github.com/amaybaum/incompleteness/blob/b35d62a91d30c651d51874eed994b4d8027d4ca3/verification/programmes/gravity/grav-phys-873-20261130/amendments/ADDENDUM-SUBCAP.md#L1
