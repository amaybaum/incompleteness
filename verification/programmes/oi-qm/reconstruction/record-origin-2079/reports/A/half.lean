import QMR.Basic
open QMR World
variable {W : World}

theorem sharp_mid (X : W.Exact) {y m m' : W.V} (hy : W.Sharp y) (hm : m ∈ W.K) (hm' : m' ∈ W.K)
    (h : m + m' = (2:ℝ) • y) : m = y := by
  have le1 : ∀ z ∈ W.K, W.val (X.e y) z ≤ 1 := by
    intro z hz
    have := W.val_nonneg (W.compl (X.e y)) hz
    rw [W.val_compl] at this
    simp [W.Ω_unit hz] at this
    exact this
  have := congrArg (W.val (X.e y)) h
  simp [X.yes hy] at this
  exact X.yes_only hy _ hm (by linarith [le1 m hm, le1 m' hm'])

/-- **Two slices keep the partner whole.** `P` one-way. If `P` gives the partner back whenever the
cell is in `a` or its opposite, then for EVERY sharp partner state `y` and every cell state `x` it
returns a product with `y`: whatever is lost is lost in the cell alone. -/
theorem partner_kept (X : W.Exact) (H : W.Unlinked) (P : W.P →ₗ[ℝ] W.P)
    (hP : ∀ x ∈ W.Ω _, P x ∈ W.Ω _) {a : W.V}
    (h1 : ∀ y, W.Sharp y → W.condL (W.one _) (P (W.prod a y)) = y)
    (h2 : ∀ y, W.Sharp y → W.condL (W.one _) (P (W.prod ((2:ℝ) • X.c - a) y)) = y)
    {x y : W.V} (hx : W.Sharp x) (hy : W.Sharp y) : ∃ z ∈ W.K, P (W.prod x y) = W.prod z y := by
  have m1 := hP _ (W.prod_mem hx.1 hy.1)
  have m2 := hP _ (W.prod_mem (X.opp_sharp hx).1 hy.1)
  have eR : W.condL (W.one _) (P (W.prod x y)) = y := by
    refine sharp_mid X hy (W.condL_one_mem m1) (W.condL_one_mem m2) ?_
    have k1 := h1 y hy
    have k2 := h2 y hy
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply] at k2 ⊢
    rw [k1] at k2
    have : (2:ℝ) • W.condL (W.one _) (P (W.prod X.c y)) = (2:ℝ) • y := by
      rw [two_smul ℝ y]; exact sub_eq_iff_eq_add.mp k2
    rw [this]; abel
  exact H.right m1 hy eR

#print axioms partner_kept
