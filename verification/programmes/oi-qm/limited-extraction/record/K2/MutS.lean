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

/-- **Theorem S, guessing form.** Assumed:
* `P`: a chance law on starts; correlations of insiders and record allowed (`P ≥ 0`, sum 1 are not needed);
* `hΦ`: everything that happens, all contacts of all insiders in any order, is ONE one-to-one map;
* `hret`: at the end the record is back, for every start;
* `hM`: given the record, no single insider state has chance above `1/M`;
* `hp`: no blind guess of the name is right with chance above `p`.
Then every guess from the insiders' final state is right with chance at most `|X| * p / M`. -/
theorem scarce (P : R × X → ℝ) (Φ : R × X → R × X)
    (hΦ : Function.Injective Φ) (hret : ∀ z, 0 < P z → (Φ z).1 = z.1) (name : R → U) (M p : ℝ) (hM0 : 0 < M)
    (hM : ∀ r x, P (r, x) ≤ recordChance P r / M)
    (hp : ∀ u, ∑ r with name r = u, recordChance P r ≤ p) (G : X → U) :
    success P Φ name G ≤ Fintype.card X * p / M := by
  have hbij : ∀ r, Function.Bijective fun x => (Φ (r, x)).2 := fun r =>
    Finite.injective_iff_bijective.1 fun x y h => by
      have : Φ (r, x) = Φ (r, y) := Prod.ext ((hret (r, x)).trans (hret (r, y)).symm) h
      exact congrArg Prod.snd (hΦ this)
  have h1 : ∀ r, ∑ x, (if G (Φ (r, x)).2 = name r then P (r, x) else 0)
      ≤ ∑ y, if G y = name r then recordChance P r / M else 0 := by
    intro r
    rw [← (hbij r).sum_comp fun y => if G y = name r then recordChance P r / M else 0]
    refine Finset.sum_le_sum fun x _ => ?_
    split_ifs
    · exact hM r x
    · exact le_rfl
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
