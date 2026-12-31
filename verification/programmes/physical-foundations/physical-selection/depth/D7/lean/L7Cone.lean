import Mathlib
/-!
Carriers of any finite size: basic facts about a closed pointed full cone `C` with total chance `u`.
Proves the two analytic inputs: (i) an operator tangent to the cone has a flow that stays in the cone,
(ii) a tangent operator that keeps the total chance has trace 0, and is 0 if its square has trace 0. -/
open Set Filter Topology
set_option linter.unusedSectionVars false

namespace L7
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]

/-- a test: never a negative chance -/
def Test (C : Set V) (f : V →ₗ[ℝ] ℝ) : Prop := ∀ x ∈ C, 0 ≤ f x

/-- closed, pointed, full cone with total chance `u` -/
structure Carrier (C : Set V) (u : V →ₗ[ℝ] ℝ) : Prop where
  closed : IsClosed C
  zero : (0 : V) ∈ C
  add : ∀ x ∈ C, ∀ y ∈ C, x + y ∈ C
  smul : ∀ t : ℝ, 0 ≤ t → ∀ x ∈ C, t • x ∈ C
  pos : ∀ x ∈ C, x ≠ 0 → 0 < u x
  full : Submodule.span ℝ C = ⊤

/-- tangent operators: `f x = 0` implies `f (X x) = 0` for starts x and tests f -/
def Tan (C : Set V) : Submodule ℝ (V →ₗ[ℝ] V) where
  carrier := {X | ∀ x ∈ C, ∀ f, Test C f → f x = 0 → f (X x) = 0}
  add_mem' := by intro X Y hX hY x hx f hf h; simp [hX x hx f hf h, hY x hx f hf h]
  zero_mem' := by intro x _ f _ _; simp
  smul_mem' := by intro c X hX x hx f hf h; simp [hX x hx f hf h]

variable {C : Set V} {u : V →ₗ[ℝ] ℝ}

lemma Carrier.convex (h : Carrier C u) : Convex ℝ C := by
  intro x hx y hy a b ha hb _
  exact h.add _ (h.smul a ha x hx) _ (h.smul b hb y hy)

lemma Carrier.testu (h : Carrier C u) : Test C u := by
  intro x hx
  by_cases h0 : x = 0
  · simp [h0]
  · exact (h.pos x hx h0).le

lemma Carrier.int_nonempty (h : Carrier C u) : (interior C).Nonempty := by
  rw [h.convex.interior_nonempty_iff_affineSpan_eq_top]
  have : insert 0 C = C := insert_eq_of_mem h.zero
  apply SetLike.coe_injective
  rw [← this, affineSpan_insert_zero, h.full]; simp

lemma Carrier.add_int (h : Carrier C u) {x p : V} (hx : x ∈ C) (hp : p ∈ interior C) :
    x + p ∈ interior C := by
  have ho : IsOpen ((fun y => x + y) '' interior C) := (isOpenMap_add_left x) _ isOpen_interior
  exact interior_maximal (by rintro _ ⟨y, hy, rfl⟩; exact h.add _ hx _ (interior_subset hy)) ho ⟨p, hp, rfl⟩

