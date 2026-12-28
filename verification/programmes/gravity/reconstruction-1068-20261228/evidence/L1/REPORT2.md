# L1 report, task 1b
All files compile without warnings; every main theorem uses only `propext, Classical.choice, Quot.sound`. Lean time: 173 of 280 s.

## A. Reviews
`L1/REVIEW-L2.md`: L2's statements are faithful. `finsum`'s default 0 never enters.
L2's points on my files, done:
- `bump_response` now assumes a measurable p and a finite patch, and also proves that the integral exists for every l.
- The docstring of `axis_cone` says "along each ray"; `price_gap`: the cell set stays fixed.
- `REPORT.md`: "(c) fails for transfers of any extent".

## B. `GravityBoostForm.lean`: K1's repair is right, and stronger than he states
- **`no_exact_boost_form`.** X_x(t) is a random field on ℤ^d, d ≥ 1, t real, with finite variances. Covariances are invariant under shifts in space and time (means are free). Var[X_0(h) − X_0(0)] → 0 as h → 0. If Cov(X_x(t), X_0(0)) = F(|x|² − c²t²) for all x, t, with c > 0, then **F(s) = F(0) for every real s**. If moreover the equal-time covariances tend to 0 along some sequence of cells, every X_x(t) is almost surely its mean.
- **`no_exact_boost_form_of_rate`**: K1's hypothesis. Var[(X_0(h) − X_0(0))/h] ≤ w near h = 0 is enough. A mean-square derivative implies this (not proved).
- **`boost_form_constant`**: the version for a function C(x,t) alone: |C| ≤ v, continuous in t, second time differences ≤ D(h) → 0 uniformly.

**Weaker hypotheses than K1.** Nothing is assumed about F. Its continuity follows from that of C in t. F″ is replaced by differences: at ct = √(|x|²−s) and time step h = u/(2ct), the three arguments tend to s−u, s, s+u, and h → 0 as |x| → ∞. So F(s−u) − 2F(s) + F(s+u) = 0 for all real s, u; bounded, hence constant. Finite rate variance isn't needed, only mean-square continuity.

**Consequence for the interpretation.** The proof uses only that cells exist at unbounded distance. It is **not a lattice effect**: a field in continuous space with finite point variance and mean-square continuity is excluded in the same way. Relativistic fields avoid this because their point values have no finite variance; smeared ones don't have the exact form. So this doesn't separate lattices from the continuum.

**Not stated.** Approximate boost form (K1's "stronger approximate form" is unchecked), discrete time, finite boxes.

## C. `GravityReach.lean`
T(k) = Σ p_r cos(kr), finitely many integers |r| ≤ R, weights of any sign, |T(k)| ≤ 1 for all real k.
- `speed_le_reach`: −T″(0) = Σ p_r r² ≤ R². T(0) = 1 isn't needed.
- `wave_speed_le_reach`: if cos ω(k) = T(k), ω(0) = 0, and ω has right derivative c at 0, then c² = Σ p_r r² and |c| ≤ R.
- `speed_eq_reach_iff` (R ≥ 1): Σ p_r r² = R² exactly when T(k) = cos(Rk) for all k: no dispersion at all.

Proof: T(k) = P(cos k), deg P ≤ R, and Mathlib's extremality of Chebyshev polynomials for derivatives at 1.
**Not stated.** Matrix laws, wave numbers other than 0, several dimensions.
