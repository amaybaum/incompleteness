# Lean: reflection law

**Statement (3) is false as written.** Where z_n = 0 the law gives x' = y_n; the boost needs y_n e^{2ib}. Exact form (`boost_iff`): the boosted run is a run if and only if z is never 0 or e^{2ib} = 1. `boost_fails`: every periodic net with L >= 3 has a counterexample run. Rotations always work. Conservation of P is unaffected.

**Accepted** (no sorry, standard axioms):
- `AngleLaw.lean`: (1), (2), corrected (3), for any finite symmetric multigraph.
- `AngleLawMeasure.lean`: (4) `step_preserves_haar`; `density_stationary`: every measurable density of W is stationary; `gibbs_stationary`: exp(-beta E + bP). Densities aren't normalised; uniqueness and approach aren't claimed.
- `FiniteFreeze.lean`: (5) `freezes`, `odd_blind`, `net_freezes`. Each cell needs fewer than half its links to c (graphs: at least 3 neighbours).

**Runs:** the first was killed at its limit without output; three failed on details. 50.09 of 60 s used.
