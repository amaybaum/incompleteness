# Preservation of the SD-1 (OI-QM-APPROX-1) result

**Accountable issue.** [#1216][issue]. **Guiding pull request.** [#1657][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan and history. The approximation records on `main` prove soundness from the validity and extension conditions V ∧ I with a constant linear in the carrier dimension, and leave its dimension dependence open (O1). This unit decides, on paper, whether a dimension-free bound holds in the family induced trace norm. [Report][report]

**Goal link (§A.47).** #1216 Level B: a link of the Theorem-2 route to a size-uniform Direction 1. The unit does not decide Direction 1 as a whole, the diamond-norm form, or whether OI supplies the δ-conditions.

## Result and evidence layer

For theories on the inherited kinematics satisfying V_δ and I_δ at levels `{n, N·n}`, in the family induced trace norm:

| Statement | Result | Provenance | Support |
| --- | --- | --- | --- |
| Lemma C | A completely positive correction priced by the extended negativity exists for every ε, and no correction costs less; no dimension constant | New to the corpus; an instance of standard SDP duality, not claimed new to the literature | Paper proof (Sion's minimax theorem) |
| Theorem S | dist_Q(F) ≤ (12m+3)·δ for δ ≤ 1/(6m+2), for every theory in class(η); no structure rule used | New to the corpus | Paper proof over the inherited norm lemma N1 |
| K5, Remark on Theorem 4 | The transpose mixture is not a witness of growth; Theorem 4 accepts the new constant | New; the Remark is not a verdict | Paper proof |
| §5.1 | Cuesta–Wolf, McKenney–Vignati and Kretschmann–Schlingemann–Werner: none has V ∧ I as hypothesis, none transfers to it, none conflicts with Theorem S | Owner-approved literature deviation | Reading of the arXiv texts |

The committed rule prints D1 at every m from one proof. The bound depends on the outcome bound m, and the coverage factor log₂(mN²) of Theorem 4 remains, so it is not an unrestricted size-independent result. The diamond-norm form, the converse results and the supply of the δ-conditions remain open. The factor N in the earlier Theorem 2 came from testing negativity only at the maximally entangled input (assumption-watch marker W6).

Preservation retains paper proofs with independent non-author model review. No Lean was built and no computation is relied on.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| [EVIDENCE.md][evidence] | `bd33a12318df2e3b8e25cea338e2924dce4e9a48` | `8088249b8714dbcd61d215f64a929ef09d9135797072b76026d95aab03ec9f31` |
| [PLAN.md][plan] | `bd33a12318df2e3b8e25cea338e2924dce4e9a48` | `811226da8c782ec348b5e8f10511432dafdd7362b57e2d5559cfbc9f0ea17be1` |
| [REPORT.md][report] | `6bbdce88da384ea07d47f91694eb2c0206429a10` | `52510127f946e81e81acfed10a1f6d6e156c508059035396c6bd3c75566da93c` |

- A non-author model reviewer returned REVISE on the plan at `f0400aea`, REVISE on one decision-rule interaction at `afdf918f`, and ACCEPT at `bd33a123`.
- A non-author model reviewer returned ACCEPT-WITH-NITS on the report at `c966f3ab`, with Lemma C and Theorem S checked line by line under maximum §A.31 skepticism, and ACCEPT-WITH-NITS on the revision at `e35e4e51`; its quotation nit is applied at `6bbdce88`. The Kretschmann–Schlingemann–Werner journal reference stays marked unverified.

All 5 reviews are kept in full. [Reviews][reviews] A normal merge commit makes the evidence review, the plan, the report and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Lemma C, Theorem S, the K5 derivation, the Remark on Theorem 4 | Preserved paper proofs with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1216][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| The diamond-norm form (SD-1-◇), the coverage factor (SD-1-C), the optimal constant, O4 and UN1-a | Open; O4 and UN1-a deferred. | [#1216][issue] | Separately authorized work. |
| OI supply of the δ-conditions (O5); a physical error model | Open. | [#1216][issue] | Separately authorized work (§A.29). |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The base is `bfb66ac35435cb89bcb898167a103d3132d641a9`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| The units 2 and 3 records (`../unit2/`, `../unit3/`): δ-forms, N1, Theorem 2 steps 5–6, Theorem 4, the control theories; `papers/Main.md`; the kernel definitions named | Inherited premises and controls | Support on `main` with the partially verified standing those records state; Theorem S is conditional on N1. |
| Sion (1958); Cuesta–Wolf (2019); McKenney–Vignati; Kretschmann–Schlingemann–Werner; Regula–Takagi–Gu (2021); Jiang–Wang–Wang (2021); Müller-Hermes–Reeb–Wolf (2016) | Minimax theorem; literature assessment and novelty context | Provenance for attribution; Sion's theorem is used with its stated hypotheses. |
| Owner decisions quoted in the report (O1 confirmation; the literature deviation) | Plan precondition and deviation 5 | Provenance of authority; also recorded in the body of [#1657][pr]. |
| [Evidence review and plan at their own commit][plan] | Objects, statements, rule, controls, plan-before-argument order | Support carried by this normal merge. |
| [Report at its own commit][report] | Proofs, verdicts and scope | Support carried by this normal merge. |
| [Issue #1216][issue] | Accountable planning record | Provenance. |
| [Owner authorization][owner] | Authorization of the paper unit | Provenance of authority. |
| [Draft PR #1657][pr] and its review comment | Review history | Provenance of model review. The files are retained in Git. |
| [Owner merge decision][landing-owner] | Authority for this normal merge | Provenance of authority, quoted below. |

## Owner decision

Owner `amaybaum`, in the Claude Code conversation on 2026-11-30, received by 09:33 UTC. Quoted verbatim. [Owner decision][landing-owner]

> Approved: merge #1654–#1658 after preservation checks and green CI.

[issue]: https://github.com/amaybaum/incompleteness/issues/1216
[pr]: https://github.com/amaybaum/incompleteness/pull/1657
[owner]: https://github.com/amaybaum/incompleteness/issues/1216#issuecomment-7272838097
[evidence]: https://github.com/amaybaum/incompleteness/blob/bd33a12318df2e3b8e25cea338e2924dce4e9a48/verification/programmes/oi-qm/approximation/soundness-dimension-20261130/EVIDENCE.md
[plan]: https://github.com/amaybaum/incompleteness/blob/bd33a12318df2e3b8e25cea338e2924dce4e9a48/verification/programmes/oi-qm/approximation/soundness-dimension-20261130/PLAN.md
[report]: https://github.com/amaybaum/incompleteness/blob/6bbdce88da384ea07d47f91694eb2c0206429a10/verification/programmes/oi-qm/approximation/soundness-dimension-20261130/REPORT.md
[reviews]: https://github.com/amaybaum/incompleteness/pull/1657#issuecomment-7273930501
[landing-owner]: https://github.com/amaybaum/incompleteness/pull/1657#issuecomment-7274369450
