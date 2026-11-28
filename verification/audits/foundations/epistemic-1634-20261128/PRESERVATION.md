# Preservation of knowledge beyond direct observation

**Accountable issue.** [#1634][issue]. **Guiding draft.** [#1637][pr]. **Basis.** AGENTS.md §A.46 item 8.

**Goal link (§A.47).** Preserve the record-fibre characterization and its worked examples for the distinction between physical access to a target and exact inference from available records and warranted premises. [Scoped completion][closeout]

## Reviewed result and scope

At an attainable retained record an exact guaranteed answer exists exactly when all admissible cases producing that record agree on the target. One uniform decoder exists exactly when this condition holds on every attainable fibre. The retained signal and independent setup certificate in the enabled latch case determine the unsampled latch. With the setting unresolved, the same trial law permits different latch values at record one. This illustrates how admissible premises alter recoverability while the trial readout stays fixed.

The characterization is standard exact inference on a partition. The record's contribution is its combined treatment of model assumptions and access, with a paired physical toy and a conditional spectral example. Existence of the set-theoretic decoder leaves computability and the observer's resources separate. The T-duality example uses the declared unordered pair of squared masses for two sectors of a closed bosonic string on a circle. Within that family it identifies the orbit under $R\mapsto\alpha'/R$, including the singleton at the self-dual radius. Empirical use would require independently warranted premises, sector assignment, calibration and reliable spectral records. [Paper report][proof] · [Delgado v2 §2][delgado]

## Reviewed files and evidence level

| File | Reviewed commit | SHA-256 |
| --- | --- | --- |
| [PLAN.md][plan] | `560afa257f4b7c0dbbe549aa457f30c2a7bd81b3` | `540aca0c4d61f666dd54c1d9eadf3e20e31d8a8cb82235f67bab396f799f48dc` |
| [REPORT.md][proof] | `764ea98440dac1cd826f2e8fe29ebc225e72b8bf` | `457745662f25b7f8cadba70072202d2e7af2bd94240849f2711343b888e72ce1` |

The independent plan ACCEPT preceded the report. The report ACCEPT covered both exact recovery directions, the latch-law comparison, the spectral orbit and its converse, the case-study limits, and attribution to earlier work. Ordinary CI at the reviewed report head passed with 26 successes and one skip. SC-42 and the release gate passed. The custody candidate carries a separate independent exact-head review and ordinary CI gate. [Plan review][plan-review] · [Report review][proof-review] · [Original CI][ci]

This is a paper proof and literature synthesis with independent model review. Independent non-model mathematical verification or reviewed formal verification would be needed for established-claim use of the paper arguments. Empirical claims about an embedded observer in #1634 would also require a sourced premise class and record protocol, together with a realizable inference rule. Those are open work distinct from this preservation.

## Exact source retained from #1558

The original Stage 1 source is `verification/programmes/oi-qm/reconstruction/witten-everett-1558-20261125/REPORT-r2.md` at `2fdc498dac611d09c6e2bd76d363dc3cd8ebc306`, Git blob `596c910309fa55461bf40aec0afd67b0c358fa94`. The review and owner acceptance identify the report as Stage 1 r2, ACCEPT WITH NITS. [Stage 1 review and acceptance][w-review]

| Retained file | Exact inclusive source range | Contents | Bytes and SHA-256 |
| --- | --- | --- | --- |
| [SOURCE-1558-L279-L287.txt](SOURCE-1558-L279-L287.txt) | [Lines 279–287][w-def] | The five notions and the contemporaneous-correlation definition cited in the report | 4,195 bytes · `4600e3539a3ccc8924ca97b3d6f81a4ef53a91f1d2120ea8a00573909ae180cc` |
| [SOURCE-1558-L310-L357.txt](SOURCE-1558-L310-L357.txt) | [Lines 310–357][w-scope] | §5.4.3 on indirect inference, laws, invariants, priors and access to records | 8,872 bytes · `51415654d3902a5f7a4e9815e2c777f1064ec72a5c6dbaf456a9398b22ade40e` |

Each extract is an inclusive slice of the original Git blob, with original line endings and no header or added content. The extracts carry the exact comparison evidence onto `main` through this candidate. The original accepted plan's L257–302 pointer lands earlier in Stage 1 r2 than §5.4.3. The relevant definitions and the intended §5.4.3 are in the two retained slices. The report already uses these corrected ranges and DOI `10.2307/1913267` for Rothenberg in place of the plan's unavailable PDF. Plan, report and source review remain pinned at their original versions. [Original plan][plan] · [Rothenberg publication][rothenberg]

## Dependency trace under §A.42 item 8

| Reference | Claim it supports or documents | Disposition through landing |
| --- | --- | --- |
| Main §3.4, Substratum Propositions 24.4–24.5 and its fibre audit, and Computation at `feca0cd4368d8845ea9570f77844df19098b81d8` | Earlier record-fibre criterion, predictive-quotient distinction, finite observable-law representations and the role of computability | Support on `main` for the comparison. The new record gives both recovery proofs for its admitted case set. |
| Structure §7.7.3 and the #1556 bridge report at the same pin | Prior conditional momentum and winding comparison and its scope | Support on `main` for attribution and overlap. |
| [Stage 1 definitions][w-def], [§5.4.3][w-scope] and the plan's earlier Stage 1 pointer | The specific #1558 terminology and precedents for inference from retained records | The comparison relied on an off-main source. The two exact source excerpts retained above close that gap at landing. Scope is the cited passages. |
| [Stage 1 acceptance][w-review] and [Stage 2 acceptance][w-stage2] | Review history and background of #1558 | Provenance of review. The two excerpts come from Stage 1 r2. |
| [UNIFY-1A coordination record][unify] and [observer finiteness issue #1007][observer] | Related finite-interface research and the observer-relative finiteness question | Provenance of related work. The recovery criteria, latch examples and spectral calculation use their own stated assumptions. |
| Delgado v2 §2 Eqs. (2.4)–(2.6), Halpern and Moses §6, Rothenberg §2 and Breuer's state-self-measurement paper | Spectral inputs and attribution of the scope of earlier methods | The report states the conditional model, mass equation, level matching and transformation and proves its two-sector result. The literature references identify the exact version and sections and assign prior results to their stated settings. |
| [Exact plan][plan] and [report][proof] | Contract, tested examples, proof and original order | Support carried by a normal merge of the full candidate ancestry. |
| [#1634][issue], [writer scope][owner], [common research authority][common], and [string case decision][case] | Accountability, paper scope and case study selection | Provenance of planning and authority. |
| [Guiding draft #1637][pr] and the plan's `research/epistemic-1634-20261128` branch | Location of draft review and custody, writer assignment and publication | Coordination provenance. The plan, report and exact excerpts are retained by commit. |
| [Plan review][plan-review], [report review][proof-review], [original CI][ci] and [closeout][closeout] | Independent review, repository checks and completion | Provenance of review and coordination. |
| [Preparation authority][prep] and the [verbatim common decision][verbatim] | Authorized custody addition and exact retained excerpts | Provenance of preservation preparation. |

## Landing conditions

The full change carries five historical research records. It retains the reviewed plan and report, two byte-exact source excerpts and this custody record. A separate owner merge decision is required on the independently reviewed, green exact head. The landing review records the current protected-path comparison and whether O-4 is in force.

[issue]: https://github.com/amaybaum/incompleteness/issues/1634
[pr]: https://github.com/amaybaum/incompleteness/pull/1637
[closeout]: https://github.com/amaybaum/incompleteness/issues/1634#issuecomment-7241363580
[owner]: https://github.com/amaybaum/incompleteness/issues/1634#issuecomment-7240991046
[common]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7240989470
[case]: https://github.com/amaybaum/incompleteness/issues/1634#issuecomment-7239921352
[plan]: https://github.com/amaybaum/incompleteness/blob/560afa257f4b7c0dbbe549aa457f30c2a7bd81b3/verification/audits/foundations/epistemic-1634-20261128/PLAN.md#L1-L43
[proof]: https://github.com/amaybaum/incompleteness/blob/764ea98440dac1cd826f2e8fe29ebc225e72b8bf/verification/audits/foundations/epistemic-1634-20261128/REPORT.md#L1-L79
[plan-review]: https://github.com/amaybaum/incompleteness/pull/1637#issuecomment-7241164018
[proof-review]: https://github.com/amaybaum/incompleteness/pull/1637#issuecomment-7241281784
[ci]: https://github.com/amaybaum/incompleteness/actions/runs/46158330976
[w-def]: https://github.com/amaybaum/incompleteness/blob/2fdc498dac611d09c6e2bd76d363dc3cd8ebc306/verification/programmes/oi-qm/reconstruction/witten-everett-1558-20261125/REPORT-r2.md#L279-L287
[w-scope]: https://github.com/amaybaum/incompleteness/blob/2fdc498dac611d09c6e2bd76d363dc3cd8ebc306/verification/programmes/oi-qm/reconstruction/witten-everett-1558-20261125/REPORT-r2.md#L310-L357
[w-review]: https://github.com/amaybaum/incompleteness/issues/1558#issuecomment-7157094681
[w-stage2]: https://github.com/amaybaum/incompleteness/issues/1558#issuecomment-7157907597
[observer]: https://github.com/amaybaum/incompleteness/issues/1007
[unify]: https://github.com/amaybaum/incompleteness/issues/1602#issuecomment-7195027332
[delgado]: https://arxiv.org/html/2312.09291v2#S2
[rothenberg]: https://doi.org/10.2307/1913267
[prep]: https://github.com/amaybaum/incompleteness/pull/1637#issuecomment-7242704506
[verbatim]: https://github.com/amaybaum/incompleteness/pull/1636#issuecomment-7242667944
