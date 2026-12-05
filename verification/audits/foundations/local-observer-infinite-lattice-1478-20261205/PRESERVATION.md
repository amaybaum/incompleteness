# Consolidated preservation of the infinite-lattice paper results

**Scope and rationale.** Preserve two independently reviewed paper results under #1479 and #1478. The first separates local Stage 2 statements from hypotheses of the composite reconstruction. The second calculates a complete finite-window law on that same specified model and tests the information lost by iterating its one-step channel. Keeping the records together makes the supporting construction and the finite-record result available on the same history. [Owner preparation decision](https://github.com/amaybaum/incompleteness/pull/1528#issuecomment-7437221077) · [#1479](https://github.com/amaybaum/incompleteness/issues/1479) · [#1478](https://github.com/amaybaum/incompleteness/issues/1478)

## Findings and limits

- **#1479.** On the stipulated $\mathbb Z^d$ lattice with finite alphabet $R=\mathbb Z/q\mathbb Z$, the center-free additive nearest-neighbor rule with a unit minus-past coefficient gives a local inverse, finite dependence cone and reversal. In three dimensions the finite local cubic link decomposition and the Q1 checkerboard and staggered identities apply. The normalized product law gives reciprocal finite-window endpoint probabilities for the stated read cuts and equal root weights, using P6 and the given reversal. The historical finite-count statement keeps its own domain. Physical dimension selection, observer normalization and effective response, physical gauge and matter, and effective time reversal retain their named conditions. Theorem 23 retains its finite scope, including Stage 1's common return and Stage 3's H-count requirement. The precise dependencies are in the report's Stage 2 table and boundary section. [Reviewed result](https://github.com/amaybaum/incompleteness/blob/99231bc12148861c08da7d935b29846f13f57aba/verification/audits/foundations/infinite-lattice-stage2-1479-20261205/STAGE-2-RESULT.md#stage-2-dependencies)
- **#1478.** The fixed passive read of the origin and its six neighbors at ticks zero, one and two uses the wave rule on $\mathbb F_3$ and the supplied independent uniform initial slices. Its full record law agrees on $\mathbb Z^3$ and the matched side-eight torus because the finite dependency patch preserves every used stencil incidence and joint input weight. The direct lag-two matrix agrees with the square of the one-step matrix, and all two-read marginals agree. The three-read event in the plan has mass $1$ in the actual joint law and $1/3$ under iteration of the one-step channel. Their total variation distance is $2/3$. This is a result about a specified classical deterministic model with a supplied law and diagonal read. Its equivalence applies to that read and horizon. Physical availability of the read, law selection and a general Structure equivalence remain open. [Reviewed result](https://github.com/amaybaum/incompleteness/blob/82f5dfdc5ea33ca1fdd864581081c3963bc8d2b5/verification/audits/foundations/local-observer-infinite-lattice-1478-20261205/RESULT.md#complete-law-and-the-one-step-channel)

## Evidence custody and verification

Both original plan and result pairs are kept byte-identically. The consolidation incorporates the two reviewed result heads as ancestors, so the plan-to-result histories and the exact #1479 proof cited by #1478 remain reachable when the package lands through a normal merge. Preserve both original research branches.

| Record | Reviewed result head | Preserved file | Git blob |
| --- | --- | --- | --- |
| #1479 | 99231bc12148861c08da7d935b29846f13f57aba | PLAN.md | 3a0718bd09b2d896453bcbde05b2df6235b8ca04 |
| #1479 | 99231bc12148861c08da7d935b29846f13f57aba | STAGE-2-RESULT.md | 37406859f61fe0d1a96b6891c61e353cc284b4e4 |
| #1478 | 82f5dfdc5ea33ca1fdd864581081c3963bc8d2b5 | PLAN.md | 7ac8a63385b0f945ec4757eb5fd8f83dfa29e427 |
| #1478 | 82f5dfdc5ea33ca1fdd864581081c3963bc8d2b5 | RESULT.md | 214871ba5d4c27ff1f04d996a11a08e254d97226 |

The independent non-author result reviews re-derived the stated paper arguments. Both result heads passed ordinary CI. This custody record relies on those existing reviews and records no new scientific claim or kernel verification. The package's ordinary CI concerns its own branch and repository checks. [#1479 review](https://github.com/amaybaum/incompleteness/pull/1764#issuecomment-7435649715) · [#1479 CI](https://github.com/amaybaum/incompleteness/actions/runs/47504244736) · [#1478 review](https://github.com/amaybaum/incompleteness/pull/1765#issuecomment-7436958574) · [#1478 CI](https://github.com/amaybaum/incompleteness/actions/runs/47512837805)

### Support trace

- The A1-retirement, Q1, P6 and R1-INF records and the Substratum, SM and Structure passages referenced by the two reports are pinned to main's history at 5d88dc88e05acea8aef29824b40610faefde2d71. Their use retains the source scopes stated in the reports. [Example primary statement](https://github.com/amaybaum/incompleteness/blob/5d88dc88e05acea8aef29824b40610faefde2d71/papers/Substratum.md#L143) · [Structure scope](https://github.com/amaybaum/incompleteness/blob/5d88dc88e05acea8aef29824b40610faefde2d71/papers/Structure.md#L769)
- The reports use their individually approved plan snapshots as support for the comparison and stopping rules. The package carries both plans and their original commit ancestry, including #1479 plan f0559b3d6a7de56b17b754e8d3b58acd6571f4ea and #1478 plan c6dc45f9e9ff497f4071d5ff60f004fc7fc73082. #1478 uses #1479's wave rule, finite-coordinate setup and invariant law directly. The supporting result and its exact commit land together with the dependent record.
- The approval and review comments record authority and review provenance. Issue links give accountability and the state of physical or broader mathematical obligations. The CI links record the checks on the respective heads.

### Remaining obligations

| Accountable issue | Current evidence | What would close the gap |
| --- | --- | --- |
| #1479 | Local proofs and probability reciprocity on the stated branch. The normalized observer kernel and continued response remain conditional. | A physically justified observer projection and the continuation or inverse where the effective response needs it. The composite theorem retains its finite return and counting inputs until replacements are proved. |
| #1478 | Exact three-read law under the stated reference law, read and horizon. | Independently sourced preparation and reads for a physical realization. Wider interface or cardinality-neutral Structure claims require their own proofs and scopes. |
| #1066 | Six geometric directions and their conditional representation. Physical carrier completeness remains open. | Evidence for a native excitation coupling that can distinguish additional carrier modes. |

The separate package merge requires an exact-head owner decision. Physical measurement sourcing remains **NOT PASSED**.
