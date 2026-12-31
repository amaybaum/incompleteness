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
    (∀ x, B x x = 0 → x = 0) ∧
    ∀ L : W.E s ≃ₗ[ℝ] W.E s, (∀ x, L x ∈ W.Ω s ↔ x ∈ W.Ω s) → ∀ x y, B (L x) (L y) = B x y := by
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
    (fun c x y => by rw [map_smul, real_inner_smul_right]; rfl), fun x y => ?_,
    fun x => ?_, fun x h => ?_, fun L hL x y => ?_⟩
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
        field_simp; linarith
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

/-! # The two rules in place of principle 4

Rule 1: whatever is done to a group is made of contacts that can be undone, of changes of single cells
and of fresh cells. Rule 2: states that no single-cell reading ever tells apart, whatever is done first,
are the same. With records that have a blank start and three parameters per cell, no such step makes
visible what single-cell readings do not show (`doing_hidden`). So single-cell readings are enough for
every group of cells (`sep_of_rules`, `notes_of_rules`).

The first part is about one pair (`Pair.contact_hidden`): EVERY invertible law of the pair that keeps the body
of states, recording or not, sends hidden vectors to hidden vectors. One scalar product is kept by all these
laws. On products it has only two free constants (`Pair.gram`): half turns fix its form, and one record contact
makes three lengths equal. For a product `ψ` of sharp states and a state `y` its value is smallest when `ψ` has
probability zero in `y`. If a law sent `ψ` to a state with a hidden part `η`, three half turned copies of that
state, each with the hidden part `-η`, could not all respect this bound (`Pair.sharp_visible`). -/
namespace OIBridge.Cells
namespace World
open Module
variable {W : World}
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

namespace Pair

section bound
variable {X : W.Exact} (C : Coord X 3) (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a) (Z : W.Labels)
  {B : W.P →ₗ[ℝ] W.P →ₗ[ℝ] ℝ}
  (inv : ∀ L : W.P ≃ₗ[ℝ] W.P, (∀ x, L x ∈ W.Ω _ ↔ x ∈ W.Ω _) → ∀ x y, B (L x) (L y) = B x y)

