import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Card
import Mathlib.Order.Filter.Basic
import Mathlib.Data.Fintype.Lattice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
/-! Ratio 1 is needed: the counting step.
A closed store has finitely many starts `S`. Under a fixed plan the window digit at tick `t` is a
function `w t` of the start. `poss` = starts that fit everything seen so far. Forecast = the digit
that most of them give. Every wrong forecast at least halves the possible starts, so for EVERY
start `2 ^ (number of wrong forecasts) ≤ card S`, however long it goes on. -/
namespace Need
open Finset
variable {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A] [DecidableEq A] [Nonempty A]

/-- starts that agree with `s` on everything seen before tick `t` -/
def poss (w : ℕ → S → A) (t : ℕ) (s : S) : Finset S :=
  univ.filter fun s' => ∀ u < t, w u s' = w u s

/-- the most frequent next digit among the starts in `C` -/
noncomputable def best (f : S → A) (C : Finset S) : A :=
  (Finite.exists_max fun a => (C.filter fun s' => f s' = a).card).choose

theorem best_spec (f : S → A) (C : Finset S) (a : A) :
    (C.filter fun s' => f s' = a).card ≤ (C.filter fun s' => f s' = best f C).card :=
  (Finite.exists_max fun a => (C.filter fun s' => f s' = a).card).choose_spec a

noncomputable def forecast (w : ℕ → S → A) (t : ℕ) (s : S) : A := best (w t) (poss w t s)

noncomputable def wrong (w : ℕ → S → A) (T : ℕ) (s : S) : ℕ :=
  ((range T).filter fun t => forecast w t s ≠ w t s).card

/-- the forecast uses only what was seen before -/
theorem forecast_uses_past (w : ℕ → S → A) (t : ℕ) (s s' : S) (h : ∀ u < t, w u s' = w u s) :
    forecast w t s' = forecast w t s := by
  have : poss w t s' = poss w t s := by
    ext x; simp only [poss, mem_filter, mem_univ, true_and]
    exact ⟨fun k u hu => (k u hu).trans (h u hu), fun k u hu => (k u hu).trans (h u hu).symm⟩
  simp [forecast, this]

theorem poss_succ (w : ℕ → S → A) (t : ℕ) (s : S) :
    poss w (t+1) s = (poss w t s).filter fun s' => w t s' = w t s := by
  ext x; simp only [poss, mem_filter, mem_univ, true_and]
  constructor
  · exact fun k => ⟨fun u hu => k u (by omega), k t (by omega)⟩
  · rintro ⟨k, h⟩ u hu
    rcases Nat.lt_succ_iff_lt_or_eq.mp hu with h' | rfl
    · exact k u h'
    · exact h

theorem halving (w : ℕ → S → A) (s : S) : ∀ T, 2 ^ wrong w T s * (poss w T s).card ≤ Fintype.card S
  | 0 => by simpa [wrong] using card_le_univ (poss w 0 s)
  | T+1 => by
    have ih := halving w s T
    rw [poss_succ]
    set C := poss w T s with hC
    by_cases h : forecast w T s = w T s
    · have e : wrong w (T+1) s = wrong w T s := by
        simp [wrong, range_add_one, filter_insert, h]
      rw [e]
      exact (Nat.mul_le_mul_left _ (card_filter_le _ _)).trans ih
    · have e : wrong w (T+1) s = wrong w T s + 1 := by
        simp [wrong, range_add_one, filter_insert, h]
      have h1 := best_spec (w T) C (w T s)
      have hd : Disjoint (C.filter fun s' => w T s' = w T s)
          (C.filter fun s' => w T s' = best (w T) C) := by
        rw [disjoint_filter]; intro x _ a b; exact h (b.symm.trans a)
      have h2 : (C.filter fun s' => w T s' = w T s).card
          + (C.filter fun s' => w T s' = best (w T) C).card ≤ C.card := by
        rw [← card_union_of_disjoint hd]
        exact card_le_card (union_subset (filter_subset _ _) (filter_subset _ _))
      rw [e, pow_succ, mul_assoc]
      exact (Nat.mul_le_mul_left _ (by omega)).trans ih

/-- For every start and any length of time: `2 ^ wrong ≤` number of starts. -/
theorem few_wrong (w : ℕ → S → A) (T : ℕ) (s : S) : 2 ^ wrong w T s ≤ Fintype.card S := by
  have h : 0 < (poss w T s).card := card_pos.mpr ⟨s, by simp [poss]⟩
  exact (Nat.le_mul_of_pos_right _ h).trans (halving w s T)

/-- A store of `N` bits: at most `N` wrong forecasts ever. -/
theorem few_wrong_bits (N : ℕ) (w : ℕ → (Fin N → Bool) → A) (T : ℕ) (s : Fin N → Bool) :
    wrong w T s ≤ N := by
  have := few_wrong w T s
  simp only [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] at this
  exact (Nat.pow_le_pow_iff_right (by norm_num)).mp this

/-- What has been seen can always be kept as one number below `card S`. -/
theorem diary_fits (w : ℕ → S → A) (T : ℕ) :
    (univ.image fun s : S => fun t : Fin T => w t s).card ≤ Fintype.card S :=
  card_image_le

/-- Control: the bound is reached (one bit, first forecast wrong for one of the two starts). -/
theorem control_reached : ∃ s : Bool, wrong (fun _ => (id : Bool → Bool)) 1 s = 1 := by
  refine ⟨!(forecast (fun _ => (id : Bool → Bool)) 0 true), ?_⟩
  have h := forecast_uses_past (fun _ => (id : Bool → Bool)) 0 true
    (!(forecast (fun _ => (id : Bool → Bool)) 0 true)) (by intro u hu; omega)
  simp [wrong, range_one, filter_singleton, h]
end Need
#print axioms Need.halving
#print axioms Need.few_wrong
#print axioms Need.few_wrong_bits
#print axioms Need.diary_fits
#print axioms Need.forecast_uses_past
#print axioms Need.control_reached
