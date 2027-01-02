import L7Spectral
/-! Step 5: self-dual for a positive definite symmetric form, and homogeneous. -/
open Set Filter Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

namespace L7
noncomputable section
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
variable {C : Set V} {u : V →ₗ[ℝ] ℝ} {a : V} {e : V →ₗ[ℝ] ℝ} {Z : Module.End ℝ V}

abbrev tr (X : Module.End ℝ V) : ℝ := LinearMap.trace ℝ V X

namespace Filt

lemma PP (F : Filt C u a e Z) : P a e * P a e = P a e := by ext x; simp [F.ea]
lemma ZZm (F : Filt C u a e Z) : Z * Z = Z := by ext x; exact F.ZZ x
lemma PZ (F : Filt C u a e Z) : P a e * Z = 0 := by ext x; simp [F.eZ]
lemma ZP (F : Filt C u a e Z) : Z * P a e = 0 := by ext x; simp [F.Za]
lemma QQ (F : Filt C u a e Z) : Q a e Z * Q a e Z = Q a e Z := by
  simp only [Q, sub_mul, mul_sub, F.PP, F.ZZm, F.PZ, F.ZP, mul_one, one_mul]; abel
lemma one (a : V) (e : V →ₗ[ℝ] ℝ) (Z : Module.End ℝ V) : (1 : Module.End ℝ V) = P a e + Z + Q a e Z := by
  simp only [Q]; abel

lemma AA (F : Filt C u a e Z) {s : ℝ} (hs : s ≠ 0) (x : V) : A a e Z s (A a e Z s⁻¹ x) = x := by
  simp only [A_apply, map_add, map_smul, map_sub, F.ea, F.eZ, F.Za, F.ZZ]
  match_scalars <;> field_simp <;> ring

/-- the generator is tangent -/
lemma S_tan (F : Filt C u a e Z) : S a e Z ∈ Tan C := by
  intro x hx f hf h0
  have key : ∀ s : ℝ, 0 < s → 0 ≤ s ^ 2 * (e x * f a) + s * f (Z x) + f (Q a e Z x) := by
    intro s hs
    have := hf _ (F.flow s hs x hx)
    have r : A a e Z s x = (s ^ 2 * e x) • a + s • Z x + Q a e Z x := by simp
    rw [r] at this
    simp only [map_add, map_smul, smul_eq_mul] at this
    linarith
  have z : e x * f a + f (Z x) + f (Q a e Z x) = 0 := by
    simp only [Q_apply, map_sub, map_smul, smul_eq_mul, h0]; ring
  set p := e x * f a; set q := f (Z x)
  -- s = 1 + d : 2 p d + p d² + q d ≥ 0
  have k : ∀ d : ℝ, -1 < d → 0 ≤ d * (2 * p + q) + d ^ 2 * p := by
    intro d hd
    have := key (1 + d) (by linarith)
    nlinarith
  have k1 : 0 ≤ 2 * p + q := by
    refine lim_small (p := p) fun d hd => by linarith [k d (by linarith)]
  have k2 : 0 ≤ -(2 * p + q) := by
    by_contra hc; push Not at hc
    have hp : 0 < 2 * p + q := by linarith
    have hd : 0 < min (1/2) ((2 * p + q) / (2 * (|p| + 1))) := by positivity
    set d := min (1/2) ((2 * p + q) / (2 * (|p| + 1)))
    have d1 : d ≤ 1/2 := min_le_left _ _
    have d2 : d * (2 * (|p| + 1)) ≤ 2 * p + q := (le_div_iff₀ (by positivity)).1 (min_le_right _ _)
    have := k (-d) (by linarith)
    have h3 : d * (2 * p + q) ≤ d ^ 2 * p := by nlinarith
    have h4 : 2 * p + q ≤ d * p := by
      have : d * (2 * p + q) ≤ d * (d * p) := by nlinarith
      exact le_of_mul_le_mul_left this hd
    have h5 : d * p ≤ d * |p| := mul_le_mul_of_nonneg_left (le_abs_self p) hd.le
    nlinarith
  simp only [S_apply, map_add, map_smul, smul_eq_mul]
  change p + 1 / 2 * q = 0
  linarith

lemma uS (h : Carrier C u) (F : Filt C u a e Z) : u ∘ₗ S a e Z = e := by
  ext x; simp [F.ua, F.uZ h]

