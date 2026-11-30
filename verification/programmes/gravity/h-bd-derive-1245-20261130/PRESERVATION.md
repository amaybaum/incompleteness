# Preservation of the H-BD derive-or-eliminate result

**Accountable issue.** [#1245][issue]. **Guiding pull request.** [#1658][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan and history. The landed H-BD round shows that H-BD cannot be derived under its stated conditions and that the causal cone suffices for the uses it traced. This unit decides, on paper, whether every statement in the corpus that cites H-BD or one-layer content needs H-BD, and whether a weaker statement that keeps a fixed thin layer holds in the selected model. [Report][report]

**Goal link (§A.47).** #1245 (High): decide which uses of H-BD the exact collar form can carry and where a residual need lies. E3-VOL stays deferred.

## Result and evidence layer

For counting-measure H-BD, mathematical possibility within the stated model, at the GR cut:

| Statement | Result | Provenance | Support |
| --- | --- | --- | --- |
| Part 1 | Every clause in `papers/`, `book/` and the 63 verification files that cite H-BD is unconsumed, carried exactly by the collar form, or excluded with its need named, except five clauses that need a fixed one-layer sector only through the E3 cardinality reading | Per-clause trace new; direction prior in r5 | Paper trace over the cone (kernel for the single-alphabet pointwise step) |
| N3 sufficiency | For those five clauses, one-layer content is necessary but not sufficient: the landed E3-VOL record shows the E3 cardinality reading contradicted by the visible configuration space alone | Elaborating the landed E3-VOL record | Paper |
| Part 2 | In the selected model no map of a fixed-thickness layer reproduces the visible law for `8k′+14 ≤ m ≤ N_acc`, through a multi-step rank lower bound (R-tri, R-low, B-up) | New to the corpus | Paper proof |
| W0, R-b | The cone implies the weaker statement up to its own depth; the weaker statement does not imply H-BD | New as stated | Paper proof |

The committed rule gives GAP for counting-measure H-BD, conditional on the E3 cardinality reading, which stays deferred; every non-E3 consumer meets the ELIMINATED condition. L10 (measure-form H-BD) is a scope exclusion and remains the open derivation-side route. No manuscript assumption is changed by this record; a restatement of the non-E3 sites is a separate correction under its own review.

Preservation retains paper proofs with independent non-author model review. No Lean was built and no computation is relied on.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| [EVIDENCE.md][evidence] | `5602c0431c7c90997d72dff67859401c84ad5268` | `549dc9d8cc9a766b5c759b69db2923922efb2a0f8549879804fec1cc40236b15` |
| [PLAN.md][plan] | `5602c0431c7c90997d72dff67859401c84ad5268` | `46219caa0f137a6d85bf3a5153ad65ea4a17787e5f09227a326c5676f2a0d936` |
| [REPORT.md][report] | `7577b16d3928c710aabf4d02390e823365ca1308` | `e89534819affd01cf157e793f54a3afdf47278f874268bf750ef8ad10ffd85b0` |

- A non-author model reviewer returned REVISE on the plan at `d9fa32b6` and ACCEPT-WITH-NITS on the revision at `96d9e747`; the nits are applied at `5602c043`.
- A non-author model reviewer returned REVISE on the report at `7671685` on two text findings, with all mathematics confirmed by hand, and ACCEPT-WITH-NITS on the revision at `66877721`; its range nit is applied at `7577b16d`, which changes no verdict label, control or derivation.

All 4 reviews are kept in full. [Reviews][reviews] A normal merge commit makes the evidence review, the plan, the report and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Part 1 labels and the collar statements; W0, R-b, L-lin (m ≥ 2), L-obs, R-tri, R-low, B-up and the firing condition | Preserved paper proofs with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1245][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| E3-VOL and the E3-coupled uses (U1, U3a, U5a, U10a, U12g) | Open; deferred by the owner. | [#1245][issue] | A decision on E3-VOL. |
| L10 (measure-form H-BD); cuts other than the GR cut; `q > 2` | Open. | [#1245][issue] | Separately authorized work. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The base is `bfb66ac35435cb89bcb898167a103d3132d641a9`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| The landed H-BD round (REPORT-r5 and its records), the r1-l8 audit (WIP), the 63 verification files that cite H-BD; `papers/GR.md`, `papers/Substratum.md`, `papers/Main.md`, `book/`; the kernel declarations named | Cone, transfer, one-step results, consumer trace, the E3-VOL record | Support on `main`; r5's R1/R2 inform route choice only, and the r1-l8 audit is provenance. |
| #1244 comments 6817631738 and 6818164393 | Controls K1–K3 and the site list | Provenance; the controls are recomputed in the report. |
| [Evidence review and plan at their own commit][plan] | Objects, statements, rule, controls, plan-before-argument order | Support carried by this normal merge. |
| [Report at its own commit][report] | Proofs, verdicts and scope | Support carried by this normal merge. |
| [Issue #1245][issue] | Accountable planning record | Provenance. |
| [Owner authorization][owner] | Authorization of the paper unit | Provenance of authority. |
| [Draft PR #1658][pr] and its review comment | Review history | Provenance of model review. The files are retained in Git. |
| [Owner merge decision][landing-owner] | Authority for this normal merge | Provenance of authority, quoted below. |

## Owner decision

Owner `amaybaum`, in the Claude Code conversation on 2026-11-30, received by 09:33 UTC. Quoted verbatim. [Owner decision][landing-owner]

> Approved: merge #1654–#1658 after preservation checks and green CI.

[issue]: https://github.com/amaybaum/incompleteness/issues/1245
[pr]: https://github.com/amaybaum/incompleteness/pull/1658
[owner]: https://github.com/amaybaum/incompleteness/issues/1245#issuecomment-7272956920
[evidence]: https://github.com/amaybaum/incompleteness/blob/5602c0431c7c90997d72dff67859401c84ad5268/verification/programmes/gravity/h-bd-derive-1245-20261130/EVIDENCE.md
[plan]: https://github.com/amaybaum/incompleteness/blob/5602c0431c7c90997d72dff67859401c84ad5268/verification/programmes/gravity/h-bd-derive-1245-20261130/PLAN.md
[report]: https://github.com/amaybaum/incompleteness/blob/7577b16d3928c710aabf4d02390e823365ca1308/verification/programmes/gravity/h-bd-derive-1245-20261130/REPORT.md
[reviews]: https://github.com/amaybaum/incompleteness/pull/1658#issuecomment-7274067457
[landing-owner]: https://github.com/amaybaum/incompleteness/pull/1658#issuecomment-7274371264
