import Mathlib.MeasureTheory.MeasurableSpace.Defs
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finite.Prod
import Mathlib.Data.Fintype.Powerset

/-!
# Finite volume: forward closure of a record algebra gives two-sided closure

On a finite carrier, for any bijection `F` (any reversible rule, linear or not) and any record
σ-algebra closed under images by `F`, the σ-algebra is also closed under preimages (record sets
closed under images, or by the lemma for `F.symm` under preimages).  Applied to
each law term, plan §3's testability then makes every record algebra invariant, hence a factor.
No linearity of the rule (A5), no character structure and no invariant measure is used.
-/

namespace StochLift

theorem finite_forwardClosed_invariant {X : Type*} [Finite X] (F : X ≃ X) (m : MeasurableSpace X)
    (h : ∀ A : Set X, m.MeasurableSet' A → m.MeasurableSet' (F '' A)) :
    ∀ A : Set X, m.MeasurableSet' A → m.MeasurableSet' (F ⁻¹' A) := by
  classical
  let S := {A : Set X // m.MeasurableSet' A}
  let g : S → S := fun A => ⟨F '' A.1, h A.1 A.2⟩
  have hinj : Function.Injective g := by
    intro A B hAB
    apply Subtype.ext
    have := congrArg Subtype.val hAB
    exact (Set.image_injective.mpr F.injective) this
  have : Finite (Set X) := Finite.of_equiv (X → Prop) (Equiv.refl _)
  have hsurj : Function.Surjective g := Finite.surjective_of_injective hinj
  intro A hA
  obtain ⟨B, hB⟩ := hsurj ⟨A, hA⟩
  have hB' : F '' B.1 = A := congrArg Subtype.val hB
  have : F ⁻¹' A = B.1 := by
    rw [← hB', Set.preimage_image_eq _ F.injective]
  rw [this]; exact B.2

end StochLift
