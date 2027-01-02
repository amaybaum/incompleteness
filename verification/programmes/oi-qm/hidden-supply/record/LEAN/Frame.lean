import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # The frame of BUILD's Theorem A

`W`: the window of the store, `R`: the rest of the store, `A`: the outside. Per tick: the store is stirred, then
the plan makes a step on window and outside. Real world: only the store's start is random (uniform).
Ideal world: before each step the window is fresh and independent of the outside. -/
namespace Frame
open Finset

variable {W R A : Type*} [Fintype W] [Fintype R] [Fintype A] [DecidableEq W] [DecidableEq A]

/-- the outside after a step `P` made on window and outside with the chances `j` -/
def push (P : W × A → W × A) (j : W × A → ℚ) (a : A) : ℚ := ∑ v ∈ univ.filter fun v => (P v).2 = a, j v

/-- window fresh, outside as `r` -/
def fresh (r : A → ℚ) (v : W × A) : ℚ := r v.2 / Fintype.card W

/-- **the ideal world**: chances of the outside after `t` ticks, start `a0` -/
def ideal (P : ℕ → W × A → W × A) (a0 : A) : ℕ → A → ℚ
  | 0 => fun a => if a = a0 then 1 else 0
  | t + 1 => push (P t) (fresh (ideal P a0 t))

/-- **the real world**: `((window, rest), outside)` after `t` ticks, store start `s`; `mix t`: the stirring -/
def real (mix : ℕ → W × R → W × R) (P : ℕ → W × A → W × A) (a0 : A) (s : W × R) : ℕ → (W × R) × A
  | 0 => (s, a0)
  | t + 1 =>
    let x := mix t (real mix P a0 s t).1
    let v := P t (x.1, (real mix P a0 s t).2)
    ((v.1, x.2), v.2)

/-- real chances of the outside after `t` ticks -/
def out (mix : ℕ → W × R → W × R) (P : ℕ → W × A → W × A) (a0 : A) (t : ℕ) (a : A) : ℚ :=
  (univ.filter fun s => (real mix P a0 s t).2 = a).card / Fintype.card (W × R)

/-- real chances of window and outside together, right after the stirring of tick `t` -/
def stirred (mix : ℕ → W × R → W × R) (P : ℕ → W × A → W × A) (a0 : A) (t : ℕ) (v : W × A) : ℚ :=
  (univ.filter fun s => ((mix t (real mix P a0 s t).1).1, (real mix P a0 s t).2) = v).card / Fintype.card (W × R)

/-- **`d`-good for this plan at tick `t`**: after the stirring window and outside differ from "window fresh,
outside as before" by at most `d`, all differences added up. -/
def Good (mix : ℕ → W × R → W × R) (P : ℕ → W × A → W × A) (a0 : A) (d : ℚ) (t : ℕ) : Prop :=
  ∑ v, |stirred mix P a0 t v - fresh (out mix P a0 t) v| ≤ d

