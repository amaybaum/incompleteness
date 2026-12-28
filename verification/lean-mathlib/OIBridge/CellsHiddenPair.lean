import OIBridge.CellsDim

/-! # Tools for hidden numbers of a pair

`Hidden z`: every joint reading of the two cells gives zero. This file prepares the proof in `CellsCounting`
that no invertible law of a pair makes hidden numbers visible:
* `frames`: a linear map of three numbers is diagonal in two suitable frames;
* `exists_form`: a scalar product that every invertible law of the body of states keeps;
* `act1`, `act2`: half turns of either cell as laws of the pair; each reverses hidden vectors;
* `iso_form`: a bilinear form on a cell that all half turns keep has two free constants. -/
namespace OIBridge.Cells
namespace World
open Module
variable {W : World}
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

namespace Pair

/-- directions of a cell with three parameters -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)

/-- nothing is seen in joint readings of the two cells -/
def Hidden (z : W.P) : Prop := ∀ e r : W.Read W.cell, W.val e (W.condR r z) = 0

theorem Hidden.cond (X : W.Exact) {z : W.P} (h : Hidden z) (r : W.Read W.cell) : W.condR r z = 0 :=
  cell_fixed X fun e => h e r

/-! ### Three-dimensional geometry -/
section geometry

/-- the half turn about `α` -/
noncomputable def rho (α v : E3) : E3 := (2 * inner ℝ v α) • α - v

theorem unit_of (v : E3) : ∃ α : E3, ‖α‖ = 1 ∧ v = ‖v‖ • α := by
  by_cases h : v = 0
  · exact ⟨EuclideanSpace.single 0 1, by simp, by simp [h]⟩
  · have : ‖v‖ ≠ 0 := norm_ne_zero_iff.2 h
    exact ⟨‖v‖⁻¹ • v, by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ this],
      by rw [smul_smul, mul_inv_cancel₀ this, one_smul]⟩

theorem inner_self_one {α : E3} (h : ‖α‖ = 1) : inner ℝ α α = (1 : ℝ) := by
  rw [real_inner_self_eq_norm_sq, h, one_pow]

theorem perp_unit (v : E3) : ∃ α : E3, ‖α‖ = 1 ∧ inner ℝ v α = 0 := by
  let w : E3 := if v 0 = 0 ∧ v 1 = 0 then !₂[1, 0, 0] else !₂[-v 1, v 0, 0]
  have hw : inner ℝ v w = 0 := by
    simp only [w]; split_ifs with h
    · simp [PiLp.inner_apply, Fin.sum_univ_three, h.1]
    · simp [PiLp.inner_apply, Fin.sum_univ_three]; ring
  have hw0 : w ≠ 0 := by
    simp only [w]; split_ifs with h
    · intro e; have := congrArg (fun u : E3 => u 0) e; simp at this
    · intro e; apply h
      have h0 := congrArg (fun u : E3 => u 0) e
      have h1 := congrArg (fun u : E3 => u 1) e
      simp at h0 h1; exact ⟨h1, h0⟩
  have hn : ‖w‖ ≠ 0 := norm_ne_zero_iff.2 hw0
  exact ⟨‖w‖⁻¹ • w, by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn],
    by rw [real_inner_smul_right, hw, mul_zero]⟩

/-- two half turns about perpendicular axes are the half turn about the third -/
theorem rho_rho (n : OrthonormalBasis (Fin 3) ℝ E3) (i : Fin 3) (v : E3) :
    rho (n (i + 1)) (rho (n (i + 2)) v) = rho (n i) v := by
  have o : ∀ i j, inner ℝ (n i) (n j) = if i = j then (1 : ℝ) else 0 := n.inner_eq_ite
  have hv := n.sum_repr v
  rw [← hv, Fin.sum_univ_three]
  generalize n.repr v 0 = a; generalize n.repr v 1 = b; generalize n.repr v 2 = c
  fin_cases i <;>
  · simp [rho, inner_add_left, inner_sub_left, real_inner_smul_left, o]
    module

