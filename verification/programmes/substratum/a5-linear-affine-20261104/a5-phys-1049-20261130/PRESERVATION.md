# Preservation of the A5-PHYS result

**Accountable issue.** [#1049][issue]. **Guiding pull request.** [#1690][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, report and history. This unit decides whether a physical premise forces linearity of the substratum update (A5), forces only a weaker property, or forces nothing, and whether a weaker or alternative assumption is preferable by the plan's fixed criteria. COMPLEX-PHYS cites its LIN status and its §5.1 instability, and lands after it. [Report][report]

**Goal link (§A.47).** #1049 (Foundational), as frozen in the plan.

## Result and evidence layer

The outcome, quoted from REPORT §0: "**First match: D1, INCONCLUSIVE** (PLAN §6), between outcome 2 (strongest resolution of the open nodes) and outcome 3 (weakest). D2 (outcome 1) fails under every resolution." The open nodes are N-a to N-d (REPORT §6).
- "**No independent physical justification of fundamental linearity was identified.**" On record, the strongest unflagged forced property is `AFF_*`; at even q, readings (1b-i) and (1b-ii) may force up to `LIN_*` (node N-1b), and D2 still fails for them on their physical level.
- A5's own route to M-8 fails under the preregistered bridge rule H-bridge at d = 3, under the formalization (L) and translation invariance (T), for the scalar-coupled members; the class is not excluded, since multi-component members with integer matrix couplings are undecided (N-a).
- The rounded rule R_q about the mid-alphabet background reproduces M-8 at leading order; its provenance raises the mirror flag MS3, so it does not count for D3.
- Kinds of linearity (REPORT §9): fundamental, not supported; effective (O-law), holds for every candidate; approximate (O-lift), the kind the observations support.

A5 remains a posit (Main:738 (vii)), and nothing is adopted. REPORT §10: gem by route (1). REPORT §11 lists what the report does not establish. Marker AW-A5PHYS-1 is recorded in REPORT §8.

**Deviation kept on record (REPORT §14).** One search computation was run outside the plan's paper-only authority. It found the §2.3 table, which is kept only as an inspection-verified statement, checked in the review of r0. No verdict of §6 depends on it.

The REPORT's opening "Standing" line ("WIP / UNVERIFIED … awaiting independent non-author result review") and the "Missing" column of its §12 were written before the delta checks of r1 and r1.1 that follow; their verdicts are recorded below.

Evidence layers: model-written; source reading and hand algebra [P-here]; kernel results and research records on `main` at their stated standing; external statements marked [O], from memory, to be checked against a source; independent non-author model review. No Lean build.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `45cea5c481ac6f1bd020baa15b5c7970efa420db` | `b92497419f29578333c0bff1a63a77be9e2f584b4af909f81d43d3e392796c31` |
| [PLAN.md][plan] | `45cea5c481ac6f1bd020baa15b5c7970efa420db` | `ccf2fb6840c4c056f0a4f27fffb0dba1d978d1fc9c2c8342da16ae176e4fc525` |
| [REPORT.md][report] | `5990f8fa27616e2d2675bfdc1553d502354bcbe7` | `08072a50309a4798802fad2cb09f0d9fc84053b3b17bdd3c83ae5f40b09c86f9` |

- Plan r0 at `fe6008b2`: REVISE. r1 at `5c1bca4f`: REVISE. r2 at `e630b736`: ACCEPT-WITH-NITS, nits applied in r2.1 at `245bdbdf`.
- Plan r3 at `4ba16c8c`, implementing the owner's Q-O9 ruling: REVISE. r3.1 at `7e1e2041`: REVISE. r3.2 at `952d5ef1`: ACCEPT-WITH-NITS. r3.3 at `45cea5c4`: ACCEPT.
- REPORT r0 at `c36d498a`: the result review returned REVISE (E1–E6 and a nit), with the first match unchanged. REPORT r1 at `3185d86b`: ACCEPT-WITH-NITS; the review found the §5.1 general argument correct and (L) a fair reading of "leading-order description". REPORT r1.1 at `5990f8fa`, applying the three nits: ACCEPT.

The full review texts are kept in [REVIEWS.md][reviews]. A normal merge commit makes every plan revision, REPORT r0 and r1 and their order of commits reachable from `main`.

## Verification status and remediation

REPORT §12 is the §A.46 item 4 table. Its "Missing" entries for revision 1 and for §5.1 and (L) are answered by the model reviews above. In addition:

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| §2.2–§2.5, §5.1, §5.4 and the decision D1 | Paper derivations with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1049][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| Toyoda's theorem and the order facts; field anchors F1–F4 and MC | [O], from memory. | [#1049][issue] | A citation check against the sources. |
| Nodes N-a to N-d; N-1b and N-1c; the SM:232 bridge | Open. | [#1049][issue] | Separately authorized work. |
| Whether A5 is kept, restricted or dropped | An owner decision (§A.50 item 6). | [#1049][issue] | An owner decision. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

Sources are cited at `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`. `main` at `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d` merges into the branch without conflict and adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Main, SM and Substratum lines; the kernel results marked [K]; A5-LA, LINAFF-SEL-1 and UNIV-1 records | Controls, readings, candidate tests | Support on `main`, at their stated standing. |
| P8 `91165c7bbc90c325ad84bda8b15dec668f5c9b05`; RECFORM-1 `9ee5726e9b95e5ba29d104c961fdc88d27c4a7ba`; RECFORM-2 `6796a9c360996a577eae4396797f90a84dc192f2` | Evidence rows I-21 to I-23 only | Provenance. By the record's own rule they enter no verdict unless on `main` before this result lands, and none is; REPORT §11 uses no result of them. |
| #914 and #1049 owner comments, including the Q-O9 ruling (c.7282173659) and the rulings at c.7282352470 | Authorization, owner direction, the M entries | Provenance of authority, quoted with author and time. |
| Plan revisions and REPORT r0 to r1.1 at their own commits | Derivations, decision and scope | Support carried by this normal merge. |
| External field anchors and literature | PM readings, anchors | External, [O] where marked. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-11-30. Acceptance, recorded at #1049 at 15:50:38 UTC, which quotes the owner verbatim in part and applies the acceptance to revision 1.1 at `5990f8fa`. [Acceptance][accept]

> All previously stated scientific qualifications and procedural deviations remain recorded. No physical premise is adopted through these acceptances.

Landing preparation, recorded at #914 at 18:42:26 UTC; quoted verbatim in part. [Preparation][prep]

> COMPLEX-PHYS dependencies — Select option (a). Prepare AOP-KIN and A5-PHYS for landing before COMPLEX-PHYS.

> Preparation of research records is authorized, but each merge still requires separate approval.

Landing this record adopts no premise, and A5 remains a posit. The merge decision is recorded on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/1049
[pr]: https://github.com/amaybaum/incompleteness/pull/1690
[reviews]: REVIEWS.md
[accept]: https://github.com/amaybaum/incompleteness/issues/1049#issuecomment-7283686419
[prep]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7288246026
[plan]: https://github.com/amaybaum/incompleteness/blob/45cea5c481ac6f1bd020baa15b5c7970efa420db/verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/PLAN.md#L1
[report]: https://github.com/amaybaum/incompleteness/blob/5990f8fa27616e2d2675bfdc1553d502354bcbe7/verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/REPORT.md#L1
