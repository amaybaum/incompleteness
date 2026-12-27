# Preservation of the AOP-COUNT-1 result

**Accountable issue.** [#1641][issue]. **Guiding pull request.** [#1642][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its plan and report. The unit asks whether physically accessible OI records support an analogue of the entropy-based state count of Carcassi and Aidala (AoP, Entropy 25, 1670 (2023)), and what further conditions would make it specific to quantum mechanics. OI-AOP-1 (AOP-QDIST-1, #1665) builds on it and cites it as provenance.

**Goal link (§A.47).** As stated in the pull request: identify a physically justified intermediate structure for state counting or distinguishability that could reduce an open OI–QM reconstruction obligation in #1169 and #914.

## Result and evidence layer

REPORT, "Result": "A fixed classical readout gives a count that is additive for jointly distinguishable inputs and fails additivity for disjoint inputs sharing a record. Its uniform-ensemble count falls from 2 to 3/2^{2/3} ≈ 1.890 when a third underlying preparation is added. The maximum number of perfectly distinguishable preparations stays at 2." A second classical control gives a decrease in effective input information with operationally distinct preparation laws.
- These are conditional examples, and a finite counterexample to the implication from non-additivity of a state count alone to nonclassical event probability.
- The first unsourced input in the selected OI source (Substratum Proposition 24.5, passive record fibres) is a physically selectable loader for the stipulated configurations under one apparatus and resource contract.
- Not established: a continuous-region quantification, a formal contextuality test, or a native realization of the GeneralCarrier completion conditions.

Evidence layers: written by the designated investigator (a model); paper argument and exact calculation of the five controls C1–C5; the published article and the pinned OI sources at `feca0cd4`; independent non-author model review. No computation, Lean build or manuscript change. No premise is adopted.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| PLAN.md | `d65f79c4602ad4fae894f5c4d9237fe4ff72e24f` | `f9a4a274f7f328960d81cd099235cfbe0967e5d1a4b3cbd7c61ad1f3d93f6045` |
| REPORT.md | `cf6b2a0c3c8e31d0a1a0a17b17e8abd9c0c1044d` | `53b62acdac2c66c78c2c62c8597aaa9de0a572c5d96bc5b01302cfcaa67de173` |

- Plan `45807320`: independent plan review REVISE ([#1642 c.7259312167][rev1]).
- Plan `d65f79c4`: independent plan re-review ACCEPT, no blockers ([#1642 c.7259349893][rev2]).
- Report `cf6b2a0c`: independent report review ACCEPT, no blockers; the reviewer independently derived the C1–C5 record laws and counts ([#1642 c.7259430829][rev3]).

The reviews were run by separate read-only reviewer contexts and recorded by the investigator. A normal merge commit makes the three commits reachable from `main`. No separate owner acceptance of the report was located (checked: PR #1642; #1641; #914; #1169); the owner's planning record of 2026-11-30 directs OI-AOP-1 to "build on AOP-COUNT-1" (#1641 c.7275952467).

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Controls C1–C5 and their counts | Exact paper calculation with independent model review that re-derived it; independent verification beyond model review is outstanding for established-claim use. | [#1641][issue] | A retained independent non-model check of the finite calculations. |
| A physically selectable loader and a complete record law for the passive-fibre interface | Open: the first unsourced input. | [#1641][issue] | Separately authorized work on #1169 Prep-1, Meas-1 and #914 O-INS, O-ACC. |
| AoP's context and continuous-region premises | Not tested. | [#1641][issue] | A specified contextuality scenario; separately authorized work. |

## Dependency trace (§A.42 item 8)

The source snapshot is `main` at `feca0cd4`, an ancestor of `main`; `main` at `111e5128` merges with the branch without conflict and the merge adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Substratum Proposition 24.5, GeneralCarrier, the OI-QM endpoint ledger, `o-acc-native-record-20261117/O-ACC.md`, all at `feca0cd4` | The OI source; the formal baseline; the prior preparation/request producer gap | Support on `main`. |
| Geometry report, `unify-capacity-20261128/REPORT.md` at `fa6eac76` (PR #1603, open) | "Scope control" row of the outcome matrix | Provenance: it bounds scope; no control, count or conclusion uses its content. |
| Epistemic report, `epistemic-1634-20261128/REPORT.md` at `8ca39a0f` (PR #1637, open) | One explanatory clause in the Substratum row | Provenance: Proposition 24.5 on `main` yields the record fibres of C2 and C5 without it; the clause explains them and is not a premise of any control, count or conclusion. |
| Carcassi and Aidala (2023), doi:10.3390/e25121670, and its preprint arXiv:2311.01951v1; Holevo (1973) | C2, C4 and C4's accessible-information bound; the AoP comparison | External published sources. |
| #1169 Prep-1, Meas-1; #914 O-INS, O-ACC | The obligation the loader feeds | Provenance (planning). |
| Owner records #1641 c.7258647005, c.7258820586 | Authorization; investigator designation | Provenance of authority. |
| PR #1642 comments listed above | Review history | Provenance of model review. |

## Owner decisions

Owner `amaybaum`, recorded at #1641 c.7258647005 (2026-11-29): "Let's proceed with this investigation in parallel", recorded as approval for one paper-only comparison.

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation." and "Retain separate approval requirements for merges, closures and manuscript changes."

Landing this record adopts no premise.

[issue]: https://github.com/amaybaum/incompleteness/issues/1641
[pr]: https://github.com/amaybaum/incompleteness/pull/1642
[rev1]: https://github.com/amaybaum/incompleteness/pull/1642#issuecomment-7259312167
[rev2]: https://github.com/amaybaum/incompleteness/pull/1642#issuecomment-7259349893
[rev3]: https://github.com/amaybaum/incompleteness/pull/1642#issuecomment-7259430829
