import OIBridge.CellsRound

/-! # Step 6: a cell linked to anything hides nothing -/

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}

/-- the contact run backwards, as a contact -/
def Contact.inv (C : W.Contact) : W.Contact where
  g := C.g.symm
  g_mem x := by rw [← C.g_mem]; simp
  ext R := (C.ext R).symm
  ext_mem R x := by rw [← C.ext_mem]; simp
  natural R r hr z := by
    rw [LinearEquiv.eq_symm_apply, ← C.natural R r hr, LinearEquiv.apply_symm_apply]

namespace Contact
variable (C : W.Contact) (R : W.Sys)

/-- cell, rest and partner after the contact, the partner started in `y` -/
noncomputable def after (y : W.V) : W.E (W.comp W.cell R) →ₗ[ℝ] W.E (W.comp (W.comp W.cell R) W.cell) :=
  W.mid.symm.toLinearMap ∘ₗ (C.ext R).toLinearMap ∘ₗ W.mid.toLinearMap ∘ₗ
    (W.prod (s := W.comp W.cell R) (t := W.cell)).flip y

variable {R}

theorem after_mem {y : W.V} (hy : y ∈ W.K) {h} (hh : h ∈ W.Ω _) : C.after R y h ∈ W.Ω _ := by
  rw [← W.mid_mem]
  simp only [after, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply,
    LinearMap.flip_apply]
  rw [C.ext_mem, W.mid_mem]; exact W.prod_mem hh hy

/-- Principle 5 at work: given results on the rest `R` and on the partner, only the state of the
cell given the result on `R` counts. -/
theorem after_cond (y : W.V) (h) {r : W.Read R} (hr : W.Local r) (q : W.Read W.cell) :
    W.condR r (W.condR q (C.after R y h)) = W.condR q (C.g (W.prod (W.condR r h) y)) := by
  rw [← W.mid_cond]
  simp only [after, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply,
    LinearMap.flip_apply]
  rw [C.natural R r hr, W.mid_prod]

theorem after_margR (y : W.V) (h) :
    margR (C.after R y h) = margR (C.g (W.prod (margL h) y)) := by
  rw [margR, W.mid_marg]
  simp only [after, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply,
    LinearMap.flip_apply]
  rw [C.natural R _ (.one R), W.mid_prod]

/-- If the partner always ends in the sharp state `z`, it is linked to nothing afterwards. -/
theorem after_neutral (hU : W.Unlinked) {w z : W.V} (hw : w ∈ W.K) (hz : W.Sharp z)
    (hC : ∀ x ∈ W.K, margR (C.g (W.prod x w)) = z) (h) :
    C.after R w h = W.prod (margL (C.after R w h)) z := by
  have : C.after R w = (W.prod (s := W.comp W.cell R) (t := W.cell)).flip z ∘ₗ margL ∘ₗ
      C.after R w := by
    refine ext_states fun h hh => ?_
    have h1 := C.after_mem hw hh
    have h2 := hU.right h1 hz ((C.after_margR w h).trans (hC _ (W.condR_one_mem hh)))
    obtain ⟨σ, -, h3⟩ := h2
    simp only [LinearMap.comp_apply, LinearMap.flip_apply]
    rw [h3, margL_prod _ hz.1]
  exact LinearMap.congr_fun this h

end Contact

namespace Record
variable {X : W.Exact} {a : W.V} (G : Record X a) (ha : W.Sharp a) (hU : W.Unlinked) {R : W.Sys}

theorem fwdR_eq (y : W.V) (h) : G.fwdR R y h = margL (G.after R y h) := rfl
theorem bwdR_eq (y : W.V) (h) : G.bwdR R y h = margL (G.inv.after R y h) := rfl

include hU

include ha in
theorem fwdR_bwdR (h : W.E (W.comp W.cell R)) : G.fwdR R G.w (G.bwdR R G.z h) = h := by
  have hz := G.z_sharp ha hU
  have hB : ∀ x ∈ W.K, G.bwd G.z x ∈ W.K := fun x hx =>
    W.condR_one_mem ((G.symm_mem _).2 (W.prod_mem hx hz.1))
  have hF : ∀ x ∈ W.K, G.fwd G.w x ∈ W.K := fun x hx =>
    W.condR_one_mem ((G.g_mem _).2 (W.prod_mem hx G.w_sharp.1))
  have h1 := G.inv.after_neutral hU hz.1 G.w_sharp (fun x hx => by
    change margR (G.g.symm (W.prod x G.z)) = _
    rw [G.g_symm_z ha hU, margR_prod (hB x hx)]) h
  have h2 := G.toContact.after_neutral hU G.w_sharp.1 hz (fun x hx => by
    rw [G.g_w ha hU, margR_prod (hF x hx)]) (G.bwdR R G.z h)
  rw [← bwdR_eq] at h1
  rw [← fwdR_eq] at h2
  have h3 : G.after R G.w (G.bwdR R G.z h) = W.prod h G.z := by
    change W.mid.symm (G.ext R (W.mid (W.prod (G.bwdR R G.z h) G.w))) = _
    rw [← h1]
    change W.mid.symm (G.ext R (W.mid (W.mid.symm ((G.ext R).symm (W.mid (W.prod h G.z)))))) = _
    simp
  rw [h3] at h2
  have := congrArg margL h2
  rwa [margL_prod _ hz.1, margL_prod _ hz.1, eq_comm] at this

