import OIBridge.CellsMirror
import OIBridge.CellsPure

/-! # A row of cells as `n` quantum bits -/

namespace OIBridge.Cells
open Matrix Complex
namespace World
open Module
variable {W : World}
namespace Setting
variable (S : W.Setting)

/-- the matrix of a state of `n + 1` cells -/
noncomputable def R (n : ℕ) : W.E (W.chain n) →ₗ[ℝ] Mt (n + 1) :=
  ((2 ^ (n + 1) : ℝ)⁻¹) • ∑ f, (S.T n f).smulRight (Pw f)

theorem R_apply (n x) : S.R n x = ((2 ^ (n + 1) : ℝ)⁻¹) • ∑ f, S.T n f x • Pw f := by
  simp [R, LinearMap.sum_apply]

theorem R_trace (n x f) : (Pw f * S.R n x).trace = S.T n f x := by
  rw [R_apply, Matrix.mul_smul, trace_smul, Matrix.mul_sum, trace_sum]
  simp only [Matrix.mul_smul, trace_smul, Pw_orth, smul_ite, smul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  simp only [Complex.real_smul]; push_cast
  field_simp

theorem R_inj (n) : Function.Injective (S.R n) := fun x y h => S.T_ext n fun f => by
  have := S.R_trace n x f
  rw [h, S.R_trace] at this; exact_mod_cast this.symm

theorem R_star (n x) : (S.R n x)ᴴ = S.R n x := by
  rw [R_apply]; simp [conjTranspose_smul, conjTranspose_sum, Pw_star]

/-- a matrix is `R x` as soon as its word numbers are those of `x` -/
theorem R_eq (n x) (M : Mt (n + 1)) (h : ∀ f, (Pw f * M).trace = S.T n f x) : M = S.R n x := by
  rw [Pw_complete M, Pw_complete (S.R n x)]; simp only [h, S.R_trace]

/-- the unitaries that belong to laws of the row -/
def Al (n : ℕ) : Set (Mt (n + 1)) := {U | Uᴴ * U = 1 ∧ ∃ Φ : W.E (W.chain n) ≃ₗ[ℝ] W.E (W.chain n),
  (∀ x, Φ x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧ ∀ x, S.R n (Φ x) = U * S.R n x * Uᴴ}

theorem al_closed (n) : Closed (S.Al n) where
  mul := by
    rintro U V ⟨h1, Φ, a, b⟩ ⟨h2, Φ', a', b'⟩
    refine ⟨?_, Φ'.trans Φ, fun x => (a _).trans (a' x), fun x => ?_⟩
    · rw [conjTranspose_mul, mul_assoc, ← mul_assoc _ U V, h1, one_mul, h2]
    · rw [LinearEquiv.trans_apply, b, b', conjTranspose_mul]; simp only [mul_assoc]
  star := by
    rintro U ⟨h1, Φ, a, b⟩
    have h2 : U * Uᴴ = 1 := mul_eq_one_comm.1 h1
    refine ⟨by rw [conjTranspose_conjTranspose]; exact h2, Φ.symm, fun x => by rw [← a, LinearEquiv.apply_symm_apply], fun x => ?_⟩
    have := b (Φ.symm x)
    rw [LinearEquiv.apply_symm_apply] at this
    rw [this, conjTranspose_conjTranspose]
    simp only [← mul_assoc, h1, one_mul]
    rw [mul_assoc, h1, mul_one]

/-- `Φ` and `U` belong together if words and numbers change in the same way. -/
theorem al_of {n} {U : Mt (n + 1)} (hU : Uᴴ * U = 1) (Φ : W.E (W.chain n) ≃ₗ[ℝ] W.E (W.chain n))
    (hΦ : ∀ x, Φ x ∈ W.Ω _ ↔ x ∈ W.Ω _)
    (h : ∀ f x, (Pw f * (U * S.R n x * Uᴴ)).trace = S.T n f (Φ x)) : U ∈ S.Al n :=
  ⟨hU, Φ, hΦ, fun x => (S.R_eq n _ _ fun f => h f x).symm⟩

/-- the cells listed in another order -/
theorem al_perm {n} (σ : Equiv.Perm (Fin (n + 1))) {U : Mt (n + 1)} (hU : U ∈ S.Al n) :
    (U.submatrix (fun a => a ∘ σ) (fun a => a ∘ σ)) ∈ S.Al n := by
  have key : ∀ (σ : Equiv.Perm (Fin (n + 1))) x, S.R n (S.Z.relabel n σ x) = (S.R n x).submatrix (fun a => a ∘ σ) (fun a => a ∘ σ) := by
    intro σ x
    simp only [R_apply, S.T_relabel]
    ext a b
    simp only [Matrix.smul_apply, Matrix.sum_apply, Matrix.submatrix_apply]
    congr 1
    refine Fintype.sum_equiv (Equiv.arrowCongr σ.symm (Equiv.refl _)) _ _ fun f => ?_
    have e : (Equiv.arrowCongr σ.symm (Equiv.refl (Fin 4))) f = fun i => f (σ i) := by
      funext i; simp [Equiv.arrowCongr]
    rw [e]; congr 1
    simp only [Pw, ten, Function.comp]
    exact (Equiv.prod_comp σ fun i => sg (f i) (a i) (b i)).symm
  obtain ⟨h1, Φ, a, b⟩ := hU
  let e : Ix (n + 1) ≃ Ix (n + 1) := Equiv.arrowCongr σ.symm (Equiv.refl _)
  have he : (fun a : Ix (n + 1) => a ∘ σ) = e := by funext a; funext i; simp [e, Equiv.arrowCongr]
  have mulS : ∀ A B : Mt (n + 1), A.submatrix e e * B.submatrix e e = (A * B).submatrix e e := fun A B =>
    Matrix.submatrix_mul_equiv A B e e e
  refine ⟨by rw [he, conjTranspose_submatrix, mulS, h1]; exact Matrix.submatrix_one_equiv e,
    ((S.Z.relabel n σ).symm.trans Φ).trans (S.Z.relabel n σ), fun x => ?_, fun x => ?_⟩
  · simp only [LinearEquiv.trans_apply]
    rw [S.Z.relabel_mem, a, ← S.Z.relabel_mem n σ, LinearEquiv.apply_symm_apply]
  · simp only [LinearEquiv.trans_apply]
    have h2 := key σ ((S.Z.relabel n σ).symm x)
    rw [LinearEquiv.apply_symm_apply] at h2
    rw [key, b, h2, he, conjTranspose_submatrix, mulS, mulS]

theorem ex_submatrix {N : ℕ} (σ : Equiv.Perm (Fin N)) (θ) (f : Fin N → Fin 4) :
    (ex θ (Pw f)).submatrix (fun a => a ∘ σ) (fun a => a ∘ σ) = ex θ (Pw fun i => f (σ.symm i)) := by
  have e1 : (Pw f).submatrix (fun a => a ∘ σ) (fun a => a ∘ σ) = Pw fun i => f (σ.symm i) := by
    ext a b
    simp only [Matrix.submatrix_apply, Pw, ten, Function.comp]
    rw [← Equiv.prod_comp σ (fun i => sg (f (σ.symm i)) (a i) (b i))]; simp
  have e2 : (1 : Mt N).submatrix (fun a => a ∘ σ) (fun a => a ∘ σ) = 1 := by
    ext a b
    simp only [Matrix.submatrix_apply, Matrix.one_apply]
    congr 1
    exact propext ⟨fun h => funext fun i => by simpa using congrFun h (σ.symm i), fun h => by rw [h]⟩
  rw [ex, ex, Matrix.submatrix_add, Matrix.submatrix_smul, Matrix.submatrix_smul]
  simp only [Pi.add_apply, Pi.smul_apply, e1, e2]

end Setting
end World
end OIBridge.Cells