include hU G Z inv in
/-- the scalar product on products of cells: four constants -/
theorem gram4 : ∃ l0 l1 l2 l3 : ℝ, l3 = B (W.prod (dr C (EuclideanSpace.single 0 1)) (dr C (EuclideanSpace.single 0 1)))
      (W.prod (dr C (EuclideanSpace.single 0 1)) (dr C (EuclideanSpace.single 0 1))) ∧ ∀ x x' y y' : W.V,
    B (W.prod x y) (W.prod x' y') = W.u _ x * W.u _ x' * (W.u _ y * W.u _ y' * l0 + inner ℝ (C.vec y) (C.vec y') * l2) +
      inner ℝ (C.vec x) (C.vec x') * (W.u _ y * W.u _ y' * l1 + inner ℝ (C.vec y) (C.vec y') * l3) := by
  let e : E3 := EuclideanSpace.single 0 1
  have he : ‖e‖ = 1 := by simp [e]
  refine ⟨B (W.prod X.c X.c) (W.prod X.c X.c), B (W.prod (dr C e) X.c) (W.prod (dr C e) X.c),
    B (W.prod X.c (dr C e)) (W.prod X.c (dr C e)), _, rfl, fun x x' y y' => ?_⟩
  have h1 := iso_form C (B.compl₁₂ ((W.prod (s := W.cell) (t := W.cell)).flip y)
    ((W.prod (s := W.cell) (t := W.cell)).flip y'))
    (fun α hα x x' => by
      obtain ⟨L, m, p, -⟩ := act1 C hU G hα
      have := inv L m (W.prod x y) (W.prod x' y')
      rwa [p, p] at this) e he x x'
  have h2 := fun v => iso_form C (B.compl₁₂ (W.prod (s := W.cell) (t := W.cell) v) (W.prod v))
    (fun α hα y y' => by
      obtain ⟨L, m, p, -⟩ := act2 C hU G Z hα
      have := inv L m (W.prod v y) (W.prod v y')
      rwa [p, p] at this) e he y y'
  simp only [LinearMap.compl₁₂_apply, LinearMap.flip_apply] at h1 h2
  rw [h1, h2, h2]

include hU G Z inv in
/-- **Two constants only**: a record contact makes the lengths of all numbers of a pair equal. -/
theorem gram (pos : ∀ x, 0 ≤ B x x) : ∃ l0 l : ℝ, 0 ≤ l ∧ ∀ x x' y y' : W.V,
    B (W.prod x y) (W.prod x' y') = W.u _ x * W.u _ x' * (W.u _ y * W.u _ y' * l0 + inner ℝ (C.vec y) (C.vec y') * l) +
      inner ℝ (C.vec x) (C.vec x') * (W.u _ y * W.u _ y' * l + inner ℝ (C.vec y) (C.vec y') * l) := by
  obtain ⟨l0, l1, l2, l3, h3, gr⟩ := gram4 C hU G Z inv
  obtain ⟨a, ha⟩ := X.exists_sharp
  let K := G ha
  have ua : W.u _ a = 1 := W.Ω_unit ha.1
  have ua' : W.u _ (X.opp a) = 1 := W.Ω_unit (X.opp_sharp ha).1
  have na : inner ℝ (C.vec a) (C.vec a) = (1 : ℝ) := inner_self_one (C.norm_sharp ha)
  have hc : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by module
  -- the second cell alone, and correlations
  have e2 : l2 = l3 := by
    have sa := Exact.sym_sharp (X := X) _ (K.Ua_mem ha hU) K.r_sharp
    have sb := Exact.sym_sharp (X := X) _ (K.Ub_mem ha hU) K.r_sharp
    have ca := Exact.sym_c (X := X) _ (K.Ua_mem ha hU)
    have cb := Exact.sym_c (X := X) _ (K.Ub_mem ha hU)
    obtain ⟨v1, v2, -, -⟩ := K.f_values ha hU
    have ha1 := K.g_a ha hU
    have hb1 := K.g_b ha hU
    generalize K.Ua ha hU = Ta at *
    generalize K.Ub ha hU = Tb at *
    have h1 : K.g (W.prod X.c (K.r - X.c)) = (1/2 : ℝ) • W.prod a (Ta K.r - X.c) +
        (1/2 : ℝ) • W.prod (X.opp a) (Tb K.r - X.c) := by
      have sp : ∀ y : W.V, W.prod X.c y = (1/2 : ℝ) • W.prod a y + (1/2 : ℝ) • W.prod (X.opp a) y := fun y =>
        (congrArg (fun q => W.prod q y) hc).trans (by simp [map_add, map_smul])
      rw [sp, map_add, map_smul, map_smul, ha1, hb1, map_sub Ta, map_sub Tb, ca, cb]
    have h2 := inv K.g K.g_mem (W.prod X.c (K.r - X.c)) (W.prod X.c (K.r - X.c))
    have u1 := W.Ω_unit sa.1
    have u2 := W.Ω_unit sb.1
    have n1 := inner_self_one (C.norm_sharp sa)
    have n2 := inner_self_one (C.norm_sharp sb)
    have n3 := inner_self_one (C.norm_sharp K.r_sharp)
    have ne : inner ℝ (C.vec (Ta K.r)) (C.vec (Tb K.r)) ≠ (1 : ℝ) := fun h => by
      have := (inner_eq_one_iff_of_norm_eq_one (C.norm_sharp sa) (C.norm_sharp sb)).1 h
      rw [C.ext (u1.trans u2.symm) this, v2] at v1; norm_num at v1
    rw [h1] at h2
    have dir : ∀ {y}, W.Sharp y → W.u _ (y - X.c) = 0 ∧ C.vec (y - X.c) = C.vec y := fun h =>
      ⟨by rw [map_sub, W.Ω_unit h.1, X.u_c, sub_self], by rw [map_sub, C.vec_c, sub_zero]⟩
    obtain ⟨⟨w1, q1⟩, ⟨w2, q2⟩, w3, q3⟩ := And.intro (dir sa) (And.intro (dir sb) (dir K.r_sharp))
    have q4 := C.vec_opp a
    generalize Ta K.r - X.c = y1 at *
    generalize Tb K.r - X.c = y2 at *
    generalize K.r - X.c = y3 at *
    generalize X.opp a = a' at *
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, gr, w1, w2, w3, q1, q2, q3,
      q4, X.u_c, C.vec_c, ua, ua', inner_neg_left, inner_neg_right, na, n1, n2, n3, inner_zero_left, smul_eq_mul,
      real_inner_comm (C.vec (Ta K.r)) (C.vec (Tb K.r))] at h2
    have h4 : (l2 - l3) * (inner ℝ (C.vec (Ta K.r)) (C.vec (Tb K.r)) - 1) = 0 := by linear_combination 2 * h2
    exact sub_eq_zero.1 ((mul_eq_zero.1 h4).resolve_right (sub_ne_zero.2 ne))
  -- the first cell alone, and correlations
  have e1 : l1 = l3 := by
    obtain ⟨υ, hυ, hp⟩ := perp_unit (C.vec a)
    have sz := K.z_sharp ha hU
    have uz := W.Ω_unit sz.1
    have nz := inner_self_one (C.norm_sharp sz)
    let x := (K.Bsym ha hU).symm (dr C υ)
    have hx : K.Bsym ha hU x = dr C υ := LinearEquiv.apply_symm_apply _ _
    have ux : W.u _ x = 0 := by
      rw [← Coord.sym_u _ (K.Bsym_mem ha hU) x, hx, u_dr]
    have vx : inner ℝ (C.vec x) (C.vec x) = (1 : ℝ) := by
      rw [← C.sym_inner _ (K.Bsym_mem ha hU), hx, vec_dr, inner_self_one hυ]
    have t : K.turn (dr C υ) = -dr C υ := C.ext
      (by rw [Coord.u_turn K ha hU]; simp)
      (by rw [C.vec_turn K ha hU, vec_dr, real_inner_comm, hp]; simp)
    have hw : X.c = (1/2 : ℝ) • K.w + (1/2 : ℝ) • X.opp K.w := by module
    have h1 : K.g (W.prod x X.c) = (1/2 : ℝ) • W.prod (dr C υ) K.z - (1/2 : ℝ) • W.prod (dr C υ) (X.opp K.z) := by
      conv_lhs => rw [hw]
      rw [map_add, map_smul, map_smul, map_add, map_smul, map_smul, K.g_w ha hU, K.g_w' ha hU, K.fwd_opp ha hU,
        ← K.Bsym_apply ha hU, hx, t, map_neg, LinearMap.neg_apply]
      module
    have h2 := inv K.g K.g_mem (W.prod x X.c) (W.prod x X.c)
    rw [h1] at h2
    have uz' : W.u _ (X.opp K.z) = 1 := W.Ω_unit (X.opp_sharp sz).1
    simp only [map_sub B, map_smul B, map_sub (B _), map_smul (B _), LinearMap.sub_apply, LinearMap.smul_apply,
      gr, u_dr, vec_dr, uz, uz', X.u_c, C.vec_c, C.vec_opp, inner_neg_left, inner_neg_right, nz,
      inner_self_one hυ, ux, vx, inner_zero_left, smul_eq_mul] at h2
    linear_combination -h2
  exact ⟨l0, l3, h3 ▸ pos _, fun x x' y y' => by have := gr x x' y y'; rwa [e1, e2] at this⟩

include C hU G inv in
/-- hidden vectors are perpendicular to products -/
theorem hid_perp (x y : W.V) {z : W.P} (hz : Hidden z) : B (W.prod x y) z = 0 := by
  have key : ∀ (α : E3), ‖α‖ = 1 → ∀ x, tu C α x = x → B (W.prod x y) z = 0 := fun α hα x hx => by
    obtain ⟨L, m, p, q⟩ := act1 C hU G hα
    have := inv L m (W.prod x y) z
    rw [p, q z hz, hx, map_neg] at this; linarith
  obtain ⟨α, hα, hv⟩ := unit_of (C.vec x)
  refine key α hα x ?_
  refine C.ext (by simp) ?_
  rw [vec_tu, hv, rho, real_inner_smul_left, inner_self_one hα]; module

/-- reading the second cell along the direction `m` -/
noncomputable def rdv : E3 →ₗ[ℝ] W.P →ₗ[ℝ] W.V where
  toFun m := ∑ k : Fin 3, m k • ((2 : ℝ) • W.condR (X.e (C.pt 1 (EuclideanSpace.single k 1))) - W.condR (W.one _))
  map_add' m m' := by simp [add_smul, Finset.sum_add_distrib]
  map_smul' c m := by simp [mul_smul, Finset.smul_sum]

include hU G in
theorem val_rdv (m : E3) (e : W.Read W.cell) (z : W.P) :
    W.val e (rdv C m z) = inner ℝ (C.vec (W.condL e z)) m := by
  have h : ∀ k : Fin 3, W.val (X.e (C.pt 1 (EuclideanSpace.single k 1))) (W.condL e z) =
      (W.u _ (W.condL e z) + (C.vec (W.condL e z)) k) / 2 := fun k => by
    have hs := C.sharp_pt (v := EuclideanSpace.single k 1) (by simp)
    rw [C.val_e (G hs) hs hU, C.vec_pt, EuclideanSpace.inner_single_right]; simp
  have e1 : ∀ r : W.Read W.cell, W.val e (W.condR r z) = W.val r (W.condL e z) := fun r => (W.val_joint' e r z).symm
  simp only [rdv, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.sub_apply,
    map_sum, map_smul, map_sub, e1, h, W.val_one, PiLp.inner_apply, smul_eq_mul]
  refine Finset.sum_congr rfl fun k _ => ?_
  simp only [RCLike.inner_apply, conj_trivial]; ring

/-- the part of a pair that joint readings see, in a frame of the second cell -/
noncomputable def Vis (m : OrthonormalBasis (Fin 3) ℝ E3) (A0 : W.V) (A : Fin 3 → W.V) : W.P :=
  W.prod A0 X.c + ∑ j, W.prod (A j) (dr C (m j))

include hU G in
theorem dec (m : OrthonormalBasis (Fin 3) ℝ E3) (z : W.P) :
    Hidden (z - Vis C m (W.condR (W.one _) z) fun j => rdv C (m j) z) := fun e r => by
  have e1 : ∀ r : W.Read W.cell, W.val e (W.condR r z) = W.val r (W.condL e z) := fun r => (W.val_joint' e r z).symm
  simp only [Vis, map_sub, map_add, map_sum, W.condR_prod, map_smul, val_rdv C hU G, e1, W.val_one, smul_eq_mul]
  have h1 := m.sum_repr (C.vec (W.condL e z))
  conv_lhs => enter [1]; rw [eta C (W.condL e z), ← h1]
  simp only [map_add, map_sum, map_smul, smul_eq_mul, m.repr_apply_apply, real_inner_comm]
  rw [sub_eq_zero]; congr 1
  · ring
  · exact Finset.sum_congr rfl fun k _ => by ring

/-- the span of products -/
def Tsp (W : World) : Submodule ℝ W.P := Submodule.span ℝ {z | ∃ x y, z = W.prod x y}

theorem prod_T (x y : W.V) : W.prod x y ∈ Tsp W := Submodule.subset_span ⟨x, y, rfl⟩

theorem vis_T (m A0 A) : Vis C m A0 A ∈ Tsp W :=
  add_mem (prod_T _ _) (sum_mem fun _ _ => prod_T _ _)

include C hU G Z inv in
/-- **A product of sharp states goes to a visible state.** -/
theorem sharp_visible (sy : ∀ x y, B x y = B y x) (pos : ∀ x, 0 ≤ B x x) (def0 : ∀ x, B x x = 0 → x = 0)
    {h : W.P ≃ₗ[ℝ] W.P} (hh : ∀ x, h x ∈ W.Ω _ ↔ x ∈ W.Ω _) {a b : W.V} (ha : W.Sharp a) (hb : W.Sharp b) :
    h (W.prod a b) ∈ Tsp W := by
  obtain ⟨l0, l, hl, gr⟩ := gram C hU G Z inv pos
  have ua := W.Ω_unit ha.1
  have ub := W.Ω_unit hb.1
  have na := inner_self_one (C.norm_sharp ha)
  have nb := inner_self_one (C.norm_sharp hb)
  -- the lowest value on states
  have low : ∀ y ∈ W.Ω _, l0 - l ≤ B (W.prod a b) y := fun y hy => by
    let φ : W.P →ₗ[ℝ] ℝ := B (W.prod a b) - (l0 - l) • W.val (W.joint (W.one _) (W.one _)) -
      (4 * l) • W.val (W.joint (X.e a) (X.e b))
    have p1 : ∀ x y, φ (W.prod x y) = 0 := fun x y => by
      simp only [φ, LinearMap.sub_apply, LinearMap.smul_apply, W.val_joint, W.condR_prod, map_smul, W.val_one, gr,
        C.val_e (G ha) ha hU, C.val_e (G hb) hb hU, ua, ub, smul_eq_mul, real_inner_comm,
        real_inner_smul_right]
      ring
    have p2 : ∀ z, Hidden z → φ z = 0 := fun z hz => by
      simp only [φ, LinearMap.sub_apply, LinearMap.smul_apply, W.val_joint, hz _ _, hid_perp C hU G inv a b hz]; simp
    have h1 := p2 _ (dec C hU G (stdOrthonormalBasis ℝ E3 |>.reindex (finCongr (by simp))) y)
    rw [map_sub, sub_eq_zero] at h1
    rw [Vis, map_add, map_sum, p1, Finset.sum_eq_zero fun j _ => p1 _ _, add_zero] at h1
    have h2 : W.val (W.joint (W.one _) (W.one _)) y = 1 := by
      rw [W.val_joint, W.val_one]; exact W.Ω_unit (W.condR_one_mem hy)
    simp only [φ, LinearMap.sub_apply, LinearMap.smul_apply, h2, smul_eq_mul] at h1
    have h3 := mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 4) hl) (W.val_nonneg (W.joint (X.e a) (X.e b)) hy)
    linarith
  have self : B (W.prod a b) (W.prod a b) = l0 + 3 * l := by rw [gr, ua, ub, na, nb]; ring
  set P := h (W.prod a b) with hP
  have hPm : P ∈ W.Ω _ := (hh _).2 (W.prod_mem ha.1 hb.1)
  have low' : ∀ y ∈ W.Ω _, l0 - l ≤ B P y := fun y hy => by
    have h1 := inv h hh (W.prod a b) (h.symm y)
    rw [LinearEquiv.apply_symm_apply] at h1
    rw [h1]; exact low _ ((hh _).1 (by simpa using hy))
  have self' : B P P = l0 + 3 * l := (inv h hh _ _).trans self
  -- frames in which the correlations are diagonal
  obtain ⟨m, n, t, hT⟩ := frames
    { toFun := fun m => C.vec (rdv C m P)
      map_add' := fun x y => by simp
      map_smul' := fun r x => by simp }
  simp only [LinearMap.coe_mk, AddHom.coe_mk] at hT
  have mm : ∀ i j, inner ℝ (m i) (m j) = if i = j then (1 : ℝ) else 0 := m.inner_eq_ite
  have nn : ∀ i j, inner ℝ (n i) (n j) = if i = j then (1 : ℝ) else 0 := n.inner_eq_ite
  have hη := dec C hU G m P
  set A0 := W.condR (W.one _) P
  have uA : W.u _ A0 = 1 := W.Ω_unit (W.condR_one_mem hPm)
  set A : Fin 3 → W.V := fun j => rdv C (m j) P
  have hA : ∀ j, C.vec (A j) = t j • n j := hT
  obtain ⟨η, eη⟩ : ∃ η, η = P - Vis C m A0 A := ⟨_, rfl⟩
  rw [← eη] at hη
  have eP : P = Vis C m A0 A + η := by rw [eη]; abel
  have BV : ∀ A0 A A0' A', B (Vis C m A0 A) (Vis C m A0' A') = l0 * (W.u _ A0 * W.u _ A0') +
      l * (inner ℝ (C.vec A0) (C.vec A0') +
        ∑ j, (W.u _ (A j) * W.u _ (A' j) + inner ℝ (C.vec (A j)) (C.vec (A' j)))) := by
    intro A0 A A0' A'
    simp only [Vis, map_add, map_sum, LinearMap.add_apply, LinearMap.sum_apply, gr, u_dr, vec_dr, X.u_c, C.vec_c,
      mm, Fin.sum_univ_three, inner_zero_left, inner_zero_right]
    simp; ring
  have Bη : ∀ A0 A, B (Vis C m A0 A) η = 0 := fun A0 A => by
    simp only [Vis, map_add, map_sum, LinearMap.add_apply, LinearMap.sum_apply, hid_perp C hU G inv _ _ hη]; simp
  have Bη' : ∀ A0 A, B η (Vis C m A0 A) = 0 := fun A0 A => (sy _ _).trans (Bη A0 A)
  let s : Fin 3 → Fin 3 → ℝ := fun j' j => if j' = j then 1 else -1
  have rm : ∀ j' j, tu C (m j') (dr C (m j)) = s j' j • dr C (m j) := fun j' j => by
    rw [tu_dr, ← map_smul]; congr 1
    simp only [rho, mm, s, eq_comm (a := j)]
    split_ifs with h
    · subst h; module
    · module
  have key : ∀ i j', l0 - l ≤ l0 + l * (inner ℝ (C.vec A0) (rho (n i) (C.vec A0)) +
      ∑ j, s j' j * (W.u _ (A j) * W.u _ (A j) + inner ℝ (C.vec (A j)) (rho (n i) (C.vec (A j))))) - B η η := by
    intro i j'
    obtain ⟨L1, a1, b1, c1⟩ := act1 C hU G (n.orthonormal.1 (i + 1))
    obtain ⟨L2, a2, b2, c2⟩ := act1 C hU G (n.orthonormal.1 (i + 2))
    obtain ⟨L3, a3, b3, c3⟩ := act2 C hU G Z (m.orthonormal.1 j')
    have hY : L3 (L1 (L2 P)) = Vis C m (tu C (n (i + 1)) (tu C (n (i + 2)) A0))
        (fun j => s j' j • tu C (n (i + 1)) (tu C (n (i + 2)) (A j))) - η := by
      rw [eP]
      simp only [Vis, map_add, map_sum, b1, b2, b3, c2 η hη, map_neg, c1 η hη, c3 η hη, tu_c, rm, map_smul,
        LinearMap.smul_apply]
      abel
    have h1 := low' (L3 (L1 (L2 P))) ((a3 _).2 ((a1 _).2 ((a2 _).2 hPm)))
    rw [hY] at h1
    rw [eP, map_sub, map_add, LinearMap.add_apply, LinearMap.add_apply, Bη, Bη', BV] at h1
    simp only [u_tu, vec_tu, map_smul, rho_rho, uA, smul_eq_mul, real_inner_smul_right] at h1
    refine h1.trans (le_of_eq ?_)
    simp only [Fin.sum_univ_three]; ring
  have r1 : ∀ i j, inner ℝ (C.vec (A j)) (rho (n i) (C.vec (A j))) =
      t j * t j * (2 * (if j = i then 1 else 0) - 1) := fun i j => by
    simp only [hA, rho, inner_sub_right, real_inner_smul_left, real_inner_smul_right, nn]
    split_ifs with h <;> simp <;> ring
  have r2 : ∀ i, inner ℝ (C.vec A0) (rho (n i) (C.vec A0)) = 2 * (inner ℝ (C.vec A0) (n i) * inner ℝ (n i) (C.vec A0)) -
      inner ℝ (C.vec A0) (C.vec A0) := fun i => by
    simp only [rho, inner_sub_right, real_inner_smul_right, real_inner_comm (n i)]; ring
  have r3 := n.sum_inner_mul_inner (C.vec A0) (C.vec A0)
  have r4 : ∀ j, inner ℝ (C.vec (A j)) (C.vec (A j)) = t j * t j := fun j => by
    simp only [hA, real_inner_smul_left, real_inner_smul_right, nn]; simp
  have k1 := key 0 1
  have k2 := key 1 2
  have k3 := key 2 0
  have k0 : l0 + 3 * l = l0 + l * (inner ℝ (C.vec A0) (C.vec A0) +
      ∑ j, (W.u _ (A j) * W.u _ (A j) + t j * t j)) + B η η := by
    rw [← self']
    conv_lhs => rw [eP]
    rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, Bη, Bη', BV, uA]
    simp only [r4]; ring
  simp only [r1, r2, s, Fin.sum_univ_three, Fin.reduceEq, reduceIte] at k1 k2 k3
  rw [Fin.sum_univ_three] at r3
  simp only [Fin.sum_univ_three] at k0
  have r3' := congrArg (l * ·) r3
  have hz : B η η ≤ 0 := by linarith
  have h0 : η = 0 := def0 η (le_antisymm hz (pos η))
  rw [eP, h0, add_zero]; exact vis_T C m _ _

end bound

/-- **Hidden numbers stay hidden** under every invertible law `h` of the pair that keeps the body of states. -/
theorem contact_hidden (Z : W.Labels) (X : W.Exact) (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (h3 : finrank ℝ W.V0 = 3) {h : W.P ≃ₗ[ℝ] W.P} (hh : ∀ x, h x ∈ W.Ω _ ↔ x ∈ W.Ω _) {z : W.P} (hz : Hidden z) :
    Hidden (h z) := by
  obtain ⟨C⟩ := exists_coord X (fun ha => G ha) hU
  rw [h3] at C
  obtain ⟨B, sy, pos, def0, inv⟩ := exists_form (W.comp W.cell W.cell)
  have hhs : ∀ x, h.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← hh]; simp
  have hT : ∀ p ∈ Tsp W, h.symm p ∈ Tsp W := by
    let f : W.V →ₗ[ℝ] W.V →ₗ[ℝ] (W.P ⧸ Tsp W) :=
      (W.prod (s := W.cell) (t := W.cell)).compr₂ ((Tsp W).mkQ ∘ₗ h.symm.toLinearMap)
    have f0 : f = 0 := Dim.ext_sharp X fun a ha => Dim.ext_sharp X fun b hb =>
      (Submodule.Quotient.mk_eq_zero _).2 (sharp_visible C hU (fun ha => G ha) Z inv sy pos def0 hhs ha hb)
    intro p hp
    induction hp using Submodule.span_induction with
    | mem p hp =>
      obtain ⟨x, y, rfl⟩ := hp
      exact (Submodule.Quotient.mk_eq_zero _).1 (LinearMap.congr_fun (LinearMap.congr_fun f0 x) y)
    | zero => rw [map_zero]; exact zero_mem _
    | add p q _ _ h1 h2 => rw [map_add]; exact add_mem h1 h2
    | smul r p _ h1 => rw [map_smul]; exact Submodule.smul_mem _ r h1
  have perp : ∀ p ∈ Tsp W, ∀ z, Hidden z → B p z = 0 := by
    intro p hp z hz
    induction hp using Submodule.span_induction with
    | mem p hp => obtain ⟨x, y, rfl⟩ := hp; exact hid_perp C hU (fun ha => G ha) inv x y hz
    | zero => simp
    | add p q _ _ h1 h2 => rw [map_add, LinearMap.add_apply, h1, h2, add_zero]
    | smul r p _ h1 => rw [map_smul, LinearMap.smul_apply, h1, smul_zero]
  let m : OrthonormalBasis (Fin 3) ℝ E3 := (stdOrthonormalBasis ℝ E3).reindex (finCongr (by simp))
  have hd := dec C hU (fun ha => G ha) m (h z)
  have ht := vis_T C m (W.condR (W.one _) (h z)) fun j => rdv C (m j) (h z)
  set v := Vis C m (W.condR (W.one _) (h z)) fun j => rdv C (m j) (h z)
  have h1 : B v v = 0 := by
    have e1 := perp v ht _ hd
    have e2 := inv h hh (h.symm v) z
    rw [LinearEquiv.apply_symm_apply, perp _ (hT v ht) z hz] at e2
    rw [map_sub, e2] at e1; linarith
  rw [def0 v h1, sub_zero] at hd
  exact hd

end Pair

namespace Count

/-- nothing is seen in joint readings of single cells -/
def Hid (W : World) (t : Tree) (x : W.E (t.sys W)) : Prop :=
  ∀ r : t.L → W.Read W.cell, W.val (t.fam W r) x = 0

theorem fam_local : ∀ (t : Tree) (r : t.L → W.Read W.cell), W.Local (t.fam W r)
  | .leaf, r => .cell (r ())
  | .node s t, _ => .joint _ _ (fam_local s _) (fam_local t _)

theorem fam_PR : ∀ (t : Tree) (r : t.L → W.Read W.cell), t.PR W (t.fam W r)
  | .leaf, _ => trivial
  | .node s t, _ => ⟨_, _, fam_PR s _, fam_PR t _, rfl⟩

theorem val_node (s t : Tree) (r : (Tree.node s t).L → W.Read W.cell) (x : W.E (W.comp (s.sys W) (t.sys W))) :
    W.val ((Tree.node s t).fam W r) x =
      W.val (s.fam W fun i => r (.inl i)) (W.condR (t.fam W fun i => r (.inr i)) x) :=
  W.val_joint _ _ _

theorem hid_cond {s t : Tree} {x : W.E (W.comp (s.sys W) (t.sys W))} (h : Hid W (.node s t) x)
    (r : t.L → W.Read W.cell) : Hid W s (W.condR (t.fam W r) x) := fun e => by
  have := h (Sum.elim e r)
  rwa [val_node] at this

theorem hid_two {x : W.P} : Hid W .two x ↔ Pair.Hidden x :=
  ⟨fun h e r => (W.val_joint e r x).symm.trans (h (Sum.elim (fun _ => e) fun _ => r)),
    fun h r => (W.val_joint _ _ x).trans (h _ _)⟩

/-- **No step makes hidden numbers visible.** -/
theorem doing_hidden {Z : W.Labels} (X : W.Exact)
    (hp : ∀ (G : W.Contact) (z : W.P), Pair.Hidden z → Pair.Hidden (G.g z)) {s t : Tree}
    {F : W.E (s.sys W) →ₗ[ℝ] W.E (t.sys W)} (hF : Doing W Z s t F) : ∀ x, Hid W s x → Hid W t (F x) := by
  have leaf0 : ∀ x : W.V, Hid W .leaf x → x = 0 := fun x h => cell_fixed X fun r => h fun _ => r
  induction hF with
  | rel s t σ => exact fun x h r => (Z.rel_val s t σ r x).trans (h _)
  | pair G _ => exact fun x h => hid_two.2 (hp G x (hid_two.1 h))
  | contact G s _ =>
    intro x h r
    refine (val_node (.two) s r _).trans ?_
    have e := G.natural (s.sys W) (s.fam W fun i => r (.inr i)) (fam_local s _) x
    exact (congrArg _ e).trans (hid_two.2 (hp G _ (hid_two.1 (hid_cond (s := .two) h _))) _)
  | cell C => intro x h; rw [leaf0 x h, map_zero]; exact fun r => map_zero _
  | change C s =>
    intro x h r
    refine (val_node (.leaf) s r _).trans ?_
    have e := C.natural (s.sys W) (s.fam W fun i => r (.inr i)) (fam_local s _) x
    rw [leaf0 _ (hid_cond (s := .leaf) h _), map_zero] at e
    exact (congrArg _ e).trans (map_zero _)
  | fresh s y _ =>
    intro x h r
    refine (val_node s (.leaf) r _).trans ?_
    refine (congrArg _ (W.condR_prod _ x y)).trans ?_
    rw [map_smul, h, smul_zero]
  | comp _ _ i1 i2 => exact fun x h => i2 _ (i1 x h)

/-- every vector is a difference of two multiples of states -/
theorem split (s : W.Sys) (z : W.E s) : ∃ p q : ℝ, 0 ≤ p ∧ 0 ≤ q ∧ ∃ x ∈ W.Ω s, ∃ y ∈ W.Ω s, z = p • x - q • y := by
  obtain ⟨x0, hx0⟩ := W.Ω_nonempty s
  have add : ∀ p p' : ℝ, 0 ≤ p → 0 ≤ p' → ∀ x ∈ W.Ω s, ∀ x' ∈ W.Ω s, ∃ y ∈ W.Ω s, p • x + p' • x' = (p + p') • y := by
    intro p p' hp hp' x hx x' hx'
    by_cases h : p + p' = 0
    · have h1 : p = 0 := by linarith
      have h2 : p' = 0 := by linarith
      exact ⟨x, hx, by simp [h1, h2]⟩
    have h0 : 0 < p + p' := lt_of_le_of_ne (by linarith) (Ne.symm h)
    refine ⟨(p / (p + p')) • x + (p' / (p + p')) • x', W.Ω_convex s hx hx' (by positivity) (by positivity)
      (by field_simp), ?_⟩
    rw [smul_add, smul_smul, smul_smul, mul_div_cancel₀ _ h, mul_div_cancel₀ _ h]
  have hz : z ∈ Submodule.span ℝ (W.Ω s) := by rw [W.Ω_span]; trivial
  induction hz using Submodule.span_induction with
  | mem x hx => exact ⟨1, 0, by norm_num, le_rfl, x, hx, x, hx, by simp⟩
  | zero => exact ⟨0, 0, le_rfl, le_rfl, x0, hx0, x0, hx0, by simp⟩
  | add z z' _ _ h h' =>
    obtain ⟨p, q, hp, hq, x, hx, y, hy, rfl⟩ := h
    obtain ⟨p', q', hp', hq', x', hx', y', hy', rfl⟩ := h'
    obtain ⟨a, ha, e1⟩ := add p p' hp hp' x hx x' hx'
    obtain ⟨b, hb, e2⟩ := add q q' hq hq' y hy y' hy'
    exact ⟨p + p', q + q', by positivity, by positivity, a, ha, b, hb, by rw [← e1, ← e2]; module⟩
  | smul r _ _ h =>
    obtain ⟨p, q, hp, hq, x, hx, y, hy, rfl⟩ := h
    rcases le_total 0 r with hr | hr
    · exact ⟨r * p, r * q, by positivity, by positivity, x, hx, y, hy, by module⟩
    · exact ⟨-r * q, -r * p, mul_nonneg (by linarith) hq, mul_nonneg (by linarith) hp, y, hy, x, hx, by module⟩

/-- on states the trivial reading of every cell has result one -/
theorem fam_one : ∀ (t : Tree), ∀ x ∈ W.Ω (t.sys W), W.val (t.fam W fun _ => W.one _) x = 1
  | .leaf, x, hx => (congrArg (fun f => f x) (W.val_one _)).trans (W.Ω_unit hx)
  | .node s t, x, hx => by
    have k : ∀ y : W.E (t.sys W), W.val (t.fam W fun _ => W.one _) y = W.val (W.one _) y := fun y => by
      have : W.val (t.fam W fun _ => W.one _) = W.val (W.one _) := ext_states fun y hy => by
        rw [fam_one t y hy, W.val_one, W.Ω_unit hy]
      rw [this]
    exact (W.val_joint _ _ x).trans ((W.val_joint' _ _ x).symm.trans ((k _).trans ((W.val_joint' _ _ x).trans
      (fam_one s _ (W.condR_one_mem hx)))))

/-- **Single-cell readings are enough for every group**, once no contact makes hidden numbers visible. -/
theorem sep_of_pair {Z : W.Labels} (X : W.Exact) (hC : W.CountAlike Z)
    (hp : ∀ (G : W.Contact) (z : W.P), Pair.Hidden z → Pair.Hidden (G.g z)) (t : Tree) : t.Sep W := by
  intro z h
  have hz : Hid W t z := fun r => h _ (fam_PR t r)
  obtain ⟨p, q, hp0, hq0, x, hx, y, hy, rfl⟩ := split _ z
  have h1 := hz fun _ => W.one _
  rw [map_sub, map_smul, map_smul, fam_one t x hx, fam_one t y hy] at h1
  have hpq : q = p := by simp at h1; linarith
  subst hpq
  by_cases h0 : q = 0
  · simp [h0]
  have hxy : Hid W t (x - y) := fun r => by
    have := hz r
    rw [← smul_sub, map_smul] at this
    exact (smul_eq_zero.1 this).resolve_left h0
  have : x = y := hC t x hx y hy fun s F hF r => by
    have := doing_hidden X hp hF _ hxy r
    rwa [map_sub, map_sub, sub_eq_zero] at this
  rw [this, sub_self]

end Count

variable {Z : W.Labels} (X : W.Exact) (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
include hU G

/-- **The two rules give principle 4 and more.** Exact questions; a sharp cell is linked to nothing; a
record with a blank start for every sharp question; three parameters per cell; the two rules. Then
single-cell readings fix the state of every group of cells. -/
theorem sep_of_rules (h3 : finrank ℝ W.V0 = 3) (hC : W.CountAlike Z) (t : Tree) : t.Sep W :=
  Count.sep_of_pair X hC (fun K z hz => Pair.contact_hidden Z X hU (fun ha => G ha) h3 K.g_mem hz) t

/-- The same for all systems, in a world made only of cells. -/
theorem notes_of_rules (h3 : finrank ℝ W.V0 = 3) (hC : W.CountAlike Z) (H : W.OnlyCells) : W.Notes := by
  intro s t x y h
  obtain ⟨s, rfl⟩ := H s
  obtain ⟨t, rfl⟩ := H t
  exact fix_diff (Tree.PR.isLocal s) (Tree.PR.isLocal t) (sep_of_rules X hU (fun ha => G ha) h3 hC (.node s t)) x y h

end World
end OIBridge.Cells
