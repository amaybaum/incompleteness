# Preservation of the AOP-KIN result

**Accountable issue.** [#914][issue]. **Guiding pull request.** [#1678][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, report and history. For the plan's closed list of physically stated principles, this unit decides each premise's independence, physical and empirical levels, selection and supply by OI, and then the first-match outcome: whether a physical principle selects quantum kinematics without presupposing Hilbert space. COMPLEX-PHYS reuses its scheme and scores and lands after it. [Report][report]

**Goal link (§A.47).** #914 (Foundational), as frozen: endpoint F2's extension clause and Main's open kinematics clause (Main:364, :574), touching rows 4–9, 12, 16 and 18.

## Result and evidence layer

The verdict, quoted from REPORT §5: "**Verdict line.** **QM-SELECTED-MODULO** (bound: EVIDENCE §5 plus one confirmed source per premise; reading R-V)."
- Masanes–Müller's set selects finite-dimensional complex quantum kinematics at Λ-C only modulo the no-restriction premise FP-4, which has no physical motivation within the bound. FP-4 is not adopted.
- No-signalling, which that set needs, follows from causality (FP-5) together with composition (FP-3) (DV-6).
- "**It is not a derivation of quantum kinematics from OI, and not a no-go** for principles outside the list, sources outside the bound or extended architectures."
- Under both the clause-level and the whole-principle reading (DV-5), OI supplies none of the selecting premises at Λ-C from records on `main`.

REPORT §8: "**Gem (NEW)**", on two grounds: FP-4 is load-bearing and unmotivated, and PK-PUR splits cleanly. REPORT §13 lists what the report does not establish.

**Failed controls kept on record.** Two controls failed as frozen, and both are defects in expected values frozen in the plan (DV-0): the PK-REL real-QM cell (DV-1) voids PK-REL's Q2, and K-BALL (DV-2) voids PK-CONT's Q2. Under reading R-V, accepted in the result review, the void does not cover the joint selection of a set whose published theorem does not pass through TRB-1. Under the alternative reading, rule 1 would fire: INCONCLUSIVE-AT-CONTROL at K-BALL. Deviations DV-0 to DV-8 stand as disclosed.

The REPORT's Status line ("awaiting independent non-author review") was written before review; the result review and the delta check of r1 that followed are recorded below.

Evidence layers: model-written; hand algebra and paper derivation (M-HERE); published theorems confirmed against arXiv or Crossref records, full text where a statement is used; kernel identifiers cited by name at the drafting snapshot and not rebuilt; independent non-author model review. No computation, script or Lean build. No premise is adopted.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `44070291298c6d1078ea9b99040a2b588ef2f875` | `414847aff620a2507288b87118546a98004aaf714c7b35141dc3544055916925` |
| [PLAN.md][plan] | `44070291298c6d1078ea9b99040a2b588ef2f875` | `697738b00d635518ffc06c1d839296697de1f8a9027bd2eea2af3990588becb7` |
| [REPORT.md][report] | `442fca84dbba22b142744d4e9301a6b4c3053b93` | `30429ecce9625d082d1818cfc21cab4fb3d00003ffc921841b5787de07eb82d4` |

- Plan rev0 at `a2e386c4`: REVISE. Rev1 at `40792d15`: ACCEPT-WITH-NITS. Rev1.1 at `44070291`, applying the nits: ACCEPT.
- REPORT r0 at `67e8f3cf`: the independent result review returned ACCEPT-WITH-NITS, accepting reading R-V, with required items A–D and nits N1–N4. REPORT r1 at `442fca84`: the delta check returned ACCEPT, with the outcome unchanged.

The full review texts are kept in [REVIEWS.md][reviews]. A normal merge commit makes the evidence review, the plan, REPORT r0 and their order of commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| The controls, premise records, sets, the outcome, DV-6 and the two NEW findings | Paper derivations and published theorems confirmed against text, with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| Whether OI's induced theories satisfy no-restriction (FP-4) at a stated interface | Open (lead L5). | [#914][issue] | Separately authorized work; AOP-INTERFACE-2 bears on it. |
| PK-SPACE's undetermined cell; the boxworld PK-PUR cell (DV-3); records not confirmed (DV-4) | Undetermined, unmarked or unused. | [#914][issue] | Source confirmation within a separately authorized unit. |
| Leads L1–L4 | Not scored. | [#914][issue] | Separately authorized work. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The drafting snapshot is `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `main` at `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d` merges into the branch without conflict and adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Main lines, kernel identifiers, K-chain result notes, PROGRAMME §3.12 and COMPLEX-CARRIER-1 at the drafting snapshot; #1169 c.7187418279 as quoted in COMPLEX-CARRIER-1's PRESERVATION.md | O-1 to O-9; K-DIM, K-POLY, K-REP, K-SYM; Main:364 and :420 for FP-5; the PK-SYM restriction | Support on `main` (COMPLEX-CARRIER-1 at its stated standing). |
| OI-AOP-1 (#1641), AOP-QDIST-1 at `354be70ea3d065db34787f4a7a910fb1fbed6ffd` (PR #1665, open) | P-AOP1: the scope boundary, and the exclusion of noncontextuality-family conditions as classicality criteria | Provenance: a named conditional premise for scope only; no verdict rests on it (REPORT §9, §10). |
| BSM-2 at `0680073bc963968ea0eb0c1dec80a2d17bc3c0e9` | Method text adapted from its plan §2.3 | Provenance; no BSM-2 result is used. |
| RECFORM-1 `9ee5726e`; RECFORM-2 `6796a9c3` | Overlap check | Provenance; none found, not cited as support. |
| Published records (arXiv, Crossref) of REPORT §1 | Q1–Q3e, control cells, Σ_MM | External published support, confirmed as REPORT §1 states. |
| Plan, evidence review, REPORT r0 and r1 at their own commits | Proofs, scores, outcome and scope | Support carried by this normal merge. |
| [Issue #914][issue] and the owner records on it | Planning, execution, acceptance | Provenance of authority. |
| [Draft PR #1678][pr] | Review history | Provenance of model review; the texts are in REVIEWS.md. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-11-30. Acceptance, recorded at #914 at 16:18:04 UTC; quoted verbatim in part. [Acceptance][accept]

> AOP-KIN: Accept the result at `442fca84` with the QM-SELECTED-MODULO verdict and all documented qualifications. Do not adopt FP-4.

Landing preparation, recorded at #914 at 18:42:26 UTC; quoted verbatim in part. [Preparation][prep]

> COMPLEX-PHYS dependencies — Select option (a). Prepare AOP-KIN and A5-PHYS for landing before COMPLEX-PHYS.

> Preparation of research records is authorized, but each merge still requires separate approval.

Landing this record adopts no premise; in particular FP-4 is not adopted. The merge decision is recorded on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1678
[reviews]: REVIEWS.md
[accept]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7284442008
[prep]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7288246026
[plan]: https://github.com/amaybaum/incompleteness/blob/44070291298c6d1078ea9b99040a2b588ef2f875/verification/programmes/oi-qm/reconstruction/aop-kin-914-20261130/PLAN.md#L1
[report]: https://github.com/amaybaum/incompleteness/blob/442fca84dbba22b142744d4e9301a6b4c3053b93/verification/programmes/oi-qm/reconstruction/aop-kin-914-20261130/REPORT.md#L1
