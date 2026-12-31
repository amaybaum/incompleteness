import E2
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
import Mathlib.Tactic.Module

/-!
# Geometry for the exterior prediction bound

Every sign used in the application comes from a finite span of measured cells.
There is no completeness or dimension hypothesis on the ambient space. The
two blocks are kept separate throughout, including the two wrong-guess terms.
-/

noncomputable section
namespace Origin

open scoped RealInnerProductSpace InnerProductSpace
open Submodule

structure SignOp (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] where
  op : E →ₗ[ℝ] E
  sym : ∀ v w, ⟪op v,w⟫ = ⟪v,op w⟫
  iso : ∀ v, ‖op v‖ = ‖v‖

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The remote setting and its answer together index the cells on each side. -/
def side {I : Type*} (F : I → Bool → Bool → E) (a : Bool) : Submodule ℝ E :=
  span ℝ (Set.range fun i : I × Bool => F i.1 a i.2)

theorem sides_orthogonal {I : Type*} (F : I → Bool → Bool → E)
    (h : ∀ i j b d, ⟪F i true b, F j false d⟫ = 0) :
    side F false ≤ (side F true)ᗮ := by
  apply span_le.mpr
  rintro _ ⟨⟨j,d⟩, rfl⟩
  change F j false d ∈ (side F true)ᗮ
  have hs : side F true ≤ (ℝ ∙ F j false d)ᗮ := by
    apply span_le.mpr
    rintro _ ⟨⟨i,b⟩, rfl⟩
    exact mem_orthogonal_singleton_iff_inner_left.mpr (h i j b d)
  exact ((side F true).mem_orthogonal _).mpr fun _ hw =>
    mem_orthogonal_singleton_iff_inner_left.mp (hs hw)

/-- Mathlib reflection is twice the orthogonal projection minus identity.
The same construction works on either wing and for any shared setting. -/
theorem buildSign {I : Type*} [Finite I] (F : I → Bool → Bool → E)
    (h : ∀ i j b d, ⟪F i true b, F j false d⟫ = 0) :
    ∃ X : SignOp E, ∀ i a b, X.op (F i a b) = if a then F i a b else -(F i a b) := by
  let L := side F true
  let : FiniteDimensional ℝ L :=
    FiniteDimensional.span_of_finite ℝ (Set.finite_range _)
  let : CompleteSpace L := FiniteDimensional.complete ℝ L
  let X : SignOp E :=
    { op := L.reflection.toLinearEquiv.toLinearMap
      sym := fun v w => L.reflection.inner_map_eq_flip v w
      iso := fun v => L.reflection.norm_map v }
  refine ⟨X, fun i a b => ?_⟩
  have hi : F i a b ∈ side F a := subset_span (Set.mem_range_self (f :=
    fun k : I × Bool => F k.1 a k.2) (i,b))
  cases a with
  | false =>
    exact L.reflection_mem_subspace_orthogonalComplement_eq_neg (sides_orthogonal F h hi)
  | true => exact L.reflection_mem_subspace_eq_self hi

def Cancels (X Y : SignOp E) (s t : E) : Prop :=
  ⟪s-t,t⟫ = 0 ∧ ⟪s-t,X.op t⟫ = 0 ∧ ⟪s-t,Y.op t⟫ = 0

def half (X Y : SignOp E) : E →ₗ[ℝ] E := (1/2 : ℝ) • (X.op - Y.op)

theorem half_apply (X Y : SignOp E) (v : E) :
    half X Y v = (1/2 : ℝ) • (X.op v - Y.op v) := rfl

theorem half_sym (X Y : SignOp E) (v w : E) :
    ⟪half X Y v,w⟫ = ⟪v,half X Y w⟫ := by
  rw [half_apply, half_apply, real_inner_smul_left, real_inner_smul_right,
      inner_sub_left, inner_sub_right, X.sym, Y.sym]

theorem half_contract (X Y : SignOp E) (v : E) : ‖half X Y v‖ ≤ ‖v‖ := by
  rw [half_apply, norm_smul, Real.norm_of_nonneg (by norm_num : (0:ℝ) ≤ 1/2)]
  have h := norm_sub_le (X.op v) (Y.op v)
  rw [X.iso, Y.iso] at h
  linarith only [h]

theorem half_disagree (X Y : SignOp E) (u v : E)
    (xu : X.op u = u) (yu : Y.op u = -u)
    (xv : X.op v = -v) (yv : Y.op v = v) :
    half X Y u = u ∧ half X Y v = -v := by
  constructor
  · rw [half_apply, xu, yu]
    module
  · rw [half_apply, xv, yv]
    module

theorem half_vanish (X Y : SignOp E) (p : E) (h : X.op p = Y.op p) :
    half X Y p = 0 := by
  rw [half_apply, h, sub_self, smul_zero]

