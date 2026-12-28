# L1, task 1h: `GravityTensorRule.lean`

**Status:** the whole file compiles in one piece: rc 0, no warnings, no `sorry`, standard axioms only (coordinator's clean rerun, `RERUN/GravityTensorRule.log`, 26.4 processor-seconds; the source is identical to this one). My own runs covered it only in parts.

**P1** (any commuting D_i, any abelian group, *any* f, rounding included)
- `back_step`: one-to-one, explicit inverse.
- `div_kept`: V' = V. `scal_step`: s' = s + 2ΣD_jV_j. `constraints_for_ever`.
- `step_symm`: symmetric tensors stay symmetric if f keeps symmetry.

**Net:** places in half cells, D_i centred. `step_onPlaces`: components stay on their staggered places. `rounded_rule`: whole numbers, f = h/6 rounded.

**P2**
- `free_waves`, `wave_rule`: h, p transverse and traceless, f = h/6: they stay so, and h'' = (1/3)Σ_neighbours h' − h. **P2 needs p transverse and traceless too**; D15 names only h.
- `example_ok`: non-zero plane-wave example.

**Not in Lean:** finite reach as a statement, the count of polarisations, the other eigenvalues, P3–P8. No error found in P1, P2.