/-- After a perfect record, each answer leaves the cell linked to nothing. -/
theorem after_branch {y : W.V} (hy : y ∈ W.K) (q : W.Read W.cell) {b : W.V} (hb : W.Sharp b)
    (φ : W.V →ₗ[ℝ] ℝ) (hq : ∀ x, W.condR q (G.g (W.prod x y)) = φ x • b) (h) :
    W.condR q (G.after R y h) = W.prod b (margR (W.condR q (G.after R y h))) := by
  have : W.condR q ∘ₗ G.after R y = W.prod b ∘ₗ margR ∘ₗ W.condR q ∘ₗ G.after R y := by
    refine ext_states fun h hh => ?_
    obtain ⟨p, hp, σ, hσ, e⟩ := W.condR_mem q (G.toContact.after_mem hy hh)
    have h1 := G.toContact.after_cond y h (.one R) q
    rw [hq, e, map_smul] at h1
    have h2 := congrArg (W.u _) h1
    rw [map_smul, map_smul, W.Ω_unit hb.1, W.Ω_unit (W.condR_one_mem hσ)] at h2
    simp only [LinearMap.comp_apply]
    rw [e]
    by_cases hp0 : p = 0
    · simp [hp0]
    have h3 : margL σ = b := by
      have h2' : p = φ (W.condR (W.one R) h) := by simpa using h2
      rw [← h2'] at h1
      exact smul_right_injective _ hp0 h1
    obtain ⟨ρ, -, h4⟩ := hU.left hσ hb h3
    rw [map_smul, h4, margR_prod hb.1, map_smul]
  exact LinearMap.congr_fun this h

include ha
variable (hsep : ∀ y : W.E R, (∀ r, W.Local r → W.val r y = 0) → y = 0)
include hsep

theorem fwdR_zero {y : W.V} (hy : y ∈ W.K) (f : W.Read W.cell)
    (h1 : W.val f (G.Ua ha hU y) = 1) (h0 : W.val f (G.Ub ha hU y) = 0)
    {h : W.E (W.comp W.cell R)} (hh : ∀ r, W.Local r → W.condR r h = 0) : G.fwdR R y h = 0 := by
  have branch : ∀ (q : W.Read W.cell) {b : W.V} (_ : W.Sharp b) (φ : W.V →ₗ[ℝ] ℝ)
      (_ : ∀ x, W.condR q (G.g (W.prod x y)) = φ x • b), W.condR q (G.after R y h) = 0 := by
    intro q b hb φ hq
    have e := G.after_branch hU hy q hb φ hq h
    have hρ : margR (W.condR q (G.after R y h)) = 0 := by
      refine hsep _ fun r hr => ?_
      have h2 := G.toContact.after_cond y h hr q
      rw [hh r hr, map_zero, LinearMap.zero_apply, map_zero, map_zero, e, W.condR_prod] at h2
      have h3 := congrArg (W.u _) h2
      rwa [map_smul, W.Ω_unit hb.1, map_zero, smul_eq_mul, mul_one] at h3
    rw [e, hρ, map_zero]
  have b1 := branch f ha _ fun x => (G.record_branches ha hU hy f h1 h0 x).1
  have b2 := branch (W.compl f) (X.opp_sharp ha) _ fun x => (G.record_branches ha hU hy f h1 h0 x).2
  rw [W.condR_compl, b1, sub_zero] at b2
  exact b2

/-- **Step 6, first half.** A half turn of the cell reverses everything hidden. -/
theorem turnR_hidden {h : W.E (W.comp W.cell R)} (hh : ∀ r, W.Local r → W.condR r h = 0) :
    G.turnR R h = -h := by
  have hh' : ∀ r, W.Local r → W.condR r (G.bwdR R G.z h) = 0 := fun r hr => by
    have := G.inv.after_cond G.z h hr (W.one _)
    rw [hh r hr, map_zero, LinearMap.zero_apply, map_zero, map_zero] at this
    exact this
  obtain ⟨v1, v2, v3, v4⟩ := G.f_values ha hU
  have z1 := G.fwdR_zero ha hU hsep G.r_sharp.1 G.f v1 v2 hh'
  have z2 := G.fwdR_zero ha hU hsep (X.opp_sharp G.r_sharp).1 (W.compl G.f) v3 v4 hh'
  have lin : ∀ y, G.fwdR R y (G.bwdR R G.z h) + G.fwdR R (X.opp y) (G.bwdR R G.z h) =
      (2 : ℝ) • G.fwdR R X.c (G.bwdR R G.z h) := fun y => by
    simp only [fwdR, LinearMap.comp_apply, LinearMap.flip_apply, LinearEquiv.coe_coe]
    rw [← map_add, ← map_add, ← map_add, ← map_add, ← map_add, ← map_smul, ← map_smul,
      ← map_smul, ← map_smul, ← map_smul]
    congr 5; module
  have h1 := lin G.w
  rw [← lin G.r, z1, z2, G.fwdR_bwdR ha hU, add_zero] at h1
  change G.fwdR R (X.opp G.w) (G.bwdR R G.z h) = _
  exact eq_neg_of_add_eq_zero_right h1

end Record

/-- a sharp state in each direction of length one -/
theorem sharp_of_norm (X : W.Exact) {n : ℕ} (Ψ : W.V0 ≃ₗ[ℝ] EuclideanSpace ℝ (Fin n))
    (hB : X.B = {x | ‖Ψ x‖ ≤ 1}) {v : W.V0} (hv : ‖Ψ v‖ = 1) : W.Sharp (X.c + (v : W.V)) := by
  have h1 : v ∈ X.B := by rw [hB]; exact hv.le
  refine ⟨h1, mem_frontier_of_stop h1 (Exact.c_mem (X := X)) fun ε hε hin => ?_⟩
  have h2 : (1 + ε) • v ∈ X.B := by
    change X.c + (((1 + ε) • v : W.V0) : W.V) ∈ W.K
    convert hin using 1; push_cast; module
  rw [hB, Set.mem_ofPred_eq, map_smul, norm_smul, hv, Real.norm_of_nonneg (by positivity)] at h2
  linarith

/-- In the coordinates of step 4 the half turn about `v` is the ordinary half turn. -/
theorem turn_coord (X : W.Exact) (hU : W.Unlinked) {n : ℕ}
    (Ψ : W.V0 ≃ₗ[ℝ] EuclideanSpace ℝ (Fin n))
    (hiso : ∀ T : W.V0 ≃ₗ[ℝ] W.V0, T '' X.B = X.B → ∀ x, ‖Ψ (T x)‖ = ‖Ψ x‖) {v : W.V0}
    (hv : ‖Ψ v‖ = 1) (hs : W.Sharp (X.c + (v : W.V))) (G : Record X (X.c + (v : W.V))) (x : W.V0) :
    G.turn (x : W.V) = (((2 * inner ℝ (Ψ x) (Ψ v)) • v - x : W.V0) : W.V) := by
  have hax : (⟨X.c + (v : W.V) - X.c, Exact.ax_mem (X := X) hs⟩ : W.V0) = v := by
    apply Subtype.ext; simp
  have h1 := G.turn0_eq hs hU x
  have h2 := G.turn0_ax hs hU
  rw [hax] at h1 h2
  have e := hiso (G.turnE hs hU) (G.turnE_B hs hU)
  have h3 : inner ℝ (Ψ (G.turn0 hs hU x)) (Ψ (G.turn0 hs hU v)) = inner ℝ (Ψ x) (Ψ v) := by
    have e' : ∀ x, ‖Ψ (G.turn0 hs hU x)‖ = ‖Ψ x‖ := e
    rw [real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two,
      real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two,
      ← map_add, ← map_add, e', e', ← map_add, e']
  rw [h2, h1, map_sub, map_smul, inner_sub_left, real_inner_smul_left, real_inner_self_eq_norm_sq,
    hv] at h3
  rw [← G.turn0_coe hs hU, h1]
  congr 2; congr 1; linarith

/-- **Step 6.** For an odd number of parameters nothing is hidden: if the readings of `R` that are
made of one-cell readings fix the states of `R`, then with the readings of the cell they fix the
states of the cell and `R` together. -/
theorem nothing_hidden (Q : W.Principles) (hodd : Odd (finrank ℝ W.V0)) {R : W.Sys}
    (hsep : ∀ y : W.E R, (∀ r, W.Local r → W.val r y = 0) → y = 0)
    (h : W.E (W.comp W.cell R)) (hh : ∀ r, W.Local r → W.condR r h = 0) : h = 0 := by
  obtain ⟨d, hd, Ψ, hB, hiso⟩ : ∃ d, Odd d ∧ ∃ Ψ : W.V0 ≃ₗ[ℝ] EuclideanSpace ℝ (Fin d),
      Q.X.B = {x | ‖Ψ x‖ ≤ 1} ∧
      ∀ T : W.V0 ≃ₗ[ℝ] W.V0, T '' Q.X.B = Q.X.B → ∀ x, ‖Ψ (T x)‖ = ‖Ψ x‖ :=
    ⟨_, hodd, cell_ball Q.X (fun ha => Q.G ha) Q.unlinked⟩
  let b : Fin d → W.V0 := fun i => Ψ.symm (EuclideanSpace.single i 1)
  have hb : ∀ i, Ψ (b i) = EuclideanSpace.single i 1 := fun i => by simp [b]
  have hn : ∀ i, ‖Ψ (b i)‖ = 1 := fun i => by rw [hb]; simp
  have hs : ∀ i, W.Sharp (Q.X.c + (b i : W.V)) := fun i => sharp_of_norm Q.X Ψ hB (hn i)
  let p : Fin d → {a // W.Sharp a} := fun i => ⟨_, hs i⟩
  -- on a free cell each axis comes back with the sign of the other axes
  have onb : ∀ i j, (Q.G (hs i)).turn (b j : W.V) = (if i = j then (1 : ℝ) else -1) • (b j : W.V) := by
    intro i j
    rw [turn_coord Q.X Q.unlinked Ψ hiso (hn i) (hs i), hb, hb]
    by_cases hij : i = j
    · subst hij; simp only [EuclideanSpace.inner_single_left, if_true]; simp; module
    · simp [hij, Ne.symm hij, EuclideanSpace.inner_single_left]
  have listc : ∀ l : List (Fin d), ((l.map p).map fun a => (Q.G a.2).turn).prod Q.X.c = Q.X.c := by
    intro l
    induction l with
    | nil => simp
    | cons i l ih =>
      simp only [List.map_cons, List.prod_cons, Module.End.mul_apply] at ih ⊢
      rw [ih]; exact (Q.G (hs i)).turn_c (hs i) Q.unlinked
  have listb : ∀ (l : List (Fin d)) j, ((l.map p).map fun a => (Q.G a.2).turn).prod (b j : W.V) =
      (l.map fun i => if i = j then (1 : ℝ) else -1).prod • (b j : W.V) := by
    intro l j
    induction l with
    | nil => simp
    | cons i l ih =>
      simp only [List.map_cons, List.prod_cons, Module.End.mul_apply] at ih ⊢
      rw [ih, map_smul]
      have := onb i j
      change _ • (Q.G (hs i)).turn (b j : W.V) = _
      rw [this, smul_smul, mul_comm]
  have sign : ∀ j : Fin d, ((List.finRange d).map fun i => if i = j then (1 : ℝ) else -1).prod = 1 := by
    intro j
    rw [← Fin.prod_univ_def]
    have h1 : (∏ i : Fin d, if i = j then (1 : ℝ) else -1) * (∏ i : Fin d, if i = j then (-1 : ℝ) else 1) =
        (-1) ^ d := by
      rw [← Finset.prod_mul_distrib, ← Fin.prod_const]
      refine Finset.prod_congr rfl fun i _ => ?_
      split_ifs <;> norm_num
    rw [Finset.prod_ite_eq', hd.neg_one_pow] at h1
    simp at h1; linarith
  have free : (((List.finRange d).map p).map fun a => (Q.G a.2).turn).prod = 1 := by
    set T := (((List.finRange d).map p).map fun a => (Q.G a.2).turn).prod with hT
    have hbasis : ∀ v : W.V0, T (v : W.V) = v := by
      have : T ∘ₗ W.V0.subtype ∘ₗ Ψ.symm.toLinearMap = W.V0.subtype ∘ₗ Ψ.symm.toLinearMap := by
        refine (EuclideanSpace.basisFun (Fin d) ℝ).toBasis.ext fun j => ?_
        have h1 := listb (List.finRange d) j
        rw [sign j, one_smul] at h1
        simp only [LinearMap.comp_apply, OrthonormalBasis.coe_toBasis, EuclideanSpace.basisFun_apply]
        exact h1
      intro v
      have h1 := LinearMap.congr_fun this (Ψ v)
      simpa using h1
    ext x
    have hx : x = W.u _ x • Q.X.c + (Q.X.dir x : W.V) := by rw [Q.X.dir_coe]; abel
    rw [hx, map_add, map_smul, hbasis, listc]; rfl
  have linked := Q.covert _ free R
  -- on hidden numbers each half turn is `-1`
  have hid : ∀ l : List (Fin d), ((l.map p).map fun a => (Q.G a.2).turnR R).prod h =
      ((-1 : ℝ) ^ l.length) • h := by
    intro l
    induction l with
    | nil => simp
    | cons i l ih =>
      simp only [List.map_cons, List.prod_cons, Module.End.mul_apply, List.length_cons] at ih ⊢
      rw [ih, map_smul]
      have := (Q.G (hs i)).turnR_hidden (hs i) Q.unlinked hsep hh
      change _ • (Q.G (hs i)).turnR R h = _
      rw [this, pow_succ]; module
  have h1 := hid (List.finRange d)
  rw [linked, List.length_finRange, hd.neg_one_pow] at h1
  have h2 : h = -h := by simpa using h1
  have h3 : (2 : ℝ) • h = 0 := by rw [two_smul]; nth_rewrite 2 [h2]; abel
  exact (smul_eq_zero.1 h3).resolve_left two_ne_zero

/-- The readings of one cell fix its state. -/
theorem cell_fixed (X : W.Exact) {y : W.V} (hy : ∀ r, W.val r y = 0) : y = 0 := by
  have hu : W.u _ y = 0 := by rw [← W.val_one]; exact hy _
  let v : W.V0 := ⟨y, hu⟩
  by_contra hne
  have hv : v ≠ 0 := fun h => hne (congrArg Subtype.val h)
  -- a small multiple of `v` is a direction of the body; its boundary question sees it
  obtain ⟨ε, hε, hεB⟩ : ∃ ε : ℝ, 0 < ε ∧ ε • v ∈ X.B := by
    have h0 : (0 : W.V0) ∈ interior X.B := by
      obtain ⟨y, hy⟩ := X.B_interior
      have hy' : -y ∈ interior X.B :=
        mem_interior.2 ⟨-interior X.B, fun x hx => by simpa using X.B_neg _ (interior_subset hx),
          isOpen_interior.neg, by simpa using hy⟩
      have := X.B_convex.interior hy hy' (a := 1/2) (b := 1/2) (by norm_num) (by norm_num)
        (by norm_num)
      convert this using 1; module
    have hcont : Continuous fun ε : ℝ => ε • v := by fun_prop
    have h0' : (0 : ℝ) ∈ (fun ε : ℝ => ε • v) ⁻¹' interior X.B := by simpa using h0
    obtain ⟨δ, hδ, hb⟩ := Metric.isOpen_iff.1 (isOpen_interior.preimage hcont) 0 h0'
    have h2 : δ / 2 ∈ Metric.ball (0 : ℝ) δ := by simpa [abs_of_pos hδ] using hδ
    exact ⟨δ / 2, by positivity, interior_subset (hb h2)⟩
  obtain ⟨a, ha, t, ht, -, e⟩ := X.B_ray _ hεB (smul_ne_zero hε.ne' hv)
  have h1 := Exact.e_ax (X := X) ha
  rw [add_sub_cancel_left] at h1
  have h2 := congrArg (fun z : W.V0 => W.val (X.e (X.c + (a : W.V))) (z : W.V)) e
  simp only [Submodule.coe_smul, map_smul, smul_eq_mul, v, hy, mul_zero] at h2
  rcases mul_eq_zero.1 h2.symm with h | h
  · exact ht.ne' h
  · rw [h] at h1; norm_num at h1

/-- **Joint readings of single cells fix the state of any number of cells.** -/
theorem local_fixed (Q : W.Principles) : ∀ (n : ℕ) (x : W.E (W.chain n)),
    (∀ r, W.Local r → W.val r x = 0) → x = 0 := by
  have hodd : Odd (finrank ℝ W.V0) := by
    obtain ⟨a, ha, L, hL, h⟩ := Q.halving
    exact odd_of_halving Q.X Q.unlinked (Q.G ha) ha L hL h
  intro n
  induction n with
  | zero => exact fun x hx => cell_fixed Q.X fun r => hx r (.cell r)
  | succ n ih =>
    intro x hx
    refine nothing_hidden Q hodd ih x fun r hr => ?_
    refine cell_fixed Q.X fun e => ?_
    exact (W.val_joint e r x).symm.trans (hx _ (.joint e r (.cell e) hr))

end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.cell_ball
#print axioms OIBridge.Cells.World.odd_of_halving
#print axioms OIBridge.Cells.World.local_fixed
