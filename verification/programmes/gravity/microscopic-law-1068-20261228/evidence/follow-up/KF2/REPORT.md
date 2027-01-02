# KF2: check of F2
2.7 of 40 s used. Details: `PROOFS.md`.

## Verdicts
| Claim | Verdict |
|---|---|
| 1 Average flow never exactly linear | **CORRECT**; name c ≠ 0 |
| 2 Null condition above 17/7 | **CORRECT, and can be strengthened to p > 2** |
| Only c²e² − \|p\|² survives | **CORRECT** (redone by hand) |
| 3 Weights remove any finite number of derivatives | **CORRECT**, for streaming gases only |
| 4 Three-wave limit "5 or none" | **CORRECT AFTER A CHANGE**: a limit of the method, not permission |
| 5 Second moments | **CORRECT**, but adds little to S3's Theorem C |

## Theorem 1
It doesn't secretly assume hydrodynamics. It uses conservation, the symmetry of the flow's response and finite capacity. Hypothesis (W) of Theorem 2 supplies the link to real waves. For multi-cell densities the gap is real.

## Theorem 2
Step 4 holds. The number 17/7 = 3 − 4/7 has no physical meaning. It appears because the expansion stops at second order. Combining several wavelengths with suitable signs cancels the higher orders.

**Corrected statement** *(proved on paper, by me; needs a second reader)*: *d = 2 or 3, one-to-one local law, even count, local densities. Suppose that for an open set of directions the correlation of a·u follows a pure oscillation up to C(k² + kᵖt), with p > 2 and one constant C for all t ≥ 0. Then the quadratic response of the average flow to waves from these directions vanishes in the resonant part.* So **every** loss weaker than k² needs a null form. For d ≥ 4 the method fails.

Limits:
- The decisive step uses times shorter than one period. So the theorem **can't distinguish p = 3.6 from p = 2.1 or from no loss.**
- It needs an open set of directions, so S3's loss-free diagonals are no contradiction.
- An error of order k instead of k² isn't covered.

Counterexample test: S3's loss-free wall model with unbounded G (one dimension, uneven filling) obeys the condition.

## Weights
Both examples confirmed exactly. New: with M different values, at most the derivatives 2 to 2M − 2 can vanish.

## Second moments
The full set is a *sufficient* mechanism for k⁴ loss. Its exclusion holds for local h only. That one moment "doesn't remove the loss" is expectation, not proof.

## Three waves
- Slopes −0.5 and −1.0 confirmed with another method.
- **The missed prediction is explained.** The right slope for a downward bend in d = 2 is −5/3, not −2. I find −1.55 to −1.65, still approaching it. F2's own formula V ~ t^(1/3) already implies −5/3.
- "p ≤ 5" means: *simple test functions exclude nothing below 5*. It doesn't mean that p = 3.6 is allowed. The usual assumption of independent decaying waves gives ordinary k² loss from **short** waves, for any p.
- "No limit" for a downward bend is too favourable. Transverse momentum doesn't oscillate and always exists alongside e and p. With plus-minus symmetry, five-wave products come next; they can stay in phase for any bend.

## What remains open
Is there a one-to-one local law with an isotropic wave in d = 3 for which the remaining part of the flow is exactly J' = UG − G, with G square-integrable but unbounded? Required: null quadratic response, a non-zero higher derivative (one-cell densities). Neither a construction nor an exclusion exists. Even such a G wouldn't prove loss below k².

## Hope for p ≈ 3.6 in d = 3?
**For: none.** Passing the test is cheap: plus-minus symmetry suffices.
**Against: moderate, not proof.** Ordinary sound, whose flow transports momentum, is now excluded for every p > 2. For one-cell densities some non-linearity always remains, and the usual reasoning turns it into k² loss unless exact cancellations occur.

## Criteria
None is met, because there is no law. 3 stays missed.

A keyword search of OI's four allowed papers found nothing on this question.

## Second round?
**No**, not on this question. Only a concrete collision rule with exact cancellation would justify more. Worth keeping: Theorems 1 and 2 (with p > 2), after one more reading of my improvement.
