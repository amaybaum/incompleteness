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
    (hΦ : Function.Injective Φ) (hret : ∀ z, (Φ z).1 = z.1) (name : R → U) (M p : ℝ) (hM0 : 0 < M)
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

/-! ### The critic's world: a two-bit record -/
section World
variable (Y : Type*) [Fintype Y] [Nonempty Y]

abbrev Rec := Bool × Bool

/-- one clean bit (known to be `false`) and unknown cells `Y` (for instance `r` unknown bits),
evenly spread; the record evenly spread and independent -/
noncomputable def P1 : Rec × (Bool × Y) → ℝ := fun z =>
  if z.2.1 = false then 1 / 4 / Fintype.card Y else 0

/-- one gentle contact: clean bit += first record bit -/
def copy1 : Rec × (Bool × Y) → Rec × (Bool × Y) := fun z => (z.1, (xor z.2.1 z.1.1, z.2.2))

/-- All assumptions hold with `M = |Y|`, `p = 1/4`; the bound is `1/2`, and it is reached. -/
theorem one_clean_bit :
    (∀ z, 0 ≤ P1 Y z) ∧ ∑ z, P1 Y z = 1 ∧ Function.Injective (copy1 Y) ∧
    (∀ z, (copy1 Y z).1 = z.1) ∧
    (∀ r x, P1 Y (r, x) ≤ recordChance (P1 Y) r / Fintype.card Y) ∧
    (∀ u : Rec, ∑ r with id r = u, recordChance (P1 Y) r ≤ 1 / 4) ∧
    (Fintype.card (Bool × Y) : ℝ) * (1 / 4) / Fintype.card Y = 1 / 2 ∧
    success (P1 Y) (copy1 Y) id (fun x => (x.1, false)) = 1 / 2 := by
  have hY : (0 : ℝ) < Fintype.card Y := by exact_mod_cast Fintype.card_pos
  have hr : ∀ r, recordChance (P1 Y) r = 1 / 4 := fun r => by
    simp only [recordChance, P1, Fintype.sum_prod_type, Fintype.sum_bool]
    simp; field_simp
  refine ⟨fun z => ?_, ?_, ?_, fun _ => rfl, fun r x => ?_, fun u => ?_, ?_, ?_⟩
  · unfold P1; split_ifs <;> positivity
  · rw [Fintype.sum_prod_type]
    change ∑ r, recordChance (P1 Y) r = 1
    simp only [hr]; norm_num
  · rintro ⟨⟨a, b⟩, c, y⟩ ⟨⟨a', b'⟩, c', y'⟩ h
    simp only [copy1, Prod.mk.injEq] at h
    obtain ⟨⟨rfl, rfl⟩, h, rfl⟩ := h
    simpa using h
  · rw [hr]; unfold P1; split_ifs
    · exact le_rfl
    · positivity
  · simp [hr, Finset.filter_eq']
  · simp; field_simp; norm_num
  · simp only [success, P1, copy1, Fintype.sum_prod_type, Fintype.sum_bool]
    simp; field_simp; norm_num

/-- two clean bits -/
noncomputable def P2 : Rec × (Rec × Y) → ℝ := fun z =>
  if z.2.1 = (false, false) then 1 / 4 / Fintype.card Y else 0

def copy2 : Rec × (Rec × Y) → Rec × (Rec × Y) := fun z =>
  (z.1, ((xor z.2.1.1 z.1.1, xor z.2.1.2 z.1.2), z.2.2))

/-- **Control: with two clean bits the whole record is known** and still comes back unharmed. -/
theorem two_clean_bits : ∑ z, P2 Y z = 1 ∧ Function.Injective (copy2 Y) ∧
    (∀ z, (copy2 Y z).1 = z.1) ∧ success (P2 Y) (copy2 Y) id (fun x => x.1) = 1 := by
  have hY : (0 : ℝ) < Fintype.card Y := by exact_mod_cast Fintype.card_pos
  refine ⟨?_, ?_, fun _ => rfl, ?_⟩
  · simp only [P2, Fintype.sum_prod_type, Fintype.sum_bool]
    simp; field_simp; norm_num
  · rintro ⟨⟨a, b⟩, ⟨c, d⟩, y⟩ ⟨⟨a', b'⟩, ⟨c', d'⟩, y'⟩ h
    simp only [copy2, Prod.mk.injEq] at h
    obtain ⟨⟨rfl, rfl⟩, ⟨h1, h2⟩, rfl⟩ := h
    simp at h1 h2; simp [h1, h2]
  · simp only [success, P2, copy2, Fintype.sum_prod_type, Fintype.sum_bool]
    simp; field_simp; norm_num

/-- **Control: the return of the record is needed.** No clean cell at all (four evenly spread insider
states, so `|X| p / M = 1/4`), but the one-to-one map swaps record and insider cells: guess always
right. -/
theorem control_no_return : Function.Injective (Prod.swap : Rec × Rec → Rec × Rec) ∧
    (∀ r : Rec, (1 / 16 : ℝ) ≤ recordChance (fun _ : Rec × Rec => (1 / 16 : ℝ)) r / 4) ∧
    success (fun _ : Rec × Rec => (1 / 16 : ℝ)) Prod.swap id id = 1 := by
  refine ⟨Prod.swap_injective, fun r => ?_, ?_⟩
  · simp [recordChance]
  · simp [success]

end World
end Scarce
#print axioms Scarce.scarce
#print axioms Scarce.one_clean_bit
#print axioms Scarce.two_clean_bits
#print axioms Scarce.control_no_return
