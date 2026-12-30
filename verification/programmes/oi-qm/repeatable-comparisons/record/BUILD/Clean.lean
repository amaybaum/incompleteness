import Mathlib.Logic.Equiv.Defs
import Mathlib.Logic.Function.Iterate
import Mathlib.Data.Fintype.EquivFin

/-! `S`: full state of the two cells with all their hidden digits. `u`, `v`: what "do the x's agree", "do the p's agree" would show. -/
namespace Clean
variable {S : Type*} {U V : Type*}

/-- If something shows `u` and afterwards the cells still have their old `v` (undone, or clean), then `v` asked next is true too. -/
theorem clean_first (u : S → U) (v : S → V) (act : S → S) (h : ∀ s, v (act s) = v s) (s : S) :
    (u s, v (act s)) = (u s, v s) := by rw [h s]

/-- No memory outside: both contacts `X`, `P` are reversible on the cells and their hidden digits.
`hP`: the P-note agrees with `v` afterwards. `hrep`: after X, P, X the second P-note is the first.
Then X never changes `v`: both notes are true. -/
theorem no_memory (v : S → V) (X P : S ≃ S) (hP : ∀ s, v (P s) = v s)
    (hrep : ∀ s, v (X (P (X s))) = v (X s)) (s : S) : v (X s) = v s := by
  have h := hrep (X.symm (P.symm s))
  simp only [Equiv.apply_symm_apply] at h
  rw [h, ← hP, Equiv.apply_symm_apply]

/-- The same if the contact is only onto; an outside memory is needed exactly because then `X` isn't onto the cells' states. -/
theorem no_memory_onto (v : S → V) (X P : S → S) (hX : Function.Surjective X) (hPo : Function.Surjective P)
    (hP : ∀ s, v (P s) = v s) (hrep : ∀ s, v (X (P (X s))) = v (X s)) (s : S) : v (X s) = v s := by
  obtain ⟨t, rfl⟩ := hPo s; obtain ⟨r, rfl⟩ := hX t
  rw [hrep, hP]
end Clean
#print axioms Clean.clean_first
#print axioms Clean.no_memory
#print axioms Clean.no_memory_onto
