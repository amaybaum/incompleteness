# Preservation of the LINAFF-SEL-1 result

**Accountable issue.** [#1049][issue]. **Guiding pull request.** [#1656][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan and history. The A5 records on `main` leave linearity (A5) a posit and test candidate principles against the affine counterexample S1. This unit decides, on paper, which carrier the corpus physically warrants for an invariant-law requirement on the observer-level lift, whether stationarity there is more than a relocation of linearity to fixed-point existence, and whether it has an independent consequence. [Report][report]

**Goal link (§A.47).** #1049 (Foundational): decide whether stationarity of the observer-level lift is an independently justified principle that selects linear over affine dynamics. Stationarity is not adopted.

## Result and evidence layer

For the observer-level lift `Φ(u, v) = (v, Av − u + b)` and the carriers the corpus states:

| Statement | Result | Provenance | Support |
| --- | --- | --- | --- |
| S0 | On the real lift: a stationary law exists ⟺ the resonant offset vanishes ⟺ a fixed point exists ⟺ the map is linearizable by a translation (each direction separately); this does not show that the original affine offset vanishes | Uniform case prior corpus; general form new | Paper proof |
| Q-R | The corpus states the real cover for the lift, but no stated premise makes it the physically required carrier, and no stated premise fixes how a `ℤ/q` offset is carried to a real one; stationarity is not a function of the offset class | Representative non-invariance new | Paper proof and source reading |
| RC | Stationarity replaces linearity by fixed-point existence; no justification found bears on the offset through an absolute readout | New to the corpus | Source reading |
| Q-E, S1 | E-1 to E-4 fail; S1 is not excluded on its stated carrier `ℤ/5` | E-4 telescoping identity new | Paper proof |

The committed rule gives first match D4, outcome (d): representation-dependent, conditional on SM:232; stationarity is not reported as a physical selection. The assumption-watch marker AW-LINAFF-1 records that the "no stationary law at nonzero offset" statements found under the recorded searches concern the real cover and bear on the substratum only through SM:232 and a carrying map. Criterion (d) was run as written; testing against a lift of S1 is not pursued.

Preservation retains paper proofs with independent non-author model review. No Lean was built and no computation is relied on.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| [EVIDENCE.md][evidence] | `e4f191f38fe5860f887b44cb250993b36978927b` | `f018b81dee183b229fb8d4a6197830ffe9f267648b91ef3b513eb966f7824bc9` |
| [PLAN.md][plan] | `adfb71c15df4834f4afc47f567003c2e6e35aa5c` | `3da29ae8aa362508f5d3c2ef3fd19189faaf3947ec3ae3417542083a643e6658` |
| [REPORT.md][report] | `0f41303442fd0608c674d7f5fed5210ae02eca92` | `cdb626e8ccc3cfabab600deb1e18017c28505de41c1ba11cbebcf2816198531c` |

- A non-author model reviewer returned REVISE on the plan at `980b3f98`, REVISE on three narrow points at `fa80f522`, and ACCEPT-WITH-NITS at `e4f191f3`; the nits are applied at `adfb71c1`.
- A non-author model reviewer returned ACCEPT-WITH-NITS on the report at `72298a04`, with no blocking finding; its nine nits are applied at `0f413034`, which changes no verdict, control or decision.

All 4 reviews are kept in full. [Reviews][reviews] A normal merge commit makes the evidence review, the plan, the report and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| The [P-here] steps (S0 general form, S6a/S6b, Q-R(a), the representative non-invariance, the Haar argument on `ℤ/q` lattices, E-4) and the readings of Q-R, Q-M and RC | Preserved paper proofs with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1049][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| AW-LINAFF-1 | Exploratory marker; propagation to the citing records is an owner decision. | [#1049][issue] | An owner decision on routing. |
| A5 itself; a principle selecting zero offset; the SM:232 bridge | Open. | [#1049][issue] | Separately authorized work (§A.29). |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The base is `bfb66ac35435cb89bcb898167a103d3132d641a9`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| A5-LA, qbeta, unit A, unit C, complex-carrier, F-SLICE-HZM and the other `verification/` records; `papers/SM.md`, `papers/Main.md`, `papers/Substratum.md` | Prior results, controls and quoted premises | Support on `main`. |
| External standard results (Haar measure on compact groups; linear algebra) | Standard statements | Provenance for attribution. |
| [Evidence review and plan at their own commit][plan] | Objects, statements, rule, controls, plan-before-argument order | Support carried by this normal merge. |
| [Report at its own commit][report] | Proofs, verdicts and scope | Support carried by this normal merge. |
| [Issue #1049][issue] | Accountable planning record | Provenance. |
| [Owner authorization][owner] | Authorization of the paper unit | Provenance of authority. |
| [Draft PR #1656][pr] and its review comment | Review history | Provenance of model review. The files are retained in Git. |
| [Owner merge decision][landing-owner] | Authority for this normal merge | Provenance of authority, quoted below. |

## Owner decision

Owner `amaybaum`, in the Claude Code conversation on 2026-11-30, received by 09:33 UTC. Quoted verbatim. [Owner decision][landing-owner]

> Approved: merge #1654–#1658 after preservation checks and green CI.

[issue]: https://github.com/amaybaum/incompleteness/issues/1049
[pr]: https://github.com/amaybaum/incompleteness/pull/1656
[owner]: https://github.com/amaybaum/incompleteness/issues/1049#issuecomment-7272955482
[evidence]: https://github.com/amaybaum/incompleteness/blob/e4f191f38fe5860f887b44cb250993b36978927b/verification/programmes/substratum/a5-linear-affine-20261104/linaff-sel-20261130/EVIDENCE.md
[plan]: https://github.com/amaybaum/incompleteness/blob/adfb71c15df4834f4afc47f567003c2e6e35aa5c/verification/programmes/substratum/a5-linear-affine-20261104/linaff-sel-20261130/PLAN.md
[report]: https://github.com/amaybaum/incompleteness/blob/0f41303442fd0608c674d7f5fed5210ae02eca92/verification/programmes/substratum/a5-linear-affine-20261104/linaff-sel-20261130/REPORT.md
[reviews]: https://github.com/amaybaum/incompleteness/pull/1656#issuecomment-7273849989
[landing-owner]: https://github.com/amaybaum/incompleteness/pull/1656#issuecomment-7274367730
