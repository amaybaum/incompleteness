# Phase and complex amplitudes: plan reviews

One independent non-author review of the exact plan file is required before an owner execution
decision (#914 comment 7359862656, decision 5).

| Plan | Exact SHA-256 | Independent reviewer | Verdict |
| --- | --- | --- | --- |
| PLAN.md revision 0 at `d83d4086` | `1c4044fef5e59d04f9be8436645e1ef8cc8191b8031dc1feb24d7b1bf356d94a` | independent non-author reviewer (draft PR #1737) | REVISE; dispositions in PLAN.md §14 |
| PLAN.md revision 1 at `0fe49f9e` | `ae5f95bccda938cef79d69261022a188861b71a0f734db4538964aac5392afcf` | independent non-author reviewer (draft PR #1737) | REVISE (narrower); dispositions in PLAN.md §14 |
| PLAN.md revision 2 at `a5ae9ba9` | `bf7c119bbc6aec85dfb953cd8e09dd69f03984843627a7cb91ecf230bf657628` | independent non-author reviewer (draft PR #1737) | REVISE (two findings); dispositions in PLAN.md §14 |
| [PLAN.md](PLAN.md) revision 3 at `d333cf6c` | `eafbd49a7d8ef8d20aaea779ae21dfd5a941715ae42e2dad7ac53ca7d20ce26e` | independent non-author reviewer (draft PR #1737) | ACCEPT |

## Acceptance record

An independent non-author agent session reviewed [PLAN.md](PLAN.md) revision 3 at commit `d333cf6c2e76f7dd1956fcf0ab7db6f819c90049` (SHA-256 `eafbd49a7d8ef8d20aaea779ae21dfd5a941715ae42e2dad7ac53ca7d20ce26e`). Verdict: accept. Revisions 0, 1 and 2 received revise; every finding is resolved or correctly declared moot, as mapped in PLAN.md §14. Corpus citations were verified against `main` at `0907679d`.

The unit is paper-only. It asks whether anything native, among the closed candidate list NS-0 to NS-5, forces the vacuum member c·g_J⁻¹ (c > 0) of the stationary background on the observer-level real lift. It is conditional on LIN and LIFT, and on TI, TP, P3, E-iso and H-SAT wherever used. Its headlines are anticipated in advance to be limited to VOID, OBSTRUCTED, REPRESENTABLE-ONLY or INCONCLUSIVE, and its informative content is the floor sub-verdicts (f1)–(f3). It adopts no premise, introduces no H-SAT mechanism, and does not decide selection of complex over real or quaternionic descriptions. Every verdict carries the clause on unqualified access hypotheses until the owner answers OQ-1. Execution needs a separate owner approval. Physical measurement sourcing remains NOT PASSED. This review is evidence of review, not independent mathematical verification.

## Independent result review

An independent non-author agent session reviewed [RESULT.md](RESULT.md) at commit `5ecba6dba21b35ee1b5a4d2b6a7b201ebe0de3a8` (parent `05f890b3`), SHA-256 `1a3e063f9241b4dac2d3df9cb0a65d4fd48a4a8932311b6e5a5f1f0c0d3b53e8`, executing [PLAN.md](PLAN.md) revision 3 (SHA-256 `eafbd49a7d8ef8d20aaea779ae21dfd5a941715ae42e2dad7ac53ca7d20ce26e`, unchanged). Verdict: accept.

- The execution follows the plan's order and stopping condition. All ten controls are recorded before the verdicts they guard, none is vacuous, and the two recorded deviations leave the verdicts unchanged.
- The headline is REPRESENTABLE-ONLY, within the set the plan anticipated. NS-1 is OBSTRUCTED, scoped to P2-MIN's conditions; every other candidate is REPRESENTABLE-ONLY.
- The reviewer checked by hand, and by small exact and numerical checks, each direction of Lemma R2 separately: among stationary covariances, a covariance is a vacuum member exactly when it satisfies H-SAT with c = κ/2. It also checked Lemmas R5, R7, R8 and R9, the NS-4 thresholds and the CT-THERM empty-carrier caveat.
- The verdicts carry LIN and LIFT; TI where λ(k) is used; P3 and E-iso where used; and the OQ-1 clause ("conditional on unqualified access hypotheses; not a physically qualified phase comparison"). COMPLEX-PHYS SEL-NONE stands.
- Two optional nits were not applied: a §A.31 classification line (R2 elaborates Theorem 1 with the Williamson correspondence; R3(c), R4, R5, R7, R8 and R9 are the new results), and naming the dynamics under which the NS-3(b) saturating covariance with P3 is stationary.

The record establishes nothing physically, adopts no premise and makes no claim on Z^d. Physical measurement sourcing remains NOT PASSED. This review is evidence of review, not independent mathematical verification.
