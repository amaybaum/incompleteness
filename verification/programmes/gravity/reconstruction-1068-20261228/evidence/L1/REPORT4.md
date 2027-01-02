# L1, task 1d

Lean accepts everything: rc 0, no warnings, no `sorry`, standard axioms only. Total use: 268.1 of 340 processor-seconds.

## 1. Whole-number chain, K1's variant (`GravityExactChain.lean`)
Ring of L cells (L even) or the line ℤ. Proved for every state:
- `cell_spec`: the move does (P,Q) → (Q,−P) or (−P,−Q), as K1 says.
- `back_step`: one-to-one, explicit inverse.
- `step_local`: one step reads cells i−2 to i+2.
- `energy_kept` (ring); `energy_difference_kept` (line; states that differ at finitely many cells).
- `energy_exchanged`: ring of four, x = (0,2,0,0), z = 0. Twice the energies: (8,0) → (4,4) in one step.

So L2's rounding theorem isn't about all whole-number rules. **Not shown:** long waves, one speed, three dimensions. K1's larger example wasn't rechecked. Even and odd cells take turns.

## 2. Recurrence or growth (same file)
`periodic_or_unbounded`: T one-to-one *and onto*, finite sublevel sets: each orbit is periodic, or E → ∞ in both time directions. D9's step to states "modulo shifts" isn't formalised.

## 3. Distance from every boost form (added to `GravityBoostForm.lean`)
C3's proof is right.
- `boost_misfit`: a misfit of at most ε everywhere gives |F(s) − F(s')| ≤ 2ε. If equal-time correlations fade along some cells, ε ≥ v/4. Every dimension d ≥ 1, any F, any c > 0.
- `misfit_sharp`: **v/4 is the best constant for d = 1.** Explicit field on ℤ: a random mixture of right- and left-moving waves, with covariance ½[g(x−ct) + g(x+ct)], g(u) = exp(−u²/2). It meets every hypothesis and misses F(s) = ¼ + ½exp(−|s|/2) by at most ¼.

For d ≥ 2 the best constant is open; on paper it lies between v/4 and v/2. The misfit may sit far away near the cone, so this gives no bound for a bounded region.
