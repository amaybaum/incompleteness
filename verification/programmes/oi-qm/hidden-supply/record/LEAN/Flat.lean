import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # A closed one-to-one world stays flat

`S`: the store, `M`: everything outside it. At the start the outside is in a known state `m0`, the store in
any of its states, all equally likely. -/
namespace Flat
open Finset

variable {S M : Type*} [Fintype S] [Fintype M] [DecidableEq S] [DecidableEq M]

/-- chance of the joint state `z` after the change `g` -/
def chance (g : S × M → S × M) (m0 : M) (z : S × M) : ℚ :=
  (univ.filter fun s => g (s, m0) = z).card / Fintype.card S

/-- chance of the outside state `m` -/
def outside (g : S × M → S × M) (m0 m : M) : ℚ :=
  (univ.filter fun s => (g (s, m0)).2 = m).card / Fintype.card S

/-- the store states that go with the outside state `m` -/
def goesWith (g : S × M → S × M) (m0 m : M) : Finset S := univ.filter fun s => chance g m0 (s, m) ≠ 0

omit [Fintype M] in
/-- **Flat.** After any one-to-one change every joint state has chance 0 or exactly `1/|S|`. -/
theorem flat (g : S × M → S × M) (hg : Function.Injective g) (m0 : M) (z : S × M) :
    chance g m0 z = 0 ∨ chance g m0 z = 1 / Fintype.card S := by
  have : (univ.filter fun s => g (s, m0) = z).card ≤ 1 :=
    Finset.card_le_one.2 fun a ha b hb => by
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
      exact congrArg Prod.fst (hg (ha.trans hb.symm))
  rcases Nat.le_one_iff_eq_zero_or_eq_one.1 this with h | h
  · left; simp [chance, h]
  · right; simp [chance, h]

variable [Nonempty S]

omit [Fintype M] in
theorem mem_goesWith (g : S × M → S × M) (m0 m : M) (s : S) :
    s ∈ goesWith g m0 m ↔ ∃ s0, g (s0, m0) = (s, m) := by
  have : (Fintype.card S : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [goesWith, Finset.mem_filter, chance, Ne, div_eq_zero_iff, not_or]
  simp only [this, Nat.cast_eq_zero, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  simp

omit [Fintype M] in
/-- **How much stays possible.** The number of store states that go with `m` is `|S|` times the chance of `m`:
the outside knows of the store exactly as much as its own state was unlikely, and not more. -/
theorem still_possible (g : S × M → S × M) (hg : Function.Injective g) (m0 m : M) :
    ((goesWith g m0 m).card : ℚ) = Fintype.card S * outside g m0 m := by
  have c : (Fintype.card S : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [outside, mul_div_cancel₀ _ c]
  have : goesWith g m0 m = (univ.filter fun s => (g (s, m0)).2 = m).image fun s => (g (s, m0)).1 := by
    ext s
    rw [mem_goesWith]
    simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨s0, h⟩; exact ⟨s0, by rw [h], by rw [h]⟩
    · rintro ⟨s0, h1, h2⟩; exact ⟨s0, Prod.ext h2 h1⟩
  rw [this, Finset.card_image_of_injOn]
  intro a ha b hb e
  simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at ha hb
  exact congrArg Prod.fst (hg (Prod.ext e (ha.trans hb.symm)))

/-- **A small outside never gets far, at any time.** On average over the outside's states the number of store
states that go with it is at least `|S| / |M|`; with `N` digits in the store and `R` outside: `q^(N-R)`. -/
theorem small_outside (g : S × M → S × M) (hg : Function.Injective g) (m0 : M) :
    (Fintype.card S : ℚ) / Fintype.card M ≤ ∑ m, outside g m0 m * (goesWith g m0 m).card := by
  have c : (0 : ℚ) < Fintype.card S := by exact_mod_cast Fintype.card_pos
  have d : (0 : ℚ) < Fintype.card M := by exact_mod_cast Fintype.card_pos_iff.2 ⟨m0⟩
  have one : ∑ m, outside g m0 m = 1 := by
    simp only [outside]
    rw [← Finset.sum_div, ← Nat.cast_sum, ← Finset.card_eq_sum_card_fiberwise (fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _)),
      Finset.card_univ, div_self c.ne']
  have cs := sq_sum_le_card_mul_sum_sq (s := (univ : Finset M)) (f := outside g m0)
  rw [one, Finset.card_univ] at cs
  have e : ∑ m, outside g m0 m * (goesWith g m0 m).card = Fintype.card S * ∑ m, outside g m0 m ^ 2 := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun m _ => by rw [still_possible g hg]; ring
  rw [e, div_le_iff₀ d]
  have := mul_le_mul_of_nonneg_left cs c.le
  linarith

/-- **Any plan.** Steps `g_1, ..., g_T`, each one-to-one on store and outside together (what the outside does may
depend in any way on facts, for facts are part of the outside): all of the above holds at every time. -/
theorem any_plan (steps : List (Equiv.Perm (S × M))) (m0 m : M) (s : S) :
    (chance steps.prod m0 (s, m) = 0 ∨ chance steps.prod m0 (s, m) = 1 / Fintype.card S) ∧
    ((goesWith steps.prod m0 m).card : ℚ) = Fintype.card S * outside steps.prod m0 m ∧
    (Fintype.card S : ℚ) / Fintype.card M ≤ ∑ m, outside steps.prod m0 m * (goesWith steps.prod m0 m).card :=
  ⟨flat _ steps.prod.injective _ _, still_possible _ steps.prod.injective _ _,
    small_outside _ steps.prod.injective _⟩

omit [Nonempty S] in
/-- **Throwing away.** If a change makes at most `k` joint states into one (`k = q^j`: `j` digits thrown away in
all), no joint state has a chance above `k/|S|`. -/
theorem thrown_away (g : S × M → S × M) (k : ℕ) (hg : ∀ z, (univ.filter fun y => g y = z).card ≤ k) (m0 : M)
    (z : S × M) : chance g m0 z ≤ k / Fintype.card S := by
  rw [chance]
  gcongr
  refine le_trans ?_ (hg z)
  refine Finset.card_le_card_of_injOn (fun s => (s, m0)) (fun s hs => ?_) fun a _ b _ e => congrArg Prod.fst e
  simpa using hs

/-- **Control**: without one-to-one it is lumpy at once: "set the store to `true`" gives chance 1. -/
theorem control_lumpy : chance (S := Bool) (M := Unit) (fun _ => (true, ())) () (true, ()) = 1 := by
  simp [chance]

end Flat

#print axioms Flat.flat
#print axioms Flat.still_possible
#print axioms Flat.small_outside
#print axioms Flat.any_plan
#print axioms Flat.thrown_away
#print axioms Flat.control_lumpy
