import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
open Finset
/-- F2's demand (a) alone: an act that always gives the same answer (a turn, a contact, a half step) does nothing at all. -/
theorem one_answer {X I M : Type} [Fintype I] [DecidableEq I] [AddCommMonoid M] (D : List (X × I) → List (X × I) → M)
    (add_left : ∀ x u v, ∑ i, D ((x, i) :: u) v = D u v) (x : X) (i₀ : I)
    (never : ∀ i, i ≠ i₀ → ∀ u v, D ((x, i) :: u) v = 0) (u v) : D ((x, i₀) :: u) v = D u v := by
  rw [← add_left x u v]
  exact (sum_eq_single i₀ (fun i _ h => never i h u v) (by simp)).symm
#print axioms one_answer
