# Second check 4

16 of 40 s used; two sheets sealed; proofs in `PROOFS.md`. K2 judged my own direction 8, so I am not neutral there.

## 1a. Path theorem: CORRECT, two conditions missing
No noise line is met twice, with the phase before or after the turn. I also listed all 1,024 paths of 9 ticks.
- **Both directions must be hit equally.** Otherwise the factors differ along a path and the speed can shift.
- The chain is infinite, and the noise ignores the test wave.
- *Gain:* any independent, equally distributed noise works, not only Gaussian.

## 1b. Two-component carriers in d = 3
**Six steps:** K2's proof is correct.

**Eight steps:** the coordinator is right. The Weyl walk exists, never waits, and has half trace ccc − sss (products of cosines and sines). What excludes it is *equal trace coefficients on all eight corners*, which quarter turns, mirrors or inversion demand. Under the smaller tetrahedral symmetry the corners form two sets of four. My P2 didn't cover it either.

**Correct theorem** *(paper)*. Two components, unitary, determinant 1, eight corner steps, half trace α ccc + β sss. Then either
- α = ±1, β = ±1: the two Weyl walks, massless, speed 1 = R/√d; or
- α = 0.

*So no massive two-component carrier exists here.*

**Four components: a massive carrier exists.** With A the Weyl walk and X = A ⊕ A†, take U = e^(iµτ₁)X. It never waits, and U + U† = 2cos µ·(ccc − sss) *(paper; checked to 10⁻¹⁶)*. So

> cos ω = cos µ (ccc − sss), c² = µ cot µ.

**So the mass formula does hold in d = 3 when all kinds share one Weyl step.** The right hypothesis is U + U† = 2cos µ·a(k), not "two components".
*Price:* the sss term gives a relative speed error of **first** order, k/(3√3) along a body diagonal.

## 2. K1's 0.14/A: CORRECT IN WARM SPACE ONLY
Own derivation, for one wavelength cube and one period, relative to the wave's energy:

> r = (0.14/A)·√(1 + e_heat/e_wave), growing like √n over n periods.

Side 32, 48 runs, even heating subtracted:

| Start | A | Scatter | Formula | Mean |
|---|---|---|---|---|
| warm (−1, 0, 1 added) | 20 | 0.0081 | 0.0090 | 0.0008(12) |
| warm | 60 | 0.0019 | 0.0024 | 0.0001(3) |
| **cold, plane wave on an axis** | 60 | **0.101** | 0.0024 | **−0.125(15)** |
| cold, oblique plane wave | 60 | 0.0140 | 0.0003 | −0.001(2) |

**It fails:**
- *for exact plane waves in cold space.* Cells of one plane stay equal for ever, so their residues are copies. The scatter is then about λ times larger. My first sealed test failed for this reason.
- *when heat exceeds the wave's energy:* r ≈ 0.04 λ√e_heat/A² then grows with λ;
- in d < 3, where r grows like λ^((3−d)/2);
- for cold waves with Aω below about 1/2, and at warm–cold borders.

## 3. The answer I would sign
I accept K2's five changes, except "empty in d = 3".

> Common transport with on-site steps gives one speed only as far as those steps are weak. Two rules protect it better. Both contain "the same steps for every kind", so the common speed is **supplied, not explained**.
>
> *Linear:* if all kinds share one never-waiting step and U + U† = 2cos m·a(k), masses change c² only by the factor m cot m. In three dimensions this covers the real second-order rule and four-component carriers built on one Weyl walk.
>
> *Interacting, one dimension:* if every content moves one cell per tick and phases arise only when opposite movers meet, unequal masses and couplings leave the speed unchanged. This is exact for a test wave in white, non-turning noise that hits both directions equally. In simulations of interacting noise it holds within about half a per cent of c² (gn ≤ 0.35). The event-counting argument is heuristic: its leading terms diverge.
>
> Waves fade at a rate per tick that doesn't fall with the mass. With same-mover coupling no wave has a definite speed; the split 0.204 is withdrawn. Bound pairs agree only to first order in mass × cell. Protection under interaction in three dimensions is unknown.
