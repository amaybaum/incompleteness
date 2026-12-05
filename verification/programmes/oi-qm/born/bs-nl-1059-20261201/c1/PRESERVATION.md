# BS-NL C1 census and its §18.2 reconciliation: preservation record

**Owner decision.** Owner `amaybaum`, 2026-12-05, recorded at #914 comment 7446188258: "Approve preservation of C1 and its reconciliation through #1784, subject to the existing review, preservation and CI requirements." Execution of C1 was authorized at #1059 comment 7443673292, and the OP-1/OP-2 amendments at #1059 comment 7445531577.

**Accountable Issue.** #1059 (BORN-SEL).

## What is preserved

| File | Content | Review |
|-|-|-|
| `c1_census.py`, `controls.json`, `census.json` | Census code and its outputs under the frozen plan `BS-PLAN.md` (blob `5e9f0723`), as amended for OP-1 and OP-2 | Independent non-author review of the code and outputs. It reimplemented the census separately and recomputed 18 cells, matching exactly. Both controls were shown able to fail. |
| `RESULT.md` | Labels, controls, per-cell causes, limits | The same review found REVISE on wording only, and its findings are applied. The two paragraphs that review asked for in two places appear in full once, with a pointer at the second place. |
| `RECONCILE-18-2.md` | Which of trajectory typicality, ensemble invariance and readout mixing the Book §18.2 account needs, and what C1 tests | Independent non-author review found REVISE (4 blocking, 14 nits), and its findings are applied. Per the owner's instruction for minimum-sufficient verification, no confirmation round was run. |

## Scope and verification status

- **Census.** Exhaustive finite computation at the listed instances; independently recomputed on 18 of 33 cells. Its labels are [EC] at instances only, never POS and never a class statement. At these sizes NOT-TYPICAL does not separate the members from generic local rules (reviewer evidence: exhaustive for the radius-1 class at d = 1, q = 2, sampled elsewhere). At d = 3, L = 2 it is unattainable for every translation-commuting map.
- **Reconciliation.** A paper argument. Its own [here] arguments are reviewed once, and the applied revisions are not re-reviewed. It adopts no premise, and it marks nine conditions that would be new premises.

## Rationale

- **Census.** The result is nonredundant: no record on `main` decomposes these rules into cycles or tests per-cycle marginals. It closes Q4c of `BS-PLAN.md` at its instances, with the causes of each label separated.
- **Reconciliation.** It records that the §18.2 account needs readout-relevant conditional mixing (W3, under posit (v)), not trajectory typicality and not the causal write–readback cycle. That fixes the scope of the C1 results and of the follow-on plan under #1059.

## Remediation plan for open gaps

| Gap | Current evidence | Missing | Resolution |
|-|-|-|-|
| Census cells not recomputed independently (15 of 33) | Internal direct-TV check on cells of at most 2²⁰ states, plus exact agreement on the 18 recomputed cells | Independent recomputation of the remaining cells, including the six 2²⁴-state cells | A second implementation run on those cells. Not authorized; the obligation stays open under #1059. |
| Reviewer evidence on generic local rules | Exhaustive radius-1 enumeration at d = 1, q = 2; samples elsewhere | Exhaustive or proved statement at the other instances | Not planned. The evidence is labelled as such in `RESULT.md`. |
| Revisions to the reconciliation after review | Applied by the writer to the review's exact text | A confirmation review | Not planned, by owner instruction. A later premise use of any W-condition must re-verify it (§A.46 item 7). |
| Consistency findings K1, K3–K6 and K9 | Listed in `RECONCILE-18-2.md` §5 | Manuscript corrections | Prepared for owner approval separately. Nothing is edited here. |

## References off `main` (§A.42 item 8)

- **QR-LAW records** (`64909ad0`, PR #1768) and **BORN-SEL screen** (`e16b7398`): provenance only. The reconciliation uses neither as support. Its W4 step is argued in the note, and the other points are re-sourced to `main`.
- **The C1 result at `803b9dd7`**, which the reconciliation cites: that commit becomes reachable from `main` with this landing. The landed `RESULT.md` differs from it only by the de-duplication stated above.
- **Issue and PR comments:** provenance, apart from the owner decisions, which are quoted above.

No premise is adopted, and no manuscript changes.
