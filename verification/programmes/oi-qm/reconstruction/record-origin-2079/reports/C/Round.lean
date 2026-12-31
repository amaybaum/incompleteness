import Mathlib.Analysis.InnerProductSpace.MeanErgodic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.MeanValue
open Filter Topology
open scoped InnerProductSpace

/-- Step 3a: a symmetry of `K` that fixes only the line of `a` makes `a` its own outward normal. -/
theorem own_normal {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    (T : E →ₗᵢ[ℝ] E) (a n : E) (K : Set E) (hK : ∀ x ∈ K, T x ∈ K)
    (ha : T a = a) (hfix : ∀ x, T x = x → ∃ t : ℝ, x = t • a)
    (hn : ∀ x ∈ K, ⟪x, n⟫_ℝ ≤ ⟪a, n⟫_ℝ) (hpos : 0 < ⟪a, n⟫_ℝ) :
    ∀ x ∈ K, ⟪x, a⟫_ℝ ≤ ⟪a, a⟫_ℝ := by
  intro x hx
  have it : ∀ k : ℕ, T^[k] x ∈ K ∧ ⟪T^[k] x, a⟫_ℝ = ⟪x, a⟫_ℝ := by
    intro k
    induction k with
    | zero => exact ⟨hx, rfl⟩
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      refine ⟨hK _ ih.1, ?_⟩
      calc ⟪T (T^[k] x), a⟫_ℝ = ⟪T (T^[k] x), T a⟫_ℝ := by rw [ha]
        _ = ⟪x, a⟫_ℝ := by rw [T.inner_map_map, ih.2]
  have lim := T.toContinuousLinearMap.tendsto_birkhoffAverage_orthogonalProjection
    T.norm_toContinuousLinearMap_le x
  set y : E := ((T.toContinuousLinearMap.eqLocus (1 : E →L[ℝ] E)).orthogonalProjectionOnto x : E) with hy
  have hTy : T y = y := ((T.toContinuousLinearMap.eqLocus (1 : E →L[ℝ] E)).orthogonalProjectionOnto x).2
  obtain ⟨t, ht⟩ := hfix y hTy
  have av : ∀ N : ℕ, 0 < N → ∀ m : E, ∀ c : ℝ,
      (⟪birkhoffAverage ℝ T.toContinuousLinearMap _root_.id N x, m⟫_ℝ
        = (N : ℝ)⁻¹ * ∑ k ∈ Finset.range N, ⟪T^[k] x, m⟫_ℝ) := by
    intro N _ m _
    simp [birkhoffAverage, birkhoffSum, inner_smul_left, sum_inner]
  have h1 : ⟪y, n⟫_ℝ ≤ ⟪a, n⟫_ℝ := by
    refine le_of_tendsto (lim.inner tendsto_const_nhds) ?_
    filter_upwards [eventually_gt_atTop 0] with N hN
    rw [av N hN n 0, inv_mul_le_iff₀ (by exact_mod_cast hN)]
    calc _ ≤ ∑ _k ∈ Finset.range N, ⟪a, n⟫_ℝ := Finset.sum_le_sum fun k _ => hn _ (it k).1
      _ = _ := by simp
  have h2 : ⟪y, a⟫_ℝ = ⟪x, a⟫_ℝ := by
    refine tendsto_nhds_unique (lim.inner (tendsto_const_nhds (x := a))) ?_
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with N hN
    have : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
    rw [av N hN a 0, Finset.sum_congr rfl fun k _ => (it k).2]
    simp [this]
  rw [ht, inner_smul_left] at h1 h2
  simp only [conj_trivial] at h1 h2
  have : t ≤ 1 := by
    by_contra h; push_neg at h; nlinarith
  rw [← h2]
  nlinarith [real_inner_self_nonneg (x := a)]

/-- Step 3b: along a plane, the radius `h` of such a body is constant. -/
theorem radius_const (h : ℝ → ℝ) (h0 : ∀ s, 0 < h s)
    (hh : ∀ s t, h s * Real.cos (s - t) ≤ h t) : ∀ s t, h s = h t := by
  have d : ∀ s, HasDerivAt h 0 s := by
    intro s
    have hc : HasDerivAt (fun t => Real.cos (t - s)) 0 s := by
      simpa using ((hasDerivAt_id s).sub_const s).cos
    have hlo : HasDerivAt (fun t => h s * Real.cos (t - s)) 0 s := by simpa using hc.const_mul (h s)
    have hup : HasDerivAt (fun t => h s * (Real.cos (t - s))⁻¹) 0 s := by
      have := (hc.inv (by simp)).const_mul (h s)
      simpa using this
    have hg : HasDerivAt (fun t => h s * (Real.cos (t - s))⁻¹ - h s * Real.cos (t - s)) 0 s := by
      have := hup.fun_sub hlo
      rwa [sub_zero] at this
    have pos : ∀ᶠ t in 𝓝 s, 0 < Real.cos (t - s) :=
      hc.continuousAt.eventually (lt_mem_nhds (by simp))
    rw [hasDerivAt_iff_isLittleO] at hg hlo ⊢
    have key : (fun t => h t - h s * Real.cos (t - s)) =o[𝓝 s] fun t => t - s := by
      refine Asymptotics.IsBigO.trans_isLittleO ?_ (by simpa using hg)
      refine Asymptotics.IsBigO.of_bound 1 ?_
      filter_upwards [pos] with t ht
      have a1 : h s * Real.cos (t - s) ≤ h t := by
        have := hh s t; rwa [← Real.cos_neg, neg_sub] at this
      have a2 : h t ≤ h s * (Real.cos (t - s))⁻¹ := by
        rw [← div_eq_mul_inv, le_div_iff₀ ht]; exact hh t s
      rw [one_mul, Real.norm_of_nonneg (by linarith), Real.norm_of_nonneg (by linarith)]
      linarith
    have := key.add (by simpa using hlo)
    refine this.congr_left fun t => ?_
    simp
  intro s t
  exact is_const_of_deriv_eq_zero (fun s => (d s).differentiableAt) (fun s => (d s).deriv) s t

#print axioms own_normal
#print axioms radius_const