/-- a linear map of three numbers is diagonal in two suitable frames -/
theorem frames (T : E3 →ₗ[ℝ] E3) : ∃ (m n : OrthonormalBasis (Fin 3) ℝ E3) (t : Fin 3 → ℝ),
    ∀ j, T (m j) = t j • n j := by
  have hS : (LinearMap.adjoint T ∘ₗ T).IsSymmetric := fun x y => by
    simp only [LinearMap.comp_apply]
    rw [LinearMap.adjoint_inner_left, LinearMap.adjoint_inner_right]
  let m := hS.eigenvectorBasis (n := 3) (by simp)
  have hm : ∀ i j, i ≠ j → inner ℝ (T (m i)) (T (m j)) = (0 : ℝ) := fun i j hij => by
    have h1 := hS.apply_eigenvectorBasis (n := 3) (by simp) j
    rw [← LinearMap.adjoint_inner_right]
    have h2 : LinearMap.adjoint T (T (m j)) = _ := h1
    rw [h2, real_inner_smul_right, m.inner_eq_ite, if_neg hij, mul_zero]
  let v : Fin 3 → E3 := fun i => ‖T (m i)‖⁻¹ • T (m i)
  obtain ⟨n, hn⟩ := Orthonormal.exists_orthonormalBasis_extension_of_card_eq (𝕜 := ℝ) (v := v)
    (s := {i | T (m i) ≠ 0}) (by simp) (by
      refine ⟨fun i => ?_, fun i j hij => ?_⟩
      · have : ‖T (m i)‖ ≠ 0 := norm_ne_zero_iff.2 i.2
        simp only [v, Set.domRestrict_apply]
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ this]
      · simp only [v, Set.domRestrict_apply]
        rw [real_inner_smul_left, real_inner_smul_right, hm _ _ fun h => hij (Subtype.ext h)]; simp)
  refine ⟨m, n, fun j => ‖T (m j)‖, fun j => ?_⟩
  by_cases h : T (m j) = 0
  · simp [h]
  · rw [hn j h]
    simp only [v]
    rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.2 h), one_smul]

end geometry

/-! ### The scalar product that all laws keep -/

/-- a scalar product on the vectors of a system, kept by every invertible law of the body of states -/
theorem exists_form (s : W.Sys) : ∃ B : W.E s →ₗ[ℝ] W.E s →ₗ[ℝ] ℝ, (∀ x y, B x y = B y x) ∧ (∀ x, 0 ≤ B x x) ∧
    (∀ x, B x x = 0 → x = 0) ∧ ∀ L : W.E s ≃ₗ[ℝ] W.E s, (∀ x, L x ∈ W.Ω s ↔ x ∈ W.Ω s) → ∀ x y, B (L x) (L y) = B x y := by
  borelize (W.E s)
  obtain ⟨K, hK⟩ : ∃ K, K = closure (convexHull ℝ (W.Ω s ∪ -W.Ω s)) := ⟨_, rfl⟩
  have hKv : Convex ℝ K := hK ▸ (convex_convexHull ℝ _).closure
  have hKc : IsCompact K := hK ▸ Metric.isCompact_of_isClosed_isBounded isClosed_closure
    (isBounded_convexHull.2 ((W.Ω_compact s).union (W.Ω_compact s).neg).isBounded).closure
  have sub : W.Ω s ∪ -W.Ω s ⊆ K := hK ▸ (subset_convexHull ℝ _).trans subset_closure
  have h0 : (0 : W.E s) ∈ K := by
    obtain ⟨x0, hx0⟩ := W.Ω_nonempty s
    have := hKv (sub (.inl hx0)) (sub (.inr (show -x0 ∈ -W.Ω s by simpa using hx0))) (a := 1/2) (b := 1/2)
      (by norm_num) (by norm_num) (by norm_num)
    simpa using this
  have hi : (interior K).Nonempty := by
    rw [hKv.interior_nonempty_iff_affineSpan_eq_top,
      AffineSubspace.affineSpan_eq_top_iff_vectorSpan_eq_top_of_nonempty ℝ _ _ ⟨_, h0⟩,
      vectorSpan_eq_span_vsub_set_right ℝ h0, eq_top_iff, ← W.Ω_span s]
    exact Submodule.span_mono fun x hx => ⟨x, sub (.inl hx), by simp⟩
  obtain ⟨Φ, hΦ⟩ := exists_coordinates hKc hi
  refine ⟨LinearMap.mk₂ ℝ (fun x y => inner ℝ (Φ x) (Φ y)) (fun x y z => by rw [map_add, inner_add_left])
    (fun c x y => by rw [map_smul, real_inner_smul_left]; rfl) (fun x y z => by rw [map_add, inner_add_right])
    (fun c x y => by rw [map_smul, real_inner_smul_right]; rfl), fun x y => ?_, fun x => ?_, fun x h => ?_, fun L hL x y => ?_⟩
  · simp only [LinearMap.mk₂_apply]; exact real_inner_comm _ _
  · simp only [LinearMap.mk₂_apply]; exact real_inner_self_nonneg
  · simp only [LinearMap.mk₂_apply] at h; simpa using h
  · have h1 : L '' (W.Ω s ∪ -W.Ω s) = W.Ω s ∪ -W.Ω s := by
      ext y; constructor
      · rintro ⟨x, hx | hx, rfl⟩
        · exact .inl ((hL x).2 hx)
        · exact .inr (by have := (hL (-x)).2 hx; rwa [map_neg] at this)
      · intro hy
        refine ⟨L.symm y, ?_, by simp⟩
        rcases hy with hy | hy
        · exact .inl ((hL _).1 (by simpa using hy))
        · exact .inr ((hL _).1 (by simpa using hy))
    have h2 : L '' K = K := by
      have := L.toLinearMap.image_convexHull (W.Ω s ∪ -W.Ω s)
      rw [hK]
      refine (L.toContinuousLinearEquiv.toHomeomorph.image_closure _).trans (congrArg closure ?_)
      exact this.trans (congrArg _ h1)
    have e := hΦ L h2
    simp only [LinearMap.mk₂_apply]
    rw [real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two,
      real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two, ← map_add, ← map_add, e, e,
      ← map_add, e]

