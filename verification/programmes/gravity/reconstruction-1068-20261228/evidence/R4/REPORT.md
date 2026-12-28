# Statement review 4: `GravityTensorRule.lean`
**Verdict: faithful to P1, P2; not vacuous. Valid only once the whole file compiles.** Definitions (ε, inc, V, s) match D15.

- `constraints_kept`, `net_rule`, `rounded_rule`: for *any* function f of h′, ⌊(h+3)/6⌋ included, the tick is one-to-one on all pairs of 3×3 tensor fields; V never changes; s = 0 and V = 0 at the start hold for ever.
- `scal_step`: s′ = s + 2ΣD_jV_j; so with V ≠ 0, s isn't kept.
- `step_onPlaces`, `step_symm`: staggered places and symmetry are kept if f keeps them.
- `wave_rule`: with f = h/6 and h *and* p symmetric, transverse, traceless, both stay so, and every component obeys h″ = ⅓Σ(six neighbouring cells)h′ − h: OI's unrounded rule.

**Warnings**
- "One-to-one" is for all tensors on all half-cell places. On symmetric, staggered ones Lean shows only that the tick stays inside, not that it is onto (easy).
- That rounding keeps symmetry and places isn't stated (evident).
- Finite reach isn't stated; f may even be non-local.
- Waves need fractions; nothing is said about waves under rounding, two polarisations, energy or growth.
- The constraints are identities of the chosen form, not derived from OI.
