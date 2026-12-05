# Preservation of the BSM-1 (BORN-SEL) result

**Accountable issue.** [#1059][issue]. **Guiding pull request.** [#1654][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan and history. The invariance result on `main` shows that invariance alone does not select a probability law for a non-transitive bijection. This unit decides, on paper, for the substratum rules on `main` and a closed list of principles fixed in advance, whether the dynamics selects, constrains or leaves free the law, what conditioning on window events does to the dependence on the law, and which listed principles select uniquely and pass a target-independence test. [Report][report]

**Goal link (§A.47).** #1059 (Foundational), part (b), and through it the μ leg of O-OBSMU: keep a reproducible statement of what the substratum dynamics and the listed principles do and do not select, so later work on probability-law sourcing starts from the principles that remain open. The Born exponent stays deferred pending O1.

## Result and evidence layer

For the general finite bijection, the native cubic torus and the native rule on `ℤ^d`, with the plan's closed list of principles:

| Statement | Result | Provenance | Support |
| --- | --- | --- | --- |
| Q-D | The dynamics constrains the law to the invariant laws without selecting one (label (ii)) on the lattice, the torus and non-transitive finite maps; only a transitive finite map selects (label (i)); the identity imposes no constraint | Cells cited from `main` and the kernel; labels by the fixed rule | Kernel and paper |
| Q-W∞ | Conditioning on window events removes the dependence on the law exactly for the observables the window event determines (both directions over families containing `δ₀` and Haar) | New to the corpus | Paper proof |
| Q-E | Maximal entropy and the ergodic reading select different laws on non-transitive finite representatives; on the native torus there are at least `q` longest cycles | New to the corpus | Paper proof |
| Q-N1, Q-N2 | Haar is the unique stationary law under non-degenerate additive noise for every prime `q` and every slice choice; noise selection holds if the environment law is non-degenerate and fresh, and the freshness hypothesis fails no later than recurrence on finite carriers | New to the corpus for `q > 2`; substance in Taati 2021 | Paper proof |
| Q-T, Q-AG | Every selector that singles out Haar or counting rests on a named posit (posit (iv), the translation assumption (G3), or external noise with freshness); within the list no unique selection is independently justified | Rule output | Paper proof over cited cells |

The committed rule gives label (ii) in every non-transitive setting, with the terminal statement "no independently justified unique selection within the list". Five items are INCONCLUSIVE with their open steps named. This does not show that no justified selection exists, says nothing about physical selection through observer formation, and leaves the exponent deferred.

Preservation retains paper proofs with independent non-author model review. No Lean was built and no computation is relied on.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| [EVIDENCE.md][evidence] | `f2723044096be522ab6ddcdc7eb27d6c15c395a8` | `b7c2ef1419623faee513c94f073e5e03d6a19989d8f8d67a640ef16d878af69a` |
| [PLAN.md][plan] | `d0c36e0cbdeb50f7ed12daaad6650e8a97cfd6a8` | `0ff47b054444197442c040743d8bf403b817f71bcc1a1a99b9830e26aad572a5` |
| [REPORT.md][report] | `c9c7b080965ee745855f7e86c189285b81a4d175` | `2858013cb9a2e1db258b042c1f2bdeaffa921764b5a9a3747bc7bb961da18fae` |

- A non-author model reviewer returned REVISE on the plan at `363a2faf` and ACCEPT-WITH-NITS on the revision at `f2723044`, before the argument; its nits are applied at `d0c36e0c`.
- A non-author model reviewer returned REVISE on the report at `dc306a17` for two one-line overstatements, with every hand check passing, and ACCEPT on the revision at `c9c7b080`, which changes no label, verdict or control.

All 4 reviews are kept in full. [Reviews][reviews] A normal merge commit makes the evidence review, the plan, the report and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| The [P-here] items of the report: Q-E (b), (d), (e1); Q-W∞ (⇐), (⇒); Q-N1, the slice choice, Q-N2, H-IND; K-BER, K-ID, K-RS, K-AC | Preserved paper proofs with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1059][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| The INCONCLUSIVE items: Q-E (e1) sub-question, (e2), (f) at `d ≥ 2`, Q-W∞ (na), P4's T2 | Open, with the open step named in the report. | [#1059][issue] | The named open steps. |
| Physical selection of a law; observer formation (mechanism (b)); the Born exponent | Open; the exponent deferred pending O1. | [#1059][issue] | Separately authorized work; a sourcing argument stated in OI's own terms (§A.29). |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The base is `bfb66ac35435cb89bcb898167a103d3132d641a9`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| LAW-LIFT, O-P2G, R1-INF, P2-MIN, NR-1, the O-ACC successor and the other `verification/` records the report cites; `papers/Main.md`, `papers/Substratum.md`; the kernel declarations named | Cited cells, controls and inputs | Support on `main`. The O-ACC successor T4 is on `main` since #1653. R1-INF cells carry their model-review standing (#1431). |
| BSB lemmas cited [P-off] | Context for P5 and P3b cells | Provenance; each cell's support is the kernel result or the record on `main` cited beside it. |
| External sources (Taati 2021; Marcovici–Sablik–Taati 2019; invariant-factor theory; Fourier uniqueness) | Standard statements | Provenance for attribution; every load-bearing step is proved or used with its stated hypotheses. |
| [Evidence review and plan at their own commit][plan] | Objects, statements, rule, controls, plan-before-argument order | Support carried by this normal merge. |
| [Report at its own commit][report] | Proofs, verdicts and scope | Support carried by this normal merge. |
| [Issue #1059][issue] | Accountable planning record | Provenance. |
| [Owner authorization][owner] | Authorization of the paper unit | Provenance of authority. |
| [Draft PR #1654][pr] and its review comment | Review history | Provenance of model review. The files are retained in Git. |
| [Owner merge decision][landing-owner] | Authority for this normal merge | Provenance of authority, quoted below. |

## Owner decision

Owner `amaybaum`, in the Claude Code conversation on 2026-11-30, received by 09:33 UTC. Quoted verbatim. [Owner decision][landing-owner]

> Approved: merge #1654–#1658 after preservation checks and green CI.

[issue]: https://github.com/amaybaum/incompleteness/issues/1059
[pr]: https://github.com/amaybaum/incompleteness/pull/1654
[owner]: https://github.com/amaybaum/incompleteness/issues/1059#issuecomment-7272836483
[evidence]: https://github.com/amaybaum/incompleteness/blob/f2723044096be522ab6ddcdc7eb27d6c15c395a8/verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/EVIDENCE.md
[plan]: https://github.com/amaybaum/incompleteness/blob/d0c36e0cbdeb50f7ed12daaad6650e8a97cfd6a8/verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/PLAN.md
[report]: https://github.com/amaybaum/incompleteness/blob/c9c7b080965ee745855f7e86c189285b81a4d175/verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md
[reviews]: https://github.com/amaybaum/incompleteness/pull/1654#issuecomment-7273810613
[landing-owner]: https://github.com/amaybaum/incompleteness/pull/1654#issuecomment-7274364271
