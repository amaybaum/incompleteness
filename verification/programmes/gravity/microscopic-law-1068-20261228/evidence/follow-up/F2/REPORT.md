# F2: unbounded, non-local corrections
10.7 of 80 s used. Proofs: `PROOFS.md` (no critic yet).

## Answer
**The gap is narrower, but not closed.** I could neither construct a law with an isotropic wave and loss below k², nor exclude it. New: such a law must pass an exact test. In three dimensions, if the loss power p is above 2.43 (target 3.6), the average flow may contain only one harmless kind of quadratic term. Laws with a plus-minus symmetry pass this test automatically. So **the test can't close the gap.**

## Results
1. **The average flow is never exactly linear** *(proved on paper)*. Hypotheses: one-to-one local law, conserved densities that depend on one cell each. If the average flow were exactly linear in the average densities, all modes would slide with finitely many fixed velocities. So for isotropic waves (d ≥ 2) some higher derivative is non-zero. *Open:* densities spread over several cells.

2. **Null condition** *(proved on paper, d = 2 and 3)*. Hypotheses: one-to-one local law, even count, an open set of directions in which the wave at wave number k follows a pure oscillation up to an error k² + kᵖt. Then for p > 2 (d = 2) or p > 17/7 ≈ 2.43 (d = 3), the quadratic response of the flow to any wave from these directions vanishes. For energy-like e and momentum-like p with equal axes and one-cell densities, only a term proportional to c²e² − |p|² survives. Unbounded, non-local G is covered.

3. **The derivative test costs nothing** *(proved on paper)*. For S3's type of gas, multiplicities of the values can be chosen so that all derivatives up to any fixed order vanish. Example: values −3 to 3 with multiplicities 1, 9, 45, 70, 45, 9, 1 remove orders 2 to 6. The ordinary collision loss remains.

4. **The formula p ≤ (n−1)d/2 is not justified for n ≥ 3** *(heuristic; numerically supported)*. Three waves whose wave numbers add to zero usually don't stay in phase. Only nearly parallel ones do. For d = 3 the limit from a third derivative becomes p ≤ 5, not 3. If the frequency bends downwards, as in the wave rule, there is no limit at all.

5. **Second moments** *(proved on paper)*. One time-dependent second moment can be kept exactly by a finite law (single-speed gas), but it doesn't remove the k² loss. The full set, which would remove it, is impossible for d ≥ 2: focused waves would exceed the finite capacity.

## Leads of the coordinator
| Lead | Verdict |
|---|---|
| 1 flux not linear | right for one-cell densities; the proof is different (symmetry of the flow, not focusing) |
| 2 limit on p | rigorous for n = 2 with weaker numbers; wrong for n = 3 |
| 3 symmetry, weights | symmetry kills the second derivative; weights kill any finite number |
| 4 multipoles | full set excluded, one member allowed |

## Class excluded
Isotropic waves with p > 2.43 (d = 3) or p > 2 (d = 2), in the even count, for one-to-one local laws **whose quadratic response is not of the null form**.

## Best attempt against my own conclusion
Could waves dressed with long memory escape result 2? No: the proof averages over much less than one wavelength. But its window is narrow: exponent 0.5 to 0.571 in d = 3. A critic should check step 4 first.

## Criteria
No law is proposed, so none is met. Criterion 3 stays missed.

## Failed attempts and predictions
- A first proof of result 2 compared the evolved wave pair with a free one over a full lifetime. The error was larger than the signal.
- Prediction missed: for downward-bending frequency in d = 2 the slope was −1.6, not −2. The others were right.
- Exact storing and returning of collision errors in registers: registers fill up; no law resulted.

## Strongest objection
Results 1 to 3 concern averages. The real difficulty is the random part of the collisions, for which I have no new argument. A special law with plus-minus symmetry and strongly anti-correlated errors stays conceivable.
