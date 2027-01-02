# Statement review 3: `GravityWholeWaves.lean`
**Verdict: all faithful; no hidden hypothesis, not vacuous**. Not recompiled.

- `sum_sq_le` (a): if whole a_s, finitely many non-zero, satisfy |Σa_s e^{ik·s}| ≤ K for all real k, then Σa_s² ≤ K²; any d.
- `only_centre` (b): d ≥ 2, a_s also unchanged under all permutations and sign changes of the axes, K = 2: then a_s = 0 for every s ≠ 0.
- `growing_wave` (c): if the bound 2 fails at some k, a complex solution has size exactly ρ^t at every cell, ρ > 1.
- `nothing_moves`: such a rule x_{t+1} = Σa_s x_t(·+s) − x_{t−1}, without exponential growth from bounded starts, is x_{t+1} = a₀x_t − x_{t−1}, |a₀| ≤ 2.

**Warnings**
- "Nothing moves" means: no cell influences another. Cells may oscillate in place, so phase patterns can seem to travel.
- The no-growth hypothesis is over all *complex* starts. That a whole-number start would grow isn't shown.
- Growth like a power of t remains possible (a₀ = ±2).
- Mirror symmetry is assumed; rotations alone aren't covered.
- `one_third_ok` is only the cosine inequality, not linked to the rule.
- Not covered: d = 1, more numbers per cell, fractions, mod q, rounding. So OI's rule isn't covered.
