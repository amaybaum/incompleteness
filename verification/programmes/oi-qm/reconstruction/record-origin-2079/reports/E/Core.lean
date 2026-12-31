import QMR.Basic
/-! Two small steps of P4 in PROOFS.md. Not the whole theorem. -/
namespace E4
/-- step 6: two symmetries (they keep a norm) with mixture zero: equal weights, opposite images -/
theorem half {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {b b' v : F} {p : ℝ}
    (hv : v ≠ 0) (hb : ‖b‖ = ‖v‖) (hb' : ‖b'‖ = ‖v‖) (h0 : 0 < p) (h1 : p < 1)
    (h : p • b + (1 - p) • b' = 0) : p = 1 / 2 ∧ b' = -b := by
  have h2 : p • b = -((1 - p) • b') := eq_neg_of_add_eq_zero_left h
  have h3 := congrArg norm h2
  rw [norm_neg, norm_smul, norm_smul, hb, hb', Real.norm_of_nonneg h0.le,
    Real.norm_of_nonneg (by linarith)] at h3
  have h4 : p = 1 - p := mul_right_cancel₀ (norm_ne_zero_iff.2 hv) h3
  have hp : p = 1 / 2 := by linarith
  refine ⟨hp, ?_⟩
  subst hp
  have h5 : (1 / 2 : ℝ) • (b + b') = 0 := by rw [smul_add]; convert h using 3
  have h6 := (smul_eq_zero.1 h5).resolve_left (by norm_num)
  exact eq_neg_of_add_eq_zero_right h6

/-- FACT: a linear reading that is at least 0 on K and 0 at two states is 0 on K, if from every state x
one can go a little further through their midpoint without leaving K -/
theorem fact {F : Type*} [AddCommGroup F] [Module ℝ F] {K : Set F} (l : F →ₗ[ℝ] ℝ)
    (pos : ∀ x ∈ K, 0 ≤ l x) {a a' : F} (ha : l a = 0) (ha' : l a' = 0) {x : F} (hx : x ∈ K)
    (inner : ∃ y ∈ K, ∃ s t : ℝ, 0 < s ∧ 0 < t ∧ s • x + t • y = (1 / 2 : ℝ) • (a + a')) : l x = 0 := by
  obtain ⟨y, hy, s, t, hs, ht, h⟩ := inner
  have h1 := congrArg l h
  simp only [map_add, map_smul, ha, ha', smul_eq_mul, add_zero, mul_zero] at h1
  nlinarith [pos x hx, pos y hy, mul_nonneg hs.le (pos x hx), mul_nonneg ht.le (pos y hy)]
end E4
#print axioms E4.half
#print axioms E4.fact
