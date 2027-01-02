# K3: check of S3
Own programs, 42.3 of 80 s. Proofs: `PROOFS.md`. Predictions sealed first; sheet 5 is exploratory.

## Verdicts
| Claim | Verdict |
|---|---|
| A linear laws | **CORRECT**, can be strengthened |
| B exactly closed wave laws | **CORRECT**; name one hypothesis |
| C bounded differences, k⁴ | **CORRECT**, for almost all directions |
| C1 | **CORRECT AFTER A CHANGE** (missed error term) |
| D | **CORRECT**; gap stays open |
| E gas | **CORRECT AFTER A CHANGE** |
| F carrying | **CORRECT AFTER A CHANGE** |

**A.** New *(paper)*: *one* finite list of velocities serves **all** windows. No square-integrable quantity has any weight on an exact light cone (d ≥ 2). Sums over places are covered.
Not covered: readings that grow as fast as the wave travels. In any linear law with a non-sliding character, a weighted sum over places **and times** shows an isotropic wave with as little loss as one likes. There the reading supplies the wave.

**B.** Needs finitely many values, uniform measure and **every arrangement of cell values allowed**.

**C.** Excludes k⁴ loss through differences of *bounded* quantities, in any state. Unbounded, non-local G stays open. Heuristic: in d = 3, a loss power above 3 also needs an average flow without quadratic or cubic part.

## The gas (E)
- One-to-one: all 10,000 states of a small version. E and P exact.
- **Equal treatment of the axes: S3's d = 2 algorithm fails it** at label level. With the frozen register from the proofs it holds.
- **Hidden conserved quantities** (rank calculation): 26 in a 4 × 4 box, 42 in 6 × 6, as predicted by 8L−6, not 3. Momentum stays in its own row; diagonal sums slide unchanged.
- **Loss depends on direction**: exactly zero along diagonals, for every s. Direction (2,1): 0.33 of the axis value (predicted 0.36). d = 3: (110) 0.27 (predicted 0.25), (111) zero. S3 measured only the axes, the worst case.
- Speed within 0.1 % of the wave rule in three directions (d = 3: 0.5 %). Exponent 2 at wavelengths 32 and 64.

| Axis loss × s² (d = 2) | s = 2 | 4 | 8 |
|---|---|---|---|
| 1,000 labels | 0.039 | 0.048 | **0.110** |
| 30,000 labels | 0.038 | 0.031 to 0.036 | 0.033 to 0.037 |

Prediction: 1/32 = 0.031. Two boxes at s = 4 and 8.

**Extrapolation:** plausible in d = 2, *if* labels grow too. K labels add a loss of about 1/K. For 1 TeV: 43 digits for the width s, **about 91 for labels: some 135 per number, 540 per cell**.
**d = 3:** S3's table falls like 1/s, so s needs 88 digits. A better table seems to exist: maximum flow matched all labels at s = 1, 2, 4 (one case all but 2 in 10⁷). Predicted loss 0.037/s²: again 43 digits, about 820 per cell. *Not simulated, not proved for all s.*

**Sound?** Yes, sound in a medium with a state of rest, only very weakly damped.
**"Put in by hand"?** Partly. A control that redraws Q arbitrarily has nearly the same speed (0.5 % off) but 17 times the loss. Speed and isotropy follow from keeping E and P. **The tiny loss is put in by hand.**

## Carrying (F)
One-to-one confirmed; slopes 0.05, 1.12, 2.05, 3.15. S3's 209 ticks for order 2 (q = 64) come from random stored carries. I get 250 with random carries, 3,042 with zero ones; at q = 128 over 7,000. At q = 64 the wave without carrying still lasts longer. Always a cold-start effect.

## Criteria
Gas: 2 met for speed; 1 missed for the loss; 3 missed as written; 4 partly; 5 waves untested; 8 missed; 10 good. Linear laws miss 2.

**Criterion 3 as an absolute range? Yes, with a safeguard.** Proposal: *a 1 TeV wave must survive 450 million light years at the stated cell size, and the loss strength must follow from principles and a capacity fixed beforehand.* The gas passes the first half (extrapolated) and fails the second. Report the exponent too.

OI's papers assume that observables don't depend on the number of values (SM calls this unproved). For this gas, loss does.

## Second round?
Only a small one: (1) construct or exclude unbounded G, using the filter above; (2) does any principle select small loss? No more table simulations. If (2) fails, stop approach 3 as a derivation.