theorem quad (X Y : SignOp E) (v : E) :
    0 ≤ ⟪v,v⟫ - ⟪v,half X Y v⟫ ∧ 0 ≤ ⟪v,v⟫ + ⟪v,half X Y v⟫ := by
  have h := (abs_real_inner_le_norm v (half X Y v)).trans
    (mul_le_mul_of_nonneg_left (half_contract X Y v) (norm_nonneg v))
  rw [real_inner_self_eq_norm_sq, sq]
  exact ⟨sub_nonneg.mpr (abs_le.mp h).2, by linarith only [(abs_le.mp h).1]⟩

theorem half_cancel (X Y : SignOp E) (s t : E) (hc : Cancels X Y s t) :
    ⟪s-t,half X Y t⟫ = 0 ∧ ⟪t,half X Y (s-t)⟫ = 0 ∧
    ⟪t,half X Y s⟫ = ⟪t,half X Y t⟫ := by
  have h : ⟪s-t,half X Y t⟫ = 0 := by
    rw [half_apply, real_inner_smul_right, inner_sub_right, hc.2.1, hc.2.2, sub_self, mul_zero]
  have h' : ⟪t,half X Y (s-t)⟫ = 0 := by
    rw [← half_sym, real_inner_comm, h]
  refine ⟨h,h',?_⟩
  rw [map_sub, inner_sub_right] at h'
  exact sub_eq_zero.mp h'

/-- Controls the signed contribution even in a block in which the guess is wrong. -/
theorem wrong (X Y : SignOp E) (s t : E) (hc : Cancels X Y s t) :
    |⟪t,half X Y s⟫| ≤ ‖t‖^2 := by
  rw [(half_cancel X Y s t hc).2.2, sq]
  exact (abs_real_inner_le_norm t _).trans
    (mul_le_mul_of_nonneg_left (half_contract X Y t) (norm_nonneg t))

/-- Use the agreement vector in the nullspace. This works with zero mass. -/
theorem agreement_cap (X Y : SignOp E) (s p : E)
    (hp : X.op p = Y.op p) (hs : ⟪s,p⟫ = ‖p‖^2) :
    ⟪s,half X Y s⟫ ≤ ‖s‖^2 - ‖p‖^2 := by
  have hz := half_vanish X Y p hp
  have ho : ⟪p,half X Y s⟫ = 0 := by rw [← half_sym, hz, inner_zero_left]
  have h := (quad X Y (s-p)).1
  rw [map_sub, hz, sub_zero, inner_sub_left, inner_sub_right, inner_sub_right,
      inner_sub_left, ho, real_inner_comm s p, hs, real_inner_self_eq_norm_sq,
      real_inner_self_eq_norm_sq] at h
  linarith only [h]

/-- The two forms are evaluated at 9t+6v-8p and 3t+18v-8p.
These are three times the analytic certificate vectors. -/
theorem forms (X Y : SignOp E) (s t p : E) (hc : Cancels X Y s t)
    (hp : X.op p = Y.op p) (hs : ⟪s,p⟫ = ‖p‖^2) :
    let h := ⟪t,half X Y s⟫
    let k := ⟪s,half X Y s⟫
    let a := ⟪t,p⟫
    let b := ⟪s-t,p⟫
    0 ≤ 81*‖t‖^2 + 36*(‖s‖^2-‖t‖^2) + 64*(a+b) - 48*(3*a+2*b) - (81*h+36*(k-h)) ∧
    0 ≤ 9*‖t‖^2 + 324*(‖s‖^2-‖t‖^2) + 64*(a+b) - 48*(a+6*b) + (9*h+324*(k-h)) := by
  let v := s-t
  have vt : ⟪v,t⟫ = 0 := hc.1
  have tv : ⟪t,v⟫ = 0 := by rw [real_inner_comm, vt]
  have ht : ⟪t,half X Y t⟫ = ⟪t,half X Y s⟫ := (half_cancel X Y s t hc).2.2.symm
  have vkt : ⟪v,half X Y t⟫ = 0 := (half_cancel X Y s t hc).1
  have tkv : ⟪t,half X Y v⟫ = 0 := (half_cancel X Y s t hc).2.1
  have hst : t+v = s := add_sub_cancel _ _
  have hv : ⟪v,v⟫ = ‖s‖^2 - ‖t‖^2 := by
    have e : ⟪t+v,t+v⟫ = ‖s‖^2 := by rw [hst, real_inner_self_eq_norm_sq]
    rw [inner_add_left, inner_add_right, inner_add_right, vt, tv, real_inner_self_eq_norm_sq] at e
    linarith only [e]
  have kv : ⟪v,half X Y v⟫ = ⟪s,half X Y s⟫ - ⟪t,half X Y s⟫ := by
    have e : ⟪t+v,half X Y (t+v)⟫ = ⟪s,half X Y s⟫ := by rw [hst]
    rw [map_add, inner_add_left, inner_add_right, inner_add_right, tkv, vkt, ht] at e
    linarith only [e]
  have hz := half_vanish X Y p hp
  have pk (w : E) : ⟪p,half X Y w⟫ = 0 := by rw [← half_sym, hz, inner_zero_left]
  have pp : ⟪p,p⟫ = ⟪t,p⟫ + ⟪v,p⟫ := by
    rw [← inner_add_left, hst, hs, real_inner_self_eq_norm_sq]
  have form (m n : ℝ) :
      let d := m • t + n • v - (8:ℝ) • p
      ⟪d,d⟫ = m^2*‖t‖^2 + n^2*(‖s‖^2-‖t‖^2) + 64*(⟪t,p⟫+⟪v,p⟫) -
        16*(m*⟪t,p⟫+n*⟪v,p⟫) ∧
      ⟪d,half X Y d⟫ = m^2*⟪t,half X Y s⟫ + n^2*(⟪s,half X Y s⟫-⟪t,half X Y s⟫) := by
    dsimp only
    constructor
    · simp only [inner_add_left, inner_add_right, inner_sub_left, inner_sub_right,
        real_inner_smul_left, real_inner_smul_right, vt, tv, hv, real_inner_comm t p,
        real_inner_comm v p, pp, real_inner_self_eq_norm_sq t]
      ring
    · simp only [map_add, map_sub, map_smul, hz, smul_zero, sub_zero,
        inner_add_left, inner_add_right, inner_sub_left, real_inner_smul_left, real_inner_smul_right,
        pk, vkt, tkv, kv, ht]
      ring
  dsimp only
  constructor
  · have e := (quad X Y ((9:ℝ) • t + (6:ℝ) • v - (8:ℝ) • p)).1
    rw [(form 9 6).1, (form 9 6).2] at e
    linarith only [e]
  · have e := (quad X Y ((3:ℝ) • t + (18:ℝ) • v - (8:ℝ) • p)).2
    rw [(form 3 18).1, (form 3 18).2] at e
    linarith only [e]

