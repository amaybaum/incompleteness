# Preservation of the ROOTED-INF (SUBSTATE-1) result

**Accountable issue.** [#1007][issue]. **Guiding pull request.** [#1655][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan and history. The kernel classifies the one-time rooted families of a finite carrier (realizable exactly when periodic), and A1-10 row F16 records no infinite-carrier classification. This unit decides, on paper, which one-time rooted families an infinite hidden carrier realizes under bijectivity and a root-independent prior alone, and which finite-carrier constraints a measure-class or exact-law hypothesis restores. [Report][report]

**Goal link (§A.47).** #1007 (Foundational), SUBSTATE-1: replace or drop the finite-recurrence route, and close A1-10 row F16's open item for the one-time rooted family. Mathematical possibility only.

## Result and evidence layer

At a finite interface `V`, with a hidden prior shared by every root and a Borel bijection, and no further condition on prior or update:

| Statement | Result | Provenance | Support |
| --- | --- | --- | --- |
| T2⇐, T2⇒SB, T2-fin | A one-time rooted family is realizable on some standard Borel carrier if and only if it starts at the identity and every matrix is row-stochastic; on a finite carrier if and only if it is also periodic | T2⇒SB corollary of T1⇒, also proved directly; T2-fin kernel | Paper proof; kernel for T2-fin |
| T2⇒C, T1⇒, T1c | The same class is realized on countable carriers; every root-indexed family of all-time process laws is realized on a standard Borel carrier, and countable carriers give only purely atomic laws | T2⇒C new; T1⇒ near-standard (nearest prior cited) | Paper proof |
| T3, T3b, T4 | Under H-ns every column of every matrix is positive and one permutation time forces periodicity; for `|V| ≥ 3` neither H-ns nor topological full support excludes two roots sent deterministically to one value | New to the corpus | Paper proof |
| T5, T6a, T6b | All-time P-divisibility depends only on the prior's support on finite carriers, and is not a measure-class property on infinite carriers even under H-ns | T5 mostly an assembly of kernel results; T6b new | Paper proof on kernel inputs |

The committed rule gives PERIODICITY-EXACT: in this setting, what carrier finiteness adds to the one-time rooted family is periodicity, which no finite prefix decides. The statement covers the one-time rooted family under bijectivity only; it is not a general theorem about determining carrier finiteness through observation. Every witness prior is chosen with knowledge of the target and carries no physical reading. Whether the H-ns constraints characterize the H-ns class is open.

Preservation retains paper proofs with independent non-author model review. No Lean was built and no computation is relied on.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| [EVIDENCE.md][evidence] | `3f7eb7016051a730c22f6c0d7ae12a8a2e51944d` | `ed641e42ac35822f2bd3708f2882b9adde881161408b00eb492dd54583429908` |
| [PLAN.md][plan] | `3f7eb7016051a730c22f6c0d7ae12a8a2e51944d` | `7e0b3290c2fb8d6e8fa26a1fa2258342825810a97334c04ac2c8f22241c5fbcb` |
| [REPORT.md][report] | `21efc4c44ba17f1f2edc31ddcd23c8dd2ab3a64e` | `90fbf1d52a54f2ab664c757bcb2455f0144e7f5ff9b322d939998140179c1e55` |

- A non-author model reviewer returned REVISE on the plan at `b9bb9a7f` (including a false pre-written qualifier, corrected as statement T3b) and ACCEPT-WITH-NITS on the revision at `e2c01b02`; its nits are applied at `3f7eb701`.
- A non-author model reviewer returned ACCEPT-WITH-NITS on the report at `0040aabe`, with every proof and control checked by hand; its nits are applied at `21efc4c4`, which changes no proof, control or verdict.

All 3 reviews are kept in full. [Reviews][reviews] A normal merge commit makes the evidence review, the plan, the report and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| T1⇒, T2⇒SB, T2⇒C, T3, T3b, T4, T6b and the controls | Preserved paper proofs with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1007][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| The converse of T3/T3b (the class realized under H-ns); the class under H-ip(p); multi-time laws | Open. | [#1007][issue] | Separately authorized work. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The base is `bfb66ac35435cb89bcb898167a103d3132d641a9`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Kernel declarations (`finiteRootedRealizable_iff_pper`, `rootedMap_periodic`, `isPermMatrix_of_stochastic_inverse`, `RootedRealization`); `papers/Main.md`; A1-10, REC-1, the premise ladder, GLUE, R1-INF and O-P2G records | Finite classification, controls, Lemma 8, Lemma 2b | Support on `main`. R1-INF Lemma 8 carries its model-review standing (#1431). |
| #914 comment 7270573248 (AW-HAAR) | Assumption-watch context | Provenance only. |
| External sources (Kallenberg randomization, Lusin–Souslin, Werndl 2009, Egri et al. as cited at Main:564) | Standard statements; nearest prior | Provenance for attribution. |
| [Evidence review and plan at their own commit][plan] | Objects, statements, rule, controls, plan-before-argument order | Support carried by this normal merge. |
| [Report at its own commit][report] | Proofs, verdicts and scope | Support carried by this normal merge. |
| [Issue #1007][issue] | Accountable planning record | Provenance. |
| [Owner authorization][owner] | Authorization of the paper unit | Provenance of authority. |
| [Draft PR #1655][pr] and its review comment | Review history | Provenance of model review. The files are retained in Git. |
| [Owner merge decision][landing-owner] | Authority for this normal merge | Provenance of authority, quoted below. |

## Owner decision

Owner `amaybaum`, in the Claude Code conversation on 2026-11-30, received by 09:33 UTC. Quoted verbatim. [Owner decision][landing-owner]

> Approved: merge #1654–#1658 after preservation checks and green CI.

[issue]: https://github.com/amaybaum/incompleteness/issues/1007
[pr]: https://github.com/amaybaum/incompleteness/pull/1655
[owner]: https://github.com/amaybaum/incompleteness/issues/1007#issuecomment-7273092244
[evidence]: https://github.com/amaybaum/incompleteness/blob/3f7eb7016051a730c22f6c0d7ae12a8a2e51944d/verification/programmes/substratum/continuous-substates/substate1-20261130/EVIDENCE.md
[plan]: https://github.com/amaybaum/incompleteness/blob/3f7eb7016051a730c22f6c0d7ae12a8a2e51944d/verification/programmes/substratum/continuous-substates/substate1-20261130/PLAN.md
[report]: https://github.com/amaybaum/incompleteness/blob/21efc4c44ba17f1f2edc31ddcd23c8dd2ab3a64e/verification/programmes/substratum/continuous-substates/substate1-20261130/REPORT.md
[reviews]: https://github.com/amaybaum/incompleteness/pull/1655#issuecomment-7273826024
[landing-owner]: https://github.com/amaybaum/incompleteness/pull/1655#issuecomment-7274366029
