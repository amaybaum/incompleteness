import QMR.Turn
import QMR.Round

/-! Coordinator, own attempt: in odd dimension, an orientation-preserving symmetry of a cell fixes
a sharp state. No roundness, no turning, no blank start is used. -/

namespace QMR
open Module Polynomial
variable {W : World}

/-- on a ray from the centre there is only one sharp state -/
theorem ray_unique (X : W.Exact) {v : W.V} {t : ℝ} (ht : 0 < t) (h1 : W.Sharp (X.c + v)) (h2 : W.Sharp (X.c + t • v)) :
    t = 1 := by
  have key : ∀ {v : W.V} {t : ℝ}, W.Sharp (X.c + v) → X.c + t • v ∈ W.K → t ≤ 1 := by
    intro v t h1 h2
    have hy := X.yes h1
    have hc := World.Exact.val_c (X := X) h1
    rw [map_add, hc] at hy
    have h3 := W.val_le_one (X.e (X.c + v)) h2
    rw [map_add, map_smul, hc, smul_eq_mul] at h3
    nlinarith
  apply le_antisymm (key h1 h2.1)
  have h3 : X.c + t⁻¹ • (t • v) ∈ W.K := by rw [smul_smul, inv_mul_cancel₀ ht.ne', one_smul]; exact h1.1
  have := key h2 h3
  exact (inv_le_one₀ ht).1 this

theorem pos_eigen {E : Type*} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E] (T : E →ₗ[ℝ] E)
    (ho : Odd (finrank ℝ E)) (hd : 0 < LinearMap.det T) : ∃ t : ℝ, 0 < t ∧ ∃ v : E, v ≠ 0 ∧ T v = t • v := by
  have h0 : T.charpoly.eval 0 < 0 := by
    have := LinearMap.det_eq_sign_charpoly_coeff T
    rw [ho.neg_one_pow] at this
    rw [← coeff_zero_eq_eval_zero]; linarith
  have hdeg : 0 < T.charpoly.degree := by
    rw [← natDegree_pos_iff_degree_pos, LinearMap.charpoly_natDegree]; exact ho.pos
  have hlim := T.charpoly.tendsto_atTop_of_leadingCoeff_nonneg hdeg (by rw [T.charpoly_monic]; exact zero_le_one)
  obtain ⟨b, hb, hb0⟩ := ((hlim.eventually_ge_atTop 0).and (Filter.eventually_gt_atTop 0)).exists
  obtain ⟨t, ht, e⟩ := intermediate_value_Icc hb0.le T.charpoly.continuous.continuousOn ⟨h0.le, hb⟩
  have ht0 : 0 < t := lt_of_le_of_ne ht.1 (by rintro rfl; exact h0.ne e)
  have hv := (Module.End.hasEigenvalue_iff_isRoot_charpoly T t).2 e
  obtain ⟨v, hv⟩ := hv.exists_hasEigenvector
  exact ⟨t, ht0, v, hv.2, hv.apply_eq_smul⟩

/-- **Axis.** -/
theorem sharp_fixed (X : W.Exact) (T : W.V ≃ₗ[ℝ] W.V) (hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K)
    (T0 : W.V0 →ₗ[ℝ] W.V0) (h0 : ∀ v : W.V0, ((T0 v : W.V0) : W.V) = T v)
    (ho : Odd (finrank ℝ W.V0)) (hd : 0 < LinearMap.det T0) : ∃ w, W.Sharp w ∧ T w = w := by
  obtain ⟨t, ht, v, hv, e⟩ := pos_eigen T0 ho hd
  have e' : T (v : W.V) = t • (v : W.V) := by rw [← h0, e]; rfl
  obtain ⟨s, hs, k⟩ : ∃ s : ℝ, 0 < s ∧ W.Sharp (X.c + s • (v : W.V)) := by
    obtain ⟨x, hx⟩ := X.B_interior
    have h1 : (0 : W.V0) ∈ interior X.B := by
      have := X.B_convex.combo_interior_self_mem_interior hx (X.B_neg x (interior_subset hx))
        (a := 1/2) (b := 1/2) (by norm_num) (by norm_num) (by norm_num)
      simpa using this
    have hc : Filter.Tendsto (fun s : ℝ => s • v) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
      have : Continuous fun s : ℝ => s • v := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    obtain ⟨s, hsB, hs⟩ := ((hc.eventually (mem_interior_iff_mem_nhds.1 h1)).and self_mem_nhdsWithin).exists
    have hs : 0 < s := hs
    obtain ⟨a, ha, r, hr, -, e⟩ := X.B_ray (s • v) hsB (smul_ne_zero hs.ne' hv)
    refine ⟨r⁻¹ * s, by positivity, ?_⟩
    have : a = (r⁻¹ * s) • v := by rw [mul_smul, e, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]
    have ha : W.Sharp (X.c + (a : W.V)) := ha
    rw [this] at ha; exact ha
  have hc := World.Exact.sym_c (X := X) T hT
  have h2 := World.Exact.sym_sharp (X := X) T hT k
  rw [map_add, map_smul, hc, e', smul_comm] at h2
  have := ray_unique X ht k h2
  refine ⟨_, k, ?_⟩
  rw [map_add, map_smul, hc, e', this, one_smul]
end QMR
#print axioms QMR.sharp_fixed
