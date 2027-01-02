import L7Cone
/-! Input (ii): a tangent operator that keeps the total chance is skew for a scalar product;
so its trace is 0, and it is 0 if the trace of its square is 0. -/
open Set Filter Topology
set_option linter.unusedSectionVars false

namespace L7
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
variable {C : Set V} {u : V →ₗ[ℝ] ℝ}

/-- the operator X has a bounded one-parameter group E -/
def Bdd (X : V →ₗ[ℝ] V) : Prop :=
  ∃ (E : ℝ → V →L[ℝ] V) (M : ℝ), 0 < M ∧ (∀ t, ‖E t‖ ≤ M) ∧ (∀ t v, E (-t) (E t v) = v) ∧
    (∀ t v, HasDerivAt (fun s => E s v) (X (E t v)) t) ∧ (∀ t v, E t (X v) = X (E t v))

/-- the group of a tangent operator maps the cone into itself -/
lemma Carrier.group (h : Carrier C u) {X : V →ₗ[ℝ] V} (hX : X ∈ Tan C) :
    ∃ E : ℝ → V →L[ℝ] V, (∀ t, ∀ v ∈ C, E t v ∈ C) ∧ (∀ v, E 0 v = v) ∧ (∀ t v, E (-t) (E t v) = v) ∧
      (∀ t v, HasDerivAt (fun s => E s v) (X (E t v)) t) ∧ (∀ t v, E t (X v) = X (E t v)) := by
  let Y : V →L[ℝ] V := X.toContinuousLinearMap
  let E : ℝ → V →L[ℝ] V := fun t => NormedSpace.exp (t • Y)
  have d1 : ∀ t v, HasDerivAt (fun s => E s v) (X (E t v)) t := fun t v =>
    (ContinuousLinearMap.apply ℝ V v).hasFDerivAt.comp_hasDerivAt t (hasDerivAt_exp_smul_const' (𝕂 := ℝ) Y t)
  have d2 : ∀ t v, HasDerivAt (fun s => E s v) (E t (X v)) t := fun t v =>
    (ContinuousLinearMap.apply ℝ V v).hasFDerivAt.comp_hasDerivAt t (hasDerivAt_exp_smul_const (𝕂 := ℝ) Y t)
  have E0 : ∀ v, E 0 v = v := by intro v; simp [E]
  have inv : ∀ t v, E (-t) (E t v) = v := by
    intro t v
    have hc : Commute ((-t) • Y) (t • Y) := ((Commute.refl Y).smul_left _).smul_right _
    let _ : NormedAlgebra ℚ (V →L[ℝ] V) := NormedAlgebra.restrictScalars ℚ ℝ _
    have : E (-t) * E t = 1 := by
      simp only [E]
      rw [← NormedSpace.exp_add_of_commute hc]; simp
    have := congrArg (fun A : V →L[ℝ] V => A v) this
    simpa using this
  have stay : ∀ t, ∀ v ∈ C, E t v ∈ C := by
    intro t v hv
    rcases le_total 0 t with ht | ht
    · exact h.stay hX (fun s => d1 s v) (by simpa [E0] using hv) t ht
    · have := h.stay (X := -X) (y := fun s => E (-s) v) ((Tan C).neg_mem hX)
        (fun s => by simpa [Function.comp_def] using (d1 (-s) v).scomp s (hasDerivAt_neg s)) (by simpa [E0] using hv) (-t) (by linarith)
      simpa using this
  exact ⟨E, stay, E0, inv, d1, fun t v => (d2 t v).unique (d1 t v)⟩

/-- a tangent operator that keeps the total chance has a bounded group -/
lemma Carrier.bounded (h : Carrier C u) {X : V →ₗ[ℝ] V} (hX : X ∈ Tan C) (hu : u ∘ₗ X = 0) : Bdd X := by
  obtain ⟨E, stay, E0, inv, d1, comm⟩ := h.group hX
  have keep : ∀ t v, u (E t v) = u v := by
    intro t v
    have : ∀ s, HasDerivAt (fun s => u.toContinuousLinearMap (E s v)) 0 s := by
      intro s
      have := u.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt s (d1 s v)
      have e : u (X (E s v)) = 0 := LinearMap.congr_fun hu _
      simpa [e, Function.comp_def] using this
    have := is_const_of_deriv_eq_zero (fun s => (this s).differentiableAt) (fun s => (this s).deriv) t 0
    simpa [E0] using this
  obtain ⟨R, hR⟩ := h.base_compact.isBounded.exists_norm_le
  have pt : ∀ v, ∃ M, ∀ t, ‖E t v‖ ≤ M := by
    intro v
    have hv : v ∈ Submodule.span ℝ C := by rw [h.full]; trivial
    induction hv using Submodule.span_induction with
    | mem x hx =>
      by_cases x0 : x = 0
      · exact ⟨0, by simp [x0]⟩
      · obtain ⟨a, b⟩ := h.scale hx x0
        refine ⟨|u x| * R, fun t => ?_⟩
        rw [b, map_smul, norm_smul, Real.norm_eq_abs, map_smul u, smul_eq_mul, a.2, mul_one]
        exact mul_le_mul_of_nonneg_left (hR _ ⟨stay t _ a.1, by rw [keep, a.2]⟩) (abs_nonneg _)
    | zero => exact ⟨0, by simp⟩
    | add x y _ _ hx hy =>
      obtain ⟨a, ha⟩ := hx; obtain ⟨b, hb⟩ := hy
      exact ⟨a + b, fun t => by rw [map_add]; exact (norm_add_le _ _).trans (add_le_add (ha t) (hb t))⟩
    | smul c x _ hx =>
      obtain ⟨a, ha⟩ := hx
      exact ⟨|c| * a, fun t => by
        rw [map_smul, norm_smul]; exact mul_le_mul_of_nonneg_left (ha t) (abs_nonneg _)⟩
  obtain ⟨M, hM⟩ := banach_steinhaus pt
  refine ⟨E, max M 1, by positivity, fun t => (hM t).trans (le_max_left _ _), inv, d1, comm⟩

/-- a tangent operator that fixes an inner point has a bounded group -/
lemma Carrier.bounded' (h : Carrier C u) {X : V →ₗ[ℝ] V} (hX : X ∈ Tan C) {p : V} (hp : p ∈ interior C)
    (h0 : X p = 0) : Bdd X := by
  obtain ⟨E, stay, E0, inv, d1, comm⟩ := h.group hX
  have fix : ∀ t, E t p = p := by
    intro t
    have : ∀ s, HasDerivAt (fun s => E s p) 0 s := fun s => by simpa [← comm, h0] using d1 s p
    have := is_const_of_deriv_eq_zero (fun s => (this s).differentiableAt) (fun s => (this s).deriv) t 0
    simpa [E0] using this
  obtain ⟨R, hR⟩ := h.base_compact.isBounded.exists_norm_le
  have nC : ∀ c ∈ C, ‖c‖ ≤ u c * max R 0 := by
    intro c hc
    by_cases c0 : c = 0
    · simp [c0]
    · obtain ⟨a, b⟩ := h.scale hc c0
      have := h.pos c hc c0
      have e := congrArg norm b
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos this] at e
      rw [e]; exact mul_le_mul_of_nonneg_left ((hR _ a).trans (le_max_left _ _)) this.le
  have pt : ∀ v, ∃ M, ∀ t, ‖E t v‖ ≤ M := by
    intro v
    have near : ∀ᶠ r in 𝓝[>] (0:ℝ), p + r • v ∈ interior C ∧ p - r • v ∈ interior C := by
      have c1 : Continuous fun r : ℝ => p + r • v := by fun_prop
      have c2 : Continuous fun r : ℝ => p - r • v := by fun_prop
      have n1 := (c1.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      have n2 := (c2.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      simp only [zero_smul, add_zero, sub_zero] at n1 n2
      exact (n1.eventually (isOpen_interior.mem_nhds hp)).and (n2.eventually (isOpen_interior.mem_nhds hp))
    obtain ⟨r, ⟨r1, r2⟩, r0⟩ := (near.and self_mem_nhdsWithin).exists
    have r0 : 0 < r := r0
    refine ⟨r⁻¹ * (2 * u p * max R 0 + ‖p‖), fun t => ?_⟩
    have w1 := stay t _ (interior_subset r1)
    have w2 := stay t _ (interior_subset r2)
    rw [map_add, fix, map_smul] at w1
    rw [map_sub, fix, map_smul] at w2
    have b1 := nC _ w1
    have b2 := h.testu _ w2
    rw [map_sub] at b2
    rw [map_add] at b1
    have b3 : (u p + u (r • E t v)) * max R 0 ≤ 2 * u p * max R 0 :=
      mul_le_mul_of_nonneg_right (by linarith) (le_max_right _ _)
    have b4 : ‖r • E t v‖ ≤ ‖p + r • E t v‖ + ‖p‖ := by
      have := norm_sub_le (p + r • E t v) p
      rwa [add_sub_cancel_left] at this
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos r0] at b4
    rw [le_inv_mul_iff₀ r0]; linarith
  obtain ⟨M, hM⟩ := banach_steinhaus pt
  exact ⟨E, max M 1, by positivity, fun t => (hM t).trans (le_max_left _ _), inv, d1, comm⟩

/-- such an operator is skew for a positive definite symmetric form (time average) -/
theorem Bdd.skew {X : V →ₗ[ℝ] V} (hb : Bdd X) :
    ∃ B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ, (∀ v, v ≠ 0 → 0 < B v v) ∧ (∀ v w, B v w = B w v) ∧
      ∀ v w, B (X v) w = - B v (X w) := by
  obtain ⟨E, M, M0, hM, inv, d, comm⟩ := hb
  let T := toEuclidean (E := V)
  let T' : V →L[ℝ] EuclideanSpace ℝ (Fin (Module.finrank ℝ V)) := T.toContinuousLinearMap
  let S' : EuclideanSpace ℝ (Fin (Module.finrank ℝ V)) →L[ℝ] V := T.symm.toContinuousLinearMap
  let φ : V → V → ℝ → ℝ := fun v w t => inner ℝ (T (E t v)) (T (E t w))
  have dφ : ∀ v w t, HasDerivAt (φ v w) (φ (X v) w t + φ v (X w) t) t := by
    intro v w t
    have a : ∀ v, HasDerivAt (fun s => T (E s v)) (T (E t (X v))) t := by
      intro v; rw [comm]
      exact T'.hasFDerivAt.comp_hasDerivAt t (d t v)
    have := (a v).inner ℝ (a w)
    simpa [φ, add_comm] using this
  have cφ : ∀ v w, Continuous (φ v w) := fun v w => continuous_iff_continuousAt.2 fun t => (dφ v w t).continuousAt
  have bφ : ∀ v w, ∃ K, 0 ≤ K ∧ ∀ t, |φ v w t| ≤ K := by
    intro v w
    refine ⟨(‖T'‖ * (M * ‖v‖)) * (‖T'‖ * (M * ‖w‖)), by positivity, fun t => ?_⟩
    refine (abs_real_inner_le_norm _ _).trans ?_
    have a : ∀ v, ‖T (E t v)‖ ≤ ‖T'‖ * (M * ‖v‖) := fun v =>
      (T'.le_opNorm _).trans (mul_le_mul_of_nonneg_left
        ((E t).le_of_opNorm_le (hM t) v) (norm_nonneg _))
    exact mul_le_mul (a v) (a w) (norm_nonneg _) (by positivity)
  let A : V → V → ℕ → ℝ := fun v w n => ((n : ℝ) + 1)⁻¹ * ∫ t in (0:ℝ)..(n + 1), φ v w t
  have np : ∀ n : ℕ, (0:ℝ) < (n : ℝ) + 1 := fun n => by positivity
  have bA : ∀ v w, ∃ K, ∀ n, A v w n ∈ Icc (-K) K := by
    intro v w
    obtain ⟨K, K0, hK⟩ := bφ v w
    refine ⟨K, fun n => abs_le.1 ?_⟩
    have := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := (n:ℝ) + 1) (f := φ v w) (C := K)
      (fun t _ => hK t)
    rw [sub_zero, abs_of_pos (np n), Real.norm_eq_abs] at this
    rw [abs_mul, abs_of_pos (inv_pos.2 (np n)), inv_mul_le_iff₀ (np n)]
    linarith
  let U : Ultrafilter ℕ := Ultrafilter.of atTop
  have hU : (U : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  have lim : ∀ v w, ∃ r, Tendsto (A v w) U (𝓝 r) := by
    intro v w
    obtain ⟨K, hK⟩ := bA v w
    obtain ⟨r, _, hr⟩ := (isCompact_Icc (a := -K) (b := K)).ultrafilter_le_nhds (U.map (A v w))
      (by rw [Ultrafilter.coe_map, le_principal_iff]; exact Filter.mem_map.2 (Filter.univ_mem' hK))
    exact ⟨r, hr⟩
  choose β hβ using lim
  have ii : ∀ v w (a b : ℝ), IntervalIntegrable (φ v w) MeasureTheory.volume a b :=
    fun v w a b => (cφ v w).intervalIntegrable a b
  have add1 : ∀ v v' w, β (v + v') w = β v w + β v' w := by
    intro v v' w
    refine tendsto_nhds_unique (hβ _ _) (((hβ v w).add (hβ v' w)).congr fun n => ?_)
    have : φ (v + v') w = fun t => φ v w t + φ v' w t := by ext t; simp [φ, inner_add_left]
    simp only [A, this]; rw [intervalIntegral.integral_add (ii _ _ _ _) (ii _ _ _ _)]; ring
  have smul1 : ∀ (c : ℝ) v w, β (c • v) w = c * β v w := by
    intro c v w
    refine tendsto_nhds_unique (hβ _ _) (((hβ v w).const_mul c).congr fun n => ?_)
    have : φ (c • v) w = fun t => c * φ v w t := by ext t; simp [φ, inner_smul_left]
    simp only [A, this]; rw [intervalIntegral.integral_const_mul]; ring
  have symm : ∀ v w, β v w = β w v := by
    intro v w
    refine tendsto_nhds_unique (hβ _ _) ((hβ w v).congr fun n => ?_)
    have : φ w v = φ v w := by ext t; exact real_inner_comm _ _
    simp only [A, this]
  have sk : ∀ v w, β (X v) w + β v (X w) = 0 := by
    intro v w
    refine tendsto_nhds_unique ((hβ (X v) w).add (hβ v (X w))) (Tendsto.mono_left ?_ hU)
    obtain ⟨K, K0, hK⟩ := bφ v w
    have e : ∀ n : ℕ, A (X v) w n + A v (X w) n = ((n:ℝ) + 1)⁻¹ * (φ v w (n + 1) - φ v w 0) := by
      intro n
      rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => dφ v w t)
        (((cφ _ _).add (cφ _ _)).intervalIntegrable _ _), intervalIntegral.integral_add (ii _ _ _ _) (ii _ _ _ _)]
      simp only [A]; ring
    simp only [e]
    have z : Tendsto (fun n : ℕ => ((n:ℝ) + 1)⁻¹ * (2 * K)) atTop (𝓝 0) := by
      simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).mul_const (2 * K)
    refine squeeze_zero_norm (fun n => ?_) z
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (inv_pos.2 (np n))]
    refine mul_le_mul_of_nonneg_left ?_ (inv_pos.2 (np n)).le
    have := abs_le.1 (hK (n + 1)); have := abs_le.1 (hK 0)
    rw [abs_le]; constructor <;> linarith
  have posd : ∀ v, v ≠ 0 → 0 < β v v := by
    intro v hv
    have n0 : 0 < ‖v‖ := norm_pos_iff.2 hv
    set k := ‖S'‖ with hk
    have lo : ∀ t, ‖v‖ ≤ M * (k * ‖T (E t v)‖) := by
      intro t
      calc ‖v‖ = ‖E (-t) (E t v)‖ := by rw [inv]
        _ ≤ M * ‖E t v‖ := (E (-t)).le_of_opNorm_le (hM _) _
        _ ≤ _ := by
          refine mul_le_mul_of_nonneg_left ?_ M0.le
          have := S'.le_opNorm (T (E t v))
          simpa [S'] using this
    have k0 : 0 < k := by
      rcases (norm_nonneg S').eq_or_lt with e | e
      · have := lo 0; rw [hk, ← e] at this; simp at this; exact absurd this hv
      · exact e
    set c := (‖v‖ / (M * k)) ^ 2
    have c0 : 0 < c := by positivity
    have cl : ∀ t, c ≤ φ v v t := by
      intro t
      have : φ v v t = ‖T (E t v)‖ ^ 2 := real_inner_self_eq_norm_sq _
      rw [this]
      refine pow_le_pow_left₀ (by positivity) ?_ 2
      rw [div_le_iff₀ (by positivity)]; linarith [lo t]
    refine c0.trans_le (ge_of_tendsto' (hβ v v) fun n => ?_)
    have := intervalIntegral.integral_mono_on (a := 0) (b := (n:ℝ) + 1) (np n).le
      (intervalIntegrable_const (c := c)) (ii v v _ _) (fun t _ => cl t)
    rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul] at this
    simp only [A]
    rw [le_inv_mul_iff₀ (np n)]; exact this
  refine ⟨LinearMap.mk₂ ℝ β add1 smul1 (fun v w w' => by rw [symm, add1, symm w, symm w'])
    (fun c v w => by rw [symm, smul1, symm w]; rfl), posd, symm, fun v w => ?_⟩
  have := sk v w
  simp only [LinearMap.mk₂_apply]; linarith

/-- **input (ii)**, both halves -/
theorem Bdd.trace_zero {X : V →ₗ[ℝ] V} (hb : Bdd X) :
    LinearMap.trace ℝ V X = 0 ∧ (LinearMap.trace ℝ V (X ∘ₗ X) = 0 → X = 0) := by
  obtain ⟨B, pd, sy, sk⟩ := hb.skew
  have bs : LinearMap.IsSymm (B : LinearMap.BilinForm ℝ V) := ⟨fun v w => by simpa using sy v w⟩
  obtain ⟨b, hb⟩ := LinearMap.BilinForm.exists_orthogonal_basis bs
  have bp : ∀ i, 0 < B (b i) (b i) := fun i => pd _ (b.ne_zero i)
  have co : ∀ x i, b.repr x i = B x (b i) / B (b i) (b i) := by
    intro x i
    rw [eq_div_iff (bp i).ne']
    conv_rhs => rw [← b.sum_repr x]
    rw [map_sum, LinearMap.sum_apply, Finset.sum_eq_single i]
    · simp
    · intro j _ hj
      have : B (b j) (b i) = 0 := hb hj
      simp [this]
    · simp
  have tr : ∀ Y : V →ₗ[ℝ] V, LinearMap.trace ℝ V Y = ∑ i, B (Y (b i)) (b i) / B (b i) (b i) := by
    intro Y
    rw [LinearMap.trace_eq_matrix_trace ℝ b, Matrix.trace]
    exact Finset.sum_congr rfl fun i _ => by rw [Matrix.diag_apply, LinearMap.toMatrix_apply, co]
  constructor
  · rw [tr]
    refine Finset.sum_eq_zero fun i _ => ?_
    have := sk (b i) (b i); have := sy (X (b i)) (b i)
    rw [show B (X (b i)) (b i) = 0 by linarith, zero_div]
  · intro h0
    rw [tr] at h0
    have nn : ∀ v, 0 ≤ B v v := fun v => by
      by_cases hv : v = 0
      · simp [hv]
      · exact (pd v hv).le
    have e : ∀ i, B ((X ∘ₗ X) (b i)) (b i) / B (b i) (b i) = - (B (X (b i)) (X (b i)) / B (b i) (b i)) := by
      intro i; rw [LinearMap.comp_apply, sk, neg_div]
    simp only [e, Finset.sum_neg_distrib, neg_eq_zero] at h0
    rw [Finset.sum_eq_zero_iff_of_nonneg fun i _ => div_nonneg (nn _) (bp i).le] at h0
    refine b.ext fun i => ?_
    by_contra hc
    have := h0 i (Finset.mem_univ i)
    exact (div_pos (pd _ hc) (bp i)).ne' this

lemma Carrier.trace_zero (h : Carrier C u) {X : V →ₗ[ℝ] V} (hX : X ∈ Tan C) (hu : u ∘ₗ X = 0) :
    LinearMap.trace ℝ V X = 0 ∧ (LinearMap.trace ℝ V (X ∘ₗ X) = 0 → X = 0) := (h.bounded hX hu).trace_zero

#print axioms Carrier.trace_zero
#print axioms Carrier.bounded'
end L7
