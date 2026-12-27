import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import OIBridge.EqvK2Schema
import OIBridge.ReferenceExtension

/-! # Isotropic recovery from a fair binary report

The real coordinate model allows affine offsets. The calibrated endpoint concerns
the specified branch probabilities and uses a paired proper orientation derived
from the Gram spectrum of the encoding block.
-/

open Matrix
open scoped BigOperators

namespace RecoveryBounds

noncomputable section

abbrev Block := Matrix (Fin 3) (Fin 3) ℝ
abbrev Vec := Fin 3 → ℝ

def Proper (Q : Block) : Prop := Qᵀ * Q = 1 ∧ Q.det = 1

def pairing (Q M : Block) : ℝ := (Qᵀ * M).trace

def bellProbability (Q M : Block) : ℝ := (1 + pairing Q M) / 4

structure SingularFrame (T : Block) where
  U : Block
  V : Block
  s : Vec
  positive : ∀ i, 0 < s i
  U_orthogonal : Uᵀ * U = 1
  V_orthogonal : Vᵀ * V = 1
  factor : T = U * diagonal s * Vᵀ

private theorem diagonal_inv_mul (s : Vec) (hs : ∀ i, 0 < s i) :
    diagonal (fun i => (s i)⁻¹) * diagonal s = 1 := by
  rw [diagonal_mul_diagonal]
  ext i j
  by_cases h : i = j
  · subst j
    simp [(hs i).ne']
  · simp [h]

theorem existsSingularFrame (T : Block) (hT : IsUnit T) :
    Nonempty (SingularFrame T) := by
  have hG : (Tᵀ * T).PosDef := by
    simpa only [conjTranspose_eq_transpose_of_trivial] using
      Matrix.PosDef.conjTranspose_mul_self T (Matrix.mulVec_injective_iff_isUnit.mpr hT)
  let V : Block := hG.isHermitian.eigenvectorUnitary
  have hV : Vᵀ * V = 1 := by
    simpa only [V, Matrix.star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] using
      Unitary.coe_star_mul_self hG.isHermitian.eigenvectorUnitary
  have hVr : V * Vᵀ = 1 := mul_eq_one_comm.mp hV
  let s : Vec := fun i => Real.sqrt (hG.isHermitian.eigenvalues i)
  have hs (i : Fin 3) : 0 < s i := Real.sqrt_pos.2 (hG.eigenvalues_pos i)
  have hsq (i : Fin 3) : s i * s i = hG.isHermitian.eigenvalues i :=
    Real.mul_self_sqrt (hG.eigenvalues_pos i).le
  have hGdiag :
      Vᵀ * (Tᵀ * T) * V = diagonal (fun i => s i * s i) := by
    simpa only [V, Unitary.conjStarAlgAut_apply, Unitary.coe_star, star_star,
      Matrix.star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial, transpose_transpose,
      RCLike.ofReal_real_eq_id, Function.id_comp, hsq] using
      hG.isHermitian.conjStarAlgAut_star_eigenvectorUnitary
  let d : Block := diagonal s
  let e : Block := diagonal (fun i => (s i)⁻¹)
  have hed : e * d = 1 := diagonal_inv_mul s hs
  have hde : d * e = 1 := mul_eq_one_comm.mp hed
  have het : eᵀ = e := diagonal_transpose _
  let U := T * V * e
  have hU : Uᵀ * U = 1 := by
    calc
      Uᵀ * U = e * (Vᵀ * (Tᵀ * T) * V) * e := by
        simp only [U, transpose_mul, het, mul_assoc]
      _ = e * (d * d) * e := by rw [hGdiag, show d * d = _ from diagonal_mul_diagonal _ _]
      _ = 1 := by rw [← mul_assoc, hed, one_mul, hde]
  have hfactor : T = U * d * Vᵀ := by
    symm
    calc
      U * d * Vᵀ = T * (V * (e * d) * Vᵀ) := by simp only [U, mul_assoc]
      _ = T := by rw [hed, mul_one, hVr, mul_one]
  exact ⟨⟨U, V, s, hs, hU, hV, hfactor⟩⟩

theorem Proper.transpose {Q : Block} (hQ : Proper Q) : Proper Qᵀ := by
  exact ⟨by simpa only [transpose_transpose] using mul_eq_one_comm.mp hQ.1,
    by simpa only [det_transpose] using hQ.2⟩

theorem Proper.mul {P Q : Block} (hP : Proper P) (hQ : Proper Q) : Proper (P * Q) := by
  constructor
  · rw [transpose_mul, mul_assoc, ← mul_assoc Pᵀ P Q, hP.1, one_mul, hQ.1]
  · rw [det_mul, hP.2, hQ.2, one_mul]

private theorem trace_orthogonal_diag (W : Block) (w : Vec) (hW : Wᵀ * W = 1) :
    (W * diagonal w * Wᵀ).trace = ∑ i, w i := by
  rw [trace_mul_cycle, hW, one_mul, trace_diagonal]

theorem SingularFrame.inverse {T : Block} (f : SingularFrame T) :
    T⁻¹ = f.V * diagonal (fun i => (f.s i)⁻¹) * f.Uᵀ := by
  set e := (diagonal (fun i => (f.s i)⁻¹) : Block)
  have hed : e * diagonal f.s = 1 := diagonal_inv_mul f.s f.positive
  refine Matrix.inv_eq_left_inv ?_
  calc
    (f.V * e * f.Uᵀ) * T = f.V * (e * (f.Uᵀ * f.U) * diagonal f.s) * f.Vᵀ := by
      conv_lhs => arg 2; rw [f.factor]
      simp only [mul_assoc]
    _ = 1 := by rw [f.U_orthogonal, mul_one, hed, mul_one, mul_eq_one_comm.mp f.V_orthogonal]

theorem SingularFrame.pairedProper {T : Block} (f : SingularFrame T) :
    ∃ Q : Block, Proper Q ∧
      |pairing Q T| = ∑ i, f.s i ∧
      |pairing Qᵀ T⁻¹| = ∑ i, (f.s i)⁻¹ := by
  let R := f.U * f.Vᵀ
  have hR : Rᵀ * R = 1 := by
    calc
      Rᵀ * R = f.V * (f.Uᵀ * f.U) * f.Vᵀ := by
        simp only [R, transpose_mul, transpose_transpose, mul_assoc]
      _ = 1 := by rw [f.U_orthogonal, mul_one, mul_eq_one_comm.mp f.V_orthogonal]
  have hRdet : R.det = 1 ∨ R.det = -1 := by
    have heq := congrArg Matrix.det hR
    rw [det_mul, det_transpose, det_one] at heq
    have hzero : (R.det - 1) * (R.det + 1) = 0 := by nlinarith [heq]
    rcases mul_eq_zero.mp hzero with h | h
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  have hT : pairing R T = ∑ i, f.s i := by
    have hm : Rᵀ * T = f.V * diagonal f.s * f.Vᵀ := by
      calc
        Rᵀ * T = f.V * (f.Uᵀ * f.U) * diagonal f.s * f.Vᵀ := by
          conv_lhs => rw [f.factor]
          simp only [R, transpose_mul, transpose_transpose, mul_assoc]
        _ = _ := by rw [f.U_orthogonal, mul_one]
    rw [pairing, hm, trace_orthogonal_diag _ _ f.V_orthogonal]
  have hInv : pairing Rᵀ T⁻¹ = ∑ i, (f.s i)⁻¹ := by
    have hm : R * T⁻¹ = f.U * diagonal (fun i => (f.s i)⁻¹) * f.Uᵀ := by
      rw [f.inverse]
      calc
        R * (f.V * diagonal (fun i => (f.s i)⁻¹) * f.Uᵀ) =
            f.U * (f.Vᵀ * f.V) * diagonal (fun i => (f.s i)⁻¹) * f.Uᵀ := by
          simp only [R, mul_assoc]
        _ = _ := by rw [f.V_orthogonal, mul_one]
    rw [pairing, transpose_transpose, hm, trace_orthogonal_diag _ _ f.U_orthogonal]
  have hsum : 0 ≤ ∑ i, f.s i := Finset.sum_nonneg fun i _ => (f.positive i).le
  have hinvsum : 0 ≤ ∑ i, (f.s i)⁻¹ :=
    Finset.sum_nonneg fun i _ => (inv_pos.mpr (f.positive i)).le
  rcases hRdet with h | h
  · exact ⟨R, ⟨hR, h⟩, hT.symm ▸ abs_of_nonneg hsum, hInv.symm ▸ abs_of_nonneg hinvsum⟩
  · have hdet : (-R).det = 1 := by
      rw [← neg_one_smul ℝ R, det_smul]
      norm_num [h]
    refine ⟨-R, ⟨by simpa only [transpose_neg, neg_mul_neg] using hR, hdet⟩, ?_, ?_⟩
    · change |((-R)ᵀ * T).trace| = _
      rw [transpose_neg, Matrix.neg_mul, trace_neg, abs_neg]
      change |pairing R T| = _
      rw [hT, abs_of_nonneg hsum]
    · rw [transpose_neg]
      change |((-(Rᵀ))ᵀ * T⁻¹).trace| = _
      rw [transpose_neg, Matrix.neg_mul, trace_neg, abs_neg]
      change |pairing Rᵀ T⁻¹| = _
      rw [hInv, abs_of_nonneg hinvsum]

theorem singularSums (s : Vec) (hs : ∀ i, 0 < s i) :
    9 ≤ (∑ i, s i) * ∑ i, (s i)⁻¹ := by
  have hpos : 0 < ∑ i, s i := Finset.sum_pos (fun i _ => hs i) Finset.univ_nonempty
  have h := Finset.sq_sum_div_le_sum_sq_div Finset.univ (fun _ : Fin 3 => (1 : ℝ))
    (g := s) (fun i _ => hs i)
  have h' := (div_le_iff₀ hpos).mp h
  norm_num [div_eq_mul_inv, mul_comm] at h'
  exact h'

def gramFrame {T : Block} (hT : IsUnit T) : SingularFrame T :=
  Classical.choice (existsSingularFrame T hT)

def selectedOrientation {T : Block} (hT : IsUnit T) : Block :=
  Classical.choose (gramFrame hT).pairedProper

theorem selectedOrientation_spec {T : Block} (hT : IsUnit T) :
    Proper (selectedOrientation hT) ∧
      |pairing (selectedOrientation hT) T| = ∑ i, (gramFrame hT).s i ∧
      |pairing (selectedOrientation hT)ᵀ T⁻¹| = ∑ i, ((gramFrame hT).s i)⁻¹ :=
  Classical.choose_spec (gramFrame hT).pairedProper

@[simp] theorem pairing_neg (Q M : Block) : pairing Q (-M) = -pairing Q M := by
  simp only [pairing, Matrix.mul_neg, trace_neg]

@[simp] theorem pairing_sub (Q M N : Block) : pairing Q (M - N) = pairing Q M - pairing Q N := by
  simp only [pairing, Matrix.mul_sub, trace_sub]

@[simp] theorem pairing_smul (Q M : Block) (a : ℝ) : pairing Q (a • M) = a * pairing Q M := by
  simp only [pairing, Matrix.mul_smul, trace_smul, smul_eq_mul]

def EncoderCalibrated (T : Block) : Prop :=
  ∀ hT : IsUnit T,
    0 ≤ bellProbability (selectedOrientation hT) T ∧
    0 ≤ bellProbability (selectedOrientation hT) (-T)

def CorrectionCalibrated (T Splus Sminus : Block) : Prop :=
  ∀ hT : IsUnit T,
    bellProbability (selectedOrientation hT)ᵀ Splus ∈ Set.Icc 0 1 ∧
    bellProbability (selectedOrientation hT)ᵀ Sminus ∈ Set.Icc 0 1

private theorem overlap_opposed (Q M : Block) (hp : 0 ≤ bellProbability Q M)
    (hm : 0 ≤ bellProbability Q (-M)) : |pairing Q M| ≤ 1 := by
  unfold bellProbability at hp hm
  rw [pairing_neg] at hm
  exact abs_le.mpr ⟨by linarith, by linarith⟩

private theorem overlap_difference (Q Splus Sminus : Block)
    (hp : bellProbability Q Splus ∈ Set.Icc 0 1)
    (hm : bellProbability Q Sminus ∈ Set.Icc 0 1) : |pairing Q (Splus - Sminus)| ≤ 4 := by
  rcases hp with ⟨hpl, hpu⟩
  rcases hm with ⟨hml, hmu⟩
  unfold bellProbability at hpl hpu hml hmu
  rw [pairing_sub]
  exact abs_le.mpr ⟨by linarith, by linarith⟩

private theorem isUnit_of_scaled_product {T B : Block} {a : ℝ} (ha : a ≠ 0)
    (h : B * T = a • 1) : IsUnit T := by
  apply (Matrix.isUnit_iff_isUnit_det T).mpr
  apply Matrix.isUnit_det_of_left_inverse (B := a⁻¹ • B)
  rw [Matrix.smul_mul, h, smul_smul, inv_mul_cancel₀ ha, one_smul]

private theorem eq_scaled_inv {T B : Block} (hT : IsUnit T) {a : ℝ}
    (h : B * T = a • 1) : B = a • T⁻¹ := by
  have hd := (Matrix.isUnit_iff_isUnit_det T).mp hT
  calc
    B = (B * T) * T⁻¹ := (Matrix.mul_nonsing_inv_cancel_right T B hd).symm
    _ = a • T⁻¹ := by rw [h, Matrix.smul_mul, one_mul]

private theorem inverseSumLower {T : Block} (hT : IsUnit T) (hE : EncoderCalibrated T) :
    9 ≤ ∑ i, ((gramFrame hT).s i)⁻¹ := by
  have hc := overlap_opposed _ _ (hE hT).1 (hE hT).2
  rw [(selectedOrientation_spec hT).2.1] at hc
  have hnonneg : 0 ≤ ∑ i, ((gramFrame hT).s i)⁻¹ :=
    Finset.sum_nonneg fun i _ => (inv_pos.mpr ((gramFrame hT).positive i)).le
  exact le_trans (singularSums _ (gramFrame hT).positive)
    (by simpa only [one_mul] using mul_le_mul_of_nonneg_right hc hnonneg)

private theorem aggregate_inverse_limit {T Splus Sminus : Block} {gain : ℝ}
    (hT : IsUnit T) (hg : 0 < 2 * gain) (hC : CorrectionCalibrated T Splus Sminus)
    (h : (Splus - Sminus) * T = (2 * gain) • 1) :
    (2 * gain) * ∑ i, ((gramFrame hT).s i)⁻¹ ≤ 4 := by
  have hc := overlap_difference _ _ _ (hC hT).1 (hC hT).2
  rw [eq_scaled_inv hT h, pairing_smul, abs_mul, abs_of_pos hg,
    (selectedOrientation_spec hT).2.2] at hc
  exact hc

private theorem consistent_inverse_limit {T Splus Sminus : Block} {gain : ℝ}
    (hT : IsUnit T) (hg : 0 < gain) (hC : CorrectionCalibrated T Splus Sminus)
    (hp : Splus * T = gain • 1) (hm : Sminus * T = (-gain) • 1) :
    gain * ∑ i, ((gramFrame hT).s i)⁻¹ ≤ 1 := by
  have hneg : Sminus = -Splus := by rw [eq_scaled_inv hT hm, eq_scaled_inv hT hp, neg_smul]
  have hc := overlap_opposed (selectedOrientation hT)ᵀ Splus (hC hT).1.1
    (hneg ▸ (hC hT).2.1)
  rw [eq_scaled_inv hT hp, pairing_smul, abs_mul, abs_of_pos hg,
    (selectedOrientation_spec hT).2.2] at hc
  exact hc

/-- The aggregate ceiling from the independently selected, branch-resolved probabilities. -/
theorem calibrated_aggregate_ceiling {T Splus Sminus : Block} {gain : ℝ}
    (hE : EncoderCalibrated T) (hC : CorrectionCalibrated T Splus Sminus)
    (h : (Splus - Sminus) * T = (2 * gain) • 1) : gain ≤ 2 / 9 := by
  by_cases hg : 0 < gain
  · have hpos : 0 < 2 * gain := by linarith
    have hT := isUnit_of_scaled_product hpos.ne' h
    have hc := aggregate_inverse_limit hT hpos hC h
    have hlow := mul_le_mul_of_nonneg_left (inverseSumLower hT hE) hpos.le
    linarith
  · linarith

/-- The branch-consistent ceiling from the same calibrated tests on both branches. -/
theorem calibrated_consistent_ceiling {T Splus Sminus : Block} {gain : ℝ}
    (hE : EncoderCalibrated T) (hC : CorrectionCalibrated T Splus Sminus)
    (hp : Splus * T = gain • 1) (hm : Sminus * T = (-gain) • 1) : gain ≤ 1 / 9 := by
  by_cases hg : 0 < gain
  · have hT := isUnit_of_scaled_product hg.ne' hp
    have hc := consistent_inverse_limit hT hg hC hp hm
    have hlow := mul_le_mul_of_nonneg_left (inverseSumLower hT hE) hg.le
    linarith
  · linarith

#print axioms calibrated_aggregate_ceiling
#print axioms calibrated_consistent_ceiling

section Pauli

open OIBridge.EqvK2Schema OIBridge.MonoidalCompletion OIBridge.CoherentExtension
open scoped ComplexOrder

abbrev Qubit := Matrix (Fin 2) (Fin 2) ℂ
abbrev Pair := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ
abbrev QubitOp := Qubit →ₗ[ℂ] Qubit

def sigma (i : Fin 3) : Qubit := pauli i.succ

def pauliVec (x : Vec) : Qubit := ∑ i : Fin 3, (x i : ℂ) • sigma i

def dot (x y : Vec) : ℝ := ∑ i : Fin 3, x i * y i

def cross (x y : Vec) : Vec :=
  ![x 1 * y 2 - x 2 * y 1, x 2 * y 0 - x 0 * y 2, x 0 * y 1 - x 1 * y 0]

@[simp] theorem pauliVec_conjTranspose (x : Vec) :
    (pauliVec x)ᴴ = pauliVec x := by
  rw [pauliVec, conjTranspose_sum]
  simp only [sigma, conjTranspose_smul, Complex.star_def, Complex.conj_ofReal, pauli_conjTranspose]

theorem pauliVec_mul_pauliVec (x y : Vec) :
    pauliVec x * pauliVec y = (dot x y : ℂ) • (1 : Qubit) + Complex.I • pauliVec (cross x y) := by
  ext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [pauliVec, sigma, pauli, dot, cross, Matrix.mul_apply, Fin.sum_univ_two,
      Fin.sum_univ_three, Complex.mul_re, Complex.mul_im] <;> ring

private theorem col_dot (Q : Block) (hQ : Proper Q) (i j : Fin 3) :
    dot (Q.col i) (Q.col j) = if i = j then 1 else 0 := by
  have h := congrArg (fun M : Block => M i j) hQ.1
  simpa only [dot, col_apply, Matrix.mul_apply, transpose_apply, Matrix.one_apply] using h

private theorem col_cross (Q : Block) (hQ : Proper Q) :
    cross (Q.col 0) (Q.col 1) = Q.col 2 := by
  have hA : Q.adjugate * Q = 1 := by rw [adjugate_mul, hQ.2, one_smul]
  have h := Matrix.left_inv_eq_left_inv hA hQ.1
  rw [adjugate_fin_three] at h
  have hh (i : Fin 3) := congrArg (fun M : Block => M 2 i) h
  funext i
  fin_cases i
  · simpa [cross, mul_comm] using hh 0
  · simpa [cross, sub_eq_add_neg, add_comm, mul_comm] using hh 1
  · simpa [cross, mul_comm] using hh 2

private theorem cross_self (x : Vec) : cross x x = 0 := by
  funext i
  fin_cases i <;> simp [cross, mul_comm]

private theorem pauliVec_zero : pauliVec 0 = 0 := by simp [pauliVec]

private theorem col_pauli_sq (Q : Block) (hQ : Proper Q) (i : Fin 3) :
    pauliVec (Q.col i) * pauliVec (Q.col i) = 1 := by
  rw [pauliVec_mul_pauliVec, col_dot Q hQ, if_pos rfl, cross_self, pauliVec_zero]
  simp

private theorem col_pauli_product (Q : Block) (hQ : Proper Q) :
    pauliVec (Q.col 0) * pauliVec (Q.col 1) = Complex.I • pauliVec (Q.col 2) := by
  rw [pauliVec_mul_pauliVec, col_dot Q hQ, if_neg (by decide), col_cross Q hQ]
  simp

@[simp] theorem tensor_identity :
    tensorOf (1 : Qubit) (1 : Qubit) = (1 : Pair) := by
  ext ⟨i, j⟩ ⟨k, l⟩
  by_cases hi : i = k <;> by_cases hj : j = l <;>
    simp [Matrix.one_apply, hi, hj, tensorOf_apply]

private theorem tensor_scale (a b : ℂ) (X Y : Qubit) :
    tensorOf (a • X) (b • Y) = (a * b) • tensorOf X Y := by
  ext
  simp only [tensorOf_apply, Matrix.smul_apply, smul_eq_mul]
  ring

private theorem tensor_add_left (X Y Z : Qubit) :
    tensorOf (X + Y) Z = tensorOf X Z + tensorOf Y Z := by
  ext
  simp only [tensorOf_apply, Matrix.add_apply, add_mul]

private theorem tensor_add_right (X Y Z : Qubit) :
    tensorOf X (Y + Z) = tensorOf X Y + tensorOf X Z := by
  ext
  simp only [tensorOf_apply, Matrix.add_apply, mul_add]

private theorem tensor_smul_left (a : ℂ) (X Y : Qubit) :
    tensorOf (a • X) Y = a • tensorOf X Y := by
  simpa only [one_smul, mul_one] using tensor_scale a 1 X Y

private theorem tensor_smul_right (a : ℂ) (X Y : Qubit) :
    tensorOf X (a • Y) = a • tensorOf X Y := by
  simpa only [one_smul, one_mul] using tensor_scale 1 a X Y

def PauliPair (i : Fin 3) (x : Vec) : Pair := tensorOf (sigma i)ᵀ (pauliVec x)

@[simp] theorem PauliPair_conjTranspose (i : Fin 3) (x : Vec) :
    (PauliPair i x)ᴴ = PauliPair i x := by
  rw [PauliPair, tensorOf_conjTranspose, pauliVec_conjTranspose,
    conjTranspose_transpose_eq_transpose_conjTranspose]
  simp only [sigma, pauli_conjTranspose]

private theorem PauliPair_col_sq (Q : Block) (hQ : Proper Q) (i : Fin 3) :
    PauliPair i (Q.col i) * PauliPair i (Q.col i) = 1 := by
  simp only [PauliPair, tensorOf_mul, col_pauli_sq Q hQ]
  have hp := show (sigma i)ᵀ * (sigma i)ᵀ = 1 by
    fin_cases i <;> ext j k <;> fin_cases j <;> fin_cases k <;>
      simp +decide [sigma, pauli, Matrix.mul_apply, Fin.sum_univ_two,
        Complex.I_mul_I]
  rw [hp, tensor_identity]

private theorem PauliPair_col_product (Q : Block) (hQ : Proper Q) :
    PauliPair 0 (Q.col 0) * PauliPair 1 (Q.col 1) = PauliPair 2 (Q.col 2) := by
  have hp : (sigma 0)ᵀ * (sigma 1)ᵀ = (-Complex.I) • (sigma 2)ᵀ := by
    ext j k
    fin_cases j <;> fin_cases k <;>
      simp +decide [sigma, pauli, Matrix.mul_apply, Fin.sum_univ_two, Matrix.smul_apply, smul_eq_mul]
  simp only [PauliPair, tensorOf_mul, col_pauli_product Q hQ, hp, tensor_scale, neg_mul,
    Complex.I_mul_I, neg_neg, one_smul]

/-- The positive-positive Bell projector in the calibrated proper frame. -/
def bellEffect (Q : Block) : Pair :=
  (1 / 4 : ℂ) • (1 + ∑ i : Fin 3, PauliPair i (Q.col i))

@[simp] theorem bellEffect_adjoint (Q : Block) : (bellEffect Q)ᴴ = bellEffect Q := by
  simp [bellEffect, conjTranspose_sum]

theorem bellEffect_idempotent (Q : Block) (hQ : Proper Q) : bellEffect Q * bellEffect Q = bellEffect Q := by
  let A := PauliPair 0 (Q.col 0)
  let B := PauliPair 1 (Q.col 1)
  let C := PauliPair 2 (Q.col 2)
  have hA : A * A = 1 := PauliPair_col_sq Q hQ 0
  have hB : B * B = 1 := PauliPair_col_sq Q hQ 1
  have hAB : A * B = C := PauliPair_col_product Q hQ
  have hBA : B * A = C := by
    simpa only [conjTranspose_mul, A, B, C, PauliPair_conjTranspose] using
      congrArg Matrix.conjTranspose hAB
  have hCA : C * A = B := by rw [← hBA, mul_assoc, hA, mul_one]
  have hCB : C * B = A := by rw [← hAB, mul_assoc, hB, mul_one]
  have hAC : A * C = B := by rw [← hAB, ← mul_assoc, hA, one_mul]
  have hBC : B * C = A := by rw [← hBA, ← mul_assoc, hB, one_mul]
  have hCC : C * C = 1 := PauliPair_col_sq Q hQ 2
  have hex : (1 + (A + B + C)) * (1 + (A + B + C)) = (4 : ℂ) • (1 + (A + B + C)) := by
    have hscale (M : Pair) : (4 : ℂ) • M = M + M + M + M := by
      ext
      simp only [Matrix.smul_apply, Matrix.add_apply, smul_eq_mul]
      ring
    simp only [add_mul, mul_add, one_mul, mul_one, hA, hB, hAB, hBA, hCA, hCB, hAC, hBC, hCC]
    rw [hscale]
    abel
  have he : bellEffect Q = (1 / 4 : ℂ) • (1 + (A + B + C)) := by
    rw [bellEffect, Fin.sum_univ_three]
  rw [he, Matrix.smul_mul, Matrix.mul_smul, hex, smul_smul, smul_smul]
  congr 1
  norm_num

/-- Normalized Pauli Choi form of the affine Bloch block and its translation. -/
def affineChoi (M : Block) (t : Vec) : Pair :=
  (1 / 4 : ℂ) • (1 + tensorOf (1 : Qubit) (pauliVec t) +
    ∑ i : Fin 3, PauliPair i (M.col i))

@[simp] theorem trace_sigma (i : Fin 3) : (sigma i).trace = 0 := by
  fin_cases i <;> simp [sigma, pauli, Matrix.trace_fin_two]

@[simp] theorem trace_pauliVec (x : Vec) : (pauliVec x).trace = 0 := by
  simp [pauliVec, trace_sum, trace_smul]

@[simp] theorem trace_pauliPair (i : Fin 3) (x : Vec) : (PauliPair i x).trace = 0 := by
  rw [PauliPair, trace_tensorOf, trace_pauliVec, mul_zero]

theorem trace_affineChoi (M : Block) (t : Vec) : (affineChoi M t).trace = 1 := by
  norm_num [affineChoi, trace_smul, trace_add, trace_sum, trace_tensorOf]

private theorem trace_pauliVec_mul (x y : Vec) :
    (pauliVec x * pauliVec y).trace = 2 * (dot x y : ℂ) := by
  rw [pauliVec_mul_pauliVec, trace_add, trace_smul, trace_smul, trace_pauliVec]
  norm_num [mul_comm]

private theorem trace_pauliPair_mul (i j : Fin 3) (x y : Vec) :
    (PauliPair i x * PauliPair j y).trace = if i = j then 4 * (dot x y : ℂ) else 0 := by
  have hTrace : ((sigma i)ᵀ * (sigma j)ᵀ).trace = if i = j then (2 : ℂ) else 0 := by
    rw [← transpose_mul, trace_transpose, trace_mul_comm]
    simp only [sigma, trace_pauli_mul, Fin.succ_inj]
  simp only [PauliPair, tensorOf_mul, trace_tensorOf, trace_pauliVec_mul, hTrace]
  split <;> ring

private theorem trace_pauliPair_shift (i : Fin 3) (x t : Vec) :
    (PauliPair i x * tensorOf (1 : Qubit) (pauliVec t)).trace = 0 := by
  rw [PauliPair, tensorOf_mul, trace_tensorOf, mul_one, trace_transpose, trace_sigma, zero_mul]

theorem trace_bell_affineChoi (Q M : Block) (t : Vec) :
    (bellEffect Q * affineChoi M t).trace = (bellProbability Q M : ℂ) := by
  let P : Block → Pair := fun A => ∑ i : Fin 3, PauliPair i (A.col i)
  let S : Pair := tensorOf (1 : Qubit) (pauliVec t)
  have hP (A : Block) : (P A).trace = 0 := by simp [P, trace_sum]
  have hS : S.trace = 0 := by
    dsimp [S]
    rw [trace_tensorOf, trace_pauliVec, mul_zero]
  have hPS : (P Q * S).trace = 0 := by
    simp [P, S, Finset.sum_mul, trace_sum, trace_pauliPair_shift]
  have hPM : (P Q * P M).trace = 4 * (pairing Q M : ℂ) := by
    have hp : ∑ i : Fin 3, dot (Q.col i) (M.col i) = pairing Q M := rfl
    simp only [P, Finset.sum_mul, Finset.mul_sum, trace_sum, trace_pauliPair_mul,
      Finset.sum_ite_eq', Finset.mem_univ, if_true]
    rw [← Finset.mul_sum, ← Complex.ofReal_sum, hp]
  have eq : bellEffect Q * affineChoi M t =
      (1 / 4 : ℂ) • ((1 / 4 : ℂ) • ((1 + P Q) * (1 + S + P M))) := by
    simp only [bellEffect, affineChoi, P, S, Matrix.smul_mul, Matrix.mul_smul]
  rw [eq, trace_smul, trace_smul]
  simp only [add_mul, mul_add, one_mul, mul_one, trace_add, hP, hS, hPS, hPM,
    bellProbability, Complex.ofReal_div, Complex.ofReal_add, Complex.ofReal_one,
    Complex.ofReal_ofNat, smul_eq_mul]
  norm_num
  ring

private theorem projectorTrace_nonneg {E J : Pair} (hE : Eᴴ = E) (hId : E * E = E)
    (hJ : J.PosSemidef) : 0 ≤ (E * J).trace.re := by
  have h := (Complex.nonneg_iff.mp (hJ.conjTranspose_mul_mul_same E).trace_nonneg).1
  rw [trace_mul_cycle _ _ E, hE, hId] at h
  exact h

private theorem projectorTrace_upper {E J : Pair} (hE : Eᴴ = E) (hId : E * E = E)
    (hJ : J.PosSemidef) (htr : J.trace = 1) : (E * J).trace.re ≤ 1 := by
  have hc : (1 - E) * (1 - E) = 1 - E := by
    simp only [Matrix.sub_mul, Matrix.mul_sub, mul_one, one_mul, hId, sub_self, sub_zero]
  have h := projectorTrace_nonneg (E := 1 - E) (by simp [conjTranspose_sub, hE]) hc hJ
  rw [Matrix.sub_mul, one_mul, trace_sub, htr, Complex.sub_re, Complex.one_re] at h
  linarith

def AffineChoiCP (M : Block) (t : Vec) : Prop := (affineChoi M t).PosSemidef

/-- The trace-pairing law and probability interval for the nonunital affine Choi chart. -/
theorem affineChoi_bell_interval {Q M : Block} {t : Vec} (hQ : Proper Q) (hC : AffineChoiCP M t) :
    bellProbability Q M ∈ Set.Icc 0 1 := by
  have he := bellEffect_idempotent Q hQ
  have h0 := projectorTrace_nonneg (bellEffect_adjoint Q) he hC
  have h1 := projectorTrace_upper (bellEffect_adjoint Q) he hC (trace_affineChoi M t)
  rw [trace_bell_affineChoi, Complex.ofReal_re] at h0 h1
  exact ⟨h0, h1⟩

theorem affineChoi_encoderCalibrated {T : Block} {t s : Vec}
    (hplus : AffineChoiCP T t) (hminus : AffineChoiCP (-T) s) : EncoderCalibrated T := by
  intro hT
  have hQ := (selectedOrientation_spec hT).1
  exact ⟨(affineChoi_bell_interval hQ hplus).1, (affineChoi_bell_interval hQ hminus).1⟩

theorem affineChoi_correctionCalibrated {T Splus Sminus : Block} {t s : Vec}
    (hplus : AffineChoiCP Splus t) (hminus : AffineChoiCP Sminus s) :
    CorrectionCalibrated T Splus Sminus := by
  intro hT
  have hQ := (selectedOrientation_spec hT).1.transpose
  exact ⟨affineChoi_bell_interval hQ hplus, affineChoi_bell_interval hQ hminus⟩

theorem affineChoi_aggregate_ceiling {T Splus Sminus : Block} {t s u v : Vec} {gain : ℝ}
    (hEp : AffineChoiCP T t) (hEm : AffineChoiCP (-T) s)
    (hCp : AffineChoiCP Splus u) (hCm : AffineChoiCP Sminus v)
    (h : (Splus - Sminus) * T = (2 * gain) • 1) : gain ≤ 2 / 9 :=
  calibrated_aggregate_ceiling (affineChoi_encoderCalibrated hEp hEm)
    (affineChoi_correctionCalibrated hCp hCm) h

theorem affineChoi_consistent_ceiling {T Splus Sminus : Block} {t s u v : Vec} {gain : ℝ}
    (hEp : AffineChoiCP T t) (hEm : AffineChoiCP (-T) s)
    (hCp : AffineChoiCP Splus u) (hCm : AffineChoiCP Sminus v)
    (hp : Splus * T = gain • 1) (hm : Sminus * T = (-gain) • 1) : gain ≤ 1 / 9 :=
  calibrated_consistent_ceiling (affineChoi_encoderCalibrated hEp hEm)
    (affineChoi_correctionCalibrated hCp hCm) hp hm

#print axioms affineChoi_bell_interval
#print axioms affineChoi_aggregate_ceiling
#print axioms affineChoi_consistent_ceiling

def pauliCoeff (X : Qubit) (i : Fin 4) : ℂ := (1 / 2 : ℂ) * (pauli i * X).trace

theorem pauli_basis (X : Qubit) : ∑ i : Fin 4, pauliCoeff X i • pauli i = X := by
  ext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [pauliCoeff, pauli, trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two,
      Fin.sum_univ_four, Complex.mul_re, Complex.mul_im] <;>
    ring

theorem normalizedChoi_expansion (F : QubitOp) :
    (1 / 2 : ℂ) • choiMatrix F =
      (1 / 4 : ℂ) • ∑ i : Fin 4, tensorOf (pauli i)ᵀ (F (pauli i)) := by
  ext ⟨s, a⟩ ⟨t, b⟩
  have hunit : (single s t 1 : Qubit) =
      ∑ i : Fin 4, (((1 / 2 : ℂ) * pauli i t s)) • pauli i := by
    rw [← pauli_basis (single s t 1)]
    simp only [pauliCoeff, trace_mul_single, MulOpposite.op_one, one_smul]
  change (1 / 2 : ℂ) * F (single s t 1) a b = _
  rw [hunit, map_sum]
  simp only [map_smul, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, tensorOf_apply,
    transpose_apply]
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro i _
  ring

private theorem cp_matrixUnit_adjoint (F : QubitOp) (hF : IsCompletelyPositive F)
    (s t : Fin 2) : (F (single s t 1))ᴴ = F (single t s 1) := by
  ext a b
  have h := congrArg (fun Z : Pair => Z (t, a) (s, b)) hF.1.eq
  simpa only [conjTranspose_apply, choiMatrix, of_apply] using h

theorem cp_preserves_adjoint (F : QubitOp) (hF : IsCompletelyPositive F) (X : Qubit) :
    (F X)ᴴ = F Xᴴ := by
  have hdecompose (Y : Qubit) : F Y =
      ∑ i : Fin 2, ∑ j : Fin 2, (Y i j) • F (single i j 1) := by
    have hm (i j : Fin 2) : single i j (Y i j) = (Y i j) • (single i j 1 : Qubit) := by
      simp [Matrix.smul_single, smul_eq_mul]
    calc
      F Y = F (∑ i : Fin 2, ∑ j : Fin 2, single i j (Y i j)) :=
        congrArg F (matrix_eq_sum_single Y)
      _ = _ := by simp only [map_sum, hm, map_smul]
  rw [hdecompose X, hdecompose Xᴴ]
  simp only [conjTranspose_sum, conjTranspose_smul, cp_matrixUnit_adjoint F hF,
    conjTranspose_apply]
  exact Finset.sum_comm

def coordinates (X : Qubit) : Vec := fun i => (pauliCoeff X i.succ).re

private theorem hermitian_trace_real {P X : Qubit} (hP : Pᴴ = P) (hX : Xᴴ = X) :
    ((P * X).trace.re : ℂ) = (P * X).trace := by
  have h : star (P * X).trace = (P * X).trace := by
    rw [← trace_conjTranspose, conjTranspose_mul, hP, hX, trace_mul_comm]
  have hi : (P * X).trace.im = 0 := Complex.conj_eq_iff_im.mp h
  exact Complex.ext (by simp) (by simp [hi])

private theorem pauliCoeff_real (X : Qubit) (hX : Xᴴ = X) (i : Fin 4) :
    ((pauliCoeff X i).re : ℂ) = pauliCoeff X i := by
  have h := hermitian_trace_real (pauli_conjTranspose i) hX
  unfold pauliCoeff
  apply Complex.ext
  · simp
  · have hi := congrArg Complex.im h
    simp only [Complex.ofReal_im] at hi
    simp [Complex.mul_im, hi.symm]

theorem hermitian_pauli_chart (X : Qubit) (hX : Xᴴ = X) :
    X = ((1 / 2 : ℂ) * X.trace) • (1 : Qubit) + pauliVec (coordinates X) := by
  calc
    X = ∑ i : Fin 4, pauliCoeff X i • pauli i := (pauli_basis X).symm
    _ = _ := by
      rw [Fin.sum_univ_succ, pauliVec]
      congr 1
      · simp [pauliCoeff, pauli]
      · simp only [coordinates, pauliCoeff_real X hX, sigma]

def channelTranslation (F : QubitOp) : Vec := coordinates (F 1)
def channelBlock (F : QubitOp) : Block := fun i j => coordinates (F (sigma j)) i

theorem cp_map_identity (F : QubitOp) (hF : IsCPTP F) : F 1 = 1 + pauliVec (channelTranslation F) := by
  have h : (F (1 : Qubit))ᴴ = F 1 := by simpa using cp_preserves_adjoint F hF.1 1
  have htr := hF.2 (1 : Qubit)
  norm_num at htr
  simpa [channelTranslation, htr] using hermitian_pauli_chart (F 1) h

theorem cp_map_sigma (F : QubitOp) (hF : IsCPTP F) (i : Fin 3) :
    F (sigma i) = pauliVec ((channelBlock F).col i) := by
  have h : (F (sigma i))ᴴ = F (sigma i) := by
    simpa only [sigma, pauli_conjTranspose] using cp_preserves_adjoint F hF.1 (sigma i)
  have htr := hF.2 (sigma i)
  change F (sigma i) = pauliVec (coordinates (F (sigma i)))
  simpa [htr] using hermitian_pauli_chart (F (sigma i)) h

theorem normalizedChoi_of_pauli_action (F : QubitOp) (M : Block) (t : Vec)
    (hI : F 1 = 1 + pauliVec t) (hsigma : ∀ i, F (sigma i) = pauliVec (M.col i)) :
    (1 / 2 : ℂ) • choiMatrix F = affineChoi M t := by
  rw [normalizedChoi_expansion, Fin.sum_univ_succ, affineChoi]
  have h0 : pauli 0 = (1 : Qubit) := rfl
  rw [h0, transpose_one, hI, tensor_add_right, tensor_identity]
  have hs (i : Fin 3) : F (pauli i.succ) = pauliVec (M.col i) := hsigma i
  simp only [PauliPair, sigma, hs]

theorem normalizedChoi_channel_chart (F : QubitOp) (hF : IsCPTP F) :
    (1 / 2 : ℂ) • choiMatrix F = affineChoi (channelBlock F) (channelTranslation F) :=
  normalizedChoi_of_pauli_action F _ _ (cp_map_identity F hF) (cp_map_sigma F hF)

theorem channel_block_choi_pos (F : QubitOp) (hF : IsCPTP F) :
    AffineChoiCP (channelBlock F) (channelTranslation F) := by
  rw [AffineChoiCP, ← normalizedChoi_channel_chart F hF]
  exact hF.1.smul (Complex.nonneg_iff.mpr ⟨by norm_num, by norm_num⟩ : (0 : ℂ) ≤ 1 / 2)

#print axioms normalizedChoi_channel_chart
#print axioms channel_block_choi_pos

theorem pauliVec_add (x y : Vec) : pauliVec (x + y) = pauliVec x + pauliVec y := by
  simp only [pauliVec, Pi.add_apply, Complex.ofReal_add, add_smul, Finset.sum_add_distrib]

theorem pauliVec_smul (a : ℝ) (x : Vec) : pauliVec (a • x) = (a : ℂ) • pauliVec x := by
  simp only [pauliVec, Pi.smul_apply, smul_eq_mul, Complex.ofReal_mul, Finset.smul_sum, smul_smul]

/-! The four retained joint sign outcomes of a calibrated frame. -/

abbrev BellOutcome := Bool × Bool

def bellSign (b : Bool) : ℝ := if b then 1 else -1

def outcomeSigns (b : BellOutcome) : Vec :=
  ![bellSign b.1, bellSign b.2, bellSign b.1 * bellSign b.2]

@[simp] theorem outcomeSigns_zero (b : BellOutcome) : outcomeSigns b 0 = bellSign b.1 := rfl
@[simp] theorem outcomeSigns_one (b : BellOutcome) : outcomeSigns b 1 = bellSign b.2 := rfl
@[simp] theorem outcomeSigns_two (b : BellOutcome) :
    outcomeSigns b 2 = bellSign b.1 * bellSign b.2 := rfl

def outcomeOrientation (Q : Block) (b : BellOutcome) : Block :=
  Q * diagonal (outcomeSigns b)

theorem outcomeSigns_signed (b : BellOutcome) (i : Fin 3) :
    outcomeSigns b i = 1 ∨ outcomeSigns b i = -1 := by
  rcases b with ⟨a, b⟩
  cases a <;> cases b <;> fin_cases i <;> norm_num [outcomeSigns, bellSign]

private theorem outcomeDiagonal_proper (b : BellOutcome) : Proper (diagonal (outcomeSigns b)) := by
  constructor
  · rw [diagonal_transpose, diagonal_mul_diagonal]
    ext i j
    by_cases h : i = j
    · subst j
      rcases outcomeSigns_signed b i with hs | hs <;> simp [hs]
    · simp [h]
  · rw [det_diagonal, Fin.prod_univ_three]
    rcases b with ⟨a, b⟩
    cases a <;> cases b <;> norm_num [bellSign]

theorem outcomeOrientation_proper {Q : Block} (hQ : Proper Q) (b : BellOutcome) :
    Proper (outcomeOrientation Q b) :=
  hQ.mul (outcomeDiagonal_proper b)

theorem outcome_orientation_col (Q : Block) (b : BellOutcome) (i : Fin 3) :
    (outcomeOrientation Q b).col i = outcomeSigns b i • Q.col i := by
  funext j
  simp [outcomeOrientation, col_apply, mul_comm]

def bellFrameEffect (Q : Block) (b : BellOutcome) : Pair :=
  bellEffect (outcomeOrientation Q b)

theorem bellFrameEffect_projector {Q : Block} (hQ : Proper Q) (b : BellOutcome) :
    (bellFrameEffect Q b)ᴴ = bellFrameEffect Q b ∧
    bellFrameEffect Q b * bellFrameEffect Q b = bellFrameEffect Q b :=
  ⟨bellEffect_adjoint _, bellEffect_idempotent _ (outcomeOrientation_proper hQ b)⟩

private theorem PauliPair_smul (i : Fin 3) (a : ℝ) (x : Vec) :
    PauliPair i (a • x) = (a : ℂ) • PauliPair i x := by
  rw [PauliPair, pauliVec_smul, tensor_smul_right, PauliPair]

theorem bellFrameEffect_joint_sign (Q : Block) (hQ : Proper Q) (b : BellOutcome) :
    bellFrameEffect Q b = (1 / 4 : ℂ) •
      ((1 + (bellSign b.1 : ℂ) • PauliPair 0 (Q.col 0)) *
       (1 + (bellSign b.2 : ℂ) • PauliPair 1 (Q.col 1))) := by
  rw [bellFrameEffect, bellEffect, Fin.sum_univ_three]
  ext i j
  simp only [outcome_orientation_col, PauliPair_smul, outcomeSigns_zero, outcomeSigns_one,
    outcomeSigns_two, Complex.ofReal_mul, Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul,
    Matrix.mul_smul, one_mul, mul_one, PauliPair_col_product Q hQ, Matrix.smul_apply,
    Matrix.add_apply, smul_eq_mul]
  ring

theorem bellFrameEffect_complete (Q : Block) : ∑ b : BellOutcome, bellFrameEffect Q b = 1 := by
  ext i j
  simp only [Matrix.sum_apply, Fintype.sum_prod_type, Fintype.sum_bool, bellFrameEffect,
    bellEffect, Fin.sum_univ_three, outcome_orientation_col, PauliPair_smul, outcomeSigns_zero,
    outcomeSigns_one, outcomeSigns_two, bellSign, Matrix.smul_apply, Matrix.add_apply, smul_eq_mul]
  push_cast
  ring

theorem normalized_bell_law (Q M : Block) :
    ∑ b : BellOutcome, bellProbability (outcomeOrientation Q b) M = 1 := by
  have h (b : BellOutcome) :
      (bellFrameEffect Q b * affineChoi M 0).trace =
      (bellProbability (outcomeOrientation Q b) M : ℂ) := trace_bell_affineChoi _ _ _
  have hs := congrArg (fun E : Pair => (E * affineChoi M 0).trace) (bellFrameEffect_complete Q)
  change ((∑ b : BellOutcome, bellFrameEffect Q b) * affineChoi M 0).trace =
    ((1 : Pair) * affineChoi M 0).trace at hs
  rw [Finset.sum_mul, trace_sum, one_mul, trace_affineChoi] at hs
  simpa only [h, ← Complex.ofReal_sum, Complex.ofReal_eq_one] using hs

theorem affineChoi_bell_frame_law {Q M : Block} {t : Vec}
    (hQ : Proper Q) (hM : AffineChoiCP M t) :
    (∀ b : BellOutcome, bellProbability (outcomeOrientation Q b) M ∈ Set.Icc 0 1) ∧
      ∑ b : BellOutcome, bellProbability (outcomeOrientation Q b) M = 1 :=
  ⟨fun b => affineChoi_bell_interval (outcomeOrientation_proper hQ b) hM,
    normalized_bell_law Q M⟩

#print axioms bellFrameEffect_projector
#print axioms bellFrameEffect_joint_sign
#print axioms bellFrameEffect_complete
#print axioms affineChoi_bell_frame_law

/-- A normalized qubit matrix in Bloch coordinates. -/
def blochState (x : Vec) : Qubit := (1 / 2 : ℂ) • (1 + pauliVec x)

@[simp] theorem trace_blochState (x : Vec) : (blochState x).trace = 1 := by
  norm_num [blochState, trace_smul, trace_add]

theorem blochState_injective : Function.Injective blochState := by
  intro x y h
  have h01r := congrArg (fun X : Qubit => (X 0 1).re) h
  have h01i := congrArg (fun X : Qubit => (X 0 1).im) h
  have h00r := congrArg (fun X : Qubit => (X 0 0).re) h
  simp [blochState, pauliVec, sigma, pauli, Fin.sum_univ_three, Complex.mul_re, Complex.mul_im]
    at h01r h01i h00r
  funext i
  fin_cases i
  · exact h01r
  · exact h01i
  · exact h00r

theorem blochState_average (x y : Vec) :
    blochState ((1 / 2 : ℝ) • (x + y)) = (1 / 2 : ℂ) • (blochState x + blochState y) := by
  simp only [blochState, pauliVec_smul, pauliVec_add, Complex.ofReal_div, Complex.ofReal_one,
    Complex.ofReal_ofNat]
  ext i j
  simp only [Matrix.smul_apply, Matrix.add_apply, smul_eq_mul]
  ring

private theorem pauliVec_mulVec (M : Block) (x : Vec) :
    pauliVec (M *ᵥ x) = ∑ i : Fin 3, (x i : ℂ) • pauliVec (M.col i) := by
  ext i j
  simp only [pauliVec, Matrix.sum_apply, Matrix.smul_apply, Matrix.add_apply, smul_eq_mul, Fin.sum_univ_three,
    Matrix.mulVec, dotProduct, col_apply, Complex.ofReal_add, Complex.ofReal_mul]
  ring

theorem bloch_action_of_pauli (F : QubitOp)
    (h0 : F 1 = 1 + pauliVec (channelTranslation F))
    (hσ : ∀ i, F (sigma i) = pauliVec ((channelBlock F).col i)) (x : Vec) :
    F (blochState x) = blochState (channelBlock F *ᵥ x + channelTranslation F) := by
  have hp : F (pauliVec x) = pauliVec (channelBlock F *ᵥ x) := by
    rw [pauliVec_mulVec]
    simp only [pauliVec, map_sum, map_smul, hσ]
  simp only [blochState, map_smul, map_add, h0, hp, pauliVec_add]
  congr 1
  abel

theorem cptp_bloch_action (F : QubitOp) (hF : IsCPTP F) (x : Vec) :
    F (blochState x) = blochState (channelBlock F *ᵥ x + channelTranslation F) :=
  bloch_action_of_pauli F (cp_map_identity F hF) (cp_map_sigma F hF) x

structure BlochAffine where
  block : Block
  shift : Vec

def BlochAffine.eval (A : BlochAffine) (x : Vec) : Vec := A.block *ᵥ x + A.shift

def BlochAffine.average (A B : BlochAffine) : BlochAffine :=
  ⟨(1 / 2 : ℝ) • (A.block + B.block), (1 / 2 : ℝ) • (A.shift + B.shift)⟩

def BlochAffine.comp (B A : BlochAffine) : BlochAffine :=
  ⟨B.block * A.block, B.block *ᵥ A.shift + B.shift⟩

def BlochAffine.depolarizing (a : ℝ) : BlochAffine := ⟨a • 1, 0⟩

@[simp] theorem BlochAffine.average_eval (A B : BlochAffine) (x : Vec) :
    (A.average B).eval x = (1 / 2 : ℝ) • (A.eval x + B.eval x) := by
  simp only [average, eval, add_mulVec, smul_mulVec, smul_add]
  abel

@[simp] theorem BlochAffine.comp_eval (B A : BlochAffine) (x : Vec) :
    (B.comp A).eval x = B.eval (A.eval x) := by
  simp [comp, eval, mulVec_add, mulVec_mulVec, add_assoc]

@[simp] theorem BlochAffine.depolarizing_eval (a : ℝ) (x : Vec) :
    (depolarizing a).eval x = a • x := by simp [depolarizing, eval, smul_mulVec]

def BlochBall := OIBridge.TransitiveBody.eball 3

theorem BlochAffine.block_of_eqOn {A B : BlochAffine}
    (h : Set.EqOn A.eval B.eval BlochBall) : A.block = B.block := by
  have hz : (0 : Vec) ∈ BlochBall := by simp [BlochBall, OIBridge.TransitiveBody.mem_eball]
  have ht : A.shift = B.shift := by simpa [eval] using h hz
  ext i j
  have haxis : Pi.single j (1 : ℝ) ∈ BlochBall := by
    rw [BlochBall, OIBridge.TransitiveBody.mem_eball, Finset.sum_eq_single j]
    · simp
    · intro k _ hk
      simp [Pi.single_eq_of_ne hk]
    · simp
  have hh : A.eval (Pi.single j 1) = B.eval (Pi.single j 1) := h haxis
  simpa [eval, mulVec_single_one, ht] using congrArg (fun v : Vec => v i) hh

structure BinaryDevice (A : Type) where
  encodePlus : A
  encodeMinus : A
  correctPlus : A
  correctMinus : A

def BinaryDevice.erased (D : BinaryDevice BlochAffine) : Prop :=
  Set.EqOn (D.encodePlus.average D.encodeMinus).eval (BlochAffine.depolarizing 0).eval BlochBall

def BinaryDevice.aggregate (D : BinaryDevice BlochAffine) (gain : ℝ) : Prop :=
  Set.EqOn ((D.correctPlus.comp D.encodePlus).average
    (D.correctMinus.comp D.encodeMinus)).eval (BlochAffine.depolarizing gain).eval BlochBall

def BinaryDevice.consistent (D : BinaryDevice BlochAffine) (gain : ℝ) : Prop :=
  Set.EqOn (D.correctPlus.comp D.encodePlus).eval (BlochAffine.depolarizing gain).eval BlochBall ∧
  Set.EqOn (D.correctMinus.comp D.encodeMinus).eval (BlochAffine.depolarizing gain).eval BlochBall

theorem BinaryDevice.opposed {D : BinaryDevice BlochAffine} (h : D.erased) :
    D.encodeMinus.block = -D.encodePlus.block := by
  have hb := BlochAffine.block_of_eqOn h
  ext i j
  have he := congrArg (fun M : Block => M i j) hb
  simp [BlochAffine.average, BlochAffine.depolarizing, Matrix.smul_apply] at he
  simpa only [Matrix.neg_apply] using (show D.encodeMinus.block i j = -D.encodePlus.block i j by linarith)

theorem BinaryDevice.aggregate_equation {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (h : D.aggregate gain) :
    (D.correctPlus.block - D.correctMinus.block) * D.encodePlus.block = (2 * gain) • 1 := by
  have hb := BlochAffine.block_of_eqOn h
  change (1 / 2 : ℝ) • (D.correctPlus.block * D.encodePlus.block +
    D.correctMinus.block * D.encodeMinus.block) = gain • 1 at hb
  rw [D.opposed hE, Matrix.mul_neg, ← sub_eq_add_neg, ← Matrix.sub_mul] at hb
  have he := congrArg (fun M : Block => (2 : ℝ) • M) hb
  simpa [smul_smul] using he

theorem BinaryDevice.consistent_equations {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (h : D.consistent gain) :
    D.correctPlus.block * D.encodePlus.block = gain • 1 ∧
      D.correctMinus.block * D.encodePlus.block = (-gain) • 1 := by
  have hp := BlochAffine.block_of_eqOn h.1
  have hm := BlochAffine.block_of_eqOn h.2
  change D.correctPlus.block * D.encodePlus.block = gain • 1 at hp
  change D.correctMinus.block * D.encodeMinus.block = gain • 1 at hm
  rw [D.opposed hE, Matrix.mul_neg] at hm
  exact ⟨hp, neg_eq_iff_eq_neg.mp hm |>.trans (neg_smul gain (1 : Block)).symm⟩

def BlochAffine.ChoiCP (A : BlochAffine) := AffineChoiCP A.block A.shift

def BinaryDevice.encodingCP (D : BinaryDevice BlochAffine) :=
  D.encodePlus.ChoiCP ∧ D.encodeMinus.ChoiCP

def BinaryDevice.correctionCP (D : BinaryDevice BlochAffine) :=
  D.correctPlus.ChoiCP ∧ D.correctMinus.ChoiCP

theorem aggregate_ceiling_affine {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (hEC : D.encodingCP) (hCC : D.correctionCP) (hR : D.aggregate gain) :
    gain ≤ 2 / 9 := by
  have hm : AffineChoiCP D.encodeMinus.block D.encodeMinus.shift := hEC.2
  rw [D.opposed hE] at hm
  exact affineChoi_aggregate_ceiling hEC.1 hm hCC.1 hCC.2 (D.aggregate_equation hE hR)

theorem consistent_ceiling_affine {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (hEC : D.encodingCP) (hCC : D.correctionCP) (hR : D.consistent gain) :
    gain ≤ 1 / 9 := by
  have hm : AffineChoiCP D.encodeMinus.block D.encodeMinus.shift := hEC.2
  rw [D.opposed hE] at hm
  exact affineChoi_consistent_ceiling hEC.1 hm hCC.1 hCC.2
    (D.consistent_equations hE hR).1 (D.consistent_equations hE hR).2

#print axioms aggregate_ceiling_affine
#print axioms consistent_ceiling_affine

def channelAffine (F : QubitOp) : BlochAffine := ⟨channelBlock F, channelTranslation F⟩

def BinaryDevice.chart (D : BinaryDevice QubitOp) : BinaryDevice BlochAffine :=
  ⟨channelAffine D.encodePlus, channelAffine D.encodeMinus,
    channelAffine D.correctPlus, channelAffine D.correctMinus⟩

def BinaryDevice.CPTP (D : BinaryDevice QubitOp) : Prop :=
  IsCPTP D.encodePlus ∧ IsCPTP D.encodeMinus ∧ IsCPTP D.correctPlus ∧ IsCPTP D.correctMinus

def BinaryDevice.erasedQ (D : BinaryDevice QubitOp) : Prop :=
  ∀ x ∈ BlochBall,
    (1 / 2 : ℂ) • (D.encodePlus (blochState x) + D.encodeMinus (blochState x)) = blochState 0

def BinaryDevice.aggregateQ (D : BinaryDevice QubitOp) (gain : ℝ) : Prop :=
  ∀ x ∈ BlochBall,
    (1 / 2 : ℂ) • (D.correctPlus (D.encodePlus (blochState x)) +
      D.correctMinus (D.encodeMinus (blochState x))) = blochState (gain • x)

def BinaryDevice.consistentQ (D : BinaryDevice QubitOp) (gain : ℝ) : Prop :=
  (∀ x ∈ BlochBall, D.correctPlus (D.encodePlus (blochState x)) = blochState (gain • x)) ∧
  (∀ x ∈ BlochBall, D.correctMinus (D.encodeMinus (blochState x)) = blochState (gain • x))

theorem channelAffine_action {F : QubitOp} (hF : IsCPTP F) (x : Vec) :
    F (blochState x) = blochState ((channelAffine F).eval x) :=
  cptp_bloch_action F hF x

def HasChartAction (F : QubitOp) : Prop :=
  ∀ x, F (blochState x) = blochState ((channelAffine F).eval x)

theorem BinaryDevice.cptp_encodingCP {D : BinaryDevice QubitOp} (hD : D.CPTP) : D.chart.encodingCP :=
  ⟨channel_block_choi_pos _ hD.1, channel_block_choi_pos _ hD.2.1⟩

theorem BinaryDevice.cptp_correctionCP {D : BinaryDevice QubitOp} (hD : D.CPTP) : D.chart.correctionCP :=
  ⟨channel_block_choi_pos _ hD.2.2.1, channel_block_choi_pos _ hD.2.2.2⟩

theorem BinaryDevice.chart_erased {D : BinaryDevice QubitOp}
    (hp : HasChartAction D.encodePlus) (hm : HasChartAction D.encodeMinus)
    (hE : D.erasedQ) : D.chart.erased := by
  intro x hx
  apply blochState_injective
  have h := hE x hx
  rw [hp, hm] at h
  simpa only [chart, BlochAffine.average_eval, BlochAffine.depolarizing_eval,
    zero_smul, blochState_average] using h

theorem BinaryDevice.chart_aggregate {D : BinaryDevice QubitOp}
    (hep : HasChartAction D.encodePlus) (hem : HasChartAction D.encodeMinus)
    (hcp : HasChartAction D.correctPlus) (hcm : HasChartAction D.correctMinus)
    {gain : ℝ} (hR : D.aggregateQ gain) : D.chart.aggregate gain := by
  intro x hx
  apply blochState_injective
  have h := hR x hx
  rw [hep, hcp, hem, hcm] at h
  simpa only [chart, BlochAffine.average_eval, BlochAffine.comp_eval,
    BlochAffine.depolarizing_eval, blochState_average] using h

theorem BinaryDevice.chart_consistent {D : BinaryDevice QubitOp}
    (hep : HasChartAction D.encodePlus) (hem : HasChartAction D.encodeMinus)
    (hcp : HasChartAction D.correctPlus) (hcm : HasChartAction D.correctMinus)
    {gain : ℝ} (hR : D.consistentQ gain) : D.chart.consistent gain := by
  constructor
  · intro x hx
    apply blochState_injective
    have h := hR.1 x hx
    rw [hep, hcp] at h
    simpa only [chart, BlochAffine.comp_eval, BlochAffine.depolarizing_eval] using h
  · intro x hx
    apply blochState_injective
    have h := hR.2 x hx
    rw [hem, hcm] at h
    simpa only [chart, BlochAffine.comp_eval, BlochAffine.depolarizing_eval] using h

/-- The aggregate recovery bound for arbitrary trace-preserving CP qubit maps. -/
theorem aggregate_ceiling_CPTP {D : BinaryDevice QubitOp} {gain : ℝ}
    (hD : D.CPTP) (hE : D.erasedQ) (hR : D.aggregateQ gain) : gain ≤ 2 / 9 :=
  aggregate_ceiling_affine (D.chart_erased (channelAffine_action hD.1) (channelAffine_action hD.2.1) hE)
    (D.cptp_encodingCP hD) (D.cptp_correctionCP hD)
    (D.chart_aggregate (channelAffine_action hD.1) (channelAffine_action hD.2.1)
      (channelAffine_action hD.2.2.1) (channelAffine_action hD.2.2.2) hR)

/-- The branch-consistent recovery bound for arbitrary trace-preserving CP qubit maps. -/
theorem consistent_ceiling_CPTP {D : BinaryDevice QubitOp} {gain : ℝ}
    (hD : D.CPTP) (hE : D.erasedQ) (hR : D.consistentQ gain) : gain ≤ 1 / 9 :=
  consistent_ceiling_affine (D.chart_erased (channelAffine_action hD.1) (channelAffine_action hD.2.1) hE)
    (D.cptp_encodingCP hD) (D.cptp_correctionCP hD)
    (D.chart_consistent (channelAffine_action hD.1) (channelAffine_action hD.2.1)
      (channelAffine_action hD.2.2.1) (channelAffine_action hD.2.2.2) hR)

#print axioms aggregate_ceiling_CPTP
#print axioms consistent_ceiling_CPTP

private theorem sigma_vec_axis (i : Fin 3) : pauliVec (Pi.single i 1) = sigma i := by
  rw [pauliVec, Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    simp [Pi.single_eq_of_ne hj]
  · simp

private theorem scaledIdentity_col (a : ℝ) (i : Fin 3) :
    (a • (1 : Block)).col i = a • (Pi.single i 1 : Vec) := by
  funext j
  by_cases h : j = i
  · subst j
    simp [Matrix.smul_apply]
  · simp [Matrix.smul_apply, h]

private theorem affineChoi_scalar (a : ℝ) :
    affineChoi (a • (1 : Block)) 0 =
      (a : ℂ) • bellEffect 1 + (((1 - a) / 4 : ℝ) : ℂ) • (1 : Pair) := by
  have hterm (i : Fin 3) : PauliPair i ((a • (1 : Block)).col i) =
      (a : ℂ) • PauliPair i ((1 : Block).col i) := by
    have hi : (1 : Block).col i = Pi.single i 1 := by
      simpa only [one_smul] using scaledIdentity_col (1 : ℝ) i
    rw [scaledIdentity_col, hi]
    simp only [PauliPair, pauliVec_smul, tensor_smul_right]
  have hz : tensorOf (1 : Qubit) (pauliVec 0) = 0 := by
    ext
    simp [pauliVec_zero]
  simp only [affineChoi, hterm, hz, add_zero, ← Finset.smul_sum, bellEffect]
  ext
  simp only [Matrix.smul_apply, Matrix.add_apply, smul_eq_mul, Complex.ofReal_div,
    Complex.ofReal_sub, Complex.ofReal_one, Complex.ofReal_ofNat]
  ring

private theorem scalar_choi_pos {a : ℝ} (hmin : -(1 / 3) ≤ a) (hmax : a ≤ 1) :
    AffineChoiCP (a • (1 : Block)) 0 := by
  have hid : Proper (1 : Block) := by simp [Proper]
  let E := bellEffect (1 : Block)
  have he : E * E = E := bellEffect_idempotent 1 hid
  have hEh : Eᴴ = E := bellEffect_adjoint 1
  have hEpos : E.PosSemidef := by
    simpa only [hEh, he] using posSemidef_conjTranspose_mul_self E
  have hc : (1 - E) * (1 - E) = 1 - E := by
    simp only [Matrix.sub_mul, Matrix.mul_sub, mul_one, one_mul, he, sub_self, sub_zero]
  have hCpos : (1 - E).PosSemidef := by
    have hce : (1 - E)ᴴ = 1 - E := by rw [conjTranspose_sub, conjTranspose_one, hEh]
    have h := posSemidef_conjTranspose_mul_self (1 - E)
    rw [hce, hc] at h
    exact h
  let u : ℂ := (((1 + 3 * a) / 4 : ℝ) : ℂ)
  let v : ℂ := (((1 - a) / 4 : ℝ) : ℂ)
  have hu : 0 ≤ u := Complex.nonneg_iff.mpr ⟨by change 0 ≤ (1 + 3 * a) / 4; linarith,
    by simp [u]⟩
  have hv : 0 ≤ v := Complex.nonneg_iff.mpr ⟨by change 0 ≤ (1 - a) / 4; linarith,
    by simp [v]⟩
  have hmix : affineChoi (a • (1 : Block)) 0 = u • E + v • (1 - E) := by
    rw [affineChoi_scalar]
    ext
    simp only [u, v, Matrix.smul_apply, Matrix.add_apply, Matrix.sub_apply, smul_eq_mul,
      Complex.ofReal_sub, Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_one,
      Complex.ofReal_div, Complex.ofReal_ofNat]
    ring
  rw [AffineChoiCP, hmix]
  exact (hEpos.smul hu).add (hCpos.smul hv)

/-- The trace-preserving linear extension of isotropic contraction or reflection. -/
def depolarizingOp (a : ℝ) : QubitOp :=
  (a : ℂ) • LinearMap.id +
    ((1 - (a : ℂ)) / 2) • (Matrix.traceLinearMap (Fin 2) ℂ ℂ).smulRight (1 : Qubit)

theorem depolarizingOp_apply (a : ℝ) (X : Qubit) :
    depolarizingOp a X = (a : ℂ) • X + (((1 - (a : ℂ)) / 2) * X.trace) • (1 : Qubit) := by
  simp [depolarizingOp, Matrix.traceLinearMap, LinearMap.smulRight_apply, smul_smul]

theorem depolarizingOp_tp (a : ℝ) : IsTracePreserving (depolarizingOp a) := by
  intro X
  rw [depolarizingOp_apply, trace_add, trace_smul, trace_smul, trace_one]
  norm_num [smul_eq_mul]
  ring

theorem depolarizingOp_cptp {a : ℝ} (hmin : -(1 / 3) ≤ a) (hmax : a ≤ 1) :
    IsCPTP (depolarizingOp a) := by
  refine ⟨?_, depolarizingOp_tp a⟩
  have h0 : depolarizingOp a 1 = 1 + pauliVec 0 := by
    rw [depolarizingOp_apply, trace_one, pauliVec_zero, add_zero, ← add_smul]
    norm_num
  have hσ (i : Fin 3) : depolarizingOp a (sigma i) = pauliVec ((a • (1 : Block)).col i) := by
    rw [depolarizingOp_apply, trace_sigma, mul_zero, zero_smul, add_zero, scaledIdentity_col,
      pauliVec_smul, sigma_vec_axis]
  have hn := normalizedChoi_of_pauli_action _ _ _ h0 hσ
  have hC : ((1 / 2 : ℂ) • choiMatrix (depolarizingOp a)).PosSemidef := hn ▸ scalar_choi_pos hmin hmax
  have h2 := hC.smul (Complex.nonneg_iff.mpr ⟨by norm_num, by norm_num⟩ : (0 : ℂ) ≤ 2)
  change (choiMatrix (depolarizingOp a)).PosSemidef
  simpa only [smul_smul, show (2 : ℂ) * (1 / 2 : ℂ) = 1 by norm_num, one_smul] using h2

@[simp] theorem depolarizingOp_action (a : ℝ) (x : Vec) :
    depolarizingOp a (blochState x) = blochState (a • x) := by
  rw [depolarizingOp_apply, trace_blochState, mul_one, blochState, blochState, pauliVec_smul]
  ext
  simp only [Matrix.smul_apply, Matrix.add_apply, smul_eq_mul]
  ring

def depolarizingDevice (a b c : ℝ) : BinaryDevice QubitOp :=
  ⟨depolarizingOp a, depolarizingOp (-a), depolarizingOp b, depolarizingOp c⟩

theorem depolarizingDevice_erased (a b c : ℝ) : (depolarizingDevice a b c).erasedQ := by
  intro x _
  simp only [depolarizingDevice, depolarizingOp_action, ← blochState_average]
  congr 1
  ext i
  simp only [Pi.smul_apply, Pi.add_apply, Pi.zero_apply, smul_eq_mul]
  ring

theorem depolarizingDevice_aggregate (a b c : ℝ) :
    (depolarizingDevice a b c).aggregateQ (a * (b - c) / 2) := by
  intro x _
  simp only [depolarizingDevice, depolarizingOp_action, ← blochState_average]
  congr 1
  ext i
  simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul]
  ring

theorem depolarizingDevice_consistent (a b : ℝ) :
    (depolarizingDevice a b (-b)).consistentQ (a * b) := by
  constructor <;> intro x _ <;>
    simp [depolarizingDevice, smul_smul, mul_comm]

theorem sharp_aggregate_CPTP :
    IsGreatest {gain : ℝ | ∃ D : BinaryDevice QubitOp,
      D.CPTP ∧ D.erasedQ ∧ D.aggregateQ gain} (2 / 9) := by
  constructor
  · refine ⟨depolarizingDevice (1 / 3) 1 (-1 / 3), ?_,
      depolarizingDevice_erased _ _ _, ?_⟩
    · exact ⟨depolarizingOp_cptp (by norm_num) (by norm_num),
        depolarizingOp_cptp (by norm_num) (by norm_num),
        depolarizingOp_cptp (by norm_num) (by norm_num),
        depolarizingOp_cptp (by norm_num) (by norm_num)⟩
    · convert depolarizingDevice_aggregate (1 / 3) 1 (-1 / 3) using 1
      norm_num
  · rintro gain ⟨D, hD, hE, hR⟩
    exact aggregate_ceiling_CPTP hD hE hR

theorem sharp_consistent_CPTP :
    IsGreatest {gain : ℝ | ∃ D : BinaryDevice QubitOp,
      D.CPTP ∧ D.erasedQ ∧ D.consistentQ gain} (1 / 9) := by
  constructor
  · refine ⟨depolarizingDevice (1 / 3) (1 / 3) (-(1 / 3)), ?_,
      depolarizingDevice_erased _ _ _, ?_⟩
    · exact ⟨depolarizingOp_cptp (by norm_num) (by norm_num),
        depolarizingOp_cptp (by norm_num) (by norm_num),
        depolarizingOp_cptp (by norm_num) (by norm_num),
        depolarizingOp_cptp (by norm_num) (by norm_num)⟩
    · convert depolarizingDevice_consistent (1 / 3) (1 / 3) using 1
      norm_num
  · rintro gain ⟨D, hD, hE, hR⟩
    exact consistent_ceiling_CPTP hD hE hR

#print axioms sharp_aggregate_CPTP
#print axioms sharp_consistent_CPTP

def sqNorm (x : Vec) : ℝ := ∑ i : Fin 3, x i ^ 2

theorem sqNorm_nonneg (x : Vec) : 0 ≤ sqNorm x :=
  Finset.sum_nonneg fun i _ => sq_nonneg (x i)

theorem sqNorm_smul (a : ℝ) (x : Vec) : sqNorm (a • x) = a ^ 2 * sqNorm x := by
  simp only [sqNorm, Pi.smul_apply, smul_eq_mul, mul_pow, Finset.mul_sum]

theorem sqNorm_add_sub (x y : Vec) :
    sqNorm (x + y) + sqNorm (x - y) = 2 * (sqNorm x + sqNorm y) := by
  simp only [sqNorm, Fin.sum_univ_three, Pi.add_apply, Pi.sub_apply]
  ring

theorem sqNorm_neg (x : Vec) : sqNorm (-x) = sqNorm x := by
  simp [sqNorm]

@[simp] theorem mem_BlochBall {x : Vec} : x ∈ BlochBall ↔ sqNorm x ≤ 1 := Iff.rfl

def BlochAffine.BallPositive (A : BlochAffine) : Prop := Set.MapsTo A.eval BlochBall BlochBall

theorem BlochAffine.block_contraction {A : BlochAffine} (hA : A.BallPositive) {x : Vec}
    (hx : sqNorm x ≤ 1) : sqNorm (A.block *ᵥ x) ≤ 1 := by
  have hp := mem_BlochBall.mp (hA (mem_BlochBall.mpr hx))
  have hneg : -x ∈ BlochBall := mem_BlochBall.mpr (by rwa [sqNorm_neg])
  have hm := mem_BlochBall.mp (hA hneg)
  rw [BlochAffine.eval] at hp hm
  rw [mulVec_neg, neg_add_eq_sub] at hm
  have hs := sqNorm_add_sub A.shift (A.block *ᵥ x)
  rw [add_comm A.shift] at hs
  linarith [sqNorm_nonneg A.shift]

private theorem differenceContraction {A B : BlochAffine} (hp : A.BallPositive) (hm : B.BallPositive)
    {x : Vec} (hx : sqNorm x ≤ 1) : sqNorm ((A.block - B.block) *ᵥ x) ≤ 4 := by
  have ha := BlochAffine.block_contraction hp hx
  have hb := BlochAffine.block_contraction hm hx
  have hpar := sqNorm_add_sub (A.block *ᵥ x) (B.block *ᵥ x)
  rw [sub_mulVec]
  linarith [sqNorm_nonneg (A.block *ᵥ x + B.block *ᵥ x)]

private theorem norm_col {A : Block} (h : Aᵀ * A = 1) (i : Fin 3) :
    sqNorm (A.col i) = 1 := by
  have e := congrArg (fun X : Block => X i i) h
  simpa only [sqNorm, col_apply, pow_two, Matrix.mul_apply, transpose_apply, one_apply_eq] using e

private theorem SingularFrame.actionOnRight {T : Block} (f : SingularFrame T) (i : Fin 3) :
    T *ᵥ f.V.col i = f.s i • f.U.col i := by
  have h : T * f.V = f.U * diagonal f.s := by
    conv_lhs => arg 1; rw [f.factor]
    simp only [mul_assoc, f.V_orthogonal, mul_one]
  funext j
  calc
    (T *ᵥ f.V.col i) j = (T * f.V) j i := rfl
    _ = _ := by rw [h, mul_diagonal, Pi.smul_apply, smul_eq_mul, col_apply, mul_comm]

private theorem SingularFrame.singularLeOne {T : Block} (f : SingularFrame T)
    (hT : ∀ x, sqNorm x ≤ 1 → sqNorm (T *ᵥ x) ≤ 1) (i : Fin 3) : f.s i ≤ 1 := by
  have hv := norm_col f.V_orthogonal i
  have h := hT (f.V.col i) hv.le
  rw [f.actionOnRight, sqNorm_smul, norm_col f.U_orthogonal i, mul_one] at h
  apply le_of_sq_le_sq _ (by norm_num : (0 : ℝ) ≤ 1)
  simpa only [one_pow] using h

private theorem SingularFrame.inverseUpperOnColumn {T B : Block} (f : SingularFrame T)
    {a k : ℝ} (hk : 0 ≤ k) (h : B * T = a • 1)
    (hB : ∀ x, sqNorm x ≤ 1 → sqNorm (B *ᵥ x) ≤ k ^ 2) (i : Fin 3) :
    a ≤ k * f.s i := by
  have hx : f.s i • (B *ᵥ f.U.col i) = a • f.V.col i := by
    rw [← mulVec_smul, ← f.actionOnRight, mulVec_mulVec, h, smul_mulVec, one_mulVec]
  have hn := congrArg sqNorm hx
  rw [sqNorm_smul, sqNorm_smul, norm_col f.V_orthogonal i, mul_one] at hn
  have hu := (norm_col f.U_orthogonal i).le
  apply le_of_sq_le_sq _ (mul_nonneg hk (f.positive i).le)
  calc
    a ^ 2 = f.s i ^ 2 * sqNorm (B *ᵥ f.U.col i) := hn.symm
    _ ≤ f.s i ^ 2 * k ^ 2 := mul_le_mul_of_nonneg_left (hB _ hu) (sq_nonneg _)
    _ = (k * f.s i) ^ 2 := by ring

def BinaryDevice.encodingPositive (D : BinaryDevice BlochAffine) :=
  D.encodePlus.BallPositive ∧ D.encodeMinus.BallPositive

def BinaryDevice.correctionPositive (D : BinaryDevice BlochAffine) :=
  D.correctPlus.BallPositive ∧ D.correctMinus.BallPositive

private theorem BinaryDevice.calibratedEncoder {D : BinaryDevice BlochAffine}
    (hE : D.erased) (hCP : D.encodingCP) : EncoderCalibrated D.encodePlus.block := by
  have hm : AffineChoiCP D.encodeMinus.block D.encodeMinus.shift := hCP.2
  rw [D.opposed hE] at hm
  exact affineChoi_encoderCalibrated hCP.1 hm

private theorem calibrated_sum_le {T : Block} (hT : IsUnit T) (hE : EncoderCalibrated T) :
    ∑ i, (gramFrame hT).s i ≤ 1 := by
  rw [← (selectedOrientation_spec hT).2.1]
  exact overlap_opposed _ _ (hE hT).1 (hE hT).2

private theorem local_aggregate_singular {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (hR : D.aggregate gain) (hP : D.correctionPositive)
    (hT : IsUnit D.encodePlus.block) (i : Fin 3) : gain ≤ (gramFrame hT).s i := by
  have h := (gramFrame hT).inverseUpperOnColumn (k := 2) (by norm_num)
    (D.aggregate_equation hE hR) (fun _ hx => by
      norm_num
      exact differenceContraction hP.1 hP.2 hx) i
  linarith

private theorem local_consistent_singular {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (hR : D.consistent gain) (hP : D.correctionPositive)
    (hT : IsUnit D.encodePlus.block) (i : Fin 3) : gain ≤ (gramFrame hT).s i := by
  have h := (gramFrame hT).inverseUpperOnColumn (k := 1) (by norm_num)
    (D.consistent_equations hE hR).1 (fun _ hx => by
      simpa only [one_pow] using BlochAffine.block_contraction hP.1 hx) i
  simpa only [one_mul] using h

theorem aggregate_ceiling_CP_positive {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (hEnc : D.encodingCP) (hCorr : D.correctionPositive) (hR : D.aggregate gain) :
    gain ≤ 1 / 3 := by
  by_cases hg : 0 < gain
  · have hT := isUnit_of_scaled_product (show 2 * gain ≠ 0 by positivity)
      (D.aggregate_equation hE hR)
    have hu := calibrated_sum_le hT (D.calibratedEncoder hE hEnc)
    have h := local_aggregate_singular hE hR hCorr hT
    rw [Fin.sum_univ_three] at hu
    linarith only [hu, h 0, h 1, h 2]
  · linarith

theorem consistent_ceiling_CP_positive {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (hEnc : D.encodingCP) (hCorr : D.correctionPositive)
    (hR : D.consistent gain) : gain ≤ 1 / 3 := by
  by_cases hg : 0 < gain
  · have hT := isUnit_of_scaled_product hg.ne' (D.consistent_equations hE hR).1
    have hu := calibrated_sum_le hT (D.calibratedEncoder hE hEnc)
    have h := local_consistent_singular hE hR hCorr hT
    rw [Fin.sum_univ_three] at hu
    linarith only [hu, h 0, h 1, h 2]
  · linarith

private theorem local_inverse_sum_ge_three {D : BinaryDevice BlochAffine}
    (hEnc : D.encodingPositive) (hT : IsUnit D.encodePlus.block) :
    3 ≤ ∑ i, ((gramFrame hT).s i)⁻¹ := by
  have h (i : Fin 3) : 1 ≤ ((gramFrame hT).s i)⁻¹ := by
    have hs := (gramFrame hT).positive i
    have hle := (gramFrame hT).singularLeOne (fun _ hx => BlochAffine.block_contraction hEnc.1 hx) i
    rw [← one_div, le_div_iff₀ hs, one_mul]
    exact hle
  rw [Fin.sum_univ_three]
  linarith only [h 0, h 1, h 2]

theorem aggregate_ceiling_positive_CP {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (hEnc : D.encodingPositive) (hCorr : D.correctionCP) (hR : D.aggregate gain) :
    gain ≤ 2 / 3 := by
  by_cases hg : 0 < gain
  · have hg2 : 0 < 2 * gain := by positivity
    have hT := isUnit_of_scaled_product hg2.ne' (D.aggregate_equation hE hR)
    have hlow := mul_le_mul_of_nonneg_left (local_inverse_sum_ge_three hEnc hT) hg2.le
    have hu := aggregate_inverse_limit hT hg2 (affineChoi_correctionCalibrated hCorr.1 hCorr.2)
      (D.aggregate_equation hE hR)
    linarith
  · linarith

theorem consistent_ceiling_positive_CP {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (hEnc : D.encodingPositive) (hCorr : D.correctionCP)
    (hR : D.consistent gain) : gain ≤ 1 / 3 := by
  by_cases hg : 0 < gain
  · have he := D.consistent_equations hE hR
    have hT := isUnit_of_scaled_product hg.ne' he.1
    have hlow := mul_le_mul_of_nonneg_left (local_inverse_sum_ge_three hEnc hT) hg.le
    have hu := consistent_inverse_limit hT hg (affineChoi_correctionCalibrated hCorr.1 hCorr.2)
      he.1 he.2
    linarith
  · linarith

theorem aggregate_ceiling_positive_positive {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (hEnc : D.encodingPositive) (hCorr : D.correctionPositive)
    (hR : D.aggregate gain) : gain ≤ 1 := by
  by_cases hg : 0 < gain
  · have hT := isUnit_of_scaled_product (show 2 * gain ≠ 0 by positivity)
      (D.aggregate_equation hE hR)
    exact (local_aggregate_singular hE hR hCorr hT 0).trans
      ((gramFrame hT).singularLeOne (fun _ hx => BlochAffine.block_contraction hEnc.1 hx) 0)
  · linarith

theorem consistent_ceiling_positive_positive {D : BinaryDevice BlochAffine} {gain : ℝ}
    (hE : D.erased) (hEnc : D.encodingPositive) (hCorr : D.correctionPositive)
    (hR : D.consistent gain) : gain ≤ 1 := by
  by_cases hg : 0 < gain
  · have hT := isUnit_of_scaled_product hg.ne' (D.consistent_equations hE hR).1
    exact (local_consistent_singular hE hR hCorr hT 0).trans
      ((gramFrame hT).singularLeOne (fun _ hx => BlochAffine.block_contraction hEnc.1 hx) 0)
  · linarith

#print axioms aggregate_ceiling_CP_positive
#print axioms consistent_ceiling_CP_positive
#print axioms aggregate_ceiling_positive_CP
#print axioms consistent_ceiling_positive_CP
#print axioms aggregate_ceiling_positive_positive
#print axioms consistent_ceiling_positive_positive

private theorem trace_one_hermitian_psd {X : Qubit} (hX : X.IsHermitian)
    (ht : X.trace = 1) (hd : 0 ≤ X.det.re) : X.PosSemidef := by
  have hs := hX.trace_eq_sum_eigenvalues
  rw [ht, Fin.sum_univ_two] at hs
  have hs' : hX.eigenvalues 0 + hX.eigenvalues 1 = 1 := by
    have h := congrArg Complex.re hs
    simpa using h.symm
  have hp := hX.det_eq_prod_eigenvalues
  rw [Fin.prod_univ_two] at hp
  rw [hp] at hd
  have hp' : 0 ≤ hX.eigenvalues 0 * hX.eigenvalues 1 := by
    simpa [Complex.mul_re] using hd
  apply hX.posSemidef_iff_eigenvalues_nonneg.mpr
  intro i
  fin_cases i
  · change 0 ≤ hX.eigenvalues 0
    by_contra! h
    exact (not_lt_of_ge hp') (mul_neg_of_neg_of_pos h (by linarith))
  · change 0 ≤ hX.eigenvalues 1
    by_contra! h
    exact (not_lt_of_ge hp') (mul_neg_of_pos_of_neg (by linarith) h)

private theorem blochState_det (x : Vec) : (blochState x).det.re = (1 - sqNorm x) / 4 := by
  rw [det_fin_two]
  simp [blochState, sqNorm, pauliVec, sigma, pauli, Fin.sum_univ_three,
    Complex.mul_re, Complex.mul_im]
  ring

theorem blochState_psd_iff (x : Vec) : (blochState x).PosSemidef ↔ x ∈ BlochBall := by
  rw [mem_BlochBall]
  constructor
  · intro h
    have hd := (Complex.nonneg_iff.mp h.det_nonneg).1
    rw [blochState_det] at hd
    linarith
  · intro hx
    refine trace_one_hermitian_psd ?_ (trace_blochState x) ?_
    · unfold Matrix.IsHermitian
      simp [blochState]
    · rw [blochState_det]
      linarith

private theorem trace_one_bloch {X : Qubit} (hX : X.IsHermitian) (ht : X.trace = 1) :
    X = blochState ((2 : ℝ) • coordinates X) := by
  calc
    X = ((1 / 2 : ℂ) * X.trace) • (1 : Qubit) + pauliVec (coordinates X) :=
      hermitian_pauli_chart X hX.eq
    _ = _ := by
      rw [ht, blochState, pauliVec_smul]
      ext
      simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Complex.ofReal_ofNat]
      ring

def IsPTP (F : QubitOp) : Prop :=
  IsTracePreserving F ∧ ∀ X : Qubit, X.PosSemidef → (F X).PosSemidef

theorem cptp_ptp {F : QubitOp} (hF : IsCPTP F) : IsPTP F :=
  ⟨hF.2, fun _ h => OIBridge.ReferenceExtension.positive_of_twoPositive
    ((OIBridge.ReferenceExtension.isTwoPositive_iff_referencePositive F).mpr
      (OIBridge.ReferenceExtension.cp_referencePositive (Fin 2) F hF.1)) h⟩

private theorem sqNorm_axis (i : Fin 3) : sqNorm (Pi.single i 1) = 1 := by
  rw [sqNorm, Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    simp [Pi.single_eq_of_ne hj]
  · simp

private theorem one_add_sigma_psd (i : Fin 3) : ((1 : Qubit) + sigma i).PosSemidef := by
  have hb : (Pi.single i (1 : ℝ)) ∈ BlochBall := by rw [mem_BlochBall, sqNorm_axis]
  have hp := (blochState_psd_iff _).2 hb
  have h := hp.smul (Complex.nonneg_iff.mpr ⟨by norm_num, by norm_num⟩ : (0 : ℂ) ≤ 2)
  simpa only [blochState, sigma_vec_axis, smul_smul, show (2 : ℂ) * (1 / 2 : ℂ) = 1 by norm_num,
    one_smul] using h

theorem ptp_bloch_action {F : QubitOp} (hF : IsPTP F) : HasChartAction F := by
  have hI : (F (1 : Qubit))ᴴ = F 1 := (hF.2 _ Matrix.PosSemidef.one).1.eq
  have h0 : F 1 = 1 + pauliVec (channelTranslation F) := by
    have ht := hF.1 (1 : Qubit)
    norm_num at ht
    simpa [channelTranslation, ht] using hermitian_pauli_chart (F 1) hI
  have hs (i : Fin 3) : F (sigma i) = pauliVec ((channelBlock F).col i) := by
    have hh := (hF.2 _ (one_add_sigma_psd i)).1.eq
    rw [map_add, conjTranspose_add, hI] at hh
    have he : (F (sigma i))ᴴ = F (sigma i) := add_left_cancel hh
    have ht := hF.1 (sigma i)
    change F (sigma i) = pauliVec (coordinates (F (sigma i)))
    simpa [ht] using hermitian_pauli_chart (F (sigma i)) he
  exact bloch_action_of_pauli F h0 hs

theorem ptp_affinePositive {F : QubitOp} (hF : IsPTP F) : (channelAffine F).BallPositive := by
  intro x hx
  have h := hF.2 _ ((blochState_psd_iff x).2 hx)
  rw [ptp_bloch_action hF x] at h
  exact (blochState_psd_iff _).1 h

theorem depolarizingOp_ptp {a : ℝ} (ha : |a| ≤ 1) : IsPTP (depolarizingOp a) := by
  refine ⟨depolarizingOp_tp a, ?_⟩
  intro X hX
  let z := X.trace.re
  have hz := (Complex.nonneg_iff.mp hX.trace_nonneg).1
  have ht : (z : ℂ) = X.trace :=
    Complex.ext (by simp [z]) (by simpa only [Complex.ofReal_im] using (Complex.nonneg_iff.mp hX.trace_nonneg).2)
  by_cases hzero : z = 0
  · have h : X.trace = 0 := by rw [← ht, hzero, Complex.ofReal_zero]
    rw [hX.trace_eq_zero_iff.mp h, map_zero]
    exact PosSemidef.zero
  · have hzpos : 0 < z := lt_of_le_of_ne hz (Ne.symm hzero)
    let Y := ((z⁻¹ : ℝ) : ℂ) • X
    have hy : Y.PosSemidef :=
      hX.smul (Complex.nonneg_iff.mpr ⟨by simpa only [Complex.ofReal_re] using (inv_pos.mpr hzpos).le,
        by simp⟩)
    have htr : Y.trace = 1 := by
      dsimp only [Y]
      rw [trace_smul, ← ht, smul_eq_mul, ← Complex.ofReal_mul, inv_mul_cancel₀ hzero,
        Complex.ofReal_one]
    let x := (2 : ℝ) • coordinates Y
    have hY : Y = blochState x := trace_one_bloch hy.1 htr
    have hxb : x ∈ BlochBall := (blochState_psd_iff x).1 (hY ▸ hy)
    have hx : a • x ∈ BlochBall := by
      rw [mem_BlochBall, sqNorm_smul]
      have ha2 : a ^ 2 ≤ 1 := by
        have hab := sq_le_sq₀ (abs_nonneg a) (by norm_num : (0 : ℝ) ≤ 1) |>.mpr ha
        simpa only [sq_abs, one_pow] using hab
      calc
        a ^ 2 * sqNorm x ≤ 1 * sqNorm x := mul_le_mul_of_nonneg_right ha2 (sqNorm_nonneg x)
        _ ≤ 1 := by simpa only [one_mul] using mem_BlochBall.mp hxb
    have hpos : (depolarizingOp a Y).PosSemidef := by
      rw [hY, depolarizingOp_action]
      exact (blochState_psd_iff _).2 hx
    have hXY : X = (z : ℂ) • Y := by
      dsimp only [Y]
      rw [smul_smul, ← Complex.ofReal_mul, mul_inv_cancel₀ hzero, Complex.ofReal_one, one_smul]
    rw [hXY, map_smul]
    exact hpos.smul (Complex.nonneg_iff.mpr ⟨by simpa only [Complex.ofReal_re] using hzpos.le,
      by simp⟩)

#print axioms blochState_psd_iff
#print axioms ptp_affinePositive
#print axioms depolarizingOp_ptp

def BinaryDevice.admitted (D : BinaryDevice QubitOp) (Enc Corr : QubitOp → Prop) : Prop :=
  (Enc D.encodePlus ∧ Enc D.encodeMinus) ∧ (Corr D.correctPlus ∧ Corr D.correctMinus)

def AggregateGains (Enc Corr : QubitOp → Prop) : Set ℝ :=
  {gain | ∃ D : BinaryDevice QubitOp, D.admitted Enc Corr ∧ D.erasedQ ∧ D.aggregateQ gain}

def ConsistentGains (Enc Corr : QubitOp → Prop) : Set ℝ :=
  {gain | ∃ D : BinaryDevice QubitOp, D.admitted Enc Corr ∧ D.erasedQ ∧ D.consistentQ gain}

theorem fair_record_trace {F : QubitOp} (hF : IsTracePreserving F) (x : Vec) :
    ((1 / 2 : ℂ) • F (blochState x)).trace = 1 / 2 := by
  rw [trace_smul, hF, trace_blochState, smul_eq_mul, mul_one]

private theorem BinaryDevice.ptp_erased {D : BinaryDevice QubitOp}
    (hD : D.admitted IsPTP IsPTP) (hE : D.erasedQ) : D.chart.erased :=
  D.chart_erased (ptp_bloch_action hD.1.1) (ptp_bloch_action hD.1.2) hE

private theorem BinaryDevice.ptp_aggregate {D : BinaryDevice QubitOp}
    (hD : D.admitted IsPTP IsPTP) {gain : ℝ} (hR : D.aggregateQ gain) :
    D.chart.aggregate gain :=
  D.chart_aggregate (ptp_bloch_action hD.1.1) (ptp_bloch_action hD.1.2)
    (ptp_bloch_action hD.2.1) (ptp_bloch_action hD.2.2) hR

private theorem BinaryDevice.ptp_consistent {D : BinaryDevice QubitOp}
    (hD : D.admitted IsPTP IsPTP) {gain : ℝ} (hR : D.consistentQ gain) :
    D.chart.consistent gain :=
  D.chart_consistent (ptp_bloch_action hD.1.1) (ptp_bloch_action hD.1.2)
    (ptp_bloch_action hD.2.1) (ptp_bloch_action hD.2.2) hR

private theorem upper_CP_PTP {D : BinaryDevice QubitOp} (hD : D.admitted IsCPTP IsPTP)
    (hE : D.erasedQ) :
    (∀ g, D.aggregateQ g → g ≤ 1 / 3) ∧ (∀ g, D.consistentQ g → g ≤ 1 / 3) := by
  have hP : D.admitted IsPTP IsPTP := ⟨⟨cptp_ptp hD.1.1, cptp_ptp hD.1.2⟩, hD.2⟩
  have he := D.ptp_erased hP hE
  have heCP : D.chart.encodingCP := ⟨channel_block_choi_pos _ hD.1.1, channel_block_choi_pos _ hD.1.2⟩
  have hcP : D.chart.correctionPositive := ⟨ptp_affinePositive hD.2.1, ptp_affinePositive hD.2.2⟩
  exact ⟨fun _ h => aggregate_ceiling_CP_positive he heCP hcP (D.ptp_aggregate hP h),
    fun _ h => consistent_ceiling_CP_positive he heCP hcP (D.ptp_consistent hP h)⟩

private theorem upper_PTP_CP {D : BinaryDevice QubitOp} (hD : D.admitted IsPTP IsCPTP)
    (hE : D.erasedQ) :
    (∀ g, D.aggregateQ g → g ≤ 2 / 3) ∧ (∀ g, D.consistentQ g → g ≤ 1 / 3) := by
  have hP : D.admitted IsPTP IsPTP := ⟨hD.1, ⟨cptp_ptp hD.2.1, cptp_ptp hD.2.2⟩⟩
  have he := D.ptp_erased hP hE
  have heP : D.chart.encodingPositive := ⟨ptp_affinePositive hD.1.1, ptp_affinePositive hD.1.2⟩
  have hcCP : D.chart.correctionCP :=
    ⟨channel_block_choi_pos _ hD.2.1, channel_block_choi_pos _ hD.2.2⟩
  exact ⟨fun _ h => aggregate_ceiling_positive_CP he heP hcCP (D.ptp_aggregate hP h),
    fun _ h => consistent_ceiling_positive_CP he heP hcCP (D.ptp_consistent hP h)⟩

private theorem upper_PTP_PTP {D : BinaryDevice QubitOp} (hD : D.admitted IsPTP IsPTP)
    (hE : D.erasedQ) :
    (∀ g, D.aggregateQ g → g ≤ 1) ∧ (∀ g, D.consistentQ g → g ≤ 1) := by
  have he := D.ptp_erased hD hE
  have heP : D.chart.encodingPositive := ⟨ptp_affinePositive hD.1.1, ptp_affinePositive hD.1.2⟩
  have hcP : D.chart.correctionPositive := ⟨ptp_affinePositive hD.2.1, ptp_affinePositive hD.2.2⟩
  exact ⟨fun _ h => aggregate_ceiling_positive_positive he heP hcP (D.ptp_aggregate hD h),
    fun _ h => consistent_ceiling_positive_positive he heP hcP (D.ptp_consistent hD h)⟩

private theorem depolarizing_aggregate_witness {Enc Corr : QubitOp → Prop} {a b c : ℝ}
    (h : (depolarizingDevice a b c).admitted Enc Corr) :
    a * (b - c) / 2 ∈ AggregateGains Enc Corr :=
  ⟨_, h, depolarizingDevice_erased _ _ _, depolarizingDevice_aggregate a b c⟩

private theorem depolarizing_consistent_witness {Enc Corr : QubitOp → Prop} {a b : ℝ}
    (h : (depolarizingDevice a b (-b)).admitted Enc Corr) :
    a * b ∈ ConsistentGains Enc Corr :=
  ⟨_, h, depolarizingDevice_erased _ _ _, depolarizingDevice_consistent a b⟩

theorem sharp_aggregate_CP_PTP : IsGreatest (AggregateGains IsCPTP IsPTP) (1 / 3) := by
  constructor
  · have h : (depolarizingDevice (1 / 3) 1 (-1)).admitted IsCPTP IsPTP :=
      ⟨⟨depolarizingOp_cptp (by norm_num) (by norm_num),
        depolarizingOp_cptp (by norm_num) (by norm_num)⟩,
       ⟨depolarizingOp_ptp (by norm_num), depolarizingOp_ptp (by norm_num)⟩⟩
    convert depolarizing_aggregate_witness h using 1
    norm_num
  · rintro gain ⟨D, hD, hE, hR⟩
    exact (upper_CP_PTP hD hE).1 gain hR

theorem sharp_consistent_CP_PTP : IsGreatest (ConsistentGains IsCPTP IsPTP) (1 / 3) := by
  constructor
  · have h : (depolarizingDevice (1 / 3) 1 (-1)).admitted IsCPTP IsPTP :=
      ⟨⟨depolarizingOp_cptp (by norm_num) (by norm_num),
        depolarizingOp_cptp (by norm_num) (by norm_num)⟩,
       ⟨depolarizingOp_ptp (by norm_num), depolarizingOp_ptp (by norm_num)⟩⟩
    convert depolarizing_consistent_witness h using 1
    norm_num
  · rintro gain ⟨D, hD, hE, hR⟩
    exact (upper_CP_PTP hD hE).2 gain hR

theorem sharp_aggregate_PTP_CP : IsGreatest (AggregateGains IsPTP IsCPTP) (2 / 3) := by
  constructor
  · have h : (depolarizingDevice 1 1 (-(1 / 3))).admitted IsPTP IsCPTP :=
      ⟨⟨depolarizingOp_ptp (by norm_num), depolarizingOp_ptp (by norm_num)⟩,
       ⟨depolarizingOp_cptp (by norm_num) (by norm_num),
        depolarizingOp_cptp (by norm_num) (by norm_num)⟩⟩
    convert depolarizing_aggregate_witness h using 1
    norm_num
  · rintro gain ⟨D, hD, hE, hR⟩
    exact (upper_PTP_CP hD hE).1 gain hR

theorem sharp_consistent_PTP_CP : IsGreatest (ConsistentGains IsPTP IsCPTP) (1 / 3) := by
  constructor
  · have h : (depolarizingDevice 1 (1 / 3) (-(1 / 3))).admitted IsPTP IsCPTP :=
      ⟨⟨depolarizingOp_ptp (by norm_num), depolarizingOp_ptp (by norm_num)⟩,
       ⟨depolarizingOp_cptp (by norm_num) (by norm_num),
        depolarizingOp_cptp (by norm_num) (by norm_num)⟩⟩
    convert depolarizing_consistent_witness h using 1
    norm_num
  · rintro gain ⟨D, hD, hE, hR⟩
    exact (upper_PTP_CP hD hE).2 gain hR

theorem sharp_aggregate_PTP_PTP : IsGreatest (AggregateGains IsPTP IsPTP) 1 := by
  constructor
  · have h : (depolarizingDevice 1 1 (-1)).admitted IsPTP IsPTP :=
      ⟨⟨depolarizingOp_ptp (by norm_num), depolarizingOp_ptp (by norm_num)⟩,
       ⟨depolarizingOp_ptp (by norm_num), depolarizingOp_ptp (by norm_num)⟩⟩
    convert depolarizing_aggregate_witness h using 1
    norm_num
  · rintro gain ⟨D, hD, hE, hR⟩
    exact (upper_PTP_PTP hD hE).1 gain hR

theorem sharp_consistent_PTP_PTP : IsGreatest (ConsistentGains IsPTP IsPTP) 1 := by
  constructor
  · have h : (depolarizingDevice 1 1 (-1)).admitted IsPTP IsPTP :=
      ⟨⟨depolarizingOp_ptp (by norm_num), depolarizingOp_ptp (by norm_num)⟩,
       ⟨depolarizingOp_ptp (by norm_num), depolarizingOp_ptp (by norm_num)⟩⟩
    convert depolarizing_consistent_witness h using 1
    norm_num
  · rintro gain ⟨D, hD, hE, hR⟩
    exact (upper_PTP_PTP hD hE).2 gain hR

#print axioms fair_record_trace
#print axioms sharp_aggregate_CP_PTP
#print axioms sharp_consistent_CP_PTP
#print axioms sharp_aggregate_PTP_CP
#print axioms sharp_consistent_PTP_CP
#print axioms sharp_aggregate_PTP_PTP
#print axioms sharp_consistent_PTP_PTP

/-! A fixed test menu of proper signed axis permutations. -/

def SignedAxisFrame (Q : Block) : Prop :=
  Proper Q ∧ ∃ p : Equiv.Perm (Fin 3), ∃ signs : Vec,
    (∀ j, signs j = 1 ∨ signs j = -1) ∧
    ∀ i j, Q i j = if i = p j then signs j else 0

theorem SignedAxisFrame.outcome {Q : Block} (hQ : SignedAxisFrame Q) (b : BellOutcome) :
    SignedAxisFrame (outcomeOrientation Q b) := by
  obtain ⟨hP, p, signs, hs, hQ⟩ := hQ
  refine ⟨outcomeOrientation_proper hP b, p, fun j => signs j * outcomeSigns b j, ?_, ?_⟩
  · intro j
    rcases hs j with h | h <;> rcases outcomeSigns_signed b j with h' | h' <;> simp [h, h']
  · intro i j
    by_cases h : i = p j <;> simp [outcomeOrientation, hQ, h]

private theorem signed_axis_overlap_le_one {Q M : Block} (hQ : SignedAxisFrame Q)
    (hM : ∀ i j, |M i j| ≤ 1 / 3) : |pairing Q M| ≤ 1 := by
  obtain ⟨_, p, signs, hs, hQ⟩ := hQ
  have he (j : Fin 3) : (∑ i : Fin 3, Q i j * M i j) = signs j * M (p j) j := by
    rw [Finset.sum_eq_single (p j)]
    · simp [hQ]
    · intro i _ hi
      simp [hQ, hi]
    · simp
  calc
    |pairing Q M| = |∑ j : Fin 3, signs j * M (p j) j| := by
      simp only [pairing, trace, diag_apply, mul_apply, transpose_apply, he]
    _ ≤ ∑ j : Fin 3, |signs j * M (p j) j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _ : Fin 3, (1 / 3 : ℝ) := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul]
      rcases hs j with hn | hn <;> simpa [hn] using hM (p j) j
    _ = 1 := by norm_num [Fin.sum_univ_three]

def fixedRotation : Block := (1 / 3 : ℝ) • !![2,-1,2; 2,2,-1; -1,2,2]

theorem fixedRotation_proper : Proper fixedRotation := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [fixedRotation, mul_apply, Fin.sum_univ_three, Matrix.smul_apply, smul_eq_mul,
        Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  · rw [det_fin_three]
    norm_num [fixedRotation, Matrix.smul_apply, smul_eq_mul,
      Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]

private theorem fixedHalf_entry_bound (i j : Fin 3) :
    |((1 / 2 : ℝ) • fixedRotation) i j| ≤ 1 / 3 := by
  fin_cases i <;> fin_cases j <;> norm_num [fixedRotation, Matrix.smul_apply, smul_eq_mul]

private theorem fixedHalfTranspose_entry_bound (i j : Fin 3) :
    |((1 / 2 : ℝ) • fixedRotationᵀ) i j| ≤ 1 / 3 := fixedHalf_entry_bound j i

private theorem fixedNegativeHalf_entry_bound {Q : Block}
    (h : ∀ i j, |((1 / 2 : ℝ) • Q) i j| ≤ 1 / 3) (i j : Fin 3) :
    |((-1 / 2 : ℝ) • Q) i j| ≤ 1 / 3 := by
  rw [neg_div, neg_smul, Matrix.neg_apply, abs_neg]
  exact h i j

private theorem sqNorm_rotation {Q : Block} (hQ : Proper Q) (x : Vec) :
    sqNorm (Q *ᵥ x) = sqNorm x := by
  have hs (v : Vec) : sqNorm v = v ⬝ᵥ v := by simp only [sqNorm, dotProduct, pow_two]
  rw [hs, hs, ← dotProduct_transpose_mulVec Q x (Q *ᵥ x), mulVec_mulVec, hQ.1, one_mulVec]

def scaledUnital (a : ℝ) (Q : Block) : BlochAffine := ⟨a • Q, 0⟩

@[simp] theorem scaledUnital_eval (a : ℝ) (Q : Block) (x : Vec) :
    (scaledUnital a Q).eval x = a • (Q *ᵥ x) := by
  simp only [scaledUnital, BlochAffine.eval, smul_mulVec, add_zero]

private theorem scaledUnital_positive {a : ℝ} {Q : Block} (ha : |a| ≤ 1) (hQ : Proper Q) :
    (scaledUnital a Q).BallPositive := by
  intro x hx
  change sqNorm x ≤ 1 at hx
  change sqNorm ((scaledUnital a Q).eval x) ≤ 1
  rw [scaledUnital_eval, sqNorm_smul, sqNorm_rotation hQ]
  have ha' := abs_le.mp ha
  have ha2 : a ^ 2 ≤ 1 := by
    nlinarith [mul_nonneg (show 0 ≤ 1 + a by linarith) (show 0 ≤ 1 - a by linarith)]
  exact (mul_le_of_le_one_left (sqNorm_nonneg x) ha2).trans hx

def FixedMenuTest (A : BlochAffine) : Prop :=
  ∀ Q : Block, SignedAxisFrame Q →
    (∀ b : BellOutcome, bellProbability (outcomeOrientation Q b) A.block ∈ Set.Icc 0 1) ∧
      ∑ b : BellOutcome, bellProbability (outcomeOrientation Q b) A.block = 1

def BinaryDevice.fixedMenuTest (D : BinaryDevice BlochAffine) : Prop :=
  FixedMenuTest D.encodePlus ∧ FixedMenuTest D.encodeMinus ∧
  FixedMenuTest D.correctPlus ∧ FixedMenuTest D.correctMinus

private theorem fixedMenuTest_small {A : BlochAffine} (hA : ∀ i j, |A.block i j| ≤ 1 / 3) :
    FixedMenuTest A := by
  intro Q hQ
  refine ⟨fun b => ?_, normalized_bell_law Q A.block⟩
  have h := abs_le.mp (signed_axis_overlap_le_one (hQ.outcome b) hA)
  unfold bellProbability
  exact ⟨by linarith [h.1], by linarith [h.2]⟩

private theorem fixedMenuTest_rotation {Q : Block} (hQ : Proper Q) :
    FixedMenuTest (scaledUnital 1 Q) := by
  have hE : (bellEffect Q).PosSemidef := by
    simpa only [bellEffect_adjoint, bellEffect_idempotent Q hQ] using
      posSemidef_conjTranspose_mul_self (bellEffect Q)
  have hz : tensorOf (1 : Qubit) (0 : Qubit) = (0 : Pair) := by
    ext
    simp [tensorOf_apply]
  have h : affineChoi Q 0 = bellEffect Q := by simp [affineChoi, bellEffect, pauliVec_zero, hz]
  have hCP : AffineChoiCP Q 0 := by
    unfold AffineChoiCP
    rw [h]
    exact hE
  intro P hP
  simpa only [scaledUnital, one_smul] using affineChoi_bell_frame_law hP.1 hCP

private def rotationDevice (b c : ℝ) : BinaryDevice BlochAffine :=
  ⟨scaledUnital (1 / 2) fixedRotation, scaledUnital (-1 / 2) fixedRotation,
   scaledUnital b fixedRotationᵀ, scaledUnital c fixedRotationᵀ⟩

private theorem rotationDevice_erased (b c : ℝ) : (rotationDevice b c).erased := by
  intro x _
  change ((scaledUnital (1 / 2) fixedRotation).average (scaledUnital (-1 / 2) fixedRotation)).eval x =
    (BlochAffine.depolarizing 0).eval x
  simp only [BlochAffine.average_eval, scaledUnital_eval, BlochAffine.depolarizing_eval]
  ext i
  simp only [Pi.smul_apply, smul_eq_mul, Pi.add_apply, zero_mul]
  ring

private theorem fixedReturn (b a : ℝ) (x : Vec) :
    (scaledUnital b fixedRotationᵀ).eval ((scaledUnital a fixedRotation).eval x) =
      (b * a) • x := by
  simp only [scaledUnital_eval, mulVec_smul, mulVec_mulVec, fixedRotation_proper.1,
    one_mulVec, smul_smul]

private theorem rotationDevice_aggregate (b c : ℝ) :
    (rotationDevice b c).aggregate ((b - c) / 4) := by
  intro x _
  change (((scaledUnital b fixedRotationᵀ).comp (scaledUnital (1 / 2) fixedRotation)).average
    ((scaledUnital c fixedRotationᵀ).comp (scaledUnital (-1 / 2) fixedRotation))).eval x =
    (BlochAffine.depolarizing ((b - c) / 4)).eval x
  simp only [BlochAffine.average_eval, BlochAffine.comp_eval, fixedReturn, BlochAffine.depolarizing_eval]
  ext i
  simp only [Pi.smul_apply, smul_eq_mul, Pi.add_apply]
  ring

private theorem rotationDevice_consistent (a : ℝ) :
    (rotationDevice a (-a)).consistent (a / 2) := by
  constructor
  · intro x _
    change ((scaledUnital a fixedRotationᵀ).comp (scaledUnital (1 / 2) fixedRotation)).eval x =
      (BlochAffine.depolarizing (a / 2)).eval x
    simp only [BlochAffine.comp_eval, fixedReturn, BlochAffine.depolarizing_eval]
    congr 1
    ring
  · intro x _
    change ((scaledUnital (-a) fixedRotationᵀ).comp (scaledUnital (-1 / 2) fixedRotation)).eval x =
      (BlochAffine.depolarizing (a / 2)).eval x
    simp only [BlochAffine.comp_eval, fixedReturn, BlochAffine.depolarizing_eval]
    congr 1
    ring

private theorem rotationDevice_positive (b c : ℝ) (hb : |b| ≤ 1) (hc : |c| ≤ 1) :
    (rotationDevice b c).encodingPositive ∧ (rotationDevice b c).correctionPositive :=
  ⟨⟨scaledUnital_positive (by norm_num) fixedRotation_proper,
    scaledUnital_positive (by norm_num) fixedRotation_proper⟩,
   ⟨scaledUnital_positive hb fixedRotation_proper.transpose,
    scaledUnital_positive hc fixedRotation_proper.transpose⟩⟩

theorem fixed_menu_aggregate_witness :
    ∃ D : BinaryDevice BlochAffine, D.erased ∧ D.encodingPositive ∧ D.correctionPositive ∧
      D.fixedMenuTest ∧ D.aggregate (3 / 8) := by
  refine ⟨rotationDevice 1 (-1 / 2), rotationDevice_erased _ _, ?_, ?_, ?_, ?_⟩
  · exact (rotationDevice_positive _ _ (by norm_num) (by norm_num)).1
  · exact (rotationDevice_positive _ _ (by norm_num) (by norm_num)).2
  · exact ⟨fixedMenuTest_small fixedHalf_entry_bound,
      fixedMenuTest_small (fixedNegativeHalf_entry_bound fixedHalf_entry_bound),
      fixedMenuTest_rotation fixedRotation_proper.transpose,
      fixedMenuTest_small (fixedNegativeHalf_entry_bound fixedHalfTranspose_entry_bound)⟩
  · convert rotationDevice_aggregate 1 (-1 / 2) using 1
    norm_num

theorem fixed_menu_consistent_witness :
    ∃ D : BinaryDevice BlochAffine, D.erased ∧ D.encodingPositive ∧ D.correctionPositive ∧
      D.fixedMenuTest ∧ D.consistent (1 / 4) := by
  refine ⟨rotationDevice (1 / 2) (-1 / 2), rotationDevice_erased _ _, ?_, ?_, ?_, ?_⟩
  · exact (rotationDevice_positive _ _ (by norm_num) (by norm_num)).1
  · exact (rotationDevice_positive _ _ (by norm_num) (by norm_num)).2
  · exact ⟨fixedMenuTest_small fixedHalf_entry_bound,
      fixedMenuTest_small (fixedNegativeHalf_entry_bound fixedHalf_entry_bound),
      fixedMenuTest_small fixedHalfTranspose_entry_bound,
      fixedMenuTest_small (fixedNegativeHalf_entry_bound fixedHalfTranspose_entry_bound)⟩
  · have hg : (1 / 2 : ℝ) / 2 = 1 / 4 := by norm_num
    simpa only [neg_div, hg] using rotationDevice_consistent (1 / 2)

#print axioms fixed_menu_aggregate_witness
#print axioms fixed_menu_consistent_witness

end Pauli

end

end RecoveryBounds
