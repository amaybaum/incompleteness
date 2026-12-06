import Mathlib

/-!
# COPY-1, control K-QM (quantum comparator; supplied quantum objects, not OI)

No unitary on `ℂ² ⊗ ℂ²` clones both `|0⟩` and `|+⟩`; the controlled-not clones the computational
basis.
-/

open Matrix

namespace OICopy1.KQM

abbrev V2 := Fin 2 × Fin 2

/-- Product vector. -/
def kron (v w : Fin 2 → ℂ) : V2 → ℂ := fun x => v x.1 * w x.2

def ket0 : Fin 2 → ℂ := Pi.single 0 1
noncomputable def s : ℂ := ((Real.sqrt 2)⁻¹ : ℝ)
noncomputable def plus : Fin 2 → ℂ := fun _ => s

lemma unitary_inner {U : Matrix V2 V2 ℂ} (hU : U ∈ Matrix.unitaryGroup V2 ℂ) (v w : V2 → ℂ) :
    star (U *ᵥ v) ⬝ᵥ (U *ᵥ w) = star v ⬝ᵥ w := by
  rw [Matrix.star_mulVec, ← Matrix.dotProduct_mulVec, Matrix.mulVec_mulVec]
  have h : Uᴴ * U = 1 := by
    have := (Matrix.mem_unitaryGroup_iff').mp hU
    simpa [Matrix.star_eq_conjTranspose] using this
  rw [h, Matrix.one_mulVec]

lemma s_sq : s * s = 1 / 2 := by
  have h : (Real.sqrt 2)⁻¹ * (Real.sqrt 2)⁻¹ = (1 / 2 : ℝ) := by
    rw [← mul_inv, Real.mul_self_sqrt (by norm_num)]; norm_num
  simp only [s]
  rw [← Complex.ofReal_mul, h]; push_cast; ring

lemma s_ne_half : s ≠ 1 / 2 := by
  intro h
  have := s_sq
  rw [h] at this
  norm_num at this

/-- **K-QM (no-cloning).** -/
theorem no_clone_zero_plus (U : Matrix V2 V2 ℂ) (hU : U ∈ Matrix.unitaryGroup V2 ℂ)
    (h0 : U *ᵥ kron ket0 ket0 = kron ket0 ket0)
    (hp : U *ᵥ kron plus ket0 = kron plus plus) : False := by
  have e := unitary_inner hU (kron ket0 ket0) (kron plus ket0)
  rw [h0, hp] at e
  have l : star (kron ket0 ket0) ⬝ᵥ kron plus plus = s * s := by
    simp [kron, ket0, plus, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two, Pi.single_apply]
  have r : star (kron ket0 ket0) ⬝ᵥ kron plus ket0 = s := by
    simp [kron, ket0, plus, dotProduct, Fintype.sum_prod_type, Pi.single_apply]
  rw [l, r, s_sq] at e
  exact s_ne_half e.symm

/-- The controlled-not. -/
def cnot : Matrix V2 V2 ℂ := fun x y => if x = (y.1, y.1 + y.2) then 1 else 0

theorem cnot_unitary : cnot ∈ Matrix.unitaryGroup V2 ℂ := by
  rw [Matrix.mem_unitaryGroup_iff']
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [cnot, Matrix.mul_apply, Matrix.star_apply]

theorem cnot_clones (a : Fin 2) :
    cnot *ᵥ kron (Pi.single a 1) ket0 = kron (Pi.single a 1) (Pi.single a 1) := by
  ext ⟨x, y⟩
  fin_cases a <;> fin_cases x <;> fin_cases y <;>
    simp [cnot, kron, ket0, Matrix.mulVec, dotProduct, Fintype.sum_prod_type,
      Pi.single_apply]

end OICopy1.KQM

#print axioms OICopy1.KQM.no_clone_zero_plus
#print axioms OICopy1.KQM.cnot_unitary
#print axioms OICopy1.KQM.cnot_clones
