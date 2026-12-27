# Preservation of the O-P2G result

**Accountable issue.** [#914][issue]. **Guiding pull request.** [#1650][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its plan, evidence review and history. The finite P2-G claim (Claim E) was verified with independent review on 2026-11-01 and is held in Issue comments only. This unit states and proves its measure-theoretic form on standard Borel carriers, including infinite lattices, and shows which form of the finite full-support hypothesis carries over. [Prior record][claim-e] · [Report][report]

**Goal link (§A.47).** P2-G under #914: decide whether the finite obstruction to exact two-tick current-slice recovery extends to infinite carriers, and under which condition on the probability law, so that later work on probability-law sourcing knows which laws the obstruction binds.

## Result and evidence layer

For a standard Borel copy-form bijection with current-slice single-time readouts at two consecutive ticks:

| Statement | Result | Provenance | Support |
| --- | --- | --- | --- |
| D1 | Under H-ac, no nontrivial function is exactly recovered (one direction; the converse fails, C7) | New to the corpus in its H-ac form | Paper proof |
| D2 | A prior equivalent to the product of a reference measure with nonsingular fibres (H-eq) propagates to every tick and gives H-ac; finite H-eq is full support with bijective fibres, both directions | Propagation new to the corpus; triviality of the common part standard, re-proved | Paper proof |
| D3 | I1 (K1), I2 (rule h) on `ℤ^d` and I3 (the SM ring rule) on `ℤ` with product Haar satisfy H-eq | New to the corpus | Paper proof |
| D4 | Topological full support does not suffice: an atomic full-support prior on I1 (`d = 1`, `ℤ/2`) admits recovery | New to the corpus | Paper proof (existence on one instance) |
| D5 | The A′ bounds hold under product Haar with Haar-preserving fibres | Finite bounds prior corpus; infinite-carrier extension new to the corpus | Paper proof |

The committed rule gives AE-VERIFIED. The exact two-tick criterion is triviality of the intersection of the completed σ-algebras (both directions). Under the §A.31 pressure test, D4 is not read as a record mechanism: its prior is selected for the recovery it permits. The obstructions rest on a prior equivalent or equal to product Haar, which is a hypothesis, not a sourced law.

Preservation retains paper proofs with independent non-author model review. No Lean was built and no computation is relied on.

**Recorded deviation.** During planning, an unrecorded exhaustive search over supports on `(ℤ/3)²` located the support of control C7. It was an unauthorized departure from the unit's paper-only scope. The independent reviewer established that the hand derivation in the report's §7 independently establishes C7's known answer, and that the preregistered controls were not compromised. On the owner's condition the deviation is accepted as documented and non-blocking. The search is not evidence. [Deviation record][deviation]

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| [EVIDENCE.md][evidence] | `9b3e6f2ca9d8a062ad8c2ef412df331e0e65dfa8` | `fb85372cb23d78f14e4883bd0f47e5c4f4e4208f8837902a4de8a7efb081bc74` |
| [PLAN.md][plan] | `9b3e6f2ca9d8a062ad8c2ef412df331e0e65dfa8` | `673cd25ea121347e2cb21a1255ccedd8b55a2cbe3173d0d8b1dfc6a4ba0b3b0f` |
| [REPORT.md][report] | `cebc836489634270e876fe36c9cabd86c170e025` | `09bd8b0ce9c82b8b2f6a9caec09ea7df52689db48e56d3a03cc6243fd02e1892` |

- A non-author model reviewer returned REVISE on the plan at `99d5e9a0` and ACCEPT-WITH-NITS on the revision at `fbb742d1`, before the argument; its nits are applied at `9b3e6f2c`.
- A non-author model reviewer returned ACCEPT-WITH-NITS on the report at `acd0b8de`, with one blocking text finding on the completed σ-algebras, answered the owner's control-integrity question, and returned ACCEPT on the revision at `cebc8364`.

All five reviews are kept in full. [Reviews][deviation] A normal merge commit makes the evidence review, the plan, the report and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| D1–D5, L0–L2 and the controls | Preserved paper proofs with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| Claim E itself (finite carriers) | Paper proof with one independent model review, held in Issue comments only; reproduced here as control C1 at statement level. | [#914][issue] | Landing the finite proof on `main`, or a kernel formalization. |
| Recovery under non-atomic full-support priors singular to product Haar; approximate statements under non-uniform priors; non-consecutive ticks; a sourced law | Open. | [#914][issue] | Separately authorized work; for the law, a sourcing argument stated in OI's own terms (§A.29). |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The base is `ce99ef6949ecbe50736a60013f3258a0d72ea239`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| `papers/SM.md` and the `verification/` records cited in EVIDENCE.md and the report (o-ret-routes, O-ACC, round-k1-rdy-1, R1-INF, native-apparatus-source receipts) | I3's definition; prior corpus citations of P2-G; context | Support on `main`. |
| External sources (Gács–Körner 1973, Witsenhausen 1975, Berti–Pratelli–Rigo 2008, Kechris, Kallenberg, Gray) | Standard statements, each used only as it names | Provenance for attribution; every load-bearing step is re-proved or used with its stated hypotheses. |
| [Evidence review and plan at their own commit][plan] | Prior record, novelty and external searches, statements, rule, controls, plan-before-argument order | Support carried by this normal merge. |
| [Report at its own commit][report] | Proofs, verdicts and scope | Support carried by this normal merge. |
| [#914 comments 6563955678 and 6563965955][claim-e] | Claim E and its prior review, reproduced as C1 | Provenance; C1 restates the claim at statement level and the unit proves its own statements. |
| [Issue #914][issue] | Accountable planning record | Provenance. |
| [Owner authorization][owner] | Authorization of the paper unit | Provenance of authority. |
| [Draft PR #1650][pr] and its record comment | Review history and the deviation record | Provenance of model review. The files are retained in Git. |
| [Owner merge decision][landing-owner] | Authority for this normal merge | Provenance of authority, quoted below. |

## Owner decision

Owner `amaybaum`, in the Claude Code conversation on 2026-11-30, received by 07:55 UTC. The authorization recorded on GitHub is quoted verbatim. [Owner decision][landing-owner]

> Approve merging #1650, subject to its preservation record, mandatory CI and landing requirements.

> Approved as written.
>
> Proceed with all four items:
>
> * Preserve and merge O-P2G #1650 after its mandatory checks pass.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1650
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7271570555
[claim-e]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563955678
[evidence]: https://github.com/amaybaum/incompleteness/blob/9b3e6f2ca9d8a062ad8c2ef412df331e0e65dfa8/verification/programmes/oi-qm/reconstruction/o-p2g-914-20261130/EVIDENCE.md
[plan]: https://github.com/amaybaum/incompleteness/blob/9b3e6f2ca9d8a062ad8c2ef412df331e0e65dfa8/verification/programmes/oi-qm/reconstruction/o-p2g-914-20261130/PLAN.md
[report]: https://github.com/amaybaum/incompleteness/blob/cebc836489634270e876fe36c9cabd86c170e025/verification/programmes/oi-qm/reconstruction/o-p2g-914-20261130/REPORT.md
[deviation]: https://github.com/amaybaum/incompleteness/pull/1650#issuecomment-7272082023
[landing-owner]: https://github.com/amaybaum/incompleteness/pull/1650#issuecomment-7272306546
