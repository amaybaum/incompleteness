import Mathlib

/-!
# Wave speed at most the reach: scalar second-order law

Scalar case of E's reach theorem (packet E, P2).  The law `x_{t+1} + x_{t-1} = 2 T x_t` with
`T(k) = ∑_r p_r cos(k r)` has waves `cos ω = T(k)`, and `ω² = c² k² + …` with `c² = -T''(0)`.
-/

open Polynomial Finset Filter Topology

noncomputable section

namespace GravityReach

/-- `T(k) = ∑_{r ∈ N} p_r cos(k r)`; the weights may have any sign. -/
def symbol (N : Finset ℤ) (p : ℤ → ℝ) (k : ℝ) : ℝ := ∑ r ∈ N, p r * Real.cos (k * r)

/-- The polynomial `P` with `T(k) = P(cos k)`. -/
def poly (N : Finset ℤ) (p : ℤ → ℝ) : ℝ[X] := ∑ r ∈ N, C (p r) * Chebyshev.T ℝ r

lemma poly_cos (N : Finset ℤ) (p : ℤ → ℝ) (k : ℝ) :
    (poly N p).eval (Real.cos k) = symbol N p k := by
  simp only [poly, symbol, eval_finsetSum, eval_mul, eval_C, Chebyshev.T_real_cos]
  exact sum_congr rfl fun r _ => by rw [mul_comm k]

lemma poly_degree {N : Finset ℤ} {R : ℕ} (hN : ∀ r ∈ N, |r| ≤ R) (p : ℤ → ℝ) :
    (poly N p).degree ≤ R := by
  refine (degree_sum_le _ _).trans (Finset.sup_le fun r hr => ?_)
  refine (degree_mul_le _ _).trans ((add_le_add degree_C_le le_rfl).trans ?_)
  rw [Chebyshev.degree_T, zero_add]
  have := hN r hr
  rw [Int.abs_eq_natAbs] at this
  exact_mod_cast this

lemma poly_bound {N : Finset ℤ} {p : ℤ → ℝ} (hT : ∀ k, |symbol N p k| ≤ 1) :
    ∀ x ∈ Set.Icc (-1:ℝ) 1, |(poly N p).eval x| ≤ 1 := by
  intro x hx
  rw [← Real.cos_arccos hx.1 hx.2, poly_cos]
  exact hT _

lemma poly_deriv (N : Finset ℤ) (p : ℤ → ℝ) :
    (derivative^[1] (poly N p)).eval 1 = ∑ r ∈ N, p r * (r:ℝ) ^ 2 := by
  simp [poly, eval_finsetSum, Chebyshev.derivative_T_eval_one]

/-- `-T''(0)` is the second moment of the weights. -/
theorem symbol_second_derivative (N : Finset ℤ) (p : ℤ → ℝ) :
    deriv (deriv (symbol N p)) 0 = -∑ r ∈ N, p r * (r:ℝ) ^ 2 := by
  have h1 : ∀ k, HasDerivAt (symbol N p) (∑ r ∈ N, p r * (-Real.sin (k * r) * r)) k := by
    intro k
    refine HasDerivAt.fun_sum fun r _ => HasDerivAt.const_mul _ ?_
    simpa using ((hasDerivAt_id k).mul_const (r:ℝ)).cos
  have h2 : HasDerivAt (fun k => ∑ r ∈ N, p r * (-Real.sin (k * r) * r))
      (∑ r ∈ N, p r * (-(Real.cos (0 * r) * r) * r)) (0:ℝ) := by
    refine HasDerivAt.fun_sum fun r _ => HasDerivAt.const_mul _ (HasDerivAt.mul_const ?_ _)
    simpa using ((hasDerivAt_id (0:ℝ)).mul_const (r:ℝ)).sin.fun_neg
  rw [show deriv (symbol N p) = _ from funext fun k => (h1 k).deriv, h2.deriv,
    ← Finset.sum_neg_distrib]
  exact sum_congr rfl fun r _ => by rw [zero_mul, Real.cos_zero]; ring