lemma A_test (F : Filt C u a e Z) {s : ℝ} (hs : 0 < s) {f : V →ₗ[ℝ] ℝ} (hf : Test C f) :
    Test C (f ∘ₗ A a e Z s) := fun x hx => hf _ (F.flow s hs x hx)

lemma conj (F : Filt C u a e Z) {Y : Module.End ℝ V} (hY : Y ∈ Tan C) {s : ℝ} (hs : 0 < s) :
    A a e Z s * Y * A a e Z s⁻¹ ∈ Tan C := by
  intro x hx f hf h0
  exact hY _ (F.flow s⁻¹ (inv_pos.2 hs) x hx) _ (F.A_test hs hf) (by
    change f (A a e Z s (A a e Z s⁻¹ x)) = 0
    rw [F.AA hs.ne', h0])

lemma corner1 (h : Carrier C u) (F : Filt C u a e Z) {Y : Module.End ℝ V} (hY : Y ∈ Tan C) :
    P a e * Y * Q a e Z = 0 := by
  refine h.ext (X := P a e * Y * Q a e Z) (Y := 0) fun x hx => ?_
  have := hY _ (F.Q_mem h hx) e F.te (F.eQ x)
  change e (Y (Q a e Z x)) • a = 0
  rw [this, zero_smul]

lemma eYa (F : Filt C u a e Z) {Y : Module.End ℝ V} (hY : Y ∈ Tan C) : e (Y a) = u (Y a) := by
  have := hY a F.ha _ F.te' (by simp [F.ua, F.ea])
  simp at this; linarith

lemma corner0 (h : Carrier C u) (F : Filt C u a e Z) {Y : Module.End ℝ V} (hY : Y ∈ Tan C) :
    Q a e Z * Y * P a e = 0 := by
  have : Q a e Z (Y a) = 0 := h.sep fun f hf =>
    hY a F.ha (f ∘ₗ Q a e Z) (fun x hx => hf _ (F.Q_mem h hx)) (by simp [F.ea, F.Za])
  ext x
  change Q a e Z (Y (e x • a)) = 0
  rw [map_smul, map_smul, this, smul_zero]

/-- the part of step 0 -/
def mid (a : V) (e : V →ₗ[ℝ] ℝ) (Z Y : Module.End ℝ V) : Module.End ℝ V :=
  P a e * Y * P a e + Z * Y * Z + Q a e Z * Y * Q a e Z

lemma conj_expand (h : Carrier C u) (F : Filt C u a e Z) {Y : Module.End ℝ V} (hY : Y ∈ Tan C) {s : ℝ}
    (hs : 0 < s) : A a e Z s * Y * A a e Z s⁻¹ = s • (P a e * Y * Z + Z * Y * Q a e Z) + mid a e Z Y
      + s⁻¹ • (Z * Y * P a e + Q a e Z * Y * Z) := by
  have c1 := F.corner1 h hY
  have c0 := F.corner0 h hY
  simp only [A, mid, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, c1, c0, smul_zero]
  match_scalars <;> field_simp

lemma split_one (h : Carrier C u) (F : Filt C u a e Z) {Y : Module.End ℝ V} (hY : Y ∈ Tan C) :
    Y = (P a e * Y * Z + Z * Y * Q a e Z) + mid a e Z Y + (Z * Y * P a e + Q a e Z * Y * Z) := by
  have := F.conj_expand h hY one_pos
  rw [inv_one, one_smul, one_smul] at this
  rw [← this]
  have : A a e Z 1 = 1 := by simp [A, Q]
  simp [this]

lemma mid_tan (h : Carrier C u) (F : Filt C u a e Z) {Y : Module.End ℝ V} (hY : Y ∈ Tan C) :
    mid a e Z Y ∈ Tan C := by
  have c2 := F.conj hY (s := 2) (by norm_num)
  have c3 := F.conj hY (s := 2⁻¹) (by norm_num)
  rw [F.conj_expand h hY (by norm_num)] at c2 c3
  rw [inv_inv] at c3
  have c1 := hY
  rw [F.split_one h hY] at c1
  have := (Tan C).sub_mem ((Tan C).smul_mem 5 c1) ((Tan C).smul_mem 2 ((Tan C).add_mem c2 c3))
  convert this using 1
  module

/-- commutator of a flow generator with a tangent operator -/
lemma comm_tan (h : Carrier C u) (F : Filt C u a e Z) {Y : Module.End ℝ V} (hY : Y ∈ Tan C) :
    S a e Z * Y - Y * S a e Z ∈ Tan C := by
  have c2 := F.conj hY (s := 2) (by norm_num)
  have c3 := F.conj hY (s := 2⁻¹) (by norm_num)
  rw [F.conj_expand h hY (by norm_num)] at c2 c3
  rw [inv_inv] at c3
  have := (Tan C).smul_mem (1/3 : ℝ) ((Tan C).sub_mem c2 c3)
  have e1 : S a e Z * Y - Y * S a e Z = S a e Z * Y * (P a e + Z + Q a e Z) - (P a e + Z + Q a e Z) * Y * S a e Z := by
    rw [← one, mul_one, one_mul]
  have c1 := F.corner1 h hY
  have c0 := F.corner0 h hY
  rw [e1]
  convert this using 1
  simp only [S, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, c1, c0]
  module

/-- (a): generators are trace-orthogonal to tangent operators that keep the total chance -/
lemma trace_orth (h : Carrier C u) (F : Filt C u a e Z) {K : Module.End ℝ V} (hK : K ∈ Tan C) (hu : u ∘ₗ K = 0) :
    tr (S a e Z * K) = 0 := by
  have uK : ∀ x, u (K x) = 0 := fun x => LinearMap.congr_fun hu x
  have t0 : tr K = 0 := (h.trace_zero hK hu).1
  have tP : tr (P a e * K) = 0 := by
    rw [tr, LinearMap.trace_mul_comm]
    have : K * P a e = e.smulRight (K a) := by ext x; simp
    rw [this, LinearMap.trace_smulRight, F.eYa hK, uK]
  have tQ : tr (Q a e Z * K) = 0 := by
    let W : Submodule ℝ V := LinearMap.range (Q a e Z)
    have mem : ∀ x, (Q a e Z * K) x ∈ W := fun x => ⟨K x, rfl⟩
    rw [tr, ← LinearMap.trace_restrict_eq_of_forall_mem W (Q a e Z * K) mem]
    let q : V →ₗ[ℝ] W := (Q a e Z).rangeRestrict
    have qW : ∀ w : W, Q a e Z (w : V) = w := by
      rintro ⟨_, x, rfl⟩; exact LinearMap.congr_fun F.QQ x
    let D : Set W := {w | (w : V) ∈ C}
    have hD : Carrier D (u ∘ₗ W.subtype) :=
      { closed := h.closed.preimage continuous_subtype_val
        zero := h.zero
        add := fun x hx y hy => h.add _ hx _ hy
        smul := fun t ht x hx => h.smul t ht _ hx
        pos := fun x hx x0 => h.pos _ hx (by simpa using x0)
        full := by
          rw [eq_top_iff]
          have : (⊤ : Submodule ℝ W) = (Submodule.span ℝ C).map q := by
            rw [h.full, Submodule.map_top, LinearMap.range_rangeRestrict]
          rw [this, Submodule.map_span, Submodule.span_le]
          rintro _ ⟨x, hx, rfl⟩
          exact Submodule.subset_span (F.Q_mem h hx) }
    refine (hD.trace_zero (X := (Q a e Z * K).restrict fun x _ => mem x) ?_ ?_).1
    · intro w hw f hf h0
      refine hK (w : V) hw (f ∘ₗ q) (fun x hx => hf _ (F.Q_mem h hx)) ?_
      have : q (w : V) = w := Subtype.ext (qW w)
      simp [this, h0]
    · refine hD.ext (Y := 0) fun w hw => ?_
      change u (Q a e Z (K w)) = 0
      rw [F.uQ h, uK, hK (w : V) hw e F.te (by rw [← qW w]; exact F.eQ _), sub_zero]
  have : S a e Z = (1/2 : ℝ) • (1 + P a e - Q a e Z) := by simp only [S, Q]; module
  rw [this, smul_mul_assoc, sub_mul, add_mul, one_mul]
  simp only [tr, map_smul, map_sub, map_add] at *
  rw [t0, tP, tQ]; simp

lemma trS (F : Filt C u a e Z) : 0 < tr (S a e Z) := by
  have hZ : LinearMap.IsProj (LinearMap.range Z) Z :=
    ⟨fun x => ⟨x, rfl⟩, by rintro _ ⟨x, rfl⟩; exact F.ZZ x⟩
  have : tr (S a e Z) = 1 + 1 / 2 * (Module.finrank ℝ (LinearMap.range Z) : ℝ) := by
    simp only [tr, S, map_add, map_smul, P, smul_eq_mul]
    rw [LinearMap.trace_smulRight, F.ea, hZ.trace]
  rw [this]; positivity

end Filt

/-- the span of the flow generators -/
def Gen (C : Set V) (u : V →ₗ[ℝ] ℝ) : Submodule ℝ (Module.End ℝ V) :=
  Submodule.span ℝ {X | ∃ a e Z, Filt C u a e Z ∧ X = S a e Z}

lemma Gen_le : Gen C u ≤ Tan C := Submodule.span_le.2 (by rintro _ ⟨a, e, Z, F, rfl⟩; exact F.S_tan)

/-- (b): the linear map g ↦ T_g (here as operators on V) -/
theorem exists_T (h : Carrier C u) (av : Avail C u) : ∃ T : (V →ₗ[ℝ] ℝ) →ₗ[ℝ] Module.End ℝ V,
    (∀ g, T g ∈ Gen C u) ∧ (∀ g, u ∘ₗ T g = g) ∧ ∀ X ∈ Gen C u, T (u ∘ₗ X) = X := by
  let Θ : Gen C u →ₗ[ℝ] (V →ₗ[ℝ] ℝ) := (LinearMap.compRight ℝ u) ∘ₗ (Gen C u).subtype
  have hΘ : ∀ X : Gen C u, Θ X = u ∘ₗ (X : Module.End ℝ V) := fun X => rfl
  have orth : ∀ Y ∈ Gen C u, ∀ K ∈ Tan C, u ∘ₗ K = 0 → tr (Y * K) = 0 := by
    intro Y hY K hK hu
    induction hY using Submodule.span_induction with
    | mem x hx => obtain ⟨a, e, Z, F, rfl⟩ := hx; exact F.trace_orth h hK hu
    | zero => simp [tr]
    | add x y _ _ hx hy => simp only [tr, add_mul, map_add] at *; rw [hx, hy, add_zero]
    | smul c x _ hx => simp only [tr, smul_mul_assoc, map_smul] at *; rw [hx, smul_zero]
  have inj : Function.Injective Θ := by
    rw [injective_iff_map_eq_zero]
    rintro ⟨X, hX⟩ h0
    rw [hΘ] at h0
    exact Subtype.ext ((h.trace_zero (Gen_le hX) h0).2 (orth X hX X (Gen_le hX) h0))
  have sur : Function.Surjective Θ := by
    intro g
    obtain ⟨κ, _, a, e, Z, F, h1, _⟩ := spectral h av g
    refine ⟨∑ i, g (a i) • ⟨S (a i) (e i) (Z i), Submodule.subset_span ⟨_, _, _, F.filt i, rfl⟩⟩, ?_⟩
    conv_rhs => rw [h1]
    rw [map_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [map_smul, hΘ]; exact congrArg _ ((F.filt i).uS h)
  let L := LinearEquiv.ofBijective Θ ⟨inj, sur⟩
  refine ⟨(Gen C u).subtype ∘ₗ L.symm.toLinearMap, fun g => (L.symm g).2, fun g => L.apply_symm_apply g,
    fun X hX => ?_⟩
  exact congrArg Subtype.val (L.symm_apply_apply ⟨X, hX⟩)

/-- (c), (d): the symmetric form on averages and its value on sharp answers -/
theorem exists_form (h : Carrier C u) (av : Avail C u) : ∃ β : (V →ₗ[ℝ] ℝ) →ₗ[ℝ] (V →ₗ[ℝ] ℝ) →ₗ[ℝ] ℝ,
    (∀ g k, β g k = β k g) ∧ ∀ a e Z, Filt C u a e Z → ∃ c : ℝ, 0 < c ∧ ∀ k, β e k = c * k a := by
  obtain ⟨T, T1, T2, T3⟩ := exists_T h av
  have trT : ∀ Y ∈ Tan C, tr (T (u ∘ₗ Y)) = tr Y := by
    intro Y hY
    have hd : Y - T (u ∘ₗ Y) ∈ Tan C := (Tan C).sub_mem hY (Gen_le (T1 _))
    have := (h.trace_zero hd (by rw [LinearMap.comp_sub, T2, sub_self])).1
    rw [map_sub] at this; simp only [tr]; linarith
  have comm : ∀ X ∈ Gen C u, ∀ Y ∈ Tan C, X * Y - Y * X ∈ Tan C := by
    intro X hX Y hY
    induction hX using Submodule.span_induction with
    | mem x hx => obtain ⟨a, e, Z, F, rfl⟩ := hx; exact F.comm_tan h hY
    | zero => simp
    | add x y _ _ hx hy =>
      have := (Tan C).add_mem hx hy
      convert this using 1; simp only [add_mul, mul_add]; abel
    | smul c x _ hx =>
      have := (Tan C).smul_mem c hx
      convert this using 1; simp only [smul_mul_assoc, mul_smul_comm, smul_sub]
  let β : (V →ₗ[ℝ] ℝ) →ₗ[ℝ] (V →ₗ[ℝ] ℝ) →ₗ[ℝ] ℝ := LinearMap.mk₂ ℝ (fun g k => tr (T (k ∘ₗ T g)))
    (by intro g g' k; simp [tr, LinearMap.comp_add]) (by intro c g k; simp [tr, LinearMap.comp_smul])
    (by intro g k k'; simp [tr, LinearMap.add_comp]) (by intro c g k; simp [tr, LinearMap.smul_comp])
  have hβ : ∀ g k, β g k = tr (T (k ∘ₗ T g)) := fun g k => rfl
  refine ⟨β, fun g k => ?_, fun a e Z F => ⟨tr (S a e Z), F.trS, fun k => ?_⟩⟩
  · have hc := comm _ (T1 k) _ (Gen_le (T1 g))
    have := trT _ hc
    have t0 : tr (T k * T g - T g * T k) = 0 := by
      simp only [tr, map_sub]; rw [LinearMap.trace_mul_comm, sub_self]
    rw [t0] at this
    have e1 : u ∘ₗ (T k * T g - T g * T k) = k ∘ₗ T g - g ∘ₗ T k := by
      rw [LinearMap.comp_sub]
      change (u ∘ₗ T k) ∘ₗ T g - (u ∘ₗ T g) ∘ₗ T k = _
      rw [T2, T2]
    rw [e1] at this
    simp only [tr, map_sub] at this
    rw [hβ, hβ]; simp only [tr]; linarith
  · have Te : T e = S a e Z := by
      have := T3 _ (Submodule.subset_span ⟨a, e, Z, F, rfl⟩)
      rwa [F.uS h] at this
    have e1 : k ∘ₗ S a e Z = k a • e + (1/2 : ℝ) • (k ∘ₗ Z) := by ext x; simp; ring
    -- an average that vanishes on both levels has a trace-free operator
    have z : tr (T (k ∘ₗ Z)) = 0 := by
      set X := T (k ∘ₗ Z) with hX
      have Xt : X ∈ Tan C := Gen_le (T1 _)
      have uX : ∀ x, u (X x) = k (Z x) := fun x => LinearMap.congr_fun (T2 (k ∘ₗ Z)) x
      have m0 := (h.trace_zero (F.mid_tan h Xt) ?_).1
      · have : tr (Filt.mid a e Z X) = tr X := by
          simp only [tr, Filt.mid, map_add]
          rw [LinearMap.trace_mul_comm, LinearMap.trace_mul_comm ℝ (Z * X), LinearMap.trace_mul_comm ℝ (Q a e Z * X),
            ← mul_assoc, ← mul_assoc, ← mul_assoc, F.PP, F.ZZm, F.QQ, ← map_add, ← map_add, ← add_mul, ← add_mul,
            ← Filt.one, one_mul]
        rw [← this]; exact m0
      · refine h.ext (Y := 0) fun x hx => ?_
        have q1 : e (X (Q a e Z x)) = 0 := Xt _ (F.Q_mem h hx) e F.te (F.eQ x)
        have q2 : Z (Q a e Z x) = 0 := F.Z0 _ (F.Q_mem h hx) (F.eQ x)
        have : Filt.mid a e Z X x = e (X (e x • a)) • a + Z (X (Z x)) + Q a e Z (X (Q a e Z x)) := rfl
        rw [LinearMap.comp_apply, this, map_add, map_add, F.uZ h, F.uQ h, q1, uX, q2]
        have q3 : e (X a) = 0 := by rw [F.eYa Xt, uX, F.Za, map_zero]
        simp [q3]
    rw [hβ, Te, e1, map_add, map_smul, map_smul, Te]
    simp only [tr, map_add, map_smul, smul_eq_mul] at *
    rw [z]; ring

/-- linear bijections that map the cone onto itself -/
def Aut (C : Set V) (B : V ≃ₗ[ℝ] V) : Prop := ∀ x, B x ∈ C ↔ x ∈ C

/-- the statement "self-dual for a positive definite symmetric form" -/
def SelfDual (C : Set V) : Prop := ∃ γ : V →ₗ[ℝ] V →ₗ[ℝ] ℝ, (∀ x y, γ x y = γ y x) ∧
  (∀ x, x ≠ 0 → 0 < γ x x) ∧ ∀ x, x ∈ C ↔ ∀ y ∈ C, 0 ≤ γ x y

/-- any two inner points are joined by a symmetry of the cone -/
def Homogeneous (C : Set V) : Prop := ∀ x ∈ interior C, ∀ y ∈ interior C, ∃ B : V ≃ₗ[ℝ] V, Aut C B ∧ B x = y

/-- (f): every average that is positive at its states is reached from u by a symmetry -/
lemma reach (h : Carrier C u) {κ : Type} [Fintype κ] {a : κ → V} {e : κ → V →ₗ[ℝ] ℝ}
    {Z : κ → Module.End ℝ V} (F : Frame C u a e Z) (hu : ∑ i, e i = u) (l : κ → ℝ) (hl : ∀ i, 0 < l i) :
    ∃ B : V ≃ₗ[ℝ] V, Aut C B ∧ u ∘ₗ B.toLinearMap = ∑ i, l i • e i := by
  classical
  suffices H : ∀ s : Finset κ, ∃ B : V ≃ₗ[ℝ] V, Aut C B ∧
      u ∘ₗ B.toLinearMap = ∑ i, (if i ∈ s then l i else 1) • e i by
    simpa using H Finset.univ
  intro s
  induction s using Finset.induction with
  | empty => exact ⟨LinearEquiv.refl ℝ V, fun x => Iff.rfl, by simp [hu]⟩
  | insert j s hj ih =>
    obtain ⟨B, hB, uB⟩ := ih
    have G := F.filt j
    have sp : 0 < √(l j) := Real.sqrt_pos.2 (hl j)
    let D : V ≃ₗ[ℝ] V := LinearEquiv.ofLinearMap (A (a j) (e j) (Z j) √(l j)) (A (a j) (e j) (Z j) (√(l j))⁻¹)
      (LinearMap.ext fun x => G.AA sp.ne' x)
      (LinearMap.ext fun x => by simpa using G.AA (inv_ne_zero sp.ne') x)
    have hD : Aut C D := by
      intro x
      refine ⟨fun hx => ?_, fun hx => G.flow _ sp x hx⟩
      have := G.flow _ (inv_pos.2 sp) _ hx
      have e2 : A (a j) (e j) (Z j) (√(l j))⁻¹ (D x) = x := D.symm_apply_apply x
      rwa [e2] at this
    refine ⟨D.trans B, fun x => (hB _).trans (hD x), ?_⟩
    have : u ∘ₗ (D.trans B).toLinearMap = (u ∘ₗ B.toLinearMap) ∘ₗ D.toLinearMap := rfl
    rw [this, uB]
    ext x
    rw [LinearMap.comp_apply, LinearMap.sum_apply, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    have Dx : D.toLinearMap x = A (a j) (e j) (Z j) √(l j) x := rfl
    simp only [LinearMap.smul_apply, smul_eq_mul, Dx]
    by_cases hij : i = j
    · subst hij
      simp only [hj, if_false, Finset.mem_insert_self, if_true, A_apply, map_add, map_sub, map_smul, G.ea, G.eZ,
        smul_eq_mul, Real.sq_sqrt (hl i).le]
      ring
    · have e0 := F.orth i j hij
      have ez := G.rem1 h (F.filt i).te e0 x
      simp [hij, e0, ez, Finset.mem_insert]

/-- **steps 4 and 5**: from the flows, C is self-dual and homogeneous -/
theorem selfdual_homogeneous (h : Carrier C u) (av : Avail C u) : SelfDual C ∧ Homogeneous C := by
  obtain ⟨β, sy, val⟩ := exists_form h av
  -- value at a frame
  have form : ∀ {κ : Type} [Fintype κ] {a : κ → V} {e : κ → V →ₗ[ℝ] ℝ} {Z : κ → Module.End ℝ V},
      Frame C u a e Z → ∃ c : κ → ℝ, (∀ i, 0 < c i) ∧ ∀ i k, β (e i) k = c i * k (a i) := by
    intro κ _ a e Z F
    choose c c0 hc using fun i => val _ _ _ (F.filt i)
    exact ⟨c, c0, hc⟩
  have pd : ∀ g, g ≠ 0 → 0 < β g g := by
    intro g g0
    obtain ⟨κ, _, a, e, Z, F, h1, _⟩ := spectral h av g
    obtain ⟨c, c0, hc⟩ := form F
    have e1 : β g g = ∑ i, c i * (g (a i)) ^ 2 := by
      have e0 : ∀ k, β g k = ∑ i, g (a i) * (c i * k (a i)) := by
        intro k
        conv_lhs => rw [h1]
        rw [map_sum, LinearMap.sum_apply]
        exact Finset.sum_congr rfl fun i _ => by rw [map_smul, LinearMap.smul_apply, hc, smul_eq_mul]
      rw [e0]; exact Finset.sum_congr rfl fun i _ => by ring
    obtain ⟨i, hi⟩ : ∃ i, g (a i) ≠ 0 := by
      by_contra hcon; push Not at hcon
      apply g0; rw [h1]; simp [hcon]
    rw [e1]
    refine Finset.sum_pos' (fun i _ => mul_nonneg (c0 i).le (sq_nonneg _)) ⟨i, Finset.mem_univ i, ?_⟩
    have := c0 i; positivity
  let ev := Module.evalEquiv ℝ V
  let Φ0 : (V →ₗ[ℝ] ℝ) →ₗ[ℝ] V := ev.symm.toLinearMap ∘ₗ β
  have hΦ0 : ∀ g k, k (Φ0 g) = β g k := by
    intro g k
    have : ev (Φ0 g) = β g := ev.apply_symm_apply _
    rw [← this]; rfl
  have inj : Function.Injective Φ0 := by
    rw [injective_iff_map_eq_zero]
    intro g hg
    by_contra g0
    have := pd g g0
    rw [← hΦ0, hg, map_zero] at this; exact lt_irrefl _ this
  let Φ : (V →ₗ[ℝ] ℝ) ≃ₗ[ℝ] V := LinearEquiv.ofInjectiveOfFinrankEq Φ0 inj Subspace.dual_finrank_eq
  have hΦ : ∀ g k, k (Φ g) = β g k := hΦ0
  -- tests go to starts
  have Φt : ∀ g, Test C g → Φ g ∈ C := by
    intro g hg
    obtain ⟨κ, _, a, e, Z, F, h1, _⟩ := spectral h av g
    obtain ⟨c, c0, hc⟩ := form F
    refine h.bipolar fun f hf => ?_
    rw [hΦ, h1, map_sum, LinearMap.sum_apply]
    refine Finset.sum_nonneg fun i _ => ?_
    rw [map_smul, LinearMap.smul_apply, hc, smul_eq_mul]
    exact mul_nonneg (hg _ (F.filt i).ha) (mul_nonneg (c0 i).le (hf _ (F.filt i).ha))
  -- starts come from tests
  have Ψt : ∀ x ∈ C, Test C (Φ.symm x) := by
    let D : Set V := {x | Test C (Φ.symm x)}
    have cD : IsClosed D := by
      have : D = ⋂ c ∈ C, {x | 0 ≤ (Φ.symm x) c} := by ext x; simp [D, Test]
      rw [this]
      refine isClosed_biInter fun c _ => isClosed_le continuous_const ?_
      exact ((LinearMap.applyₗ c) ∘ₗ Φ.symm.toLinearMap).continuous_of_finiteDimensional
    have vD : Convex ℝ D := by
      intro x hx y hy s t hs ht _ c hc
      have a1 := hx c hc; have a2 := hy c hc
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
      positivity
    have ext : (Base C u).extremePoints ℝ ⊆ D := by
      intro a ha
      obtain ⟨e, Z, F⟩ := av a ha
      obtain ⟨c, c0, hc⟩ := val _ _ _ F
      have : Φ (c⁻¹ • e) = a := by
        rw [← sub_eq_zero]
        refine h.sep fun f _ => ?_
        rw [map_sub, hΦ, map_smul, LinearMap.smul_apply, hc, smul_eq_mul, inv_mul_cancel_left₀ c0.ne', sub_self]
      change Test C (Φ.symm a)
      rw [← this, Φ.symm_apply_apply]
      intro x hx
      exact mul_nonneg (inv_pos.2 c0).le (F.te x hx)
    have bD : Base C u ⊆ D := by
      rw [← closure_convexHull_extremePoints h.base_compact h.base_convex]
      exact closure_minimal (convexHull_min ext vD) cD
    intro x hx
    by_cases x0 : x = 0
    · intro c _; simp [x0]
    · obtain ⟨a1, a2⟩ := h.scale hx x0
      have := bD a1
      rw [a2, map_smul]
      intro c hc
      exact mul_nonneg (h.pos x hx x0).le (this c hc)
  have iff : ∀ x, x ∈ C ↔ Test C (Φ.symm x) := fun x =>
    ⟨Ψt x, fun ht => by simpa using Φt _ ht⟩
  have γβ : ∀ x y, (Φ.symm y) x = β (Φ.symm x) (Φ.symm y) := by
    intro x y; rw [← hΦ, Φ.apply_symm_apply]
  have gpos : ∀ x, x ≠ 0 → 0 < (Φ.symm x) x := by
    intro x hx; rw [γβ]; exact pd _ (by simpa using hx)
  refine ⟨⟨LinearMap.flip Φ.symm.toLinearMap, fun x y => ?_, fun x hx => gpos x hx, fun x => ⟨fun hx y hy => Ψt y hy x hx,
    fun H => h.bipolar fun f hf => ?_⟩⟩, ?_⟩
  · change (Φ.symm y) x = (Φ.symm x) y
    rw [γβ, γβ, sy]
  · have := H _ (Φt f hf)
    change 0 ≤ (Φ.symm (Φ f)) x at this
    rwa [Φ.symm_apply_apply] at this
  -- homogeneous
  have H : ∀ x ∈ interior C, ∃ B : V ≃ₗ[ℝ] V, Aut C B ∧ B (Φ u) = x := by
    intro x hx
    have xpos : ∀ b ∈ C, b ≠ 0 → 0 < (Φ.symm x) b := by
      intro b hb b0
      obtain ⟨r, r0, hr⟩ : ∃ r : ℝ, 0 < r ∧ x - r • b ∈ C := by
        have t1 : Tendsto (fun r : ℝ => x - r • b) (𝓝[>] 0) (𝓝 x) := by
          have : Continuous fun r : ℝ => x - r • b := by fun_prop
          simpa using (this.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
        obtain ⟨r, hr, r0⟩ := ((t1.eventually (isOpen_interior.mem_nhds hx)).and self_mem_nhdsWithin).exists
        exact ⟨r, r0, interior_subset hr⟩
      have h1 := Ψt _ hr b hb
      have h2 := gpos b b0
      simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul] at h1
      have := mul_pos r0 h2
      linarith
    obtain ⟨κ, _, a, e, Z, F, h1, h2⟩ := spectral h av (Φ.symm x)
    obtain ⟨B, hB, uB⟩ := reach h F h2 (fun i => (Φ.symm x) (a i)) (fun i => xpos _ (F.filt i).ha
      (by rintro h0; have := (F.filt i).ua; rw [h0] at this; simp at this))
    rw [← h1] at uB
    let B' : (V →ₗ[ℝ] ℝ) ≃ₗ[ℝ] (V →ₗ[ℝ] ℝ) := B.symm.congrLeft ℝ ℝ
    have hB' : ∀ f y, B' f y = f (B y) := fun f y => rfl
    refine ⟨(Φ.symm.trans B').trans Φ, fun y => ?_, ?_⟩
    · rw [iff, iff]
      change Test C (Φ.symm (Φ (B' (Φ.symm y)))) ↔ _
      rw [Φ.symm_apply_apply]
      constructor
      · intro ht c hc
        have := ht (B.symm c) ((hB _).1 (by simpa using hc))
        rwa [hB', B.apply_symm_apply] at this
      · intro ht c hc
        rw [hB']; exact ht _ ((hB c).2 hc)
    · change Φ (B' (Φ.symm (Φ u))) = x
      rw [Φ.symm_apply_apply]
      have : B' u = Φ.symm x := by rw [← uB]; rfl
      rw [this, Φ.apply_symm_apply]
  intro x hx y hy
  obtain ⟨B, hB, bx⟩ := H x hx
  obtain ⟨D, hD, dy⟩ := H y hy
  refine ⟨B.symm.trans D, fun z => ?_, ?_⟩
  · refine (hD _).trans ?_
    have := hB (B.symm z)
    rw [B.apply_symm_apply] at this
    exact this.symm
  · rw [LinearEquiv.trans_apply, ← bx, B.symm_apply_apply, dy]

#print axioms selfdual_homogeneous
end
end L7
