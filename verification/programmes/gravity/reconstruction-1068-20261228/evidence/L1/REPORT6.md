# L1, task 1f: `GravityWholeWaves.lean`

(a), (b) and (c) are proved. rc 0, no warnings, no `sorry`, standard axioms. 403.6 of 460 processor-seconds used. The paper proof is right; four mirror images of s suffice in every d ≥ 2.

- (a) `sum_sq_le`: finite support, |Σ a_s e^{ik·s}| ≤ K for all real k ⇒ Σ a_s² ≤ K². Any d.
- (b) `only_centre`: d ≥ 2, whole a_s, unchanged under permutations and sign changes of the axes, bound 2 ⇒ a_s = 0 for s ≠ 0.
- `one_third_ok`: the contrast, 1/3 on six neighbours, in its cosine form (2/3)Σcos k_j.
- (c) `growing_wave`: bound broken at some k ⇒ a solution of size ρ^t at every cell, ρ > 1.
- `nothing_moves`: d ≥ 2, cube-symmetric, whole, no exponential growth from bounded starts ⇒ x_{t+1} = a₀x_t − x_{t−1}, |a₀| ≤ 2.

**Limits**
- The growing solution is complex; real and imaginary parts solve the rule separately. Growth from a *whole-number* start isn't in Lean.
- Growth like a power of t isn't excluded (a₀ = ±2).
- Only this form. C6's longer Theorem S isn't formalised.
- Not covered: nonlinear (rounded) rules, fractions, d = 1.
