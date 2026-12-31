import Mathlib

/-! Roundness, storage and composition. `lam` is the ratio outer/inner of an ellipsoid sandwich,
after the linear change that makes the ellipsoid a ball. -/
open scoped RealInnerProductSpace
noncomputable section
namespace Budget

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- A body `Om` that contains a unit ball round `c` and lies in a ball of radius `lam` round `c'`
has guessing score at most `1 + lam`, for every test with outcomes `i` and every choice of states. -/
theorem storage {ι : Type*} [Fintype ι] (Om : Set V) (c c' : V) (lam : ℝ)
    (inner_ball : ∀ z : V, ‖z‖ ≤ 1 → c + z ∈ Om) (outer_ball : ∀ p ∈ Om, ‖p - c'‖ ≤ lam)
    (w : ι → V) (k : ι → ℝ) (pos : ∀ i, ∀ p ∈ Om, 0 ≤ k i + ⟪w i, p⟫)
    (total : ∀ p : V, ∑ i, (k i + ⟪w i, p⟫) = 1) (p : ι → V) (hp : ∀ i, p i ∈ Om) :
    ∑ i, (k i + ⟪w i, p i⟫) ≤ 1 + lam := by
  have hlam : 0 ≤ lam := (norm_nonneg _).trans (outer_ball c (by simpa using inner_ball 0 (by simp)))
  have h1 : ∀ i, ‖w i‖ ≤ k i + ⟪w i, c⟫ := by
    intro i
    by_cases hw : w i = 0
    · have := pos i c (by simpa using inner_ball 0 (by simp)); simpa [hw] using this
    · have hn : 0 < ‖w i‖ := norm_pos_iff.mpr hw
      have hz : ‖(-(‖w i‖⁻¹)) • w i‖ ≤ 1 := by
        rw [norm_smul, norm_neg, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']
      have := pos i _ (inner_ball _ hz)
      rw [inner_add_right, inner_smul_right, real_inner_self_eq_norm_sq] at this
      have e : -(‖w i‖⁻¹) * ‖w i‖ ^ 2 = -‖w i‖ := by field_simp
      rw [e] at this; linarith
  have h2 : ∑ i, ‖w i‖ ≤ 1 := (Finset.sum_le_sum fun i _ => h1 i).trans (total c).le
  have h3 : ∀ i, k i + ⟪w i, p i⟫ ≤ (k i + ⟪w i, c'⟫) + ‖w i‖ * lam := by
    intro i
    have a : ⟪w i, p i⟫ = ⟪w i, c'⟫ + ⟪w i, p i - c'⟫ := by rw [inner_sub_right]; ring
    have b := (real_inner_le_norm (w i) (p i - c')).trans
      (mul_le_mul_of_nonneg_left (outer_ball _ (hp i)) (norm_nonneg _))
    linarith
  calc ∑ i, (k i + ⟪w i, p i⟫) ≤ ∑ i, ((k i + ⟪w i, c'⟫) + ‖w i‖ * lam) :=
        Finset.sum_le_sum fun i _ => h3 i
    _ = 1 + (∑ i, ‖w i‖) * lam := by rw [Finset.sum_add_distrib, total, Finset.sum_mul]
    _ ≤ 1 + lam := by nlinarith

/-- `N` perfectly distinguishable states force `N - 1 ≤ lam`. -/
theorem capacity {N : ℕ} (Om : Set V) (c c' : V) (lam : ℝ)
    (inner_ball : ∀ z : V, ‖z‖ ≤ 1 → c + z ∈ Om) (outer_ball : ∀ p ∈ Om, ‖p - c'‖ ≤ lam)
    (w : Fin N → V) (k : Fin N → ℝ) (pos : ∀ i, ∀ p ∈ Om, 0 ≤ k i + ⟪w i, p⟫)
    (total : ∀ p : V, ∑ i, (k i + ⟪w i, p⟫) = 1) (p : Fin N → V) (hp : ∀ i, p i ∈ Om)
    (sharp : ∀ i, k i + ⟪w i, p i⟫ = 1) : (N : ℝ) - 1 ≤ lam := by
  have := storage Om c c' lam inner_ball outer_ball w k pos total p hp
  simp [sharp] at this; linarith

/-- The last step of the composition law: `(1+A)(1+B) - 1 ≤ lam`. -/
theorem budget (a a' b A B lam : ℝ) (ha : 0 < a) (ha' : 0 < a') (hb : 0 < b)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hl : 0 ≤ lam)
    (outer : a * A ^ 2 + a' * B ^ 2 + b * (A * B) ^ 2 ≤ lam ^ 2)
    (inner : 1 / a + 1 / a' + 1 / b ≤ 1) : (1 + A) * (1 + B) - 1 ≤ lam := by
  have key : (A + B + A * B) ^ 2 ≤
      (a * A ^ 2 + a' * B ^ 2 + b * (A * B) ^ 2) * (1 / a + 1 / a' + 1 / b) := by
    have e : (a * A ^ 2 + a' * B ^ 2 + b * (A * B) ^ 2) * (1 / a + 1 / a' + 1 / b)
        - (A + B + A * B) ^ 2 =
        (a * A - a' * B) ^ 2 / (a * a') + (a * A - b * (A * B)) ^ 2 / (a * b)
          + (a' * B - b * (A * B)) ^ 2 / (a' * b) := by field_simp; ring
    have : 0 ≤ (a * A - a' * B) ^ 2 / (a * a') + (a * A - b * (A * B)) ^ 2 / (a * b)
          + (a' * B - b * (A * B)) ^ 2 / (a' * b) := by positivity
    linarith
  have h0 : 0 ≤ a * A ^ 2 + a' * B ^ 2 + b * (A * B) ^ 2 := by positivity
  have : (A + B + A * B) ^ 2 ≤ lam ^ 2 := by nlinarith
  have := (abs_le_of_sq_le_sq' this hl).2
  nlinarith

/-- Ceiling: a pair table that is linear in two round carriers. `t` measures the error of roundness. -/
theorem ceiling {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W]
    (T : V →ₗ[ℝ] W →ₗ[ℝ] ℝ) (t : ℝ) (ht : 0 ≤ t) (hT : ∀ u v, |T u v| ≤ t * ‖u‖ * ‖v‖)
    (u u' : V) (v v' : W) (hu : ‖u‖ ≤ 1) (hu' : ‖u'‖ ≤ 1) (hv : ‖v‖ ≤ 1) (hv' : ‖v'‖ ≤ 1) :
    T u v + T u v' + T u' v - T u' v' ≤ 2 * √2 * t := by
  have h1 : T u v + T u v' + T u' v - T u' v' = T u (v + v') + T u' (v - v') := by simp; ring
  have h2 := (le_abs_self _).trans (hT u (v + v'))
  have h3 := (le_abs_self _).trans (hT u' (v - v'))
  have p := parallelogram_law_with_norm ℝ v v'
  have n1 := norm_nonneg (v + v'); have n2 := norm_nonneg (v - v')
  have h4 : ‖v + v'‖ + ‖v - v'‖ ≤ 2 * √2 := by
    have s : (√2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    have : (‖v + v'‖ + ‖v - v'‖) ^ 2 ≤ (2 * √2) ^ 2 := by
      nlinarith [sq_nonneg (‖v + v'‖ - ‖v - v'‖), norm_nonneg v, norm_nonneg v']
    exact (abs_le_of_sq_le_sq' this (by positivity)).2
  have h5 : t * ‖u‖ * ‖v + v'‖ ≤ t * ‖v + v'‖ := by
    have := mul_le_mul_of_nonneg_left hu ht; nlinarith
  have h6 : t * ‖u'‖ * ‖v - v'‖ ≤ t * ‖v - v'‖ := by
    have := mul_le_mul_of_nonneg_left hu' ht; nlinarith
  rw [h1]; nlinarith

/-- Pointwise step of the heavy-tail bound: `2 max^a ≤ (q+r)^a + |q-r|^a`. -/
theorem tail (q r a : ℝ) (hr : 0 ≤ r) (hqr : r ≤ q) (ha : 1 ≤ a) :
    2 * q ^ a ≤ (q + r) ^ a + (q - r) ^ a := by
  have h := (convexOn_rpow ha).2 (show q + r ∈ Set.Ici (0:ℝ) by simp; linarith)
    (show q - r ∈ Set.Ici (0:ℝ) by simp; linarith)
    (show (0:ℝ) ≤ 1/2 by norm_num) (show (0:ℝ) ≤ 1/2 by norm_num) (by norm_num)
  simp only [smul_eq_mul] at h
  have e : 1/2 * (q + r) + 1/2 * (q - r) = q := by ring
  rw [e] at h; linarith

/-- The larger of two sizes is the mean of the sizes of sum and difference. -/
theorem max_mean (q r : ℝ) : max |q| |r| = (|q + r| + |q - r|) / 2 := by
  rcases abs_cases q with h | h <;> rcases abs_cases r with h' | h' <;>
  rcases abs_cases (q + r) with h1 | h1 <;> rcases abs_cases (q - r) with h2 | h2 <;>
  rcases max_cases |q| |r| with h3 | h3 <;> linarith

end Budget
#print axioms Budget.storage
#print axioms Budget.capacity
#print axioms Budget.budget
#print axioms Budget.ceiling
#print axioms Budget.tail
#print axioms Budget.max_mean
