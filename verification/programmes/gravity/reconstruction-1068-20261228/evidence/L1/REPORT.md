# L1 report: Lean checks of D-P1, D-P2, A-P1

Axioms, all main theorems: `propext, Classical.choice, Quot.sound`. Lean time: 102 of 200 s.
**Result: D-P1 is right. D-P2 is right, given its surface-integral step (below). A-P1 (a),(b) are right. A-P1 (c) fails for transfers of any extent; a repaired version is proved.**

## File 1, `GravityPatternCount.lean`
Model: cells `Fin 3 → ℤ`; body `{x | n·x ≤ s}`; any finite window `B`; any `f : Finset Cell → ℝ` with `f ∅ = f B = 0`. `density B f n = ∫ s, f (pattern at offset s)`. W > 0 is any real bound on `|u i − v i|`, u,v ∈ B.

- `column_average`: for n₁=1 the mean over offsets s∈[0,1] of the (finite) count in one lattice column equals `density B f n`.
- `density_smul`: `density (t•n) = t * density n`, t>0.
- `density_affine`: `∃ a b, ∀ e ∈ Icc 0 (1/W), density B f (tilt e) = a + b*e`, with `tilt e = (1,e,0)`.
- `range_floor`: if m ≤ density ≤ M on all unit normals, then `m ≤ cos(arctan(1/W)/2) * M`; if m>0, (M−m)/(M+m) ≥ `tan²(arctan(1/W)/4)` ≥ `1/(16W²+10)`.
- `deviation_floor`: if η₀≠0 and `|density − η₀√(1+e²)| ≤ δ|η₀√(1+e²)|` on [0,1/W], then δ ≥ both floors. `deviation_floor_sum`: same for sums of counts with separate windows (weighted links, W = max |v|_∞). `not_isotropic`: the case δ=0.
- `local_cone`: at any n₀ there is r>0 with `η(n₀+μq) − η(n₀) = μ(η(n₀+q) − η(n₀))` for ‖q‖≤r, 0≤μ≤1. `axis_cone`: at (1,0,0), |q₁|+|q₂| ≤ 1/W is enough.
- `bump_response`: for a bounded measurable slope field p, finite patch: the integral exists, and `∃ g, ∃ l₀>0, ∀ l ∈ Icc 0 l₀, countChange l = l*g`.
- `response_dichotomy`: p measurable, bounded, perpendicular to unit n₀, finite base patch: either the count change is exactly 0 for all small l>0, or |count change / area change| → ∞. `no_area_response`: the ratio has no limit η₀≠0.
- Non-vacuity: `link_density`: axis links have density |n₁|+|n₂|+|n₃|, so 1+e at (1,e,0); δ ≥ 1/26.

**Differences from the paper.** The explicit bound 1/(16W²+10) replaces "≈ 1/(16W²)". In P2 the ratio is exactly 0 when g=0. 

**Not formalised.** The step "size to infinity at fixed λ" in P2: the leading change is *defined* as the base-patch integral of the plane density at the local normal.

## File 2, `GravityPriceGap.lean`
Cells in any abelian group V (e.g. Z^d), finite state set S. `total` = sum over any finite `Λ` of terms with range `R`, chosen from finitely many functions by any `kind : V → ι`. A move changes cells only in a translate of a fixed finite `D`.

- `finite_localChanges`: the set of changes over all bodies, states and places is finite.
- `price_gap`: d₀,a₀>0 exist, independent of the body: dE=0 or |dE|≥d₀; |dA|≤a₀; if Kκa₀<d₀/2 and dA≠0, the relative error is 1 (dE=0) or >1.
- `law_fails`: κₙ→0, dA≠0: for large n, error ≥1 and dE≠Kκₙ dA. `price_eventually_zero`: prices tending to 0 become exactly 0. `charged_law_fails`: two moves with equal dQ and different dA can't both obey the law for large n, with any Φₙ.

**Finding on (c).** d₀ holds for moves of fixed extent; (c) uses it for any transfer. `large_moves_can_be_cheap`: five states per cell, energies √2, −1, 0: for every ε>0 a transfer obeys dE=Kκ dA (K=1) with 0<κ<ε, dE≠0 and |dA|=1. **Repair**, `contacts_lower_bound`: if all energy terms are integer multiples of one unit u>0, any transfer has |dA| ≥ u/(Kκ).

**Open.** General bounded-degree graphs. Without a common unit: whether the number of *changed cells* must grow like 1/κ.