section coordinates
variable {X : W.Exact} (C : Coord X 3)

/-- the vector of a cell with direction `v` and total probability zero -/
noncomputable def dr : E3 →ₗ[ℝ] W.V := W.V0.subtype ∘ₗ C.Ψ.symm.toLinearMap

theorem pt_dr (p v) : C.pt p v = p • X.c + dr C v := rfl
@[simp] theorem u_dr (v) : W.u _ (dr C v) = 0 := by simpa [pt_dr] using C.u_pt 0 v
@[simp] theorem vec_dr (v) : C.vec (dr C v) = v := by simpa [pt_dr] using C.vec_pt 0 v
theorem eta (x : W.V) : x = W.u _ x • X.c + dr C (C.vec x) := (C.pt_eta x).symm

/-- the half turn of a cell in coordinates -/
noncomputable def tu (α : E3) (x : W.V) : W.V := W.u _ x • X.c + dr C (rho α (C.vec x))

@[simp] theorem u_tu (α x) : W.u _ (tu C α x) = W.u _ x := by simp [tu, X.u_c]
@[simp] theorem vec_tu (α x) : C.vec (tu C α x) = rho α (C.vec x) := by simp [tu]
theorem tu_c (α) : tu C α X.c = X.c := by simp [tu, X.u_c, rho]
theorem tu_dr (α v) : tu C α (dr C v) = dr C (rho α v) := by simp [tu]

