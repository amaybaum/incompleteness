# Task 1j: six numbers per cell
`GravitySixNumbers.lean` compiles (6.1 s, no `sorry`, standard axioms). Any d ≥ 1, ℤ^d and tori with any sides.

1. `wave_law`, `OI_unrounded_rule`: v(t+1) = (1/d)·(neighbour sum of v(t)) − v(t−1), exactly, for every run; d = 3 is OI's unrounded rule.
2. `refl_refl`, `en_refl`, `tick_refl_bijective`, `tick_refl_energy`: the cell move is an involution keeping Σa²; the tick is one-to-one and keeps total Σa² on finite nets.
3. `tick_bijective`, `energy_kept`, `energy_kept_finite_support`: the same for any permutation of cell contents keeping Σa², also for finitely supported states.
4. `whole_number_version`: such a whole-number permutation exists: v − a where d divides the sum, −a elsewhere. `wmove_example`: it is non-trivial.

**Limits.** Nothing is proved about how closely whole-number runs follow the wave law.

**Finding** (`total_wave_kept`): on finite nets Σv is constant, so only wave-law solutions with equal totals at the first two times can occur.
