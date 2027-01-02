# Statement review: five Lean files
F = FAITHFUL, R = FAITHFUL WITH REMARK; none is NOT WHAT THE TEXT SAYS. No hidden default changes a conclusion.

| Theorem | | What is proved |
|---|---|---|
| **NoFlow** `no_half_step_box` | F | On a closed even-sided box, dimension ≥ 1, real values, one step of the unrounded rule isn't S∘S for any continuous S. |
| `no_half_step_lattice`, `_sup` | F | The same for bounded states on ℤ^d, S continuous cell by cell or in the largest-difference norm. |
| `no_flow_box` | R | On the box, the step isn't φ₁ of a family φ_{s+t} = φ_s∘φ_t with φ_{1/2} continuous. |
| **DiscreteCommute** `…up_to_finite` | R | Two one-parameter groups (all real times, closed points, one jointly continuous, the other continuous at each time) whose orders always agree up to a finite group commute exactly. |
| `commute_of_commute_up_to` | F | The same for totally disconnected sets of "equivalent" states. |
| **ExactChain** `cell_spec`, `back_step`, `step_local` | F | K1's move as written; explicit inverse; a step reads cells i−2 to i+2. |
| `energy_kept`, `energy_difference_kept` | F | The sum of squared neighbour differences is kept on every even ring; on the line, the energy *difference* of states differing at finitely many cells. |
| `energy_exchanged` | R | One start on four cells: doubled energies go from (8, 0) to (4, 4). |
| `periodic_or_unbounded` | R | For a one-to-one map onto a set with finitely many points below each E, every orbit is periodic or has E → ∞ in both time directions. |
| **BoostForm** `no_exact_boost_form`, `_of_rate` | R | A classical random field on ℤ^d, real time, with finite variances, shift-invariant covariances and mean-square continuity, has covariance F(x² − c²t²) only if F is constant. If equal-time covariances fade along some cells, every value is almost surely its mean. |
| `boost_misfit` | R | If such a field misses F by at most ε at *all* cells and times, F varies by at most 2ε. With fading, ε ≥ variance/4. |
| `misfit_sharp` | F | In one dimension some such fading field misses by at most variance/4. |
| **Reach** `speed_le_reach`, `wave_speed_le_reach` | R | Let T(k) = Σp_r cos(kr), whole \|r\| ≤ R, \|T\| ≤ 1. A branch with cos ω = T, ω(0) = 0 and right derivative c at 0 has c² = Σp_r r² and \|c\| ≤ R. |
| `speed_eq_reach_iff` | R | For R ≥ 1, Σp_r r² = R² exactly when T(k) = cos(Rk) for all k. |

## Warnings when quoting
**NoFlow.** Say "the *unrounded* rule on *these* states". Not covered: rounded rules, larger state spaces, odd sides, discontinuous S. No-flow on ℤ^d is an unstated corollary.

**DiscreteCommute.** Lean mentions no energies, constraints or shifts; D7's Corollary 7a and Theorem 8 aren't formalised. The finite group must act on the allowed set itself; otherwise use the general version. In the whole-number example all states are equivalent, so it shows little.

**ExactChain.** Lean's link values are twice the energy. Quote `energy_difference_kept`, not `ring_and_line`: only the former states finiteness. K1's 240 → 132 + 108 and D9's application (finiteness modulo shifts) aren't in Lean.

**BoostForm.**
- Constant random fields satisfy every hypothesis. Say "no *fading, non-constant* field".
- Quantum fields and discrete time aren't covered.
- Never quote the misfit bound for a finite region.
- C3's heat statement and continuum version aren't in Lean.
- "Best constant" holds for d = 1 only and needs both misfit theorems.

**Reach.**
- Scalar, one lattice direction, long waves only. E's matrix theorem, C3's V(n) and "all but finitely many directions" are **not** in Lean.
- The link to x_{t+1} + x_{t−1} = 2Tx_t is only in the docstring; the branch ω is assumed.
- R bounds the shifts; it needn't be the true reach.
