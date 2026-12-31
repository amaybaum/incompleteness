import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
open TensorProduct

/-- Core of Step 2. If two independent directions `x₁, x₂` were both fixed (so that the contact has
product form on `c ± xᵢ`), the recorder would feel no difference: `U₁ = U₁'`. -/
theorem no_second_axis {V : Type*} [AddCommGroup V] [Module ℝ V]
    (g : V ⊗[ℝ] V →ₗ[ℝ] V ⊗[ℝ] V) (c x₁ x₂ q₁ q₂ : V) (U₁ U₁' U₂ U₂' : V →ₗ[ℝ] V)
    (φ : V →ₗ[ℝ] ℝ) (hc : φ c = 0) (h2 : φ q₂ = 0) (h1 : φ q₁ = 1)
    (p1 : ∀ y, g ((c + x₁) ⊗ₜ y) = (c + q₁) ⊗ₜ U₁ y)
    (m1 : ∀ y, g ((c - x₁) ⊗ₜ y) = (c - q₁) ⊗ₜ U₁' y)
    (p2 : ∀ y, g ((c + x₂) ⊗ₜ y) = (c + q₂) ⊗ₜ U₂ y)
    (m2 : ∀ y, g ((c - x₂) ⊗ₜ y) = (c - q₂) ⊗ₜ U₂' y) : U₁ = U₁' := by
  ext y
  have e : (c + q₁) ⊗ₜ[ℝ] U₁ y + (c - q₁) ⊗ₜ[ℝ] U₁' y
      = (c + q₂) ⊗ₜ[ℝ] U₂ y + (c - q₂) ⊗ₜ[ℝ] U₂' y := by
    rw [← p1, ← m1, ← p2, ← m2, ← map_add, ← map_add, ← TensorProduct.add_tmul,
      ← TensorProduct.add_tmul]
    congr 2; abel
  have := congrArg (fun z => TensorProduct.lid ℝ V (LinearMap.rTensor V φ z)) e
  simp [hc, h1, h2] at this
  exact add_neg_eq_zero.mp this
#print axioms no_second_axis
