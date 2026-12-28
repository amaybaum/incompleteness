import OIBridge.CellsGradual
import OIBridge.CellsLinksModel

/-! # Control: a record of a quantum bit arises gradually

The controlled flip is reached from "nothing" through the contacts `a ⊗ 1 + (1 - a) ⊗ v`, where `v` turns
the recorder about its axis `pl`. So the hypotheses of `CellsGradual` hold together. -/

set_option linter.unusedSectionVars false

namespace OIBridge.Cells.Qu
open Matrix Complex
open scoped ComplexOrder Kronecker

/-- the flip carried out only if the answer is "no", with a turn `v` in place of the flip -/
def CV (a v : C2) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ := a ⊗ₖ (1 : C2) + (1 - a) ⊗ₖ v

theorem CV_star {a v : C2} (hs : aᴴ = a) : (CV a v)ᴴ = CV a vᴴ := by
  rw [CV, CV, conjTranspose_add, conjTranspose_kronecker, conjTranspose_kronecker, conjTranspose_sub, conjTranspose_one, hs]

theorem CV_unit {a v : C2} (h : Pj a) (hs : aᴴ = a) (hv : vᴴ * v = 1) : (CV a v)ᴴ * CV a v = 1 := by
  have h1 : a * (1 - a) = 0 := by rw [mul_sub, mul_one, h.1, sub_self]
  have h2 : (1 - a) * a = 0 := by rw [sub_mul, one_mul, h.1, sub_self]
  rw [CV_star hs, CV, CV]
  simp only [add_mul, mul_add, ← mul_kronecker_mul, one_mul, mul_one, h.1, h.not.1, h1, h2, zero_kronecker, hv, add_zero, zero_add]
  rw [← add_kronecker, add_sub_cancel, one_kronecker_one]

theorem CV_keeps {a v : C2} (h : Pj a) (hs : aᴴ = a) (hv : vᴴ * v = 1)
    (x : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) :
    (a * pRm (1 : C2) (CV a v * x * (CV a v)ᴴ)).trace = (a * pRm (1 : C2) x).trace := by
  have h1 : a * (1 - a) = 0 := by rw [mul_sub, mul_one, h.1, sub_self]
  have h2 : (1 - a) * a = 0 := by rw [sub_mul, one_mul, h.1, sub_self]
  have hc : (CV a v)ᴴ * (a ⊗ₖ (1 : C2)) = (a ⊗ₖ (1 : C2)) * (CV a v)ᴴ := by
    rw [CV_star hs, CV]; simp only [add_mul, mul_add, ← mul_kronecker_mul, one_mul, mul_one, h1, h2]
  rw [trace_pRm, trace_pRm, ← mul_assoc, ← mul_assoc, trace_mul_comm, ← mul_assoc, ← mul_assoc, hc,
    mul_assoc _ _ (CV a v), CV_unit h hs hv, mul_one]

theorem CV_ext {κ : Type} [Fintype κ] [DecidableEq κ] {a v : C2} (h : Pj a) (hs : aᴴ = a) (hv : vᴴ * v = 1) :
    (CV a v ⊗ₖ (1 : Matrix κ κ ℂ))ᴴ * (CV a v ⊗ₖ (1 : Matrix κ κ ℂ)) = 1 := by
  rw [conjTranspose_kronecker, ← mul_kronecker_mul, CV_unit h hs hv, conjTranspose_one, one_mul, one_kronecker_one]

def cvE {κ : Type} [Fintype κ] [DecidableEq κ] {a v : C2} (h : Pj a) (hs : aᴴ = a) (hv : vᴴ * v = 1) :
    H ((Fin 2 × Fin 2) × κ) ≃ₗ[ℝ] H ((Fin 2 × Fin 2) × κ) := cj (CV a v ⊗ₖ (1 : Matrix κ κ ℂ)) (CV_ext h hs hv)

theorem cvE_nat {κ : Type} [Fintype κ] [DecidableEq κ] {a v : C2} (h : Pj a) (hs : aᴴ = a) (hv : vᴴ * v = 1)
    (r : H κ) (z : H ((Fin 2 × Fin 2) × κ)) : pR r (cvE h hs hv z) = cj (CV a v) (CV_unit h hs hv) (pR r z) :=
  Subtype.ext (pRm_conj (r : Matrix κ κ ℂ) (CV a v) (z : Matrix ((Fin 2 × Fin 2) × κ) ((Fin 2 × Fin 2) × κ) ℂ))

def cvR {a v : C2} (h : Pj a) (hs : aᴴ = a) (hv : vᴴ * v = 1) (R : Tr) :
    H ((Fin 2 × Fin 2) × I R) ≃ₗ[ℝ] H ((Fin 2 × Fin 2) × I R) := cvE h hs hv
theorem cvR_mem {a v : C2} (h : Pj a) (hs : aᴴ = a) (hv : vᴴ * v = 1) (R : Tr) (x : H ((Fin 2 × Fin 2) × I R)) :
    cvR h hs hv R x ∈ D _ ↔ x ∈ D _ := cj_mem _ (CV_ext h hs hv) x
