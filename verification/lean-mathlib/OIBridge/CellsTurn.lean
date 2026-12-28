import OIBridge.CellsCell

/-! # Steps 2 and 3: the start state without a record, and the half turn -/

namespace OIBridge.Cells
namespace World
variable {W : World}

section
variable {X : W.Exact} {g : W.P ≃ₗ[ℝ] W.P} (hg : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _)
include hg X

/-- If the partner ends in the same sharp state `z` for `a` and for the opposite state, it ends in
`z` for every state of the cell, and the pair is a product afterwards. -/
theorem neutral (hU : W.Unlinked) {a w z : W.V} (ha : W.Sharp a) (hw : w ∈ W.K) (hz : W.Sharp z)
    (h1 : margR (g (W.prod a w)) = z) (h2 : margR (g (W.prod (X.opp a) w)) = z) (x : W.V) :
    g (W.prod x w) = W.prod (margL (g (W.prod x w))) z := by
  let p : W.V →ₗ[ℝ] W.V := margR ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip w
  have hp : ∀ x, p x = margR (g (W.prod x w)) := fun x => rfl
  have hpK : ∀ x ∈ W.K, p x ∈ W.K := fun x hx =>
    W.condL_one_mem ((hg _).2 (W.prod_mem hx hw))
  have hc : (W.val (X.e z) ∘ₗ p) X.c = 1 := by
    have e : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by module
    have pa : (W.val (X.e z) ∘ₗ p) a = 1 := (congrArg _ ((hp a).trans h1)).trans (X.yes hz)
    have pb : (W.val (X.e z) ∘ₗ p) (X.opp a) = 1 :=
      (congrArg _ ((hp _).trans h2)).trans (X.yes hz)
    rw [e, map_add, map_smul, map_smul, pa, pb]
    norm_num
  have hone : ∀ x ∈ W.K, p x = z := fun x hx =>
    X.yes_only hz _ (hpK x hx)
      (Exact.eq_one_of_c (X := X) (φ := W.val (X.e z) ∘ₗ p) (fun y hy => val_le_one _ (hpK y hy)) hc hx)
  have key : g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip w =
      (W.prod (s := W.cell) (t := W.cell)).flip z ∘ₗ margL ∘ₗ g.toLinearMap ∘ₗ
        (W.prod (s := W.cell) (t := W.cell)).flip w := by
    refine ext_states fun x hx => ?_
    obtain ⟨σ, hσ, h3⟩ := hU.right ((hg _).2 (W.prod_mem hx hw)) hz (hone x hx)
    simp only [LinearMap.comp_apply, LinearMap.flip_apply, LinearEquiv.coe_coe]
    rw [h3, margL_prod _ hz.1]
  simpa using LinearMap.congr_fun key x

end

/-- the state of the cell after a record whose answer is forgotten -/
noncomputable def D (X : W.Exact) (a : W.V) : W.V →ₗ[ℝ] W.V :=
  (W.val (X.e a)).smulRight a + (W.val (W.compl (X.e a))).smulRight (X.opp a)

namespace Record
variable {X : W.Exact} {a : W.V} (G : Record X a) (ha : W.Sharp a) (hU : W.Unlinked)
include ha hU

theorem Ua_eq (y) : G.Ua ha hU y = margR (G.g (W.prod a y)) := rfl
theorem Ub_eq (y) : G.Ub ha hU y = margR (G.g (W.prod (X.opp a) y)) := rfl

theorem z_eq : G.Ua ha hU G.w = G.z := rfl
theorem z_eq' : G.Ub ha hU G.w = G.z := G.none.symm

theorem z_sharp : W.Sharp G.z := by
  rw [← G.z_eq ha hU]; exact Exact.sym_sharp (X := X) _ (G.Ua_mem ha hU) G.w_sharp

theorem opp_w_a : G.Ua ha hU (X.opp G.w) = X.opp G.z := by
  rw [Exact.sym_opp _ (G.Ua_mem ha hU), z_eq]
