# Preservation of the O-KT dimension-seam result

**Accountable issue.** [#914, row 6][issue]. **Guiding pull request.** [#1647][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its plan and evidence history. The result shows that, on compact convex bodies with nonempty interior, the relation between K∞-Drive and K∞-Trans depends on the carrier dimension. The earlier records state that no theorem derives transitivity from `ElementaryDrivability` on a general body, and the kernel's drive-level separation is fixed at `d = 4`. This report states the relation, at paper level, in every dimension. [ROADMAP K∞ entry][roadmap] · [K∞ seams audit][seams] · [Kernel separation at `d = 4`][transsep]

**Goal link (§A.47).** F2(b) Sufficiency, through the K∞ seams (row 6): keep a reproducible statement of where K∞-Trans is redundant given K∞-Drive and where it is an independent premise, so later work on #914 does not treat Trans uniformly across `d`.

## Result and evidence layer

| `d` | Result | Support |
| --- | --- | --- |
| `d ≤ 2` | No body has a drive (D1). | Paper proof from kernel inputs. |
| `d = 3` | Every drive's words are boundary transitive, and the body is a `Q`-ball, an affine image of the Euclidean ball (D2). | Paper proof from kernel inputs. |
| `d ≥ 4` | Some drivable body is not boundary transitive under its drive (D3), also with `RelStrictConvex` (D3′). | Kernel at `d = 4` (`TransSeparation`); paper for `d > 4`. |
| `d ≥ 4` | Drive and Trans together do not fix `d = 3`: a drive on `eball 4` is boundary transitive (D6 refuted). | Paper proof. |

No polytope has a drive (D4, kernel core B5 with one paper step). The circularity audit (D5) finds a Trans-free kernel route to the dimension through `DenseOrbit`, whose premise `DenseBoundaryOrbit` is itself unsourced. The committed rule gives the outcome SEAM-ROUTE.

Novelty is scoped by the report's recorded search (§A.19) of `OIBridge/`, the `verification/` records, `papers/`, `book/` and #914. D3 and D3′ for `d > 4`, and D6, were not found in that record. D3 and D3′ at `d = 4` were previously established in the kernel. D1 and D2 are not called new. An earlier T-DRIVE3 sketch recorded in #914 and an off-repository planning record lie outside the searched record and may overlap any of these results.

Preservation retains paper proofs with independent non-author model review. No Lean was built for this unit. The sourcing of Drive, of Trans and of `DenseBoundaryOrbit`, Kₙ and K2 remain open. [Report][report]

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| [PLAN.md][plan] | `c0c58e9518b9b4865032493a0a29be981b6f7cbc` | `e5a16ad8a37e08e989cc93e09066944e51e6a26fb5561d6153cbc99abda5f7f7` |
| [REPORT.md][report] | `33b678f2e5e31d13a36a03f0183c63a6d24a65df` | `734b68d81b6c93d74378c9d8ea69fb39d017f0a1fa17669f0901e5ed7ed8fe06` |

- A non-author model reviewer returned REVISE on the plan at `cd3a0213` and ACCEPT-WITH-NITS on the revision at `c0c58e95`, before the argument. [Plan review][plan-review]
- A non-author model reviewer returned REJECT on the report at `bfe7a780` for two incorrect novelty and support-layer claims and eight nits, with all seven verdicts and the outcome confirmed. The review is kept in full. [Result review][reject]
- The text-only revision at `953f5c0c` received a targeted re-check: ACCEPT-WITH-NITS. Its two wording nits on the novelty record are applied at `33b678f2`, which changes no verdict. [Re-check][recheck]

A normal merge commit makes the plan, the report and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Every [P] item of the report's Contribution table and support layers: L0; D1, D2, D4; the report's own witnesses for D3 and D3′ in every `d ≥ 4`; D6 refuted; D5's ROUTE classification within its stated search scope, with the `IsNot` supply and `DenseBoundaryOrbit` transport; C3's `d = 1` transport, C4 and C5; the row-6 finding | Preserved paper proofs from cited kernel inputs, with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#914, row 6][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| D3 and D3′ at `d = 4` | Kernel-checked (`TransSeparation`, KTRANS-SEP-1). | [#914, row 6][issue] | None for the statements as kernel-proved. |
| Sourcing of K∞-Drive, K∞-Trans and `DenseBoundaryOrbit`; Kₙ; K2 | Open. | [#914, rows 5–7][issue] | A sourcing argument stated in OI's own terms (§A.29), or the subsystem principles rows 5 and 7 name. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The base is `f076f4c2e5f72cf81657432ce1303daeadad98ba`. Every kernel name the report cites is read at that commit, in `verification/lean-mathlib/OIBridge/`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Kernel declarations in `OIBridge/` (`InvariantInnerProduct`, `OrbitNormalization`, `OrbitGeneration`, `TransitiveBody`, `KInfFoundations`, `K1Bridge`, `K2Guard`, `CompositeDimension`, `RelcSelectBlock`, `RelcSelectC5`, `DenseOrbit`, `TransSeparation`, and the other modules named in the D5 search, including `NativeGateBall` and `GaugeDimension`) | Kernel inputs of L0 and D1–D6, the controls and the D5 routes | Support on `main`. |
| [ROADMAP K∞ entry][roadmap] and [K∞ seams audit][seams] | The recorded absence of a general Drive ⇒ Trans theorem | Support on `main` for the comparison. |
| `round-ktrans-sep-1-omega4/` and the other `verification/` and `verification/lean/` records named in the search | Scope of the novelty search | Support on `main` for the search record. |
| `papers/` and `book/` | Scope of the novelty search; spatial `d = 3` derivations | Support on `main`. |
| [Plan at its own commit][plan] | Statements, decision rule and plan-before-argument order | Support carried by this normal merge. |
| [Report at its own commit][report] | Proofs, verdicts, novelty record and scope | Support carried by this normal merge. |
| [#914 comment 6563412926][p12] | P-12 listing of `TransSeparation:517`; the T-DRIVE3 sketch's existence and grade | Provenance. The report uses neither text as a premise. |
| T-DRIVE3 sketch and the off-repository planning record | Novelty qualification only | Provenance. Their content is not used. |
| [Issue #914][issue] | Accountable planning record; rows 4–7 as quoted | Provenance. |
| [Row-6 correction][row6] | Planning correction crediting the kernel witness | Provenance. |
| [Owner scope, THREADS][owner] | Authorization of the paper unit | Provenance of authority. |
| [Draft PR #1647][pr] and its review comments | Record of review and custody | Provenance of model review. The plan and report are retained in Git. |
| [Owner merge decision][landing-owner] | Authority for this normal merge | Provenance of authority, quoted below. |

## Owner decision

Owner `amaybaum`, in the Claude Code conversation on 2026-11-30, received by 07:01:08 UTC. The authorization recorded on GitHub is quoted verbatim. [Owner decision][landing-owner]

> Approve merging #1647, subject to its existing mandatory checks and preservation requirements.
>
> 1. Merge O-KT PR #1647 at the accepted, nit-corrected result, subject to the existing mandatory checks. Preserve its scientific scope, novelty qualifications and evidence history.
> 2. Use option (b) for row 6 of #914. Post an append-only correction containing the exact replacement row and a reference to the existing kernel witness. Leave the issue body unchanged.
>
> No additional O-KT mathematical verification or planning cycle is required.
>
> The O-KT merge recommendation is based on the reported independent acceptance and corrected novelty classification.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1647
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7270338427
[p12]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563412926
[row6]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7271276925
[plan]: https://github.com/amaybaum/incompleteness/blob/c0c58e9518b9b4865032493a0a29be981b6f7cbc/verification/programmes/oi-qm/reconstruction/o-kt-914-20261130/PLAN.md
[report]: https://github.com/amaybaum/incompleteness/blob/33b678f2e5e31d13a36a03f0183c63a6d24a65df/verification/programmes/oi-qm/reconstruction/o-kt-914-20261130/REPORT.md
[plan-review]: https://github.com/amaybaum/incompleteness/pull/1647#issuecomment-7270765175
[reject]: https://github.com/amaybaum/incompleteness/pull/1647#issuecomment-7271056383
[recheck]: https://github.com/amaybaum/incompleteness/pull/1647#issuecomment-7271203206
[landing-owner]: https://github.com/amaybaum/incompleteness/pull/1647#issuecomment-7271275182
[roadmap]: https://github.com/amaybaum/incompleteness/blob/f076f4c2e5f72cf81657432ce1303daeadad98ba/verification/ROADMAP.md#L1042-L1046
[seams]: https://github.com/amaybaum/incompleteness/blob/f076f4c2e5f72cf81657432ce1303daeadad98ba/verification/audits/foundations/kinf-seams-audit.md#L21-L29
[transsep]: https://github.com/amaybaum/incompleteness/blob/f076f4c2e5f72cf81657432ce1303daeadad98ba/verification/lean-mathlib/OIBridge/TransSeparation.lean#L517
