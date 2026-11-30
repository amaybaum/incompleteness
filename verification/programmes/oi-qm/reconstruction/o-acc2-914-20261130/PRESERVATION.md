# Preservation of the O-ACC successor result

**Accountable issue.** [#914][issue]. **Guiding pull request.** [#1653][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan and history. The O-ACC record on `main` leaves the native record protocol unsourced under product Haar. This unit decides, on paper, whether a law selected by independently fixed criteria opens the previous-slice value channel, and what kind of channel it is. [O-ACC record][oacc] · [Report][report]

**Goal link (§A.47).** O-ACC under #914, and through it probability-law sourcing: keep a reproducible statement of which law-level property opens the value channel, and whether any independently selected law supplies a record, so later work separates statistical correlation from a written, held or persistent record.

## Result and evidence layer

For laws invariant under the rule and every translation, with the admissible readouts of the plan:

| Statement | Result | Provenance | Support |
| --- | --- | --- | --- |
| S1 | The value channel is open (VR-stat) exactly when consecutive slices are dependent; both directions | New to the corpus in this form; the finite fact is prior (O-P2G D5, #914 audit) | Paper proof |
| T1, T2, T4 | Product Haar, the lifted torus counting laws and the noise-selected law have independent slices; the noise criterion selects only Haar for every `d` | T1 prior corpus (O-ACC Prop. 3), re-derived; T2 and T4 new or re-derived as the report states | Paper proof |
| T3 | The Bernoulli-limit laws (A3) | Open (C-ENV D1) | — |
| G0–G5 | The `d = 1` Gibbs probe opens the channel statistically (G1), admits no exact recovery (G2, G3), fails the criteria (G4) and is fine-tuned under noise (G5) | New to the corpus; G3 settles one subfamily of O-P2G's open class | Paper proof |

The committed rule gives NO-SOURCED-RECORD, with A3 undecided. Within the investigated setting, consecutive-slice dependence is necessary and sufficient for the statistical value channel. No independently selected law examined establishes a physical persistent record: every positive is a stationary two-time correlation of a law, not a record written, held or read. The negative follows from the criteria fixed in the plan; it is not a general impossibility theorem for native observation or memory, and it does not show that no justified law with dependent slices exists.

Preservation retains paper proofs with independent non-author model review. No Lean was built and no computation is relied on.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| [EVIDENCE.md][evidence] | `e8e8cd45d67a9e5c5e8d63d77f9e5a10853e7c0c` | `e9350cbd517faca70ee10265b8e3af5e96da2e9f5547dd5adae59625d3832f5c` |
| [PLAN.md][plan] | `e8e8cd45d67a9e5c5e8d63d77f9e5a10853e7c0c` | `4aa1a83dfbc6721317e9f8b1daf89f0a75ce416f3deeab8dc5769d5319add515` |
| [REPORT.md][report] | `9a5b82ceb3e2062fb26bf1935d09f3ec3e23b5e4` | `fe1ab49d0bd0e791d1b0b1d51ea2c093762c6687e25e1675f3e00a9f722cec64` |

- A non-author model reviewer returned REVISE on the plan at `9ef7ad57` and ACCEPT-WITH-NITS on the revision at `ed0a3a71`, before the argument; its nits are applied at `e8e8cd45`.
- A non-author model reviewer returned REJECT on the report at `719f60a6` for wording only, with every proof and control confirmed, and ACCEPT-WITH-NITS on the text-only revision at `eebf428a`; its nit is applied at `9a5b82ce`, which changes no verdict.

All four reviews are kept in full. [Reviews][reviews] A normal merge commit makes the evidence review, the plan, the report and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| S0, S1, T1, T2, T4, G0–G5 and the controls | Preserved paper proofs with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| A3 (Bernoulli-limit laws) | Open. | [#914][issue] | The asymptotic-randomization question C-ENV records. |
| A sourced law with dependent slices; a written, held or persistent record; the native record protocol | Open. | [#914][issue] | Separately authorized work; for a law, a sourcing argument stated in OI's own terms (§A.29). |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The base is `bfb66ac35435cb89bcb898167a103d3132d641a9`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| O-ACC, LAW-LIFT, O-P2G, C-ENV, R1-INF and the other `verification/` records the report cites; `papers/Main.md` | Prior results, the noise model, A3, attributions | Support on `main` where the report uses a result; R1-INF is provenance, its Prop. 6 re-derived as G0. |
| External sources (Dynkin π-λ, Fourier uniqueness on compact groups, product-measure facts; Toom et al., Lebowitz–Maes–Speer, Marcovici–Sablik–Taati) | Standard statements; context | Provenance for attribution; every load-bearing step is re-proved or used with its stated hypotheses. |
| [Evidence review and plan at their own commit][plan] | Objects, criteria, rule, controls, plan-before-argument order | Support carried by this normal merge. |
| [Report at its own commit][report] | Proofs, verdicts and scope | Support carried by this normal merge. |
| [#914 comments 6563978459 and 6563955678][audit] | The audit's finite fact; P2-G A′ attribution | Provenance; S1⇐ is proved in the report. |
| [Issue #914][issue] | Accountable planning record | Provenance. |
| [Owner authorization][owner] | Authorization of the paper unit | Provenance of authority. |
| [Draft PR #1653][pr] and its review comment | Review history | Provenance of model review. The files are retained in Git. |
| [Owner merge decision][landing-owner] | Authority for this normal merge | Provenance of authority, quoted below. |

## Owner decision

Owner `amaybaum`, in the Claude Code conversation on 2026-11-30, received by 09:06 UTC. The owner approved, in their own words, the decision text proposed to them. Quoted verbatim, first the proposed text, then the approval. [Owner decision][landing-owner]

> Approved: Merge #1653 at `9a5b82ce`, subject to green CI and existing landing requirements.

> Approved, proceed as suggested

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1653
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7272089508
[audit]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563978459
[oacc]: https://github.com/amaybaum/incompleteness/blob/bfb66ac35435cb89bcb898167a103d3132d641a9/verification/programmes/oi-qm/reconstruction/o-acc-native-record-20261117/O-ACC.md
[evidence]: https://github.com/amaybaum/incompleteness/blob/e8e8cd45d67a9e5c5e8d63d77f9e5a10853e7c0c/verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/EVIDENCE.md
[plan]: https://github.com/amaybaum/incompleteness/blob/e8e8cd45d67a9e5c5e8d63d77f9e5a10853e7c0c/verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/PLAN.md
[report]: https://github.com/amaybaum/incompleteness/blob/9a5b82ceb3e2062fb26bf1935d09f3ec3e23b5e4/verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/REPORT.md
[reviews]: https://github.com/amaybaum/incompleteness/pull/1653#issuecomment-7273085249
[landing-owner]: https://github.com/amaybaum/incompleteness/pull/1653#issuecomment-7273744189
