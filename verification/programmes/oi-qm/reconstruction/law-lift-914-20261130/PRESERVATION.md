# Preservation of the LAW-LIFT result

**Accountable issue.** [#914, row 12][issue]. **Guiding pull request.** [#1648][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its plan and evidence history. The exact LIFT obstruction on `main` is proved for full product Haar. This unit decides, on paper, whether that obstruction is a property of the probability law, and whether any alternative invariant law that admits the lift is independently justified, robust and a source of an available operation. [Exact LIFT record][lift] · [Report][report]

**Goal link (§A.47).** Row 12 / L3, and through it O-PHASE and the row-14 measure fork: keep a reproducible statement of which part of the LIFT obstruction is carried by the law, so later work on #914 can separate it from the dynamics and the readout.

## Result and evidence layer

For the binary cubic rule `(2,1,3)` at `β = 1/3`, with the readout `u₀` and the exact and approximate lift contracts of the plan:

| Question | Result | Support |
| --- | --- | --- |
| Is the Haar obstruction universal over invariant laws? | No: exhibited invariant laws admit the exact lift (Q1c, fixed in advance) | Paper proof |
| Does changing the readout within the window class help under Haar? | No: no window readout is a positive, exact or approximate (Q1d) | Paper proof on the exact LIFT proof |
| Does any positive pass the Q0 independence test? | No: the torus counting laws fail the tuning test; the Bernoulli-limit laws are inconclusive, the limit being unproved | Paper proof; A3 open |
| Is any positive robust under the fixed noise? | No: product Haar is the unique stationary law under current-slice flips, so every positive is fine-tuned (fixed in advance) | Paper proof |
| Does any positive supply an available operation outside both invariants? | No: represented only, or inconclusive where the lift-specific operator does not exist | Paper proof |

The obstruction's dependence on the law (F-A) is established within this scope only; F-B, that product Haar is load-bearing programme-wide, is not tested. The novelty record is scoped to its recorded search, and the d'Alembert travelling-wave lemma, the staggered null mode and the analogous 2-cycle are attributed as precedents.

Preservation retains paper proofs with independent non-author model review. No Lean was built and nothing was computed beyond hand-checkable algebra.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| [PLAN.md][plan] | `ef90421bcb70313b303ff9ce6c71f5254d53f278` | `203da773c06ed8e1f294b9422ffa83324131a3f7fdd154e02c7a5a223d2cf758` |
| [REPORT.md][report] | `ce537ac7fd4ad5acce44b91dee8636fc846c51b9` | `7d1319683b5cf89a641ec463c16850a378a35dd5fface9a44e917b9fce74f6b3` |

- A non-author model reviewer returned REVISE on the plan at `8394b0a4`, `527f72fe` and `72721318`, and ACCEPT on rev3 at `ef90421b`, before the argument. [Plan reviews][plan-reviews]
- A non-author model reviewer returned REJECT on the report at `1d592bff` for one plan component not applied and an incomplete novelty record, with every verdict and control confirmed. The review is kept in full. [Result review][reject]
- The text-only revision at `1dc0465c` received a targeted re-check: ACCEPT-WITH-NITS. Its four precision nits are applied at `ce537ac7`, which changes no verdict. [Re-check][recheck]

A normal merge commit makes the plan, the report and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Every [P-here] item of the report: Q1a–Q1d, the Q2 class table and Q2-sum, the Q3 verdicts for A2 and the decided positives, the Q4 uniqueness and long-run pair, the Q5 operator table | Preserved paper proofs with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#914, row 12][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| A3 (Cesàro limits of low-entropy Bernoulli laws), the fractional Q2 classes, non-algebraic laws | Open. | [#914, rows 12 and 14][issue] | The asymptotic-randomization question C-ENV records, and a classification of the remaining classes. |
| F-B (product Haar load-bearing programme-wide) and a physically sourced law | Open. | [#914, row 14][issue] | A sourcing argument for a probability law stated in OI's own terms (§A.29). |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The base is `f076f4c2e5f72cf81657432ce1303daeadad98ba`. The sources the report cites on `main` are read at that commit.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| [Exact LIFT report][lift] | R-E control; Q1d's interface leg | Support on `main`. |
| C-ENV, P2-MIN, complex-carrier, NR-1 and the other `verification/` records the report cites | Model, Q0 entries, entropy density, the parabolic exclusion, admitted torus sizes | Support on `main`. |
| `papers/SM.md`, `papers/GR.md`, `papers/Substratum.md` | Diagonal dispersion, staggered null modes | Support on `main`. |
| Records named in the novelty search | Scope of the search; attributed precedents | Support on `main` for the search record. |
| [Plan at its own commit][plan] | Contracts, Q0 list, decision rules and plan-before-argument order | Support carried by this normal merge. |
| [Report at its own commit][report] | Proofs, verdicts, novelty record and scope | Support carried by this normal merge. |
| Approximate LIFT report at `96cbc12a` (#1636) | R-A comparison target | Provenance. Off `main`; every use is re-derived in the report, and its review status is not relied on. |
| Literature pointers (Toom et al. 1990; Lebowitz, Maes & Speer 1990) | First-order full-noise case of the Q4 uniqueness | Provenance. Not re-read; the two-slice extension is the report's own argument. |
| [Issue #914][issue] | Accountable planning record | Provenance. |
| [Owner scope][owner] | Authorization of the paper unit | Provenance of authority. |
| [Draft PR #1648][pr] and its review comments | Record of review and custody | Provenance of model review. The plan and report are retained in Git. |
| [Owner merge decision][landing-owner] | Authority for this normal merge | Provenance of authority, quoted below. |

## Owner decision

Owner `amaybaum`, in the Claude Code conversation on 2026-11-30, received by 07:40 UTC. The authorization recorded on GitHub is quoted verbatim. [Owner decision][landing-owner]

> Merge LAW-LIFT #1648 at ce537ac7, subject to its mandatory preservation and landing requirements.

> Approved as written.
>
> Proceed with the following decisions:
>
> * #1648, #1649, #1651 and #1652: merge sequentially under the stated preservation, review and CI conditions.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1648
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7270647045
[lift]: https://github.com/amaybaum/incompleteness/blob/f076f4c2e5f72cf81657432ce1303daeadad98ba/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md
[plan]: https://github.com/amaybaum/incompleteness/blob/ef90421bcb70313b303ff9ce6c71f5254d53f278/verification/programmes/oi-qm/reconstruction/law-lift-914-20261130/PLAN.md
[report]: https://github.com/amaybaum/incompleteness/blob/ce537ac7fd4ad5acce44b91dee8636fc846c51b9/verification/programmes/oi-qm/reconstruction/law-lift-914-20261130/REPORT.md
[plan-reviews]: https://github.com/amaybaum/incompleteness/pull/1648#issuecomment-7272057904
[reject]: https://github.com/amaybaum/incompleteness/pull/1648#issuecomment-7271687263
[recheck]: https://github.com/amaybaum/incompleteness/pull/1648#issuecomment-7271771737
[landing-owner]: https://github.com/amaybaum/incompleteness/pull/1648#issuecomment-7272059203