/-- **Speed at most the reach (scalar second-order law, one direction).**  Finitely many integer
shifts `r` with `|r| ≤ R`, real weights of any sign, and `|T(k)| ≤ 1` for all real `k` (stability).
Then `-T''(0) = ∑ p_r r² ≤ R²`: the squared long-wave speed per tick is at most the squared reach.
`T(0) = 1` (waves without a gap) isn't needed for the inequality; it gives the left side its
meaning as a squared speed.
Not stated: the matrix case, other wave numbers than 0, several dimensions. -/
theorem speed_le_reach {N : Finset ℤ} {R : ℕ} (hN : ∀ r ∈ N, |r| ≤ R) {p : ℤ → ℝ}
    (hT : ∀ k, |symbol N p k| ≤ 1) :
    -deriv (deriv (symbol N p)) 0 ≤ (R:ℝ) ^ 2 ∧ ∑ r ∈ N, p r * (r:ℝ) ^ 2 ≤ (R:ℝ) ^ 2 := by
  have h := Chebyshev.eval_iterate_derivative_le_of_forall_abs_le_one (k := 1) (le_refl (1:ℝ))
    (poly_degree hN p) (poly_bound hT)
  rw [poly_deriv] at h
  have h' : ∑ r ∈ N, p r * (r:ℝ) ^ 2 ≤ (R:ℝ) ^ 2 := by
    simpa [Chebyshev.derivative_T_eval_one] using h
  exact ⟨by rw [symbol_second_derivative, neg_neg]; exact h', h'⟩

