import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.BilinearMap
open Matrix
/-- pairing of two pair-configurations (previous, current) -/
def w {n R : Type*} [Fintype n] [CommRing R] (x y : (n → R) × (n → R)) : R :=
  x.1 ⬝ᵥ y.2 - x.2 ⬝ᵥ y.1
def leap {n R : Type*} [Fintype n] [CommRing R] (A : Matrix n n R)
    (x : (n → R) × (n → R)) : (n → R) × (n → R) := (x.2, A *ᵥ x.2 - x.1)
/-- a symmetric coupling preserves the pairing -/
theorem leap_w {n R : Type*} [Fintype n] [CommRing R] (A : Matrix n n R) (hA : Aᵀ = A)
    (x y : (n → R) × (n → R)) : w (leap A x) (leap A y) = w x y := by
  have h : x.2 ⬝ᵥ A *ᵥ y.2 = A *ᵥ x.2 ⬝ᵥ y.2 := by
    rw [dotProduct_mulVec, ← mulVec_transpose, hA]
  simp only [w, leap, dotProduct_sub, sub_dotProduct, h, dotProduct_comm x.2 y.1]
  rw [dotProduct_comm x.1 y.2]
  ring_nf
  try simp [dotProduct_comm]
/-- quantities of the target read off by two readers whose readings commute, with
    offsets from a commuting supply, commute -/
theorem redundant_commute {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W]
    (B : W →ₗ[R] W →ₗ[R] R) (T M : Submodule R W)
    (hTM : ∀ t ∈ T, ∀ m ∈ M, B t m = 0 ∧ B m t = 0)
    (K : Submodule R W) (hKM : K ≤ M) (hK : ∀ a ∈ K, ∀ b ∈ K, B a b = 0)
    (f g k l : W) (hf : f ∈ T) (hg : g ∈ T) (hk : k ∈ K) (hl : l ∈ K)
    (h : B (f + k) (g + l) = 0) : B f g = 0 := by
  have h1 := (hTM f hf l (hKM hl)).1
  have h2 := (hTM g hg k (hKM hk)).2
  have h3 := hK k hk l hl
  simpa [h1, h2, h3] using h
#print axioms leap_w
#print axioms redundant_commute
