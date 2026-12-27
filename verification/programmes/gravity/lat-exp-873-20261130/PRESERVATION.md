# Preservation of the LAT-EXP result

**Accountable issues.** [#873][i873] and [#1245][i1245]. **Guiding pull request.** [#1687][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, checkpoints, verdict and history. On paper, this unit decides whether independently stated physical criteria select a comoving lattice (LE-C), a fixed-spacing lattice (LE-F) or no direct identification (LE-N), and whether these describe different physical realities or different representations of one. GRAV-PHYS named this as its open step LAT-EXP. [Verdict][verdict]

**Goal link (§A.47).** #873 (G-REF) and #1245: decide the lattice–expansion relation, the open step LAT-EXP of GRAV-PHYS Q-R2(a), or name the inputs that would decide it.

## Result and evidence layer

The headline, quoted from VERDICT-S5 §2: "**Headline Q-L1: UNDECIDED{C-DRIFT; Q-L3; metric functional; turnaround}.**" Each verdict carries decision N (E3 is not used) and OQ-1 (a) (every gravitational-mechanism leg is SCOPE-BLOCKED). The verdicts concern LE-C, LE-F and LE-N, the PLAN §4 criteria and the named inputs, at the drafting snapshot.
- Answer to the owner's first question (VERDICT-S5 §1): "**LE-C (comoving) and LE-F (fixed spacing) are physically different realities, not representations of one another**", under L6-a's conditions as corrected in §9 C1. "No difference between LE-C and LE-F is established as detectable with current data, at the levels read." LE-N's distinctness is undecided.
- Overall labels (VERDICT-S5 §2): LE-C 6 UNDECIDED{C-DRIFT; Q-L3}; LE-F 5 CONFLICTS-POSIT{H-frame; H-Hawking (i)}; LE-N 6 UNDECIDED{metric functional}. No alternative survives every applied criterion, and nothing is proposed for adoption.
- Under LE-C, k = 1 + s, tied to the open split of C-DRIFT between lengths and times. Condition U reduces to SL, which no posit supplies. Regularity at the horizon does not select λ′g within LE-F's domain.
- The P-HF finding (VERDICT-S5 §4) is "not an exclusion": it concerns the conditions of results on `main` and contradicts no observation in scope.

GRAV-PHYS's open step LAT-EXP is not closed. VERDICT-S5 §6: "**Productivity test (§A.31): met, through findings 1 and 3.** None is a selection." Markers M1–M3 are recorded there.

**Corrections kept on record.** CHECKPOINT-S2 to CHECKPOINT-S4b stay exactly as committed. VERDICT-S5 §9 lists corrections C1–C4 and N1–N6, together with the delta-check reclassification of finding 2. Each names the checkpoint or r0 text it supersedes, and none changes a per-criterion label, an overall label or the headline. Where §9 names a checkpoint passage as superseded, §9 governs. The readings disclosed to the reviewer (VERDICT-S5 §7) stand as disclosed.

Evidence layers: model-written; paper derivation and hand algebra [EA-here], hand-checked in the result review; external literature [O] at the levels recorded in CHECKPOINT-S2; sources read on `main`; independent non-author model review. No computation and no Lean build.

## Exact contents and review history

At `5ea9c303bac77bb2592bf3886e2886b32d770ff3`:

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `66a281153db9aca626a983a9c5c4bb7b6bda4d20` | `98a95c637256ddec651a4184d3278df92e8b811a6b499836fef4d90938d859e1` |
| [PLAN.md][plan] | `66a281153db9aca626a983a9c5c4bb7b6bda4d20` | `8d970cc99961d3ff8cbdfa3115b845ac59d8a801d1a8d98569e732a9b6c4e660` |
| CHECKPOINT-S2.md | `f8284883da29a4b2ba44d5bb1b7c2d18b9b10516` | `ec832cdb36043dab304dd74ba1faaf4a0abeb4a3c1da98dbd2e877cc68293307` |
| CHECKPOINT-S3.md | `f018885848bf01e9a3b18bdaec72c90937bb21a2` | `ee1b2d87bafb70e921a59b64a14e2e23136a6cffe18b7d46c760c99421c8e618` |
| CHECKPOINT-S4.md | `200af6bf21ff5371536e5cdec5116a35d268e4f3` | `dd9c6e47e495d5a2f3735a15e806d07cdcd5d8e40cda81d2f40270d2e4aae3e5` |
| CHECKPOINT-S4b.md | `87014c613de788df8f9cad355d57d2cb33698c49` | `642d31a018e72171c4ca2368bf49dc3f752f56340229cdd659b602a224f0ee05` |
| [VERDICT-S5.md][verdict] | `5ea9c303bac77bb2592bf3886e2886b32d770ff3` | `a99508598306a9fa6bbb310f180a2abe3009c806ab60691038f9dca9598fded5` |

- Plan rev0 at `5cbe2118`: REVISE. Rev1 at `1c24568a`: ACCEPT-WITH-NITS, with N1 required before the freeze. Rev1.1 at `66a28115` applies N1–N3. [Plan acceptance][planacc]
- S2 at `f8284883`; S3 at `f0188858` (every control green); S4 part 1 at `200af6bf`; S4 part 2 at `87014c61`; VERDICT-S5 r0 at `336305f2`.
- The S6 result review of `336305f2` returned REVISE (light), with the headline confirmed. VERDICT-S5 r1 at `fb92fbfb` answers it.
- The delta check of r1 returned REVISE (text only), with three exact replacements; these were applied at `339c6287`.
- The diff check of `339c6287` returned ACCEPT and offered one optional wording fix for finding 2. That fix, applied verbatim, is the one-line change at `5ea9c303`.

The full review texts are kept in [REVIEWS.md][reviews]. A normal merge commit makes the evidence review, the plan, the checkpoints, VERDICT-S5 r0 and r1 and their order of commits reachable from `main`.

## Preservation conditions (§A.46 item 8)

- **Substantive, nonredundant result.** It holds: findings 1 and 3 are NEW (VERDICT-S5 §6), and the result is inconclusive by its fixed rule.
- **Scope and limits documented.** It holds: VERDICT-S5 Header, §§1–5 and §9.
- **Independent non-author review, and the landing checks.** It holds: five model reviews (above). The §A.42 item 8 trace is below; it is to be rerun at the exact landing head.
- **Accountable Issue, verification status and remediation plan.** It holds: see below.
- **Explicit rationale.** It holds: see the landing basis.
- **A separate recorded owner decision authorizing the merge.** It is not yet given. It is recorded on the guiding pull request when given.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| L6-a and the answer of §1; Q-L4 (U = SL + (xi) + (vi); the regularity downgrade); L5-a with N5; the k = 1 + s relation; the S3 controls | Paper derivations with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#873][i873] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| C-DRIFT, including its split between lengths and times | Open; unowned; recorded (#914 c.7288634897). | [#873][i873] | Separately authorized work. |
| SL (the site-local stress assignment) | Open; unowned; recorded. | [#873][i873] | Separately authorized work. |
| Q-L3 (the ε calibration at each epoch of an FLRW history) | Open; unowned; recorded. It sits with the GR calibration's open FLRW extension. | [#873][i873] | Separately authorized work. |
| The metric functional | Open; unowned; recorded; outside scope (OQ-1 (a)). | [#873][i873] | Separately authorized work. |
| Turnaround: whether the observed sources were emitted before it | Open; unowned; recorded; no source read. | [#873][i873] | Separately authorized work. |
| V-1, V-2; the SCOPE-BLOCKED legs (VERDICT-S5 §5) | Recorded only. | [#873][i873] | Separately authorized work. |

The five unowned steps are recorded under §A.47 item 4. No investigation of them is authorized, and the open obligations keep their own gates.

## Dependency trace (§A.42 item 8)

The drafting snapshot is `c862eb5ab9eee181c66e95562766f3c452482cfd`. `main` at `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d` merges into the branch without conflict and adds only this directory. At that head, the cited Main lines :426, :542, :682 and :738 read as :428, :544, :684 and :740, with the change recorded in VERDICT-S5 CK-F. Every other cited line is unchanged.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Main, SM, GR and Substratum lines cited in VERDICT-S5 CK-F; A1-DS:118–:128; the H-BD derive record | Every derivation in S4 and §9; the P-HF prior statement | Support on `main`. |
| GRAV-PHYS at `17cef481ef5930a597e684f9b12191bddcf55ccb` (PR #1685, open) | The fork's known answers, condition U, the label and D-IMP structure, kinematic-H reading | Provenance. Each result used is re-derived as a control in S3 (K-W, K-U, K-NU, K-PATCH) or restated as a definition in PLAN, and reading 1 is put again to this unit's reviewer. If #1685 lands first, the classification is unchanged. |
| G3 at `31c181ff` | Origin of the 𝓘 labels | Provenance; 𝓘1–𝓘5 are defined in PLAN §5. |
| SUBSTATE-1 approved plan at `3c1cc1be` (PR #1684) | Interface (D8) | Provenance of coordination; no claim rests on it. |
| ENERGY-INV (PR #1688); Q-P3 | Interfaces | Provenance; no claim rests on them. |
| Literature (Uzan11, HM18, Mat05, KR11, Sat25, JM01, DOV02, P18-VII) | Source facts at the CK-C levels | External literature [O]; no label rests on a bound value. |
| Plan, checkpoints and VERDICT-S5 r0 to `5ea9c303` at their own commits | Derivations, labels, headline and scope | Support carried by this normal merge. |
| Owner records on #873, #914, #1245 and #1169, and PR #1687 comments | Authority, decisions, scope | Provenance of authority. |
| [Draft PR #1687][pr] | Review history | Provenance of model review; the texts are in REVIEWS.md. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-11-30, recorded at #873 at 19:10:15 UTC; acceptance quoted verbatim. [Acceptance][accept]

> Accept LAT-EXP at `5ea9c303`, preserving the UNDECIDED verdict and all qualifications. Prepare its research record for landing.

> Preserve the UNDECIDED verdict and all qualifications.
>
> The investigation establishes that the competing lattice descriptions are physically distinct, but neither is sufficiently justified to select it.
>
> The conflict between the fixed-spacing description and the existing ħ calibration deserves particular attention. However, identifying a conflict with existing assumptions does not establish which assumptions are physically correct.
>
> Release the execution lane and prepare the research record for landing. No manuscript correction or new gravitational investigation is authorized.

Landing this record adopts no premise and authorizes no manuscript correction and no investigation of the five unowned steps. The merge decision is recorded on the guiding pull request when given (§A.46 item 8).

[i873]: https://github.com/amaybaum/incompleteness/issues/873
[i1245]: https://github.com/amaybaum/incompleteness/issues/1245
[pr]: https://github.com/amaybaum/incompleteness/pull/1687
[reviews]: REVIEWS.md
[planacc]: https://github.com/amaybaum/incompleteness/pull/1687#issuecomment-7287975486
[accept]: https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7288952425
[plan]: https://github.com/amaybaum/incompleteness/blob/66a281153db9aca626a983a9c5c4bb7b6bda4d20/verification/programmes/gravity/lat-exp-873-20261130/PLAN.md#L1
[verdict]: https://github.com/amaybaum/incompleteness/blob/5ea9c303bac77bb2592bf3886e2886b32d770ff3/verification/programmes/gravity/lat-exp-873-20261130/VERDICT-S5.md#L1
