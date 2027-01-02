import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card

/-! One functional for every series of acts ("words", newest act first). Three demands make each
answer a projection, and answers of the two sides commute. Values may lie in any commutative monoid. -/
open Finset
namespace Words
variable {X I M : Type} [Fintype I] [DecidableEq I] [AddCommMonoid M]

/-- `add`: an act whose answers are added up again is as if not done; `excl`: two answers to one and the
same last act exclude each other, whatever happened before on either side. -/
structure Serves (D : List (X × I) → List (X × I) → M) : Prop where
  add_left : ∀ x u v, ∑ i, D ((x, i) :: u) v = D u v
  add_right : ∀ x u v, ∑ i, D u ((x, i) :: v) = D u v
  excl : ∀ x i j u v, i ≠ j → D ((x, i) :: u) ((x, j) :: v) = 0

variable {D : List (X × I) → List (X × I) → M} (S : Serves D)
include S
theorem both (x : X) (i : I) (u v) : D ((x, i) :: u) ((x, i) :: v) = D ((x, i) :: u) v := by
  rw [← S.add_right x ((x, i) :: u) v]
  exact (sum_eq_single i (fun j _ h => S.excl x i j u v h.symm) (by simp)).symm
theorem both' (x : X) (i : I) (u v) : D ((x, i) :: u) ((x, i) :: v) = D u ((x, i) :: v) := by
  rw [← S.add_left x u ((x, i) :: v)]
  exact (sum_eq_single i (fun j _ h => S.excl x j i u v h) (by simp)).symm
/-- an answer can be moved from one argument to the other: it acts as a self-adjoint operator … -/
theorem adjoint (x : X) (i : I) (u v) : D ((x, i) :: u) v = D u ((x, i) :: v) := by
  rw [← both S, both' S]
/-- … which repeated changes nothing: a projection … -/
theorem idem (x : X) (i : I) (u v) : D ((x, i) :: (x, i) :: u) v = D ((x, i) :: u) v := by
  rw [adjoint S x i ((x, i) :: u) v, both S]
/-- … orthogonal to the other answers of the act. -/
theorem orth (x : X) (i j : I) (h : i ≠ j) (u v) : D ((x, i) :: (x, j) :: u) v = 0 := by
  rw [adjoint S x i, S.excl x j i u v h.symm]
/-- If the order of acts a and b never matters as the newest acts, it never matters anywhere. -/
theorem commute (a b : X × I) (h : ∀ u v, D (a :: b :: u) v = D (b :: a :: u) v) (w u v : List (X × I)) :
    D (w ++ a :: b :: u) v = D (w ++ b :: a :: u) v := by
  induction w generalizing v with
  | nil => exact h u v
  | cons e w ih => rw [List.cons_append, List.cons_append, adjoint S e.1 e.2, adjoint S e.1 e.2, ih]
end Words
#print axioms Words.adjoint
#print axioms Words.idem
#print axioms Words.commute