variable (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
include hU

theorem turn_tu {α : E3} (hα : ‖α‖ = 1) (x) : (G (C.sharp_pt hα)).turn x = tu C α x := by
  refine C.ext ?_ ?_
  · rw [Coord.u_turn _ (C.sharp_pt hα) hU, u_tu]
  · rw [C.vec_turn _ (C.sharp_pt hα) hU, vec_tu, C.vec_pt, rho]

include G in
/-- the half turn of the first cell: it reverses hidden vectors -/
theorem act1 {α : E3} (hα : ‖α‖ = 1) : ∃ L : W.P ≃ₗ[ℝ] W.P, (∀ x, L x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧
    (∀ x y, L (W.prod x y) = W.prod (tu C α x) y) ∧ ∀ z, Hidden z → L z = -z :=
  ⟨Dim.turnP (fun ha => G ha) hU (C.sharp_pt hα), Dim.turnP_mem _ hU _, fun x y => by
    rw [Dim.turnP_prod, turn_tu C hU G hα], fun z hz =>
    (G (C.sharp_pt hα)).turnR_hidden (C.sharp_pt hα) hU (fun y hy => cell_fixed X fun r => hy r (.cell r))
      fun r _ => hz.cond X r⟩

omit hU in
theorem swap_exists (Z : W.Labels) : ∃ S : W.P ≃ₗ[ℝ] W.P, (∀ x, S x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧
    (∀ x y, S (W.prod x y) = W.prod y x) ∧ (∀ z, S (S z) = z) ∧ ∀ z, Hidden z → Hidden (S z) := by
  refine ⟨Z.rel .two .two (Equiv.sumComm Unit Unit), Z.rel_mem .two .two _, Z.rel_comm .leaf .leaf, fun z => ?_,
    fun z hz e r => ?_⟩
  · have h1 := Z.rel_trans .two .two .two (Equiv.sumComm Unit Unit) (Equiv.sumComm Unit Unit) z
    have h2 : (Equiv.sumComm Unit Unit).trans (Equiv.sumComm Unit Unit) = Equiv.refl _ := by ext x; simp
    exact h1.trans ((congrArg (fun σ => Z.rel .two .two σ z) h2).trans (Z.rel_refl .two z))
  · refine (congrArg (W.val e) (Z.cond_comm .leaf .leaf r z)).trans ?_
    exact (W.val_joint' r e z).trans (hz r e)

include G in
/-- the half turn of the second cell -/
theorem act2 (Z : W.Labels) {α : E3} (hα : ‖α‖ = 1) : ∃ L : W.P ≃ₗ[ℝ] W.P, (∀ x, L x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧
    (∀ x y, L (W.prod x y) = W.prod x (tu C α y)) ∧ ∀ z, Hidden z → L z = -z := by
  obtain ⟨S, s1, s2, s3, s4⟩ := swap_exists Z
  obtain ⟨L, l1, l2, l3⟩ := act1 C hU G hα
  refine ⟨S.trans (L.trans S), fun x => ?_, fun x y => ?_, fun z hz => ?_⟩
  · simp only [LinearEquiv.trans_apply]; rw [s1, l1, s1]
  · simp only [LinearEquiv.trans_apply]; rw [s2, l2, s2]
  · simp only [LinearEquiv.trans_apply]; rw [l3 _ (s4 z hz), map_neg, s3]

omit hU in
/-- a bilinear form on one cell that all half turns keep has two free constants -/
theorem iso_form (f : W.V →ₗ[ℝ] W.V →ₗ[ℝ] ℝ)
    (hf : ∀ α : E3, ‖α‖ = 1 → ∀ x x', f (tu C α x) (tu C α x') = f x x') (e : E3) (he : ‖e‖ = 1) (x x') :
    f x x' = W.u _ x * W.u _ x' * f X.c X.c + inner ℝ (C.vec x) (C.vec x') * f (dr C e) (dr C e) := by
  have r0 : ∀ α v : E3, inner ℝ v α = (0 : ℝ) → rho α v = -v := fun α v h => by simp [rho, h]
  have r1 : ∀ α : E3, ‖α‖ = 1 → rho α α = α := fun α h => by
    rw [rho, inner_self_one h]; module
  have a1 : ∀ v, f X.c (dr C v) = 0 := fun v => by
    obtain ⟨α, hα, h⟩ := perp_unit v
    have := hf α hα X.c (dr C v)
    rw [tu_c, tu_dr, r0 _ _ h, map_neg, map_neg] at this; linarith
  have a1' : ∀ v, f (dr C v) X.c = 0 := fun v => by
    obtain ⟨α, hα, h⟩ := perp_unit v
    have := hf α hα (dr C v) X.c
    rw [tu_c, tu_dr, r0 _ _ h, map_neg, map_neg, LinearMap.neg_apply] at this; linarith
  have a2 : ∀ α v : E3, ‖α‖ = 1 → inner ℝ v α = (0 : ℝ) → f (dr C α) (dr C v) = 0 := fun α v hα h => by
    have := hf α hα (dr C α) (dr C v)
    rw [tu_dr, tu_dr, r0 _ _ h, r1 α hα, map_neg, map_neg] at this; linarith
  have a3 : ∀ v : E3, ‖v‖ = 1 → f (dr C v) (dr C v) = f (dr C e) (dr C e) := fun v hv => by
    by_cases hs : v + e = 0
    · rw [eq_neg_of_add_eq_zero_left hs]; simp
    have hn : ‖v + e‖ ≠ 0 := norm_ne_zero_iff.2 hs
    have h2 : ‖v + e‖ * ‖v + e‖ = 2 * inner ℝ v (v + e) := by
      rw [← real_inner_self_eq_norm_mul_norm]
      simp only [inner_add_left, inner_add_right, inner_self_one hv, inner_self_one he, real_inner_comm e v]; ring
    have h1 := hf (‖v + e‖⁻¹ • (v + e)) (by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn]) (dr C v) (dr C v)
    have h3 : rho (‖v + e‖⁻¹ • (v + e)) v = e := by
      rw [rho, real_inner_smul_right, smul_smul]
      have : 2 * (‖v + e‖⁻¹ * inner ℝ v (v + e)) * ‖v + e‖⁻¹ = 1 := by
        have : 2 * (‖v + e‖⁻¹ * inner ℝ v (v + e)) * ‖v + e‖⁻¹ = (2 * inner ℝ v (v + e)) * (‖v + e‖⁻¹ * ‖v + e‖⁻¹) := by ring
        rw [this, ← h2]; field_simp
      rw [this]; module
    rw [tu_dr, h3] at h1; exact h1.symm
  have a4 : ∀ v v' : E3, f (dr C v) (dr C v') = inner ℝ v v' * f (dr C e) (dr C e) := fun v v' => by
    obtain ⟨α, hα, hv⟩ := unit_of v
    have h1 := a2 α (v' - inner ℝ v' α • α) hα (by
      rw [inner_sub_left, real_inner_smul_left, inner_self_one hα]; ring)
    rw [map_sub, map_sub, map_smul, map_smul, a3 α hα, sub_eq_zero] at h1
    rw [hv, map_smul, map_smul, LinearMap.smul_apply, h1, real_inner_smul_left, real_inner_comm v' α]
    simp only [smul_eq_mul]; ring
  conv_lhs => rw [eta C x, eta C x']
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, a1, a1', smul_eq_mul]
  rw [a4]; ring

end coordinates

end Pair
end World
end OIBridge.Cells