omit [DecidableEq W] in
/-- no step makes differences larger -/
theorem push_le (P : W × A → W × A) (j j' : W × A → ℚ) :
    ∑ a, |push P j a - push P j' a| ≤ ∑ v, |j v - j' v| := by
  calc _ ≤ ∑ a, ∑ v ∈ univ.filter fun v => (P v).2 = a, |j v - j' v| :=
        Finset.sum_le_sum fun a _ => by
          rw [push, push, ← Finset.sum_sub_distrib]; exact Finset.abs_sum_le_sum_abs _ _
    _ = _ := Finset.sum_fiberwise _ _ _

/-- the real outside after a tick comes from the real chances after the stirring -/
theorem out_step (mix : ℕ → W × R → W × R) (P : ℕ → W × A → W × A) (a0 : A) (t : ℕ) :
    out mix P a0 (t + 1) = push (P t) (stirred mix P a0 t) := by
  funext a
  simp only [push, stirred]
  rw [← Finset.sum_div, ← Nat.cast_sum, out]
  congr 2
  rw [Finset.card_eq_sum_card_fiberwise (f := fun s => ((mix t (real mix P a0 s t).1).1, (real mix P a0 s t).2))
    (t := univ.filter fun v => (P t v).2 = a)]
  · refine Finset.sum_congr rfl fun v hv => ?_
    congr 1
    ext s
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hv ⊢
    constructor
    · exact fun h => h.2
    · intro h; refine ⟨?_, h⟩
      change (P t ((mix t (real mix P a0 s t).1).1, (real mix P a0 s t).2)).2 = a
      rw [h, hv]
  · intro s hs
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hs ⊢
    exact hs

/-- fresh windows don't enlarge differences of the outside -/
theorem fresh_diff [Nonempty W] (r r' : A → ℚ) :
    ∑ v : W × A, |fresh r v - fresh r' v| = ∑ a, |r a - r' a| := by
  have c : (0 : ℚ) < Fintype.card W := by exact_mod_cast Fintype.card_pos
  rw [Fintype.sum_prod_type]
  simp only [fresh, ← sub_div, abs_div, abs_of_pos c, ← Finset.sum_div, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul]
  field_simp

variable [Nonempty W] [Nonempty R]

/-- **The frame.** If the stirrings of the first `T` ticks are `d`-good for the plan, the real outside differs from
the ideal one by at most `T d` (all differences added up). Any plan, one-to-one or not. -/
theorem frame (mix : ℕ → W × R → W × R) (P : ℕ → W × A → W × A) (a0 : A) (d : ℚ) (T : ℕ)
    (good : ∀ t < T, Good mix P a0 d t) : ∑ a, |out mix P a0 T a - ideal P a0 T a| ≤ T * d := by
  induction T with
  | zero =>
    have c : (Fintype.card (W × R) : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    refine le_of_eq ?_
    rw [Nat.cast_zero, zero_mul]
    refine Finset.sum_eq_zero fun a _ => ?_
    by_cases h : a = a0
    · subst h; simp only [out, real, ideal, if_true, Finset.filter_true, Finset.card_univ, div_self c, sub_self, abs_zero]
    · simp only [out, real, ideal, if_neg h, Ne.symm h, Finset.filter_false, Finset.card_empty,
        Nat.cast_zero, zero_div, sub_self, abs_zero]
  | succ T ih =>
    have h1 := ih fun t ht => good t (by omega)
    have h2 : ∑ v, |stirred mix P a0 T v - fresh (out mix P a0 T) v| ≤ d := good T (by omega)
    rw [out_step]
    calc _ ≤ ∑ v, |stirred mix P a0 T v - fresh (ideal P a0 T) v| := push_le _ _ _
      _ ≤ ∑ v, (|stirred mix P a0 T v - fresh (out mix P a0 T) v|
            + |fresh (out mix P a0 T) v - fresh (ideal P a0 T) v|) :=
          Finset.sum_le_sum fun v _ => abs_sub_le _ _ _
      _ ≤ d + T * d := by rw [Finset.sum_add_distrib, fresh_diff]; exact add_le_add h2 h1
      _ = _ := by push_cast; ring

/-- so every event of the outside has nearly its ideal chance -/
theorem events (mix : ℕ → W × R → W × R) (P : ℕ → W × A → W × A) (a0 : A) (d : ℚ) (T : ℕ)
    (good : ∀ t < T, Good mix P a0 d t) (E : Finset A) :
    ∑ a ∈ E, out mix P a0 T a ≤ ∑ a ∈ E, ideal P a0 T a + T * d := by
  have h := frame mix P a0 d T good
  have : ∑ a ∈ E, (out mix P a0 T a - ideal P a0 T a) ≤ ∑ a, |out mix P a0 T a - ideal P a0 T a| :=
    (Finset.sum_le_sum fun a _ => le_abs_self _).trans
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ E) fun _ _ _ => abs_nonneg _)
  rw [Finset.sum_sub_distrib] at this
  linarith

/-- **The limit passes over.** `U`: contents of the records, `start u`: the outside with contents `u`; a guess is
read off the outside after `T` ticks. If in the ideal world the guess is right with chance at most `e` on
average over `u`, it is right in the real world with chance at most `e + T d`. -/
theorem limit_passes {U : Type*} [Fintype U] [Nonempty U] [DecidableEq U] (mix : ℕ → W × R → W × R)
    (P : ℕ → W × A → W × A) (start : U → A) (guess : A → U) (d e : ℚ) (T : ℕ)
    (good : ∀ u, ∀ t < T, Good mix P (start u) d t)
    (limit : (∑ u, ∑ a ∈ univ.filter fun a => guess a = u, ideal P (start u) T a) / Fintype.card U ≤ e) :
    (∑ u, ∑ a ∈ univ.filter fun a => guess a = u, out mix P (start u) T a) / Fintype.card U ≤ e + T * d := by
  have c : (0 : ℚ) < Fintype.card U := by exact_mod_cast Fintype.card_pos
  rw [div_le_iff₀ c] at limit ⊢
  have := Finset.sum_le_sum fun u (_ : u ∈ univ) =>
    events mix P (start u) d T (good u) (univ.filter fun a => guess a = u)
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at this
  linarith

/-- **Control: "good" isn't empty talk.** Store = one bit = the window, no stirring; the plan copies the window into
the outside. At tick 1 the window is known to the outside: the difference is 1. -/
theorem control_unstirred : ∑ v, |stirred (W := Bool) (R := Unit) (A := Bool) (fun _ x => x)
    (fun _ v => (v.1, xor v.1 v.2)) false 1 v - fresh (out (W := Bool) (R := Unit) (fun _ x => x)
    (fun _ v => (v.1, xor v.1 v.2)) false 1) v| = 1 := by
  decide +kernel

/-- **Example with `d = 0`**: a store of two bits that change places at every tick, the plan exchanges window and
outside: perfectly good at ticks 0 and 1, not at tick 2, when the first digit comes back. -/
theorem example_two_bits :
    (∀ t < 2, Good (W := Bool) (R := Bool) (A := Bool) (fun _ x => (x.2, x.1)) (fun _ v => (v.2, v.1)) false 0 t) ∧
    ¬ Good (W := Bool) (R := Bool) (A := Bool) (fun _ x => (x.2, x.1)) (fun _ v => (v.2, v.1)) false 0 2 := by
  unfold Good; decide +kernel

end Frame

#print axioms Frame.frame
#print axioms Frame.events
#print axioms Frame.limit_passes
#print axioms Frame.control_unstirred
#print axioms Frame.example_two_bits
