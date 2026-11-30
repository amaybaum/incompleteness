# Preservation of the bounded LIFT obstruction

**Accountable issue.** [#914, row 12][issue]. **Guiding pull request.** [#1635][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper proof with its plan and evidence history. The proof excludes the entire class specified by the plan, including measurable maps that use both slices and nonlocal native coordinates. The earlier scalar-field audit identifies a missing source and the L3 audit leaves the wave-operator lift underdetermined. This report proves an obstruction for a fixed contract. [Scalar-field audit][field] · [L3 audit][l3]

**Goal link (§A.47).** Keep a reproducible result for the exact scalar-wave route to L3 so subsequent work on #914 can distinguish this obstruction from the open observer and operational bridges.

## Result and evidence layer

The fixed native model is the infinite binary cubic lattice with $(q,\alpha,d)=(2,1,3)$, with independent fair bits on the two slices under full product Haar. The readout is the current bit $u_0$. The target is SM's real wave rule at $\beta=1/3$. The proof assumes a deterministic measurable map preserving one tick and all matching spatial translations exactly almost surely, with a finite second moment for the current real scalar at one site.

On that contract, every admissible dynamical lift is constant almost surely. The paper computes the native character action, proves free time and space orbits of all nonzero labels and shows that the real-wave multiplier has a measure-zero zero set on each orbit. The zero-label component gives the constants. Their fixed decoder recovers the fair bit with probability $1/2$. The report also checks the residual for the bit sign under the same law and rule.

Preservation retains a conditional analytic proof with independent non-author model review. The Haar law and raw readout are specified mathematical inputs. General L3 and H-PF, approximate or stochastic descriptions, other probability laws and physical measurement sourcing remain open. [Paper proof][proof] · [Complex-carrier scope][carrier]

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| [PLAN.md][plan] | `fbee987ce404afeac9db7d7e5641c986e3b2d85b` | `f90654f4ab47a64908a96d3f7369e9012dec363b3956cef9a420014b34f38cb9` |
| [REPORT.md][proof] | `127b5a65beb4be1690cb3f1010e5fe00065452b5` | `aab27f9f40cfcd95d82e6707f07432d1f2c10ddc91ad786651f9f39aa01b7f2e` |

- The plan-only commit preceded the proof. A separate non-author model reviewer returned **ACCEPT** on the exact plan before the proof attempt. The review checked the fixed model, law, decoder and stopping rule. Its nonblocking citation note is addressed by the report's full L3 citation through line 324. [Plan review][plan-review]
- A fresh non-author model reviewer returned **ACCEPT** on the exact proof. The review checked the almost-sure and measure assumptions, the Laurent label and stabilizer calculation, the Fourier argument, decoding, the bit-sign control and the limits of the result. [Proof review][proof-review]
- Ordinary CI at the original proof commit passed with 26 successful jobs and one skip, including SC-42 and the release gate. The preservation candidate uses its own exact-head review and ordinary CI. [Proof-head CI][proof-ci]

The landing adds this custody record alongside the two byte-identical reviewed files. A normal merge commit makes both reviewed commits and their order reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Exact-contract obstruction and bit-sign control | Preserved paper proof with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model proof check or reviewed formal verification matching the exact assumptions and conclusion. |
| Operational L3 | Open. The report decides one mathematical contract and leaves the operational bridge unproved. | [#914, row 12][issue] | A separately justified lift and a map from the site operator into the operational configuration carrier, with the admissible image and relevant layer flow established. |

The open obligations retain their own gates and would require separate authorization to investigate.

## Dependency trace (§A.42 item 8)

The base is `9be526b6458c53bb7801d094227ec27503121269`. The cited source passages below are read at that commit already on `main`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| [C-ENV model and dual action][native] | Native tuple, two-slice rule and Laurent labels | Support on `main`. The report also derives the dual action directly. |
| [C-ENV window convention][readout] | Current-slice readout indexed by a window | Support on `main` for the convention. The raw singleton bit is fixed in this plan. |
| [P2-MIN controls K4, K6′ and K7][haar] | Full Haar and its invariance, and the conditional status of LIFT | Support on `main`. The report proves the necessary invariance directly. |
| [SM §4.1][sm] | Real gapless normalization in dimension three | Support on `main`. |
| [A1-08 scalar-field audit][field] | Previous field-source scope | Support on `main` for the comparison with the earlier audit. |
| [L3 lift-source audit][l3] | Earlier underdetermination and the separate operational obligations | Support on `main` for the comparison and limits. |
| [Phase 1 vacuum revival][revival] | Previous use of the polynomial recurrence family | Support on `main` for the attribution. The character-orbit proof is in REPORT.md. |
| [Complex-carrier scope][carrier] | Conditional theorem and its separate hypotheses | Support on `main` for the scope comparison. |
| [P2-MIN disposition][p2-disposition] | LIFT and H-PF as separate open dependencies | Support on `main` for the scope comparison. |
| [Plan at its own commit][plan] | Exact test contract and plan-before-proof order | Support carried by this normal merge. |
| [Report at its own commit][proof] | Proof, scope and analytic control | Support carried by this normal merge. |
| [Issue #914][issue] | Accountable planning and status record | Provenance. |
| [Original owner scope][owner] | Authorization of the paper unit and connector exception | Provenance of authority. |
| [Draft PR #1635][pr] | Record of review and custody | Provenance. The plan and proof are retained in Git. |
| [Plan review comment][plan-review] | Exact-plan independent ACCEPT | Provenance of model review. |
| [Proof review comment][proof-review] | Exact-proof independent ACCEPT | Provenance of model review. |
| [Proof-head CI run][proof-ci] | Repository check history | Provenance. |
| [Owner preservation decision][landing-owner] | Authority for the conditional normal merge | Provenance of authority, quoted below. |

## Owner decision

Owner amaybaum, in the Codex conversation on 2026-11-28, received by 13:50:08 UTC. The authorization recorded on GitHub is quoted verbatim. [Owner decision][landing-owner]

> Approved: preserve and merge #1635 under §A.46 item 8, subject to the required preservation checks, independent review and green exact-head CI.
>
> Use a normal merge commit to preserve the proof and its history. Confirm that no A1 retirement dependency or protected path is affected.
>
> Preserve the precise scope and limitations of the impossibility theorem. L3 and #914 remain open.
>
> This authorization applies only to #1635. All other merge restrictions and the scientific research pause remain unchanged.
>
> Return Codex to standby after the merge and post-merge verification.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1635
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7239901220
[plan]: https://github.com/amaybaum/incompleteness/blob/fbee987ce404afeac9db7d7e5641c986e3b2d85b/verification/programmes/oi-qm/reconstruction/lift-914-20261128/PLAN.md#L1-L31
[proof]: https://github.com/amaybaum/incompleteness/blob/127b5a65beb4be1690cb3f1010e5fe00065452b5/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md#L1-L104
[plan-review]: https://github.com/amaybaum/incompleteness/pull/1635#issuecomment-7239959715
[proof-review]: https://github.com/amaybaum/incompleteness/pull/1635#issuecomment-7240031753
[proof-ci]: https://github.com/amaybaum/incompleteness/actions/runs/46150051646
[landing-owner]: https://github.com/amaybaum/incompleteness/pull/1635#issuecomment-7240242158
[native]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/cenv-screen-20261127/PLAN.md#L37-L53
[readout]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/cenv-screen-20261127/PLAN.md#L115-L124
[haar]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/p2-min-20261127/REPORT-r2.md#L83-L96
[sm]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/papers/SM.md#L220-L232
[field]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/audits/foundations/a1-08-observer-field/FIELD-SOURCE.md#L1-L15
[l3]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/audits/foundations/lift-source-audit.md#L293-L324
[revival]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/phase1-post-a1-obstructions-20261127/REPORT-r3.md#L292-L308
[carrier]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md#L502-L537
[p2-disposition]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/p2-min-20261127/REPORT-r2.md#L370-L380
