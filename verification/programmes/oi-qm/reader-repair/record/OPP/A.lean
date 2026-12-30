import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Data.ZMod.Basic

/-- Additive law: if no single flip shows at the outputs, no content does. -/
theorem additive_forgets {n m : ℕ} (L : (Fin n → ZMod 2) →ₗ[ZMod 2] (Fin m → ZMod 2))
    (h : ∀ i, L (Pi.single i 1) = 0) : L = 0 := by
  apply LinearMap.pi_ext'
  intro i
  apply LinearMap.ext_ring
  simpa using h i

/-- Any law: codes repaired to different values share no state one flip away from both. -/
theorem codes_apart {n : ℕ} {V : Type} (f : (Fin n → Bool) → V) (a b : Fin n → Bool)
    (ha : ∀ i, f (Function.update a i (!a i)) = f a)
    (hb : ∀ i, f (Function.update b i (!b i)) = f b) (hab : f a ≠ f b) :
    (∀ i, b ≠ Function.update a i (!a i)) ∧
    (∀ i j, Function.update a i (!a i) ≠ Function.update b j (!b j)) :=
  ⟨fun i e => hab (by rw [e, ha i]), fun i j e => hab (by rw [← ha i, e, hb j])⟩

#print axioms additive_forgets
#print axioms codes_apart