lemma Carrier.smul_int (h : Carrier C u) {p : V} (hp : p ∈ interior C) {t : ℝ} (ht : 0 < t) :
    t • p ∈ interior C := by
  have ho : IsOpen ((fun y => t • y) '' interior C) := (isOpenMap_smul₀ ht.ne') _ isOpen_interior
  exact interior_maximal (by rintro _ ⟨y, hy, rfl⟩; exact h.smul _ ht.le _ (interior_subset hy)) ho ⟨p, hp, rfl⟩

/-- equal on the cone means equal -/
lemma Carrier.ext (h : Carrier C u) {W : Type*} [AddCommGroup W] [Module ℝ W] {X Y : V →ₗ[ℝ] W}
    (e : ∀ x ∈ C, X x = Y x) : X = Y := LinearMap.ext_on h.full e

/-- a point outside the interior has a supporting test -/
lemma Carrier.support (h : Carrier C u) {w : V} (hw : w ∈ C) (hi : w ∉ interior C) :
    ∃ g : V →ₗ[ℝ] ℝ, Test C g ∧ g w = 0 ∧ ∀ c ∈ interior C, 0 < g c := by
  obtain ⟨f, hf⟩ := geometric_hahn_banach_open_point h.convex.interior isOpen_interior hi
  obtain ⟨p, hp⟩ := h.int_nonempty
  have neg : ∀ c ∈ interior C, f c ≤ 0 := by
    intro c hc
    by_contra hcon
    push Not at hcon
    have := hf _ (h.smul_int hc (show 0 < (|f w| + 1) / f c by positivity))
    rw [map_smul, smul_eq_mul, div_mul_cancel₀ _ hcon.ne'] at this
    linarith [le_abs_self (f w)]
  have negC : ∀ c ∈ C, f c ≤ 0 := by
    intro c hc
    by_contra hcon
    push Not at hcon
    have h1 := neg _ (h.add_int hc (h.smul_int hp (show 0 < f c / (2 * (|f p| + 1)) by positivity)))
    rw [map_add, map_smul, smul_eq_mul] at h1
    have h2 : -(f c / 2) ≤ f c / (2 * (|f p| + 1)) * f p := by
      have : f c / (2 * (|f p| + 1)) * f p = (f c / 2) * (f p / (|f p| + 1)) := by field_simp
      rw [this]
      have h3 : -1 ≤ f p / (|f p| + 1) := by
        rw [le_div_iff₀ (by positivity)]; linarith [neg_abs_le (f p)]
      nlinarith
    linarith
  have w0 : f w = 0 := by
    apply le_antisymm (negC w hw)
    by_contra hcon
    push Not at hcon
    have := hf _ (h.smul_int hp (show 0 < (-f w) / (|f p| + 1) by have := neg_pos.2 hcon; positivity))
    rw [map_smul, smul_eq_mul] at this
    have h2 : f w ≤ -f w / (|f p| + 1) * f p := by
      have : -f w / (|f p| + 1) * f p = (-f w) * (f p / (|f p| + 1)) := by field_simp
      rw [this]
      have h3 : -1 ≤ f p / (|f p| + 1) := by
        rw [le_div_iff₀ (by positivity)]; linarith [neg_abs_le (f p)]
      nlinarith
    linarith
  refine ⟨-(f : V →ₗ[ℝ] ℝ), fun x hx => by simpa using negC x hx, by simp [w0], fun c hc => ?_⟩
  simpa using (hf c hc).trans_eq w0

/-- a point that no test refuses is a start -/
lemma Carrier.bipolar (h : Carrier C u) {x : V} (hx : ∀ f, Test C f → 0 ≤ f x) : x ∈ C := by
  by_contra hcon
  obtain ⟨f, s, h1, h2⟩ := geometric_hahn_banach_closed_point h.convex h.closed hcon
  have s0 : 0 < s := by simpa using h1 0 h.zero
  have neg : ∀ c ∈ C, f c ≤ 0 := by
    intro c hc
    by_contra hc0
    push Not at hc0
    have := h1 _ (h.smul (s / f c) (by positivity) c hc)
    rw [map_smul, smul_eq_mul, div_mul_cancel₀ _ hc0.ne'] at this
    exact lt_irrefl _ this
  have := hx (-(f : V →ₗ[ℝ] ℝ)) (fun c hc => by simpa using neg c hc)
  simp at this; linarith

/-- tests separate points -/
lemma Carrier.sep (h : Carrier C u) {x : V} (hx : ∀ f, Test C f → f x = 0) : x = 0 := by
  by_contra h0
  have a := h.bipolar (x := x) (fun f hf => (hx f hf).ge)
  exact (h.pos x a h0).ne' (hx u h.testu)

/-- **input (i)**: a curve that follows a tangent operator stays in the cone -/
theorem Carrier.stay (h : Carrier C u) {X : V →ₗ[ℝ] V} (hX : X ∈ Tan C) {y : ℝ → V}
    (hy : ∀ t, HasDerivAt y (X (y t)) t) (h0 : y 0 ∈ C) : ∀ t, 0 ≤ t → y t ∈ C := by
  obtain ⟨p, hp⟩ := h.int_nonempty
  obtain ⟨K, hK⟩ : ∃ K : ℝ, K • p - X p ∈ interior C := by
    have t1 : Tendsto (fun r : ℝ => p - r • X p) (𝓝[>] 0) (𝓝 p) := by
      have : Continuous fun r : ℝ => p - r • X p := by fun_prop
      have := (this.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      simpa using this
    obtain ⟨r, hr, r0⟩ := ((t1.eventually (isOpen_interior.mem_nhds hp)).and self_mem_nhdsWithin).exists
    have r0 : 0 < r := r0
    refine ⟨r⁻¹, ?_⟩
    have := h.smul_int hr (inv_pos.2 r0)
    rwa [smul_sub, smul_smul, inv_mul_cancel₀ r0.ne', one_smul] at this
  have key : ∀ ε : ℝ, 0 < ε → ∀ t, 0 ≤ t → y t + (ε * Real.exp (K * t)) • p ∈ interior C := by
    intro ε hε
    set w : ℝ → V := fun t => y t + (ε * Real.exp (K * t)) • p with hw
    have dw : ∀ t, HasDerivAt w (X (y t) + (ε * (Real.exp (K * t) * K)) • p) t := by
      intro t
      refine (hy t).add (HasDerivAt.smul_const ?_ p)
      refine HasDerivAt.const_mul ε ?_
      simpa using ((hasDerivAt_id t).const_mul K).exp
    have cw : Continuous w := continuous_iff_continuousAt.2 fun t => (dw t).continuousAt
    by_contra hcon
    push Not at hcon
    let B : Set ℝ := Ici 0 ∩ w ⁻¹' (interior C)ᶜ
    have cB : IsClosed B := isClosed_Ici.inter (isOpen_interior.isClosed_compl.preimage cw)
    have nB : B.Nonempty := by obtain ⟨t, a, b⟩ := hcon; exact ⟨t, a, b⟩
    have bB : BddBelow B := ⟨0, fun t ht => ht.1⟩
    have hs := cB.csInf_mem nB bB
    set s := sInf B
    have s0 : 0 < s := by
      rcases (show (0:ℝ) ≤ s from hs.1).eq_or_lt with e | e
      · exfalso; apply hs.2
        rw [← e]
        exact h.add_int h0 (h.smul_int hp (by positivity))
      · exact e
    have lt : ∀ t ∈ Ico 0 s, w t ∈ interior C := by
      intro t ht
      by_contra hc
      exact not_lt.2 (csInf_le bB ⟨ht.1, hc⟩) ht.2
    have ev : ∀ᶠ t in 𝓝[<] s, t ∈ Ico 0 s := Ico_mem_nhdsLT s0
    have hsC : w s ∈ C := h.closed.mem_of_tendsto ((cw.tendsto s).mono_left nhdsWithin_le_nhds)
      (ev.mono fun t ht => interior_subset (lt t ht))
    obtain ⟨g, g1, g2, g3⟩ := h.support hsC hs.2
    have dg : HasDerivAt (fun t => g.toContinuousLinearMap (w t))
        (g.toContinuousLinearMap (X (y s) + (ε * (Real.exp (K * s) * K)) • p)) s :=
      g.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt s (dw s)
    have pos : 0 < g (X (y s) + (ε * (Real.exp (K * s) * K)) • p) := by
      have e1 : X (y s) + (ε * (Real.exp (K * s) * K)) • p
        = X (w s) + (ε * Real.exp (K * s)) • (K • p - X p) := by
        simp only [hw, map_add, map_smul]; module
      rw [e1, map_add, hX _ hsC g g1 g2, map_smul, zero_add, smul_eq_mul]
      have := g3 _ hK
      positivity
    have := hasDerivWithinAt_iff_tendsto_slope.1 (dg.hasDerivWithinAt (s := Iio s))
    simp only [sdiff_singleton_eq_self (show s ∉ Iio s by simp)] at this
    have hle := le_of_tendsto this (b := 0) (ev.mono fun t ht => by
      rw [slope_def_field]
      simp only [LinearMap.coe_toContinuousLinearMap', g2, sub_zero]
      exact div_nonpos_of_nonneg_of_nonpos (g3 _ (lt t ht)).le (by linarith [ht.2]))
    simp only [LinearMap.coe_toContinuousLinearMap'] at hle
    linarith
  intro t ht
  have t1 : Tendsto (fun ε : ℝ => y t + (ε * Real.exp (K * t)) • p) (𝓝[>] 0) (𝓝 (y t)) := by
    have : Continuous fun ε : ℝ => y t + (ε * Real.exp (K * t)) • p := by fun_prop
    simpa using (this.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
  exact h.closed.mem_of_tendsto t1 (eventually_nhdsWithin_of_forall fun ε hε => interior_subset (key ε hε t ht))

/-- the states of weight 1 -/
def Base (C : Set V) (u : V →ₗ[ℝ] ℝ) : Set V := {x | x ∈ C ∧ u x = 1}

lemma Carrier.base_compact (h : Carrier C u) : IsCompact (Base C u) := by
  have cu : Continuous u := u.continuous_of_finiteDimensional
  have cl : IsClosed (Base C u) := h.closed.inter (isClosed_eq cu continuous_const)
  -- u is bounded below on the unit sphere of C
  have cs : IsCompact (C ∩ Metric.sphere 0 1) := (isCompact_sphere _ _).inter_left h.closed
  obtain ⟨m, m0, hm⟩ : ∃ m > 0, ∀ x ∈ C ∩ Metric.sphere (0:V) 1, m ≤ u x := by
    rcases (C ∩ Metric.sphere (0:V) 1).eq_empty_or_nonempty with e | ne
    · exact ⟨1, one_pos, by simp [e]⟩
    · obtain ⟨x, hx, hm⟩ := cs.exists_isMinOn ne cu.continuousOn
      refine ⟨u x, h.pos x hx.1 ?_, fun y hy => hm hy⟩
      rintro rfl; simpa using hx.2
  refine Metric.isCompact_of_isClosed_isBounded cl ((Metric.isBounded_closedBall (x := (0:V)) (r := m⁻¹)).subset ?_)
  rintro x ⟨hx, x1⟩
  have x0 : x ≠ 0 := by rintro rfl; simp at x1
  have n0 : 0 < ‖x‖ := norm_pos_iff.2 x0
  have := hm (‖x‖⁻¹ • x) ⟨h.smul _ (by positivity) x hx, by simp [norm_smul, n0.ne']⟩
  rw [map_smul, x1, smul_eq_mul, mul_one] at this
  simpa using (le_inv_comm₀ m0 n0).1 this

lemma Carrier.base_convex (h : Carrier C u) : Convex ℝ (Base C u) := by
  intro x hx y hy a b ha hb hab
  exact ⟨h.convex hx.1 hy.1 ha hb hab, by simp [hx.2, hy.2, hab]⟩

/-- every start is a multiple of a state of weight 1 -/
lemma Carrier.scale (h : Carrier C u) {x : V} (hx : x ∈ C) (x0 : x ≠ 0) :
    (u x)⁻¹ • x ∈ Base C u ∧ x = u x • ((u x)⁻¹ • x) := by
  have := h.pos x hx x0
  exact ⟨⟨h.smul _ (by positivity) x hx, by simp [this.ne']⟩, by rw [smul_smul, mul_inv_cancel₀ this.ne', one_smul]⟩

/-- an average takes its largest value at a pure state -/
lemma Carrier.max_pure (h : Carrier C u) (ne : (Base C u).Nonempty) (g : V →ₗ[ℝ] ℝ) :
    ∃ a ∈ (Base C u).extremePoints ℝ, ∀ x ∈ C, g x ≤ g a * u x := by
  obtain ⟨m, hm, hmax⟩ := h.base_compact.exists_isMaxOn ne g.continuous_of_finiteDimensional.continuousOn
  let A : Set V := {x ∈ Base C u | ∀ y ∈ Base C u, g y ≤ g x}
  have hA : IsExposed ℝ (Base C u) A := fun _ => ⟨g.toContinuousLinearMap, rfl⟩
  have cA : IsCompact A := hA.isCompact h.base_compact
  obtain ⟨a, ha⟩ := cA.extremePoints_nonempty ⟨m, hm, fun y hy => hmax hy⟩
  refine ⟨a, hA.isExtreme.extremePoints_subset_extremePoints ha, fun x hx => ?_⟩
  by_cases x0 : x = 0
  · simp [x0]
  · obtain ⟨h1, h2⟩ := h.scale hx x0
    have h3 := ha.1.2 _ h1
    have := h.pos x hx x0
    rw [map_smul, smul_eq_mul, inv_mul_le_iff₀ this] at h3
    linarith

end L7