theorem opp_w_b : G.Ub ha hU (X.opp G.w) = X.opp G.z := by
  rw [Exact.sym_opp _ (G.Ub_mem ha hU), z_eq']

theorem g_w (x : W.V) : G.g (W.prod x G.w) = W.prod (G.fwd G.w x) G.z :=
  neutral (X := X) G.g_mem hU ha G.w_sharp.1 (G.z_sharp ha hU) rfl G.none.symm x

theorem g_w' (x : W.V) : G.g (W.prod x (X.opp G.w)) = W.prod (G.fwd (X.opp G.w) x) (X.opp G.z) :=
  neutral (X := X) G.g_mem hU ha (X.opp_sharp G.w_sharp).1 (X.opp_sharp (G.z_sharp ha hU))
    (G.opp_w_a ha hU) (G.opp_w_b ha hU) x

theorem g_symm_z (x : W.V) : G.g.symm (W.prod x G.z) = W.prod (G.bwd G.z x) G.w := by
  refine neutral (X := X) (g := G.g.symm) G.symm_mem hU ha (G.z_sharp ha hU).1 G.w_sharp ?_ ?_ x
  · have := G.g_a ha hU G.w
    rw [z_eq] at this
    rw [← this, LinearEquiv.symm_apply_apply, margR_prod ha.1]
  · have := G.g_b ha hU G.w
    rw [z_eq'] at this
    rw [← this, LinearEquiv.symm_apply_apply, margR_prod (X.opp_sharp ha).1]

theorem fwd_bwd (x : W.V) : G.fwd G.w (G.bwd G.z x) = x := by
  have h1 := G.g_symm_z ha hU x
  have h2 := G.g_w ha hU (G.bwd G.z x)
  rw [← h1, LinearEquiv.apply_symm_apply] at h2
  have := congrArg margL h2
  rwa [margL_prod _ (G.z_sharp ha hU).1, margL_prod _ (G.z_sharp ha hU).1, eq_comm] at this

/-- the reading of the partner also works from the opposite start state, with the answers exchanged -/
theorem f_values : W.val G.f (G.Ua ha hU G.r) = 1 ∧ W.val G.f (G.Ub ha hU G.r) = 0 ∧
    W.val (W.compl G.f) (G.Ua ha hU (X.opp G.r)) = 1 ∧
    W.val (W.compl G.f) (G.Ub ha hU (X.opp G.r)) = 0 := by
  have h1 : W.val G.f (G.Ua ha hU G.r) = 1 := G.rec_yes
  have h0 : W.val G.f (G.Ub ha hU G.r) = 0 := G.rec_no
  have ma : X.opp (G.Ua ha hU G.r) ∈ W.K := Exact.opp_mem ((G.Ua_mem ha hU _).2 G.r_sharp.1)
  have mb : X.opp (G.Ub ha hU G.r) ∈ W.K := Exact.opp_mem ((G.Ub_mem ha hU _).2 G.r_sharp.1)
  have p1 := W.val_nonneg G.f ma
  have p2 := val_le_one G.f mb
  simp only [map_sub, map_smul, smul_eq_mul, h1, h0] at p1 p2
  refine ⟨h1, h0, ?_, ?_⟩
  · rw [Exact.sym_opp _ (G.Ua_mem ha hU), W.val_compl, LinearMap.sub_apply, W.Ω_unit ma]
    simp only [map_sub, map_smul, smul_eq_mul, h1]; linarith
  · rw [Exact.sym_opp _ (G.Ub_mem ha hU), W.val_compl, LinearMap.sub_apply, W.Ω_unit mb]
    simp only [map_sub, map_smul, smul_eq_mul, h0]; linarith

/-- Step 3: after a perfect record, each answer leaves the cell in the sharp state it names. -/
theorem record_branches {y : W.V} (hy : y ∈ W.K) (f : W.Read W.cell)
    (h1 : W.val f (G.Ua ha hU y) = 1) (h0 : W.val f (G.Ub ha hU y) = 0) (x : W.V) :
    W.condR f (G.g (W.prod x y)) = W.val (X.e a) x • a ∧
    W.condR (W.compl f) (G.g (W.prod x y)) = W.val (W.compl (X.e a)) x • X.opp a := by
  let T : W.V →ₗ[ℝ] W.P := G.g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y
  have hT : ∀ x, T x = G.g (W.prod x y) := fun _ => rfl
  have hTm : ∀ x ∈ W.K, T x ∈ W.Ω _ := fun x hx => (G.g_mem _).2 (W.prod_mem hx hy)
  -- the probability that the two answers disagree
  let q : W.V →ₗ[ℝ] ℝ := W.val (X.e a) ∘ₗ W.condR (W.compl f) ∘ₗ T +
    W.val (W.compl (X.e a)) ∘ₗ W.condR f ∘ₗ T
  have hq : ∀ x, q x = W.val (X.e a) (W.condR (W.compl f) (T x)) +
    W.val (W.compl (X.e a)) (W.condR f (T x)) := fun _ => rfl
  have n1 : ∀ x ∈ W.K, 0 ≤ W.val (X.e a) (W.condR (W.compl f) (T x)) := fun x hx => by
    obtain ⟨p, hp, k, hk, e⟩ := W.condR_mem (W.compl f) (hTm x hx)
    rw [e, map_smul]; exact mul_nonneg hp (W.val_nonneg _ hk)
  have n2 : ∀ x ∈ W.K, 0 ≤ W.val (W.compl (X.e a)) (W.condR f (T x)) := fun x hx => by
    obtain ⟨p, hp, k, hk, e⟩ := W.condR_mem f (hTm x hx)
    rw [e, map_smul]; exact mul_nonneg hp (W.val_nonneg _ hk)
  have hsa := X.opp_sharp ha
  have qa : q a = 0 := by
    rw [hq, hT, G.g_a ha hU, W.condR_prod, W.condR_prod, W.val_compl, LinearMap.sub_apply, h1,
      W.Ω_unit ((G.Ua_mem ha hU _).2 hy), W.val_compl]
    simp [X.yes ha, W.Ω_unit ha.1]
  have qb : q (X.opp a) = 0 := by
    rw [hq, hT, G.g_b ha hU, W.condR_prod, W.condR_prod, h0, map_smul,
      show W.val (X.e a) (X.opp a) = 0 from X.no ha]
    simp
  have qc : q X.c = 0 := by
    have e : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by module
    rw [e, map_add, map_smul, map_smul, qa, qb]; simp
  have q0 : ∀ x ∈ W.K, q x = 0 := fun x hx =>
    Exact.eq_zero_of_c (X := X) (fun y hy => by rw [hq]; exact add_nonneg (n1 y hy) (n2 y hy)) qc hx
  have sum : ∀ x ∈ W.K, W.val (X.e a) (W.condR (W.compl f) (T x)) +
      W.val (X.e a) (W.condR f (T x)) = W.val (X.e a) x := fun x hx => by
    rw [W.condR_compl, map_sub, sub_add_cancel, hT, G.keeps _ (W.prod_mem hx hy)]
    exact congrArg _ (margL_prod x hy)
  have sumu : ∀ x ∈ W.K, W.u _ (W.condR (W.compl f) (T x)) + W.u _ (W.condR f (T x)) = 1 :=
    fun x hx => by
      rw [W.condR_compl, map_sub, sub_add_cancel, W.Ω_unit (W.condR_one_mem (hTm x hx))]
  have main : ∀ x ∈ W.K, W.condR f (T x) = W.val (X.e a) x • a ∧
      W.condR (W.compl f) (T x) = W.val (W.compl (X.e a)) x • X.opp a := fun x hx => by
    have z1 : W.val (X.e a) (W.condR (W.compl f) (T x)) = 0 := by
      have := q0 x hx; rw [hq] at this; linarith [n1 x hx, n2 x hx]
    have z2 : W.val (W.compl (X.e a)) (W.condR f (T x)) = 0 := by
      have := q0 x hx; rw [hq] at this; linarith [n1 x hx, n2 x hx]
    have s1 := sum x hx
    have s2 := sumu x hx
    rw [z1, zero_add] at s1
    rw [W.val_compl, LinearMap.sub_apply, s1] at z2
    constructor
    · obtain ⟨p, hp, k, hk, e⟩ := W.condR_mem f (hTm x hx)
      rw [e, map_smul, W.Ω_unit hk, smul_eq_mul, mul_one] at z2
      rw [e, map_smul, smul_eq_mul] at s1
      by_cases h : p = 0
      · subst h; rw [e]; simp only [zero_mul] at s1; simp [← s1]
      · have : W.val (X.e a) k = 1 := by
          have : p * W.val (X.e a) k = p * 1 := by linarith
          exact mul_left_cancel₀ h this
        rw [e, X.yes_only ha k hk this, ← s1, this, mul_one]
    · obtain ⟨p, hp, k, hk, e⟩ := W.condR_mem (W.compl f) (hTm x hx)
      have hpe : p = W.val (W.compl (X.e a)) x := by
        rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hx]
        rw [e, map_smul, W.Ω_unit hk, smul_eq_mul, mul_one] at s2
        linarith
      rw [e, map_smul, smul_eq_mul] at z1
      rw [e, ← hpe]
      rcases mul_eq_zero.1 z1 with h | h
      · simp [h]
      · rw [X.no_only ha k hk h]
  constructor
  · have : W.condR f ∘ₗ T = (W.val (X.e a)).smulRight a :=
      ext_states fun x hx => by simpa using (main x hx).1
    exact LinearMap.congr_fun this x
  · have : W.condR (W.compl f) ∘ₗ T = (W.val (W.compl (X.e a))).smulRight (X.opp a) :=
      ext_states fun x hx => by simpa using (main x hx).2
    exact LinearMap.congr_fun this x

theorem fwd_eq_D {y : W.V} (hy : y ∈ W.K) (f : W.Read W.cell)
    (h1 : W.val f (G.Ua ha hU y) = 1) (h0 : W.val f (G.Ub ha hU y) = 0) : G.fwd y = D X a := by
  ext x
  obtain ⟨e1, e2⟩ := G.record_branches ha hU hy f h1 h0 x
  rw [W.condR_compl, e1, sub_eq_iff_eq_add] at e2
  change W.condR (W.one _) (G.g (W.prod x y)) = _
  rw [e2]; simp [D, add_comm]

theorem fwd_add (x : W.V) : G.fwd G.w x + G.fwd (X.opp G.w) x = (2 : ℝ) • D X a x := by
  obtain ⟨v1, v2, v3, v4⟩ := G.f_values ha hU
  have h1 := LinearMap.congr_fun (G.fwd_eq_D ha hU G.r_sharp.1 G.f v1 v2) x
  have h2 := LinearMap.congr_fun (G.fwd_eq_D ha hU (X.opp_sharp G.r_sharp).1 (W.compl G.f) v3 v4) x
  have lin : ∀ y, G.fwd y x + G.fwd (X.opp y) x = (2 : ℝ) • G.fwd X.c x := fun y => by
    simp only [fwd, LinearMap.comp_apply, LinearMap.flip_apply, LinearEquiv.coe_coe]
    rw [← map_add, ← map_add, ← map_add, ← map_smul, ← map_smul, ← map_smul]
    congr 3; module
  rw [lin, ← lin G.r, h1, h2]; module

theorem D_bwd (x : W.V) : D X a (G.bwd G.z x) = D X a x := by
  have hz := (G.z_sharp ha hU).1
  have h1 : W.val (X.e a) ∘ₗ G.bwd G.z = W.val (X.e a) := ext_states fun x hx => by
    have := G.keeps_symm (W.prod_mem hx hz)
    rw [margL_prod _ hz] at this; exact this
  have h2 : W.u _ ∘ₗ G.bwd G.z = W.u _ := ext_states fun x hx => by
    have : G.bwd G.z x ∈ W.K := W.condR_one_mem ((G.symm_mem _).2 (W.prod_mem hx hz))
    rw [LinearMap.comp_apply, W.Ω_unit this, W.Ω_unit hx]
  have h1' := LinearMap.congr_fun h1 x
  have h2' := LinearMap.congr_fun h2 x
  simp only [LinearMap.comp_apply] at h1' h2'
  simp [D, W.val_compl, h1', h2']

/-- Step 3: the half turn, built from two contacts, is twice the forgotten record minus nothing. -/
theorem turn_eq (x : W.V) : G.turn x = (2 : ℝ) • D X a x - x := by
  have h := G.fwd_add ha hU (G.bwd G.z x)
  rw [G.fwd_bwd ha hU, G.D_bwd ha hU] at h
  change G.fwd (X.opp G.w) (G.bwd G.z x) = _
  rw [← h]; abel

end Record
end World
end OIBridge.Cells