theorem cvR_nat {a v : C2} (h : Pj a) (hs : aᴴ = a) (hv : vᴴ * v = 1) (R : Tr) (r : Rd (I R))
    (z : H ((Fin 2 × Fin 2) × I R)) : pR r.1 (cvR h hs hv R z) = cj (CV a v) (CV_unit h hs hv) (pR r.1 z) :=
  cvE_nat h hs hv r.1 z

/-- the contact with a turn `v` -/
def cvc {a v : C2} (h : Pj a) (hs : aᴴ = a) (hv : vᴴ * v = 1) : QW.Contact where
  g := cj (ι := Fin 2 × Fin 2) (CV a v) (CV_unit h hs hv)
  g_mem := cj_mem (ι := Fin 2 × Fin 2) (CV a v) (CV_unit h hs hv)
  ext := cvR h hs hv
  ext_mem := cvR_mem h hs hv
  natural R r _ z := cvR_nat h hs hv R r z

/-- the turn of the recorder about `pl` -/
noncomputable def turn (t : ℝ) : C2 := pl + ((Real.cos (Real.pi * t) : ℂ) + Real.sin (Real.pi * t) * Complex.I) • (1 - pl)

theorem turn_unit (t : ℝ) : (turn t)ᴴ * turn t = 1 := by
  have hz : (starRingEnd ℂ) ((Real.cos (Real.pi * t) : ℂ) + Real.sin (Real.pi * t) * Complex.I) *
      ((Real.cos (Real.pi * t) : ℂ) + Real.sin (Real.pi * t) * Complex.I) = 1 := by
    have h : ((Real.sin (Real.pi * t) ^ 2 + Real.cos (Real.pi * t) ^ 2 : ℝ) : ℂ) = 1 := by
      rw [Real.sin_sq_add_cos_sq]; rfl
    push_cast at h
    simp only [map_add, map_mul, Complex.conj_ofReal, Complex.conj_I]
    push_cast
    linear_combination h - (Complex.sin (Real.pi * t)) ^ 2 * Complex.I_sq
  have h1 : pl * (1 - pl) = 0 := by rw [mul_sub, mul_one, pl_pj.1, sub_self]
  have h2 : (1 - pl) * pl = 0 := by rw [sub_mul, one_mul, pl_pj.1, sub_self]
  rw [turn]
  generalize ((Real.cos (Real.pi * t) : ℂ) + Real.sin (Real.pi * t) * Complex.I) = z at hz ⊢
  rw [conjTranspose_add, conjTranspose_smul, pl_star, not_star pl_star]
  simp only [add_mul, mul_add, Matrix.smul_mul, Matrix.mul_smul, pl_pj.1, h1, h2, pl_pj.not.1, smul_zero, zero_add, add_zero, smul_smul]
  first
    | rw [Complex.star_def, hz, one_smul, add_sub_cancel]
    | rw [Complex.star_def, mul_comm z, hz, one_smul, add_sub_cancel]

theorem turn_zero : turn 0 = 1 := by simp [turn]
theorem turn_one : turn 1 = sx := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [turn, pl, sx] <;> norm_num

theorem expand {ι : Type} [Fintype ι] (A B m : Matrix ι ι ℂ) (c s : ℝ) (h : s ^ 2 + c ^ 2 = 1) :
    (A + ((c : ℂ) + s * Complex.I) • B) * m * (A + ((c : ℂ) - s * Complex.I) • B) =
      (A * m * A + B * m * B) + c • (A * m * B + B * m * A) + s • (Complex.I • (B * m * A - A * m * B)) := by
  have h' : ((s ^ 2 + c ^ 2 : ℝ) : ℂ) = 1 := by rw [h]; rfl
  push_cast at h'
  have key : ∀ z w : ℂ, (A + z • B) * m * (A + w • B) =
      A * m * A + w • (A * m * B) + (z • (B * m * A) + (z * w) • (B * m * B)) := fun z w => by
    simp only [add_mul, mul_add, Matrix.smul_mul, Matrix.mul_smul, smul_smul]
    rw [mul_comm w z]; abel
  rw [key]
  ext i j
  simp only [Matrix.add_apply, Matrix.smul_apply, Matrix.sub_apply, smul_eq_mul, Complex.real_smul]
  linear_combination ((B * m * B) i j) * h' - (s : ℂ) ^ 2 * (B * m * B) i j * Complex.I_sq

theorem cv_keeps {a : H (Fin 2)} (ha : QW.Sharp a) {v : C2} (hv : vᴴ * v = 1) (h) (x : H (Fin 2 × Fin 2)) :
    pair (ask a).m (pR oneH (cj (CV (a : C2) v) h x)) = pair (ask a).m (pR oneH x) := by
  have hp := (sharp_iff a).1 ha
  rw [ask_val hp, ask_val hp]
  exact congrArg Complex.re (CV_keeps hp (herm a) hv (x : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ))

