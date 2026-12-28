# KF4 on F4 (12.6 of 25 s)
**Overall:** the proofs hold. But the long-lived waves belong to a *linear* law with a linear hidden register, not to the angle law. This explains the tiny loss and the missing interaction.

## Verdicts
1. **Counting rule one-to-one, local, finite, energy exact and ≥ 0: CORRECT.** Complete lists (q = 5 to 8): no failure; momentum violations exactly at the proved minimum. My simulation, run backwards, returned every number. No global choice.
   - **Symmetries: CORRECT AFTER A CHANGE.** The shift x → x + c is exact if q is coprime to 2d; for q = 6, 8 ties break it in some wrapped states. x → −x can be off by one label; rounding by the sign of P repairs this *(paper)*.
   - Unmatched states keep y and energy but reverse momentum, so it is only *almost* exact.
2. **Impossibility theorem: CORRECT** for cell-by-cell updates, finite registers, real-valued momentum, register energy independent of neighbours, s ≠ 0 on some smallest step. Loophole: momentum modulo M with a cost-free register; useless, it swallows the wave.
3. **"Neighbours minus previous, up to a few grid steps": WRONG in general.** The deviation grows with register width: about 5 steps in the tests, millions at the target.
4. **Measured loss: CORRECT.** Mine (T = 250, boxes 32 and 64): about 8e-7 and 9e-6 per tick at wavelengths 16 and 8; F4: 0.9e-6 and 7.5e-6. Control: friction, 3e-4.
   - **ν = 0.006/T: WRONG.** The rounding error is a total time difference, so the leading loss is 0.008 k⁴/T *(heuristic, simulated for k = 0.1 to 0.8)*. Plus a floor about 0.003 k²/(T W²), W = register width *(fit to three cases)*.
5. **Digits: WRONG as stated.** F4's own numbers add up to 830–870 per cell. The 53 and 64 per angle use temperatures from the cosine law, which doesn't apply. With my loss law: about 31 per angle, **550–600 per cell**, set by rejections. Extrapolated: T over 12 powers of ten, wave number over 15.
   - Area law: 2 digits for a Planck-size cell, 13 at σ = 1. The rule needs 40 to 270 times more.
6. **"Waves don't interact": CORRECT, and more serious than reported.** Without wrap-around the law is linear up to rounding. An interacting finite version (cosine energy) isn't shown: Lemma 5 doesn't cover it, and F3's finite table lost 30–80 % of its momentum per tick.
7. **Put in by hand: yes.** Conserved quantities, square energy, κ, label exponent, T, and the reversed order (chosen after results).

## Criteria
Met: 4; 2 (long waves). Partly: 10. Extrapolated only: 3. Missed: 1, 5, 7. Weak: 9. Untested: 6, 8.

## Second round?
Not for this rule: more digits won't add interaction. Worthwhile on paper: can list lengths stay smooth for a non-square energy?

## Weakest point of my check
The loss law rests on fluctuation–dissipation, d = 2 and small T. The rejection law is F4's, not retested. One 0.2 s matrix calculation ran outside the meter.
