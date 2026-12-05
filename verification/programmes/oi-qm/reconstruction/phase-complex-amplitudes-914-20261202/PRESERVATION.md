# Preservation of the phase and complex amplitudes result

**Accountable issues.** [#914][issue] and #1217. **Guiding pull request.** [#1737][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the accepted plan, the execution result and the review record. The unit asks whether anything native, among a closed candidate list NS-0 to NS-5, forces the vacuum member of the stationary background on the linear real lift, with a non-fitted scale. The owner directed preparation of this accepted result for preservation (#914 c.7367335921).

**Goal link (§A.47).** OI–QM reconstruction (#914), through #1217 (COMPLEX-CARRIER, COMPLEX-PHYS), #914 decision 5: quantum phase and complex-amplitude sourcing.

## Result and evidence layer

RESULT §6.4: "**REPRESENTABLE-ONLY.** Conditional on LIN and LIFT; on TI where λ(k) is used (NS-0, NS-1, NS-4's variance formulas); on P2-MIN's conditions for NS-1; on P3 and E-iso for NS-3(b) with P3; with N2 reducing to H-SAT for NS-3, NS-4 and NS-5." Within the listed candidates:
- NS-1 is OBSTRUCTED (scoped to P2-MIN's conditions); every other candidate is REPRESENTABLE-ONLY. All controls are green; no verdict is VOID.
- H-FLOOR, or a weaker alternative, is not natively sourced by NS-3(b), NS-4 or NS-5.
- Vacuum selection reduces exactly to the saturation premise H-SAT (Lemma R2, both directions, on T with |αμ| < 1/d, covariance level). Under P3, G-invariance forces the floor's spatial uniformity, not its internal scalar form or its saturation, and sources no floor.
- Uniqueness of J_F given these posits is not selection of complex over real or quaternionic descriptions; COMPLEX-PHYS SEL-NONE stands. Each negative is stated for the listed candidate, carrier and access only.

**Clause carried by every verdict** (RESULT): "conditional on unqualified access hypotheses; not a physically qualified phase comparison." The owner's answer to OQ-1 (#914 c.7366688339) applies the qualification principle: "conditional results must not be presented as physically established." Physical measurement sourcing remains NOT PASSED.

Evidence layers: mathematical derivation on paper by the executor; the reviewer's checks by hand and by small exact and numerical checks, not retained; independent non-author model review. No script, computation or Lean build by the executor. No premise is adopted. RESULT's Standing ("Verification status: unreviewed") was written before the result review recorded below.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| PLAN.md | `d333cf6c2e76f7dd1956fcf0ab7db6f819c90049` | `eafbd49a7d8ef8d20aaea779ae21dfd5a941715ae42e2dad7ac53ca7d20ce26e` |
| RESULT.md | `5ecba6dba21b35ee1b5a4d2b6a7b201ebe0de3a8` | `1a3e063f9241b4dac2d3df9cb0a65d4fd48a4a8932311b6e5a5f1f0c0d3b53e8` |
| PLAN-REVIEWS.md | `a3c59c3b99e4a82c0e50f1231c59385cceb21f5d` | `4653c8a28b3672d8205840837caa1b5dcd329b9e5170c488477952e81f6cc1a0` |

- Plan `d83d4086` → `0fe49f9e` → `a5ae9ba9`: REVISE three times; revision 3 `d333cf6c`: ACCEPT ([#1737 c.7361361447][planacc]).
- Result `5ecba6db`, executing plan revision 3 unchanged: ACCEPT; two optional nits not applied ([#1737 c.7367135054][resacc]).

The reviews were by an independent non-author agent session and are recorded in PLAN-REVIEWS.md. A normal merge commit makes all seven commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Lemmas R2, R5, R7, R8, R9; the NS-4 thresholds; the controls | Paper derivations, checked by the independent model reviewer; independent verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of Lemma R2. |
| LIFT (existence of the real lift) | Posited, open. | #1636 | The approximate LIFT investigation; separately authorized. |
| L6 vacuum selector with native scale; H-SAT | Open; target-read. | #1217 | Separately authorized work. |
| L7 native preparation of the background; L8; L9 event law | Open. | #1735, #1736 | Separately authorized work. |
| Physical qualification of the phase comparison (OQ-1) | Not met; the clause above is carried. | [#914][issue] | A physically qualified coupling and observable operations under the criteria of #914 c.7319857495. |

## Dependency trace (§A.42 item 8)

The drafting snapshot is `main` at `0907679d`; `main` at `111e5128` merges with the branch without conflict and the merge adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| COMPLEX-CARRIER-1 r2, COMPLEX-PHYS, P2-MIN and the other reused results of RESULT §1.1 at `0907679d`; `papers/Main.md` (Main:606) | Notation, reused results, NS-1 conditions, NS-4 | Support on `main`. |
| Plan, result and review record at their commits | All results | Support carried by this normal merge. |
| Approximate LIFT #1636; native readiness #1735; probability selection #1736; H-Bell #1734; detection–erasure #1733; finite precision #1738; AOP-QDIST-1 #1665 | Open hypotheses (LIFT, L7, L9) and overlap notes | Provenance: each is named as an open status, and no verdict uses its content. |
| #1052 (G4-SOURCE), #1049 (NL-ENERGY) | Coordination | Provenance. |
| Owner records #914 c.7319857495, c.7359862656, c.7366688339, c.7367335921 | Qualification criteria; authority; OQ-1; preservation direction | Provenance of authority. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, recorded at #914 c.7366688339 (2026-12-03T03:33:13Z); quoted in part:

> Execute #1737. OQ-1: the qualification principle applies; mathematical investigation of the floor may proceed, but conditional results must not be presented as physically established.

Owner `amaybaum`, recorded at #914 c.7367335921 (given 2026-12-03T04:09Z); quoted in part:

> Research preservation: Prepare all five accepted results for preservation under §A.46 item 8, including preservation justification, accountable Issues and remediation plans for unresolved gaps. Each merge requires separate approval.

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation."

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1737
[planacc]: https://github.com/amaybaum/incompleteness/pull/1737#issuecomment-7361361447
[resacc]: https://github.com/amaybaum/incompleteness/pull/1737#issuecomment-7367135054
