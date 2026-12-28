import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

/-! # Nothing comes in, so nothing is lost

A whole has a law `φ` that reaches every allowed state of the whole. A part shows the visible state
`π w`. If the next visible state of the part depends only on its present visible state, by a linear law
`T`, then `T` can be undone: it is one-to-one and carries the set of visible states onto itself. -/
namespace OIBridge.Whole
open Module

variable {W E : Type*} [AddCommGroup E] [Module ℝ E]

/-- the visible law reaches every visible state -/
theorem image_eq (π : W → E) (φ : W → W) (hφ : Function.Surjective φ) (T : E →ₗ[ℝ] E)
    (h : ∀ w, π (φ w) = T (π w)) : T '' Set.range π = Set.range π := by
  ext y; constructor
  · rintro ⟨_, ⟨w, rfl⟩, rfl⟩; exact ⟨φ w, h w⟩
  · rintro ⟨w, rfl⟩; obtain ⟨v, rfl⟩ := hφ w; exact ⟨π v, ⟨v, rfl⟩, (h v).symm⟩

/-- **Nothing comes in, so nothing is lost.** -/
theorem undo [FiniteDimensional ℝ E] (π : W → E) (hs : Submodule.span ℝ (Set.range π) = ⊤)
    (φ : W → W) (hφ : Function.Surjective φ) (T : E →ₗ[ℝ] E) (h : ∀ w, π (φ w) = T (π w)) :
    ∃ S : E ≃ₗ[ℝ] E, (S : E →ₗ[ℝ] E) = T ∧ S '' Set.range π = Set.range π ∧
      S.symm '' Set.range π = Set.range π := by
  have him := image_eq π φ hφ T h
  have hsur : Function.Surjective T := by
    rw [← LinearMap.range_eq_top, ← top_le_iff, ← hs, ← him, ← Submodule.map_span]
    exact LinearMap.map_le_range
  have hinj : Function.Injective T := LinearMap.injective_iff_surjective.mpr hsur
  refine ⟨LinearEquiv.ofBijective T ⟨hinj, hsur⟩, by ext; rfl, him, ?_⟩
  set S := LinearEquiv.ofBijective T ⟨hinj, hsur⟩ with hS
  have h2 : S '' Set.range π = Set.range π := him
  conv_lhs => rw [← h2]
  rw [← Set.image_comp]; simp

/-- the condition on the whole can't be dropped: a shift of an endless row of fresh blanks erases a bit,
although no influence from outside changes the part and the law is one-to-one -/
theorem erase : ∃ (φ : (ℕ → Bool) → (ℕ → Bool)) (π : (ℕ → Bool) → Bool), Function.Injective φ ∧
    (∀ w, π (φ w) = false) ∧ ∃ v w, π v ≠ π w := by
  refine ⟨fun w n => Nat.casesOn n false w, fun w => w 0, ?_, fun _ => rfl,
    ⟨fun _ => true, fun _ => false, by simp⟩⟩
  intro v w h; ext n; have := congrFun h (n + 1); simpa using this

end OIBridge.Whole
#print axioms OIBridge.Whole.undo
#print axioms OIBridge.Whole.erase