/-- the image of a state under the contact is a fixed state plus two fixed ones times `cos` and `sin` -/
theorem CV_parts {a : C2} (hs : aᴴ = a) (x : H (Fin 2 × Fin 2)) : ∃ X Y Z : H (Fin 2 × Fin 2), ∀ (t : ℝ) h,
    cj (CV a (turn t)) h x = X + Real.cos (Real.pi * t) • Y + Real.sin (Real.pi * t) • Z := by
  let A : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ := a ⊗ₖ (1 : C2) + (1 - a) ⊗ₖ pl
  let B : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ := (1 - a) ⊗ₖ (1 - pl)
  let m : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ := x
  have hA : Aᴴ = A := by
    simp only [A, conjTranspose_add, conjTranspose_kronecker, conjTranspose_one, hs, pl_star, not_star hs]
  have hB : Bᴴ = B := by simp only [B, conjTranspose_kronecker, not_star hs, not_star pl_star]
  have hm : mᴴ = m := herm x
  refine ⟨⟨A * m * A + B * m * B, ?_⟩, ⟨A * m * B + B * m * A, ?_⟩,
    ⟨Complex.I • (B * m * A - A * m * B), ?_⟩, fun t h => Subtype.ext ?_⟩
  · change (_)ᴴ = _; simp only [conjTranspose_add, conjTranspose_mul, hA, hB, hm, mul_assoc]
  · change (_)ᴴ = _; simp only [conjTranspose_add, conjTranspose_mul, hA, hB, hm, mul_assoc]; abel
  · change (_)ᴴ = _
    simp only [conjTranspose_smul, conjTranspose_sub, conjTranspose_mul, hA, hB, hm, mul_assoc, Complex.star_def,
      Complex.conj_I, neg_smul, ← smul_neg, neg_sub]
  · have e : CV a (turn t) = A + ((Real.cos (Real.pi * t) : ℂ) + Real.sin (Real.pi * t) * Complex.I) • B := by
      simp only [CV, turn, A, B, kronecker_add, kronecker_smul, add_assoc]
    have e' : (CV a (turn t))ᴴ = A + ((Real.cos (Real.pi * t) : ℂ) - Real.sin (Real.pi * t) * Complex.I) • B := by
      rw [e, conjTranspose_add, conjTranspose_smul, hA, hB, Complex.star_def]
      simp only [map_add, map_mul, Complex.conj_ofReal, Complex.conj_I, mul_neg, ← sub_eq_add_neg]
    refine (congrArg₂ (fun u v => u * m * v) e e').trans ?_
    exact expand A B m _ _ (Real.sin_sq_add_cos_sq _)

/-- **The record of a quantum bit arises gradually.** -/
theorem rec_gradual {a : H (Fin 2)} (ha : QW.Sharp a) : Nonempty (World.Gradual exact a (rec ha).toContact) := by
  have hp := (sharp_iff a).1 ha
  refine ⟨⟨fun t => cvc hp (herm a) (turn_unit t), fun x => ?_, fun x => ?_, fun x => ?_, fun t x _ => ?_⟩⟩
  · obtain ⟨X, Y, Z, e⟩ := CV_parts (herm a) x
    have : (fun t : unitInterval => (cvc hp (herm a) (turn_unit t)).g x) =
        fun t : unitInterval => X + Real.cos (Real.pi * t) • Y + Real.sin (Real.pi * t) • Z :=
      funext fun t => e t (CV_unit hp (herm a) (turn_unit t))
    rw [this]
    have c1 : Continuous fun t : unitInterval => Real.cos (Real.pi * t) := by fun_prop
    have c2 : Continuous fun t : unitInterval => Real.sin (Real.pi * t) := by fun_prop
    exact (continuous_const.add (c1.smul continuous_const)).add (c2.smul continuous_const)
  · refine Subtype.ext ?_
    change CV (a : C2) (turn ((0 : unitInterval) : ℝ)) * _ * (CV (a : C2) (turn ((0 : unitInterval) : ℝ)))ᴴ = _
    have : CV (a : C2) (turn ((0 : unitInterval) : ℝ)) = 1 := by
      rw [Set.Icc.coe_zero, turn_zero, CV, ← add_kronecker, add_sub_cancel, one_kronecker_one]
    rw [this, conjTranspose_one, one_mul, mul_one]
  · refine Subtype.ext ?_
    change CV (a : C2) (turn ((1 : unitInterval) : ℝ)) * _ * (CV (a : C2) (turn ((1 : unitInterval) : ℝ)))ᴴ = _
    rw [Set.Icc.coe_one, turn_one]; rfl
  · exact cv_keeps ha (turn_unit t) (CV_unit hp (herm a) (turn_unit t)) x

/-- **Control.** All hypotheses of `bits_of_gradual` hold together. -/
theorem gradual_holds : ∃ (W : World) (Z : W.Labels) (H : World.Common W Z) (b : W.V) (_ : W.Sharp b)
    (g : World.Record H.X b), World.Coherent Z g.toContact ∧ Nonempty (World.Gradual H.X b g.toContact) ∧
      World.CountAlike W Z :=
  ⟨QW, labels, common, st k0 k0_star, k0_sharp, rec k0_sharp,
    ctc_coh ((sharp_iff _).1 k0_sharp) (herm _), rec_gradual k0_sharp, count_alike⟩

end OIBridge.Cells.Qu

#print axioms OIBridge.Cells.Qu.gradual_holds