/-- Combine the two blocks. All inputs here are proved from measured data
in the application. In the second block the half-difference is reversed. -/
theorem finish (X Y U W : SignOp E) (s r t u z w p q : E) (G : ℝ)
    (ct : Cancels X Y s t) (cu : Cancels X Y s u)
    (cz : Cancels U W r z) (cw : Cancels U W r w)
    (hs : ‖s‖^2 + ‖r‖^2 = 1)
    (ht : ‖t‖^2 + ‖z‖^2 = 2/5) (hu : ‖u‖^2 + ‖w‖^2 = 2/5)
    (hG : G = (1/2) * (‖t‖^2 / (2/5) + ‖w‖^2 / (2/5)))
    (htX : ⟪t, X.op s⟫ + ⟪z, U.op r⟫ = 1/5)
    (huX : ⟪u, X.op s⟫ + ⟪w, U.op r⟫ = -(1/5))
    (htY : ⟪t, Y.op s⟫ + ⟪z, W.op r⟫ = -(1/5))
    (huY : ⟪u, Y.op s⟫ + ⟪w, W.op r⟫ = 1/5)
    (hsp : ⟪s,p⟫ = ‖p‖^2) (hrq : ⟪r,q⟫ = ‖q‖^2)
    (hpq : ‖p‖^2 + ‖q‖^2 = 7/10)
    (hp : X.op p = Y.op p) (hq : U.op q = W.op q) :
    2/105 ≤ 1-G := by
  let h := ⟪t,half X Y s⟫ + ⟪w,half W U r⟫
  let k := ⟪s,half X Y s⟫ + ⟪r,half W U r⟫
  let a := ⟪t,p⟫ + ⟪w,q⟫
  let b := ⟪s-t,p⟫ + ⟪r-w,q⟫
  let δ := ‖u‖^2 + ‖z‖^2
  have cw' : Cancels W U r w := ⟨cw.1,cw.2.2,cw.2.1⟩
  have hmom : h + ⟪z,half U W r⟫ - ⟪u,half X Y s⟫ = 2/5 := by
    simp only [h, half_apply, real_inner_smul_right, inner_sub_right]
    linarith only [htX, huX, htY, huY]
  have hh : 2/5 - δ ≤ h := by
    unfold δ
    linarith only [hmom, (abs_le.mp (wrong U W r z cz)).2, (abs_le.mp (wrong X Y s u cu)).1]
  have hk : k ≤ 3/10 := by
    unfold k
    linarith only [agreement_cap X Y s p hp hsp, agreement_cap W U r q hq.symm hrq, hs, hpq]
  have hab : a+b = 7/10 := by
    simp only [a, b, inner_sub_left, hsp, hrq]
    linarith only [hpq]
  have f := forms X Y s t p ct hp hsp
  have g := forms W U r w q cw' hq.symm hrq
  refine HistoryCertificate.error_floor (‖t‖^2 + ‖w‖^2) h k a b δ G ?_ ?_ hh hk hab ?_ ?_
  · unfold δ
    linarith only [ht, hu]
  · unfold δ
    linarith only [ht, hu, hG]
  · unfold a b h k
    linarith only [f.1, g.1, hs]
  · unfold a b h k
    linarith only [f.2, g.2, hs]

#print axioms sides_orthogonal
#print axioms buildSign
#print axioms half_sym
#print axioms half_contract
#print axioms half_disagree
#print axioms forms
#print axioms finish

end Origin
