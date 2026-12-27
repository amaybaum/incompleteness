import Mathlib

/-! # Step 4 in abstract form: a body with a half turn about every axis is a ball

The scalar product is the one that belongs to the second moments of the body; every linear symmetry
of the body keeps it. -/

namespace OIBridge.Cells
open MeasureTheory Module

section Moment
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

omit [MeasurableSpace E] [BorelSpace E] in
theorem cont (f : Dual ℝ E) : Continuous f := LinearMap.continuous_of_finiteDimensional f

theorem integrable_prod {B : Set E} (hB : IsCompact B) (f g : Dual ℝ E) :
    IntegrableOn (fun x => f x * g x) B (Measure.addHaar : Measure E) :=
  ((cont f).mul (cont g)).continuousOn.integrableOn_compact hB

/-- the second-moment scalar product on linear functionals -/
@[reducible] noncomputable def momentCore {B : Set E} (hB : IsCompact B) (hi : (interior B).Nonempty) :
    InnerProductSpace.Core ℝ (Dual ℝ E) where
  inner f g := ∫ x in B, f x * g x ∂(Measure.addHaar : Measure E)
  conj_inner_symm f g := by simp [mul_comm]
  re_inner_nonneg f := by
    simpa using integral_nonneg (fun x => mul_self_nonneg (f x))
  add_left f g h := by
    rw [← integral_add (integrable_prod hB f h) (integrable_prod hB g h)]
    simp [add_mul]
  smul_left f g r := by
    simp only [LinearMap.smul_apply, smul_eq_mul, mul_assoc, conj_trivial]
    rw [integral_const_mul]
  definite f h := by
    by_contra hne
    obtain ⟨x0, hx0, hfx⟩ : ∃ x ∈ interior B, f x ≠ 0 := by
      by_contra hall
      push Not at hall
      apply hne
      obtain ⟨y, hy⟩ := hi
      ext v
      have hc : Continuous fun ε : ℝ => y + ε • v := by fun_prop
      have ho := (isOpen_interior (s := B)).preimage hc
      have h0 : (0 : ℝ) ∈ (fun ε : ℝ => y + ε • v) ⁻¹' interior B := by simpa using hy
      obtain ⟨δ, hδ, hb⟩ := Metric.isOpen_iff.1 ho 0 h0
      have h2 : δ / 2 ∈ Metric.ball (0 : ℝ) δ := by simpa [abs_of_pos hδ] using hδ
      have h3 := hall _ (hb h2)
      rw [map_add, hall y hy, map_smul, zero_add, smul_eq_mul] at h3
      rcases mul_eq_zero.1 h3 with h | h
      · linarith
      · simpa using h
    have hopen : IsOpen (interior B ∩ {x | f x ≠ 0}) :=
      isOpen_interior.inter (isOpen_ne_fun (cont f) continuous_const)
    have hpos : 0 < (Measure.addHaar : Measure E) (interior B ∩ {x | f x ≠ 0}) :=
      hopen.measure_pos _ ⟨x0, hx0, hfx⟩
    have hz := (setIntegral_eq_zero_iff_of_nonneg_ae
      (Filter.Eventually.of_forall fun x => mul_self_nonneg (f x)) (integrable_prod hB f f)).1 h
    have hz' : ∀ᵐ x ∂(Measure.addHaar : Measure E), x ∈ B → f x * f x = 0 :=
      (ae_restrict_iff' hB.measurableSet).1 hz
    have hle : (Measure.addHaar : Measure E) (interior B ∩ {x | f x ≠ 0}) ≤ 0 := by
      rw [← ae_iff.1 hz']
      refine measure_mono fun x hx => ?_
      simp only [Set.mem_ofPred_eq, Classical.not_imp]
      exact ⟨interior_subset hx.1, mul_self_ne_zero.2 hx.2⟩
    exact absurd hle (not_le.2 hpos)

/-- Linear symmetries of the body keep second moments. -/
theorem moment_inv {B : Set E} (hB : IsCompact B) (hi : (interior B).Nonempty) (T : E ≃ₗ[ℝ] E)
    (hT : T '' B = B) (f g : Dual ℝ E) :
    ∫ x in B, f (T x) * g (T x) ∂(Measure.addHaar : Measure E) =
      ∫ x in B, f x * g x ∂(Measure.addHaar : Measure E) := by
  let T' : E →L[ℝ] E := LinearMap.toContinuousLinearMap T.toLinearMap
  have hT' : ∀ x, T' x = T x := fun _ => rfl
  have himg : T' '' B = B := by simpa only [hT'] using hT
  have h1 := Measure.addHaar_image_continuousLinearMap (Measure.addHaar : Measure E) T' B
  rw [himg] at h1
  have hpos : (Measure.addHaar : Measure E) B ≠ 0 :=
    ((isOpen_interior.measure_pos _ hi).trans_le (measure_mono interior_subset)).ne'
  have hdet : |T'.det| = 1 := by
    have h2 : ENNReal.ofReal |T'.det| = 1 := by
      have := (ENNReal.mul_eq_right hpos hB.measure_lt_top.ne).1 h1.symm
      exact this
    simpa using h2
  have h3 := integral_image_eq_integral_abs_det_fderiv_smul (Measure.addHaar : Measure E)
    hB.measurableSet (f := T') (f' := fun _ => T')
    (fun x _ => T'.hasFDerivAt.hasFDerivWithinAt) (T.injective.injOn) (fun x => f x * g x)
  rw [himg] at h3
  rw [h3]; simp [hdet, hT']

/-- A body with interior has linear coordinates in which all its linear symmetries keep length. -/
theorem exists_coordinates {B : Set E} (hB : IsCompact B) (hi : (interior B).Nonempty) :
    ∃ Ψ : E ≃ₗ[ℝ] EuclideanSpace ℝ (Fin (finrank ℝ E)),
      ∀ T : E ≃ₗ[ℝ] E, T '' B = B → ∀ x, ‖Ψ (T x)‖ = ‖Ψ x‖ := by
  let core := momentCore hB hi
  let i1 : NormedAddCommGroup (Dual ℝ E) := core.toNormedAddCommGroup
  let i2 : InnerProductSpace ℝ (Dual ℝ E) := InnerProductSpace.ofCore core.toCore
  have hin : ∀ f g : Dual ℝ E, inner ℝ f g = ∫ x in B, f x * g x ∂(Measure.addHaar : Measure E) :=
    fun _ _ => rfl
  have hfr : finrank ℝ (Dual ℝ E) = finrank ℝ E := Subspace.dual_finrank_eq
  -- the functional "value at x", as a vector
  let v : E →ₗ[ℝ] Dual ℝ E :=
    (InnerProductSpace.toDual ℝ (Dual ℝ E)).symm.toLinearEquiv.toLinearMap ∘ₗ
      LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ Dual.eval ℝ E
  have hv : ∀ x f, inner ℝ (v x) f = f x := fun x f => by
    simp only [v, LinearMap.comp_apply]
    exact InnerProductSpace.toDual_symm_apply
  have hinj : Function.Injective v := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    refine (Module.forall_dual_apply_eq_zero_iff ℝ x).1 fun f => ?_
    rw [← hv, hx, inner_zero_left]
  let ve : E ≃ₗ[ℝ] Dual ℝ E := LinearEquiv.ofInjectiveOfFinrankEq v hinj hfr.symm
  let b := (stdOrthonormalBasis ℝ (Dual ℝ E)).reindex (finCongr hfr)
  refine ⟨ve.trans b.repr.toLinearEquiv, fun T hT x => ?_⟩
  have hn : ∀ y, ‖(ve.trans b.repr.toLinearEquiv) y‖ = ‖v y‖ := fun y => by
    simp only [LinearEquiv.trans_apply]
    exact b.repr.norm_map _
  rw [hn, hn]
  -- composition with `T` keeps the scalar product
  have hiso : ∀ f g : Dual ℝ E, inner ℝ (f ∘ₗ T.toLinearMap) (g ∘ₗ T.toLinearMap) = inner ℝ f g :=
    fun f g => by rw [hin, hin]; exact moment_inv hB hi T hT f g
  have h1 : (v (T x)) ∘ₗ T.toLinearMap = v x := by
    refine ext_inner_right ℝ fun f => ?_
    have h2 : f = (f ∘ₗ T.symm.toLinearMap) ∘ₗ T.toLinearMap := by ext y; simp
    rw [h2, hiso, hv, hv]; simp
  rw [← h1, norm_eq_sqrt_real_inner, norm_eq_sqrt_real_inner, hiso]

end Moment

/-- **A symmetric convex body with a half turn about every axis is a ball.** `A` stands for the
boundary states: every point of the body lies on a segment from the centre to a member of `A`. -/
theorem ball_of_halfturns {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] {B A : Set E} (hB : IsCompact B) (hc : Convex ℝ B)
    (hneg : ∀ x ∈ B, -x ∈ B) (hi : (interior B).Nonempty) (hAB : A ⊆ B)
    (hray : ∀ x ∈ B, x ≠ 0 → ∃ a ∈ A, ∃ t : ℝ, 0 < t ∧ t ≤ 1 ∧ x = t • a)
    (hS : ∀ a ∈ A, ∃ T : E ≃ₗ[ℝ] E, T '' B = B ∧ T a = a ∧
      ∃ φ : E → ℝ, ∀ x, T x = (2 * φ x) • a - x) :
    ∃ Ψ : E ≃ₗ[ℝ] EuclideanSpace ℝ (Fin (finrank ℝ E)), B = {x | ‖Ψ x‖ ≤ 1} ∧
      ∀ T : E ≃ₗ[ℝ] E, T '' B = B → ∀ x, ‖Ψ (T x)‖ = ‖Ψ x‖ := by
  borelize E
  obtain ⟨Ψ, hΨ⟩ := exists_coordinates hB hi
  have hcΨ : Continuous Ψ := LinearMap.continuous_of_finiteDimensional Ψ.toLinearMap
  have h0 : (0 : E) ∈ interior B := by
    obtain ⟨y, hy⟩ := hi
    have hy' : -y ∈ interior B :=
      mem_interior.2 ⟨-interior B, fun x hx => by simpa using hneg _ (interior_subset hx),
        isOpen_interior.neg, by simpa using hy⟩
    have := hc.interior hy hy' (a := 1/2) (b := 1/2) (by norm_num) (by norm_num) (by norm_num)
    convert this using 1; module
  -- a sphere through one boundary point lies in the body
  have sphere : ∀ a ∈ A, ∀ y, ‖Ψ y‖ = ‖Ψ a‖ → y ∈ B := by
    intro a ha y hy
    by_cases hs : a + y = 0
    · rw [eq_neg_of_add_eq_zero_right hs]; exact hneg _ (hAB ha)
    obtain ⟨ε, hε, hεB⟩ : ∃ ε : ℝ, 0 < ε ∧ ε • (a + y) ∈ B := by
      have hcont : Continuous fun ε : ℝ => ε • (a + y) := by fun_prop
      have h0' : (0 : ℝ) ∈ (fun ε : ℝ => ε • (a + y)) ⁻¹' interior B := by simpa using h0
      obtain ⟨δ, hδ, hb⟩ := Metric.isOpen_iff.1 (isOpen_interior.preimage hcont) 0 h0'
      have h2 : δ / 2 ∈ Metric.ball (0 : ℝ) δ := by simpa [abs_of_pos hδ] using hδ
      exact ⟨δ / 2, by positivity, interior_subset (hb h2)⟩
    obtain ⟨m, hm, t, ht, -, hmt⟩ := hray _ hεB (smul_ne_zero hε.ne' hs)
    have hms : m = (ε / t) • (a + y) := by
      rw [div_eq_inv_mul, mul_smul, hmt, smul_smul, inv_mul_cancel₀ ht.ne', one_smul]
    have hk : ε / t ≠ 0 := by positivity
    obtain ⟨T, hTB, hTm, φ, hφ⟩ := hS m hm
    have iso : ∀ p q, inner ℝ (Ψ (T p)) (Ψ (T q)) = inner ℝ (Ψ p) (Ψ q) := by
      intro p q
      have e := fun x => hΨ T hTB x
      rw [real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two,
        real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two,
        ← map_add, ← map_add, e, e, ← map_add, e]
    have h1 := iso a m
    rw [hTm, hφ, map_sub, map_smul, inner_sub_left, real_inner_smul_left] at h1
    set s := a + y with hsdef
    have hΨs : Ψ s ≠ 0 := by simpa using hs
    have hss : inner ℝ (Ψ s) (Ψ s) = 2 * inner ℝ (Ψ a) (Ψ s) := by
      have h2 : inner ℝ (Ψ y) (Ψ y) = inner ℝ (Ψ a) (Ψ a) := by
        rw [real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq, hy]
      rw [hsdef, map_add, inner_add_left, inner_add_right, inner_add_right, h2,
        real_inner_comm (Ψ a) (Ψ y)]
      ring
    have hpos : 0 < inner ℝ (Ψ s) (Ψ s) := real_inner_self_pos.2 hΨs
    rw [hms, map_smul, real_inner_smul_left, real_inner_smul_right, real_inner_smul_right, hss]
      at h1
    have h3 : 2 * φ a * (ε / t) = 1 := by
      have hp : 0 < inner ℝ (Ψ a) (Ψ s) := by linarith
      have : (ε / t) * inner ℝ (Ψ a) (Ψ s) * (2 * φ a * (ε / t)) =
          (ε / t) * inner ℝ (Ψ a) (Ψ s) * 1 := by linarith
      exact mul_left_cancel₀ (mul_ne_zero hk hp.ne') this
    have h4 : T a = y := by
      have h5 : (2 * φ a) • m = s := by rw [hms, smul_smul, h3, one_smul]
      rw [hφ, h5, hsdef]; abel
    rw [← h4, ← hTB]
    exact ⟨a, hAB ha, rfl⟩
  -- the point of the body farthest from the centre
  obtain ⟨p, hp, hmax⟩ := hB.exists_isMaxOn ⟨0, interior_subset h0⟩ (hcΨ.norm.continuousOn)
  have hmax' : ∀ x ∈ B, ‖Ψ x‖ ≤ ‖Ψ p‖ := fun x hx => hmax hx
  by_cases hp0 : p = 0
  · -- then the space is a point
    have hz : ∀ x ∈ B, x = 0 := fun x hx => by
      have := hmax' x hx
      rw [hp0, map_zero, norm_zero] at this
      simpa using norm_le_zero_iff.1 this
    have hall : ∀ x : E, x = 0 := fun x => by
      have hcont : Continuous fun ε : ℝ => ε • x := by fun_prop
      have h0' : (0 : ℝ) ∈ (fun ε : ℝ => ε • x) ⁻¹' interior B := by simpa using h0
      obtain ⟨δ, hδ, hb⟩ := Metric.isOpen_iff.1 (isOpen_interior.preimage hcont) 0 h0'
      have h2 : δ / 2 ∈ Metric.ball (0 : ℝ) δ := by simpa [abs_of_pos hδ] using hδ
      have := hz _ (interior_subset (hb h2))
      rcases smul_eq_zero.1 this with h | h
      · linarith
      · exact h
    refine ⟨Ψ, ?_, fun T hT x => hΨ T hT x⟩
    ext x; rw [hall x]; simp [interior_subset h0]
  obtain ⟨a, ha, t, ht, ht1, hpa⟩ := hray p hp hp0
  have hpa' : ‖Ψ a‖ = ‖Ψ p‖ := by
    refine le_antisymm (hmax' a (hAB ha)) ?_
    rw [hpa, map_smul, norm_smul, Real.norm_of_nonneg ht.le]
    exact mul_le_of_le_one_left (norm_nonneg _) ht1
  have hρ : 0 < ‖Ψ p‖ := norm_pos_iff.2 (by simpa using hp0)
  set ρ := ‖Ψ p‖
  refine ⟨Ψ.trans (LinearEquiv.smulOfNeZero ℝ _ ρ⁻¹ (inv_ne_zero hρ.ne')), ?_, fun T hT x => ?_⟩
  · have hn : ∀ x, ‖(Ψ.trans (LinearEquiv.smulOfNeZero ℝ _ ρ⁻¹ (inv_ne_zero hρ.ne'))) x‖ =
        ρ⁻¹ * ‖Ψ x‖ := fun x => by simp [norm_smul, abs_of_pos hρ]
    ext x
    rw [Set.mem_ofPred_eq, hn, inv_mul_le_iff₀ hρ, mul_one]
    refine ⟨hmax' x, fun hx => ?_⟩
    by_cases hx0 : x = 0
    · rw [hx0]; exact interior_subset h0
    have hx1 : 0 < ‖Ψ x‖ := norm_pos_iff.2 (by simpa using hx0)
    have h1 : (ρ / ‖Ψ x‖) • x ∈ B := sphere a ha _ (by
      rw [map_smul, norm_smul, hpa', Real.norm_of_nonneg (by positivity), div_mul_cancel₀ _ hx1.ne'])
    have h2 := hc.smul_mem_of_zero_mem (interior_subset h0) h1
      (t := ‖Ψ x‖ / ρ) ⟨by positivity, by rw [div_le_one hρ]; exact hx⟩
    rwa [smul_smul, div_mul_div_cancel₀ hρ.ne', div_self hx1.ne', one_smul] at h2
  · simp [norm_smul, hΨ T hT x]

end OIBridge.Cells
