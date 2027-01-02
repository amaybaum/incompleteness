import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # Theorem S (S2): what a limited clean supply can buy
`R` states of the record, `X` states of ALL insiders' cells together, both finite. -/
namespace Scarce
open Finset
variable {R X U : Type*} [Fintype R] [Fintype X] [DecidableEq U]

/-- chance of the record state `r` -/
def recordChance (P : R × X → ℝ) (r : R) : ℝ := ∑ x, P (r, x)

/-- chance that the guess `G`, made from the insiders' final state, names `name r` rightly, when the
start `(r, x)` has chance `P (r, x)` and the world moves by `Φ` -/
def success (P : R × X → ℝ) (Φ : R × X → R × X) (name : R → U) (G : X → U) : ℝ :=
  ∑ z, if G (Φ z).2 = name z.1 then P z else 0


theorem scarce_support [DecidableEq X] (P : R × X → ℝ) (hP : ∀ z, 0 ≤ P z) (Φ : R × X → R × X)
    (hΦ : ∀ z z', 0 < P z → 0 < P z' → Φ z = Φ z' → z = z') (hret : ∀ z, 0 < P z → (Φ z).1 = z.1)
    (name : R → U) (M p : ℝ) (hM0 : 0 < M)
    (hM : ∀ r x, P (r, x) ≤ recordChance P r / M)
    (hp : ∀ u, ∑ r with name r = u, recordChance P r ≤ p) (G : X → U) :
    success P Φ name G ≤ Fintype.card X * p / M := by
  have hc : ∀ r, 0 ≤ recordChance P r / M := fun r =>
    div_nonneg (Finset.sum_nonneg fun x _ => hP _) hM0.le
  have h1 : ∀ r, ∑ x, (if G (Φ (r, x)).2 = name r then P (r, x) else 0)
      ≤ ∑ y, if G y = name r then recordChance P r / M else 0 := by
    intro r
    set S : Finset X := univ.filter fun x => 0 < P (r, x) with hS
    have e : ∑ x, (if G (Φ (r, x)).2 = name r then P (r, x) else 0)
        = ∑ x ∈ S, (if G (Φ (r, x)).2 = name r then P (r, x) else 0) := by
      symm; refine Finset.sum_subset (Finset.subset_univ _) fun x _ hx => ?_
      have : P (r, x) = 0 := le_antisymm (not_lt.1 fun h => hx (by simp [hS, h])) (hP _)
      simp [this]
    have inj : Set.InjOn (fun x => (Φ (r, x)).2) S := by
      intro x hx y hy h
      have hx' : 0 < P (r, x) := by simpa [hS] using hx
      have hy' : 0 < P (r, y) := by simpa [hS] using hy
      exact congrArg Prod.snd (hΦ _ _ hx' hy' (Prod.ext ((hret _ hx').trans (hret _ hy').symm) h))
    rw [e]
    calc _ ≤ ∑ x ∈ S, (if G (Φ (r, x)).2 = name r then recordChance P r / M else 0) :=
          Finset.sum_le_sum fun x _ => by split_ifs; exacts [hM r x, le_rfl]
      _ = ∑ y ∈ S.image fun x => (Φ (r, x)).2, (if G y = name r then recordChance P r / M else 0) :=
          (Finset.sum_image (f := fun y => if G y = name r then recordChance P r / M else 0) inj).symm
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun y _ _ => by
          split_ifs; exacts [hc r, le_rfl]
  have h2 : ∀ y, ∑ r, (if G y = name r then recordChance P r / M else 0) ≤ p / M := by
    intro y
    have : ∑ r, (if G y = name r then recordChance P r / M else 0)
        = (∑ r with name r = G y, recordChance P r) / M := by
      rw [Finset.sum_div, Finset.sum_filter]
      exact Finset.sum_congr rfl fun r _ => by simp only [eq_comm]
    rw [this]
    exact div_le_div_of_nonneg_right (hp _) hM0.le
  unfold success
  rw [Fintype.sum_prod_type]
  refine (Finset.sum_le_sum fun r _ => h1 r).trans ?_
  rw [Finset.sum_comm]
  refine (Finset.sum_le_sum fun y _ => h2 y).trans ?_
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_div_assoc]

end Scarce
#print axioms Scarce.scarce_support
