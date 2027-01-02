import Ceiling
/-! LX: every pair of acts of the form A x ⊗ B y meets the hypotheses of D2's `ceiling`. -/
namespace Ceiling
open Matrix Kronecker
variable {m n : Type} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
/-- acts of the form A x ⊗ B y, unitary on each side, meet all hypotheses of `ceiling`, for every start, not only separate ones -/
theorem product_acts (A : Bool → Matrix m m ℂ) (B : Bool → Matrix n n ℂ) (a : ∀ x, A x * (A x)ᴴ = 1) (a' : ∀ x, (A x)ᴴ * A x = 1)
    (b : ∀ y, B y * (B y)ᴴ = 1) (b' : ∀ y, (B y)ᴴ * B y = 1) (R : Matrix m m ℂ) (T : Matrix n n ℂ) :
    (∀ x y, (A x ⊗ₖ B y) * (A x ⊗ₖ B y)ᴴ = 1) ∧ (∀ x y, (A x ⊗ₖ B y)ᴴ * (A x ⊗ₖ B y) = 1) ∧
    (∀ x y y' (Ψ : m × n → ℂ), av ((A x ⊗ₖ B y)ᴴ * (R ⊗ₖ (1 : Matrix n n ℂ)) * (A x ⊗ₖ B y)) Ψ = av ((A x ⊗ₖ B y')ᴴ * (R ⊗ₖ (1 : Matrix n n ℂ)) * (A x ⊗ₖ B y')) Ψ) ∧
    (∀ x x' y (Ψ : m × n → ℂ), av ((A x ⊗ₖ B y)ᴴ * ((1 : Matrix m m ℂ) ⊗ₖ T) * (A x ⊗ₖ B y)) Ψ = av ((A x' ⊗ₖ B y)ᴴ * ((1 : Matrix m m ℂ) ⊗ₖ T) * (A x' ⊗ₖ B y)) Ψ) := by
  refine ⟨fun x y => ?_, fun x y => ?_, fun x y y' Ψ => ?_, fun x x' y Ψ => ?_⟩ <;>
    simp only [conjTranspose_kronecker, ← mul_kronecker_mul, a, a', b, b', Matrix.mul_one, one_kronecker_one]
end Ceiling
#print axioms Ceiling.product_acts