lemma one_sub_cos_limit {g : ℝ → ℝ} {a : ℝ} (h0 : g 0 = 0)
    (h : HasDerivWithinAt g a (Set.Ioi 0) 0) :
    Tendsto (fun k => (1 - Real.cos (g k)) / k ^ 2) (𝓝[>] 0) (𝓝 (a ^ 2 / 2)) := by
  have h1 := (h.div_const 2).sin
  rw [hasDerivWithinAt_iff_tendsto_slope' (by simp)] at h1
  have h2 := (h1.pow 2).const_mul 2
  have e : 2 * (Real.cos (g 0 / 2) * (a / 2)) ^ 2 = a ^ 2 / 2 := by
    rw [h0, zero_div, Real.cos_zero]; ring
  rw [e] at h2
  refine h2.congr fun k => ?_
  have h3 := Real.cos_two_mul (g k / 2)
  have h4 := Real.sin_sq_add_cos_sq (g k / 2)
  rw [mul_div_cancel₀ _ (two_ne_zero)] at h3
  rw [slope_def_field, h0, zero_div, Real.sin_zero, sub_zero, sub_zero, div_pow, ← mul_div_assoc]
  congr 1
  linarith

/-- **The same for the waves themselves.**  Let `ω(k)` be any frequency branch of the law,
`cos ω(k) = T(k)`, with `ω(0) = 0` and long-wave speed `c`, the derivative of `ω` at `k = 0` from the
right.  Then `c² = ∑ p_r r²`, and `|c| ≤ R`: the long-wave speed is at most the reach. -/
theorem wave_speed_le_reach {N : Finset ℤ} {R : ℕ} (hN : ∀ r ∈ N, |r| ≤ R) {p : ℤ → ℝ}
    (hT : ∀ k, |symbol N p k| ≤ 1) {ω : ℝ → ℝ} {c : ℝ} (hω : ∀ k, Real.cos (ω k) = symbol N p k)
    (h0 : ω 0 = 0) (hc : HasDerivWithinAt ω c (Set.Ioi 0) 0) :
    c ^ 2 = ∑ r ∈ N, p r * (r:ℝ) ^ 2 ∧ |c| ≤ R := by
  have hsum : ∑ r ∈ N, p r = 1 := by
    have := hω 0
    rw [h0, Real.cos_zero] at this
    simpa [symbol] using this.symm
  have l1 := one_sub_cos_limit h0 hc
  have l2 : Tendsto (fun k => ∑ r ∈ N, p r * ((1 - Real.cos (k * r)) / k ^ 2)) (𝓝[>] 0)
      (𝓝 (∑ r ∈ N, p r * ((r:ℝ) ^ 2 / 2))) := by
    refine tendsto_finsetSum _ fun r _ => (one_sub_cos_limit (by simp) ?_).const_mul _
    simpa using ((hasDerivAt_id (0:ℝ)).mul_const (r:ℝ)).hasDerivWithinAt
  have e : ∀ k, (1 - Real.cos (ω k)) / k ^ 2
      = ∑ r ∈ N, p r * ((1 - Real.cos (k * r)) / k ^ 2) := by
    intro k
    rw [hω, symbol]
    nth_rewrite 1 [← hsum]
    rw [← Finset.sum_sub_distrib, Finset.sum_div]
    exact sum_congr rfl fun r _ => by ring
  have h := tendsto_nhds_unique (l1.congr e) l2
  have h' : c ^ 2 = ∑ r ∈ N, p r * (r:ℝ) ^ 2 := by
    have : ∑ r ∈ N, p r * ((r:ℝ) ^ 2 / 2) = (∑ r ∈ N, p r * (r:ℝ) ^ 2) / 2 := by
      rw [Finset.sum_div]; exact sum_congr rfl fun r _ => by ring
    linarith
  refine ⟨h', abs_le_of_sq_le_sq ?_ (Nat.cast_nonneg R)⟩
  rw [h']; exact (speed_le_reach hN hT).2

/-- **Equality case.**  For reach `R ≥ 1` the speed equals the reach only when
`T(k) = cos(R k)` for all `k`, that is, when all waves travel at speed `R` without dispersion. -/
theorem speed_eq_reach_iff {N : Finset ℤ} {R : ℕ} (hR : 1 ≤ R) (hN : ∀ r ∈ N, |r| ≤ R)
    {p : ℤ → ℝ} (hT : ∀ k, |symbol N p k| ≤ 1) :
    ∑ r ∈ N, p r * (r:ℝ) ^ 2 = (R:ℝ) ^ 2 ↔ ∀ k, symbol N p k = Real.cos (R * k) := by
  have h := Chebyshev.eval_iterate_derivative_eq_iff_of_bounded (k := 1) one_pos hR
    (le_refl (1:ℝ)) (poly_degree hN p) (poly_bound hT)
  rw [poly_deriv] at h
  have e : (derivative^[1] (Chebyshev.T ℝ R)).eval 1 = (R:ℝ) ^ 2 := by
    simp [Chebyshev.derivative_T_eval_one]
  rw [e] at h
  rw [h]
  constructor
  · intro hp k
    rw [← poly_cos, hp, Chebyshev.T_real_cos]; simp
  · intro hk
    refine Polynomial.eq_of_infinite_eval_eq _ _
      (Set.Infinite.mono ?_ (Set.Icc_infinite (show (-1:ℝ) < 1 by norm_num)))
    intro x hx
    show (poly N p).eval x = (Chebyshev.T ℝ R).eval x
    rw [← Real.cos_arccos hx.1 hx.2, poly_cos, hk, Chebyshev.T_real_cos]; simp

/-- **Non-vacuity.**  Weights 1/6, 2/3, 1/6 at -1, 0, 1 (the cubic lattice along an axis): stable,
`T(0) = 1`, squared speed 1/3, reach 1. -/
example : let p : ℤ → ℝ := fun r => if r = 0 then 2 / 3 else 1 / 6
    (∀ k, |symbol {-1, 0, 1} p k| ≤ 1) ∧ symbol {-1, 0, 1} p 0 = 1 ∧
      ∑ r ∈ ({-1, 0, 1} : Finset ℤ), p r * (r:ℝ) ^ 2 = 1 / 3 := by
  intro p
  have h : ∀ k, symbol {-1, 0, 1} p k = 2 / 3 + 1 / 3 * Real.cos k := by
    intro k; simp [symbol, p]; ring
  refine ⟨fun k => ?_, by rw [h]; norm_num, by simp [p]; norm_num⟩
  rw [h, abs_le]
  constructor <;> linarith [Real.neg_one_le_cos k, Real.cos_le_one k]

end GravityReach

#print axioms GravityReach.symbol_second_derivative
#print axioms GravityReach.speed_le_reach
#print axioms GravityReach.wave_speed_le_reach
#print axioms GravityReach.speed_eq_reach_iff
