import KickBase
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.LinearAlgebra.Charpoly.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Convex.SpecificFunctions.Basic

/-! # Ratio 1: the critic's key store (N9/CRIT, Theorem D), with a shorter union bound

Section 1 is the frame, word for word N8/LEAN/Frame.lean.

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



/-! ## 2. Hoeffding's count for tables -/
namespace Ratio
open Finset Frame

/-- `g u x`: numbers between -1 and 1; for every key `u` they add up to 0 over `x`. Of all tables `c` (a value `c u` for
every key) at most the share `exp(-y²/(2|U|))` has `∑ u, g u (c u) ≥ y`. -/
theorem few_bad_tables {U W : Type*} [Fintype U] [DecidableEq U] [Fintype W] [Nonempty U] [Nonempty W]
    (g : U → W → ℝ) (g0 : ∀ u, ∑ x, g u x = 0) (g1 : ∀ u x, |g u x| ≤ 1) (y : ℝ) (hy : 0 ≤ y) :
    ((univ.filter fun c : U → W => y ≤ ∑ u, g u (c u)).card : ℝ)
      ≤ Fintype.card (U → W) * Real.exp (-(y ^ 2 / (2 * Fintype.card U))) := by
  have q : (0 : ℝ) < Fintype.card U := by exact_mod_cast Fintype.card_pos
  obtain ⟨l, hl⟩ : ∃ l, l = y / Fintype.card U := ⟨_, rfl⟩
  have l0 : 0 ≤ l := hl ▸ div_nonneg hy q.le
  have mean : ∀ u, ∑ x, Real.exp (g u x * l) ≤ Fintype.card W * Real.exp (l ^ 2 / 2) := by
    intro u
    calc _ ≤ ∑ x, (Real.cosh l + g u x * Real.sinh l) :=
          Finset.sum_le_sum fun x _ => Real.exp_mul_le_cosh_add_mul_sinh (g1 u x) l
      _ = Fintype.card W * Real.cosh l := by
          rw [Finset.sum_add_distrib, ← Finset.sum_mul, g0, zero_mul, add_zero, Finset.sum_const,
            Finset.card_univ, nsmul_eq_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_left (Real.cosh_le_exp_half_sq l) (Nat.cast_nonneg _)
  have p : ∑ c : U → W, ∏ u, Real.exp (g u (c u) * l)
      ≤ Fintype.card (U → W) * Real.exp (Fintype.card U * (l ^ 2 / 2)) := by
    have e := Finset.prod_univ_sum (fun _ : U => (univ : Finset W)) fun u x => Real.exp (g u x * l)
    rw [Fintype.piFinset_univ] at e
    rw [← e]
    calc _ ≤ ∏ _u : U, (Fintype.card W * Real.exp (l ^ 2 / 2)) :=
          Finset.prod_le_prod (fun u _ => Finset.sum_nonneg fun x _ => (Real.exp_pos _).le) fun u _ => mean u
      _ = _ := by
          rw [Finset.prod_const, Finset.card_univ, mul_pow, ← Real.exp_nat_mul, Fintype.card_fun]; push_cast; rfl
  have mk : ((univ.filter fun c : U → W => y ≤ ∑ u, g u (c u)).card : ℝ) * Real.exp (y * l)
      ≤ ∑ c : U → W, ∏ u, Real.exp (g u (c u) * l) := by
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    refine (Finset.sum_le_sum fun c hc => ?_).trans
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
        fun c _ _ => Finset.prod_nonneg fun x _ => (Real.exp_pos _).le)
    rw [← Real.exp_sum, ← Finset.sum_mul]
    exact Real.exp_le_exp.2 (mul_le_mul_of_nonneg_right (Finset.mem_filter.1 hc).2 l0)
  have all := mk.trans p
  rw [← le_div_iff₀ (Real.exp_pos _), mul_div_assoc, ← Real.exp_sub] at all
  refine all.trans (le_of_eq ?_)
  congr 2
  rw [hl]; field_simp; ring

/-- one table passes a whole family of tests -/
theorem one_table {U W : Type*} [Fintype U] [DecidableEq U] [Fintype W] [Nonempty U] [Nonempty W]
    {I : Type*} [Fintype I] (g : I → U → W → ℝ) (g0 : ∀ i u, ∑ x, g i u x = 0) (g1 : ∀ i u x, |g i u x| ≤ 1)
    (y : ℝ) (hy : 0 ≤ y) (few : (Fintype.card I : ℝ) * Real.exp (-(y ^ 2 / (2 * Fintype.card U))) < 1) :
    ∃ c : U → W, ∀ i, ∑ u, g i u (c u) < y := by
  classical
  by_contra no
  push Not at no
  have cover : (univ : Finset (U → W)) ⊆ univ.biUnion fun i => univ.filter fun c : U → W => y ≤ ∑ u, g i u (c u) := by
    intro c _
    obtain ⟨i, hi⟩ := no c
    exact Finset.mem_biUnion.2 ⟨i, Finset.mem_univ _, Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩⟩
  have h : (Fintype.card (U → W) : ℝ) ≤ ∑ i, ((univ.filter fun c : U → W => y ≤ ∑ u, g i u (c u)).card : ℝ) := by
    exact_mod_cast (Finset.card_le_card cover).trans Finset.card_biUnion_le
  have h2 := h.trans (Finset.sum_le_sum fun i _ => few_bad_tables (g i) (g0 i) (g1 i) y hy)
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at h2
  have p : (0 : ℝ) < Fintype.card (U → W) := by exact_mod_cast Fintype.card_pos
  nlinarith

/-! ## 3. The key store -/
section Key
variable {W U A : Type*} [AddCommGroup W] [Fintype W] [Fintype U] [Fintype A] [DecidableEq W] [DecidableEq U]
  [DecidableEq A]

/-- the stirring: the key `u` is read and never changed, the window gets `c t u` added -/
def stir (c : ℕ → U → W) (t : ℕ) (x : W × U) : W × U := (x.1 + c t x.2, x.2)

omit [Fintype W] [Fintype U] [DecidableEq W] [DecidableEq U] in
/-- it is one-to-one -/
theorem stir_injective (c : ℕ → U → W) (t : ℕ) : Function.Injective (stir c t) := by
  rintro ⟨w, u⟩ ⟨w', u'⟩ h
  simp only [stir, Prod.mk.injEq] at h
  obtain ⟨h, rfl⟩ := h
  rw [add_right_cancel h]

omit [Fintype W] [Fintype U] [Fintype A] [DecidableEq W] [DecidableEq U] [DecidableEq A] in
/-- the key stays what it was, whatever the plan does (one-to-one or not) -/
theorem key_kept (c : ℕ → U → W) (P : ℕ → W × A → W × A) (a0 : A) (s : W × U) (t : ℕ) :
    (real (stir c) P a0 s t).1.2 = s.2 := by
  induction t with
  | zero => rfl
  | succ t ih => simp only [real, stir, ih]

omit [Fintype A] in
/-- **The critic's step (i): never lumpy.** For EVERY plan, one-to-one or not, at every time: each joint state of key,
window and outside comes from at most `|W|` of the `|W||U|` equally likely starts: its chance is at most `1/|U|`. -/
theorem never_lumpy (c : ℕ → U → W) (P : ℕ → W × A → W × A) (a0 : A) (t : ℕ) (z : (W × U) × A) :
    (univ.filter fun s => real (stir c) P a0 s t = z).card ≤ Fintype.card W := by
  rw [← Finset.card_univ (α := W)]
  refine Finset.card_le_card_of_injOn (fun s => s.1) (fun s _ => Finset.mem_coe.2 (Finset.mem_univ _)) ?_
  intro s hs s' hs' e
  have k := key_kept c P a0 s t
  have k' := key_kept c P a0 s' t
  rw [(Finset.mem_filter.1 (Finset.mem_coe.1 hs)).2] at k
  rw [(Finset.mem_filter.1 (Finset.mem_coe.1 hs')).2] at k'
  exact Prod.ext e (k.symm.trans k')

omit [AddCommGroup W] [Fintype W] [Fintype U] [Fintype A] [DecidableEq W] [DecidableEq U] [DecidableEq A] in
/-- what is before tick `t` depends on earlier stirrings and steps only -/
theorem past (mix mix' : ℕ → W × U → W × U) (P P' : ℕ → W × A → W × A) (a0 : A) (s : W × U) (t : ℕ)
    (h : ∀ i < t, mix i = mix' i) (h' : ∀ i < t, P i = P' i) : real mix P a0 s t = real mix' P' a0 s t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    have := ih (fun i hi => h i (by omega)) (fun i hi => h' i (by omega))
    simp only [real, this, h t (by omega), h' t (by omega)]

/-- what key `u` adds to the test `σ` if the table has the value `x` there -/
noncomputable def part (c : ℕ → U → W) (P : ℕ → W × A → W × A) (a0 : A) (t : ℕ) (σ : W × A → ℝ) (u : U) (x : W) : ℝ :=
  ∑ w0 : W, (σ ((real (stir c) P a0 (w0, u) t).1.1 + x, (real (stir c) P a0 (w0, u) t).2)
    - (∑ w, σ (w, (real (stir c) P a0 (w0, u) t).2)) / Fintype.card W)

omit [Fintype U] [Fintype A] [DecidableEq W] [DecidableEq U] [DecidableEq A] in
theorem part_zero [Nonempty W] (c : ℕ → U → W) (P : ℕ → W × A → W × A) (a0 : A) (t : ℕ) (σ : W × A → ℝ) (u : U) :
    ∑ x, part c P a0 t σ u x = 0 := by
  have n : (Fintype.card W : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [part]
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun w0 _ => ?_
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_div_cancel₀ _ n, sub_eq_zero]
  exact Equiv.sum_comp (Equiv.addLeft (real (stir c) P a0 (w0, u) t).1.1)
    fun w => σ (w, (real (stir c) P a0 (w0, u) t).2)

omit [Fintype U] [Fintype A] [DecidableEq W] [DecidableEq U] [DecidableEq A] in
theorem part_le [Nonempty W] (c : ℕ → U → W) (P : ℕ → W × A → W × A) (a0 : A) (t : ℕ) (σ : W × A → ℝ)
    (hσ : ∀ v, |σ v| ≤ 1) (u : U) (x : W) : |part c P a0 t σ u x| ≤ 2 * Fintype.card W := by
  have n : (0 : ℝ) < Fintype.card W := by exact_mod_cast Fintype.card_pos
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  have : ∀ w0 : W, |σ ((real (stir c) P a0 (w0, u) t).1.1 + x, (real (stir c) P a0 (w0, u) t).2)
      - (∑ w, σ (w, (real (stir c) P a0 (w0, u) t).2)) / Fintype.card W| ≤ 2 := by
    intro w0
    have a := hσ ((real (stir c) P a0 (w0, u) t).1.1 + x, (real (stir c) P a0 (w0, u) t).2)
    have b : |(∑ w, σ (w, (real (stir c) P a0 (w0, u) t).2)) / Fintype.card W| ≤ 1 := by
      rw [abs_div, abs_of_pos n, div_le_one n]
      refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum fun w _ => hσ _).trans ?_)
      simp
    have := abs_sub (σ ((real (stir c) P a0 (w0, u) t).1.1 + x, (real (stir c) P a0 (w0, u) t).2))
      ((∑ w, σ (w, (real (stir c) P a0 (w0, u) t).2)) / Fintype.card W)
    linarith
  refine (Finset.sum_le_sum fun w0 _ => this w0).trans (le_of_eq ?_)
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_comm]

/-- counting by values -/
theorem fib {X V : Type*} [Fintype X] [Fintype V] [DecidableEq V] (f : X → V) (τ : V → ℝ) :
    ∑ v, τ v * ((univ.filter fun s => f s = v).card : ℝ) = ∑ s, τ (f s) := by
  rw [← Finset.sum_fiberwise univ f]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [Finset.sum_congr rfl fun s hs => by rw [(Finset.mem_filter.1 hs).2], Finset.sum_const, nsmul_eq_mul, mul_comm]

omit [DecidableEq U] in
/-- a test on the difference to "window fresh" is a sum over the keys, each with its own table value -/
theorem test_eq [Nonempty W] [Nonempty U] (c : ℕ → U → W) (P : ℕ → W × A → W × A) (a0 : A) (t : ℕ) (σ : W × A → ℝ) :
    ∑ v, σ v * ((stirred (stir c) P a0 t v - fresh (out (stir c) P a0 t) v : ℚ) : ℝ)
      = (∑ u, part c P a0 t σ u (c t u)) / Fintype.card (W × U) := by
  have h1 : ∑ v, σ v * ((stirred (stir c) P a0 t v : ℚ) : ℝ)
      = (∑ s, σ ((stir c t (real (stir c) P a0 s t).1).1, (real (stir c) P a0 s t).2)) / Fintype.card (W × U) := by
    rw [← fib (fun s => ((stir c t (real (stir c) P a0 s t).1).1, (real (stir c) P a0 s t).2)) σ, Finset.sum_div]
    refine Finset.sum_congr rfl fun v _ => ?_
    rw [stirred]; push_cast; ring
  have h2 : ∑ v, σ v * ((fresh (out (stir c) P a0 t) v : ℚ) : ℝ)
      = (∑ s, (∑ w, σ (w, (real (stir c) P a0 s t).2)) / Fintype.card W) / Fintype.card (W × U) := by
    rw [← fib (fun s => (real (stir c) P a0 s t).2) fun a => (∑ w, σ (w, a)) / Fintype.card W, Finset.sum_div,
      Fintype.sum_prod_type, Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => ?_
    simp only [fresh, out]
    rw [Finset.sum_div, Finset.sum_mul, Finset.sum_div]
    refine Finset.sum_congr rfl fun w _ => ?_
    push_cast; ring
  simp only [Rat.cast_sub, mul_sub]
  rw [Finset.sum_sub_distrib, h1, h2, ← sub_div, ← Finset.sum_sub_distrib]
  congr 1
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  refine Finset.sum_congr rfl fun u _ => ?_
  rw [part]
  refine Finset.sum_congr rfl fun w0 _ => ?_
  rw [stir, key_kept]

/-- **One tick.** Earlier tables are fixed. There is a next table that is `d`-good for EVERY plan (any maps of window and
outside, also many-to-one: erasing is allowed) and EVERY start of the outside, if with `V = |W||A|`:
`2^V |A| (V^V)^t exp(-d² |U|/8) < 1`. (Tests: all `2^V` sign patterns; no variance and no `V²` is lost.) -/
theorem next_table [Nonempty W] [Nonempty U] (c : ℕ → U → W) (t : ℕ) (d : ℚ) (hd : 0 ≤ d)
    (few : ((2 : ℝ) ^ Fintype.card (W × A) * Fintype.card A * Fintype.card (W × A → W × A) ^ t : ℝ)
      * Real.exp (-((d : ℝ) ^ 2 * Fintype.card U / 8)) < 1) :
    ∃ b : U → W, ∀ c' : ℕ → U → W, (∀ i < t, c' i = c i) → c' t = b →
      ∀ (P : ℕ → W × A → W × A) (a0 : A), Good (stir c') P a0 d t := by
  have n : (0 : ℝ) < Fintype.card W := by exact_mod_cast Fintype.card_pos
  have q : (0 : ℝ) < Fintype.card U := by exact_mod_cast Fintype.card_pos
  have hd' : (0 : ℝ) ≤ d := by exact_mod_cast hd
  let ext (p : Fin t → W × A → W × A) : ℕ → W × A → W × A := fun i => if h : i < t then p ⟨i, h⟩ else id
  let sg (b : W × A → Bool) : W × A → ℝ := fun v => if b v then 1 else -1
  have sg1 : ∀ b v, |sg b v| ≤ 1 := by intro b v; simp only [sg]; split_ifs <;> simp
  let I := ((W × A → Bool) × A) × (Fin t → W × A → W × A)
  obtain ⟨b, hb⟩ := one_table (I := I) (fun i u x => part c (ext i.2) i.1.2 t (sg i.1.1) u x / (2 * Fintype.card W))
    (fun i u => by rw [← Finset.sum_div, part_zero, zero_div])
    (fun i u x => by
      rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 * Fintype.card W), div_le_one (by positivity)]
      exact part_le _ _ _ _ _ (sg1 _) _ _)
    (d * Fintype.card U / 2) (by positivity) (by
      refine lt_of_eq_of_lt ?_ few
      congr 1
      · rw [Fintype.card_prod, Fintype.card_prod, Fintype.card_fun (α := W × A) (β := Bool), Fintype.card_bool,
          Fintype.card_fun (α := Fin t), Fintype.card_fin]
        push_cast; ring
      · congr 2; field_simp; ring)
  refine ⟨b, fun c' hc hb' P a0 => ?_⟩
  have old : ∀ s, real (stir c') P a0 s t = real (stir c) (ext fun i => P i) a0 s t := fun s =>
    past _ _ _ _ _ _ _ (fun i hi => by funext x; simp only [stir, hc i hi]) fun i hi => by simp [ext, hi]
  let D : W × A → ℚ := fun v => stirred (stir c') P a0 t v - fresh (out (stir c') P a0 t) v
  let β : W × A → Bool := fun v => decide (0 ≤ D v)
  have e := test_eq c' P a0 t (sg β)
  have a : ∑ v, sg β v * ((D v : ℚ) : ℝ) = ((∑ v, |D v| : ℚ) : ℝ) := by
    push_cast
    refine Finset.sum_congr rfl fun v _ => ?_
    by_cases h : 0 ≤ D v
    · have h' : (0 : ℝ) ≤ (D v : ℝ) := by exact_mod_cast h
      simp [sg, β, h, abs_of_nonneg h']
    · have h' : (D v : ℝ) < 0 := by exact_mod_cast not_le.1 h
      simp [sg, β, h, abs_of_neg h']
  have same : ∀ u, part c' P a0 t (sg β) u (c' t u) = part c (ext fun i => P i) a0 t (sg β) u (b u) := fun u => by
    simp only [part, old, hb']
  have h := hb ((β, a0), fun i => P i)
  rw [← Finset.sum_div, div_lt_iff₀ (by positivity)] at h
  have r : ((∑ v, |D v| : ℚ) : ℝ) ≤ d := by
    rw [← a]
    refine (le_of_eq e).trans ?_
    simp only [same]
    rw [div_le_iff₀ (by exact_mod_cast Fintype.card_pos), Fintype.card_prod]
    push_cast
    linarith
  exact_mod_cast r

/-- **`T` tables** for all plans and all starts at once -/
theorem good_tables [Nonempty W] [Nonempty U] [Nonempty A] (T : ℕ) (d : ℚ) (hd : 0 ≤ d)
    (few : ((2 : ℝ) ^ Fintype.card (W × A) * Fintype.card A * Fintype.card (W × A → W × A) ^ T : ℝ)
      * Real.exp (-((d : ℝ) ^ 2 * Fintype.card U / 8)) < 1) :
    ∃ c : ℕ → U → W, ∀ (P : ℕ → W × A → W × A) (a0 : A), ∀ t < T, Good (stir c) P a0 d t := by
  have main : ∀ n ≤ T, ∃ c : ℕ → U → W, ∀ (P : ℕ → W × A → W × A) (a0 : A), ∀ t < n, Good (stir c) P a0 d t := by
    intro n
    induction n with
    | zero => intro _; exact ⟨fun _ _ => 0, fun P a0 t ht => absurd ht (by omega)⟩
    | succ n ih =>
      intro hn
      obtain ⟨c, hc⟩ := ih (by omega)
      have one : (1 : ℝ) ≤ Fintype.card (W × A → W × A) := by exact_mod_cast Fintype.card_pos
      obtain ⟨b, hb⟩ := next_table (A := A) c n d hd (by
        refine lt_of_le_of_lt ?_ few
        gcongr ?_ * _
        exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ one (by omega)) (by positivity))
      refine ⟨Function.update c n b, fun P a0 t ht => ?_⟩
      have old : ∀ i < n, Function.update c n b i = c i := fun i hi => Function.update_of_ne (by omega) _ _
      rcases Nat.lt_succ_iff_lt_or_eq.1 ht with h | rfl
      · have st : stir (Function.update c n b) t = stir c t := by funext x; simp only [stir, old t h]
        have r : ∀ s, real (stir (Function.update c n b)) P a0 s t = real (stir c) P a0 s t := fun s =>
          past _ _ _ _ _ _ _ (fun i hi => by funext x; simp only [stir, old i (by omega : i < n)]) fun _ _ => rfl
        have o : out (stir (Function.update c n b)) P a0 t = out (stir c) P a0 t := by
          funext a; simp only [out, r]
        have g := hc P a0 t h
        rw [Good, o]
        simp only [Good, stirred, r, st] at g ⊢
        exact g
      · exact hb _ old (Function.update_self _ _ _) P a0
  exact main T le_rfl

/-- the condition in logarithms -/
theorem good_eps [Nonempty W] [Nonempty U] [Nonempty A] (T : ℕ) (hT : 0 < T) (ε : ℚ) (hε : 0 ≤ ε)
    (big : 8 * (T : ℝ) ^ 2 * ((Fintype.card (W × A) * T + 1) * Real.log (Fintype.card (W × A)) + Fintype.card (W × A))
      ≤ Fintype.card U * (ε : ℝ) ^ 2) :
    ∃ c : ℕ → U → W, ∀ (P : ℕ → W × A → W × A) (a0 : A), ∀ t < T, Good (stir c) P a0 (ε / T) t := by
  refine good_tables T (ε / T) (by positivity) ?_
  have T0 : (0 : ℝ) < T := by exact_mod_cast hT
  obtain ⟨V, hV⟩ : ∃ V, V = Fintype.card (W × A) := ⟨_, rfl⟩
  have V0 : 0 < V := hV ▸ Fintype.card_pos
  have a : Fintype.card A ≤ V := by
    rw [hV, Fintype.card_prod]; exact Nat.le_mul_of_pos_left _ Fintype.card_pos
  rw [Fintype.card_fun, ← hV]
  rw [← hV] at big
  have V1 : (0 : ℝ) < V := by exact_mod_cast V0
  have e : (V : ℝ) ^ (V * T + 1) = Real.exp ((V * T + 1) * Real.log V) := by
    rw [mul_comm _ (Real.log V), ← Real.rpow_def_of_pos V1, ← Real.rpow_natCast]; push_cast; rfl
  have b : (Fintype.card A * ((V ^ V : ℕ) : ℝ) ^ T : ℝ) ≤ V ^ (V * T + 1) := by
    have : Fintype.card A * (V ^ V) ^ T ≤ V ^ (V * T + 1) := by
      calc _ ≤ V * (V ^ V) ^ T := by gcongr
        _ = _ := by ring
    exact_mod_cast this
  have two : (2 : ℝ) ^ V < Real.exp V := by
    have h : (2 : ℝ) < Real.exp 1 := by
      have := Real.add_one_lt_exp (one_ne_zero : (1 : ℝ) ≠ 0); linarith
    calc (2 : ℝ) ^ V < Real.exp 1 ^ V := pow_lt_pow_left₀ h (by norm_num) (by omega)
      _ = _ := by rw [← Real.exp_nat_mul, mul_one]
  have big' : (V * T + 1) * Real.log V + V ≤ (((ε / T : ℚ) : ℝ)) ^ 2 * Fintype.card U / 8 := by
    push_cast
    rw [div_pow, div_mul_eq_mul_div, div_div, le_div_iff₀ (by positivity)]
    linarith
  calc _ = (2 : ℝ) ^ V * (Fintype.card A * ((V ^ V : ℕ) : ℝ) ^ T)
          * Real.exp (-(((ε / T : ℚ) : ℝ) ^ 2 * Fintype.card U / 8)) := by ring
    _ ≤ (2 : ℝ) ^ V * Real.exp ((V * T + 1) * Real.log V)
          * Real.exp (-(((ε / T : ℚ) : ℝ) ^ 2 * Fintype.card U / 8)) := by rw [← e]; gcongr
    _ < Real.exp V * Real.exp ((V * T + 1) * Real.log V)
          * Real.exp (-(((ε / T : ℚ) : ℝ) ^ 2 * Fintype.card U / 8)) := by gcongr
    _ = Real.exp (V + (V * T + 1) * Real.log V + -(((ε / T : ℚ) : ℝ) ^ 2 * Fintype.card U / 8)) := by
        rw [Real.exp_add, Real.exp_add]
    _ ≤ 1 := Real.exp_le_one_iff.2 (by linarith)

/-- **Ratio 1.** Key store: `|U|` keys. If `|U| ε² ≥ 8 T² ((V T + 1) ln V + V)`, `V` the number of states of window and
outside, there are tables such that for EVERY plan (also erasing), EVERY start of the outside and EVERY tick up to
`T` the outside differs from the world of ever fresh windows by at most `ε`. (Only ONE factor `V`: Whole.lean
needs `V³`.) -/
theorem protection_ratio_one [Nonempty W] [Nonempty U] [Nonempty A] (T : ℕ) (hT : 0 < T) (ε : ℚ) (hε : 0 ≤ ε)
    (big : 8 * (T : ℝ) ^ 2 * ((Fintype.card (W × A) * T + 1) * Real.log (Fintype.card (W × A)) + Fintype.card (W × A))
      ≤ Fintype.card U * (ε : ℝ) ^ 2) :
    ∃ c : ℕ → U → W, ∀ (P : ℕ → W × A → W × A) (a0 : A), ∀ t ≤ T,
      ∑ a, |out (stir c) P a0 t a - ideal P a0 t a| ≤ ε := by
  have T0' : (0 : ℚ) < T := by exact_mod_cast hT
  obtain ⟨c, h⟩ := good_eps (W := W) (U := U) (A := A) T hT ε hε big
  refine ⟨c, fun P a0 t ht => ?_⟩
  refine (frame (stir c) P a0 (ε / T) t fun i hi => h P a0 i (by omega)).trans ?_
  rw [mul_div_assoc', div_le_iff₀ T0', mul_comm]
  exact mul_le_mul_of_nonneg_left (by exact_mod_cast ht) hε

omit [AddCommGroup W] [DecidableEq W] [DecidableEq U] [DecidableEq A] in
/-- the condition in bits: key `k` bits, window and outside `m` bits, `2^τ` ticks, error `2^-e`, `m ≤ 2^l` -/
theorem bits (k m τ e l : ℕ) (hm : 1 ≤ m) (hl : m ≤ 2 ^ l) (key : Fintype.card U = 2 ^ k)
    (outside : Fintype.card (W × A) = 2 ^ m) (enough : m + 3 * τ + 2 * e + l + 5 ≤ k) :
    8 * ((2 ^ τ : ℕ) : ℝ) ^ 2 * ((Fintype.card (W × A) * ((2 ^ τ : ℕ) : ℝ) + 1) * Real.log (Fintype.card (W × A))
        + Fintype.card (W × A)) ≤ Fintype.card U * ((1 / 2 ^ e : ℚ) : ℝ) ^ 2 := by
  rw [key, outside]
  push_cast
  have lg : Real.log ((2 : ℝ) ^ m) ≤ m := by
    rw [Real.log_pow]
    have : Real.log 2 ≤ 1 := by have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 2 by norm_num); linarith
    calc _ ≤ (m : ℝ) * 1 := mul_le_mul_of_nonneg_left this (Nat.cast_nonneg m)
      _ = _ := mul_one _
  have m1 : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have t1 : (1 : ℝ) ≤ 2 ^ τ := one_le_pow₀ one_le_two
  have p1 : (1 : ℝ) ≤ 2 ^ m := one_le_pow₀ one_le_two
  have ml : (m : ℝ) ≤ 2 ^ l := by exact_mod_cast hl
  have p2 : (2 : ℝ) ^ m ≤ 2 ^ m * 2 ^ τ := le_mul_of_one_le_right (by positivity) t1
  have inner : ((2 : ℝ) ^ m * 2 ^ τ + 1) * Real.log (2 ^ m) + 2 ^ m ≤ 4 * (2 ^ m * 2 ^ τ) * 2 ^ l := by
    calc _ ≤ ((2 : ℝ) ^ m * 2 ^ τ + 1) * m + 2 ^ m := by gcongr
      _ ≤ 4 * (2 ^ m * 2 ^ τ) * m := by nlinarith
      _ ≤ _ := by gcongr
  rw [one_div, inv_pow, ← div_eq_mul_inv, le_div_iff₀ (by positivity)]
  calc _ ≤ 8 * ((2 : ℝ) ^ τ) ^ 2 * (4 * (2 ^ m * 2 ^ τ) * 2 ^ l) * (2 ^ e) ^ 2 := by gcongr
    _ = 2 ^ (m + 3 * τ + 2 * e + l + 5) := by ring
    _ ≤ _ := pow_le_pow_right₀ one_le_two enough

/-- the outside after `t` ticks when the window shows the digits `w 0, w 1, ...` -/
def drawn (P : ℕ → W × A → W × A) (a0 : A) : (t : ℕ) → (Fin t → W) → A
  | 0, _ => a0
  | t + 1, w => (P t (w (Fin.last t), drawn P a0 t (Fin.init w))).2

omit [AddCommGroup W] in
/-- **The ideal world is the world of fresh digits, each used once**: `ideal` counts the rows of `t` independent,
evenly distributed window contents that lead to the outside state `a`. -/
theorem ideal_counts [Nonempty W] (P : ℕ → W × A → W × A) (a0 : A) (t : ℕ) :
    ∀ a, ideal P a0 t a = (univ.filter fun w : Fin t → W => drawn P a0 t w = a).card / (Fintype.card W : ℚ) ^ t := by
  induction t with
  | zero =>
    intro a
    by_cases h : a = a0
    · subst h; simp [ideal, drawn]
    · simp [ideal, drawn, h, Ne.symm h]
  | succ t ih =>
    intro a
    have split : (univ.filter fun w : Fin (t + 1) → W => drawn P a0 (t + 1) w = a).card
        = ∑ v ∈ univ.filter fun v => (P t v).2 = a, (univ.filter fun w : Fin t → W => drawn P a0 t w = v.2).card := by
      rw [Finset.card_eq_sum_card_fiberwise
        (f := fun w : Fin (t + 1) → W => (w (Fin.last t), drawn P a0 t (Fin.init w)))
        (t := univ.filter fun v => (P t v).2 = a)]
      · refine Finset.sum_congr rfl fun v hv => ?_
        have hv := (Finset.mem_filter.1 hv).2
        refine Finset.card_nbij' (fun w => Fin.init w) (fun w => Fin.snoc w v.1) ?_ ?_ ?_ ?_
        · intro w hw
          have := (Finset.mem_filter.1 (Finset.mem_coe.1 hw)).2
          exact Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_univ _, congrArg Prod.snd this⟩)
        · intro w hw
          have hw := (Finset.mem_filter.1 (Finset.mem_coe.1 hw)).2
          have e : ((Fin.snoc w v.1 : Fin (t + 1) → W) (Fin.last t),
              drawn P a0 t (Fin.init (Fin.snoc w v.1 : Fin (t + 1) → W))) = v := by
            rw [Fin.snoc_last, Fin.init_snoc, hw]
          refine Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩, e⟩)
          rw [drawn, e, hv]
        · intro w hw
          have := (Finset.mem_filter.1 (Finset.mem_coe.1 hw)).2
          rw [← this]; exact Fin.snoc_init_self w
        · intro w _; exact Fin.init_snoc _ _
      · intro w hw
        have := (Finset.mem_filter.1 (Finset.mem_coe.1 hw)).2
        exact Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_univ _, this⟩)
    rw [ideal, push, split, Nat.cast_sum, Finset.sum_div]
    refine Finset.sum_congr rfl fun v _ => ?_
    rw [fresh, ih, pow_succ, div_div]

end Key

/-! ## 4. KICK's contacts, any plan with a memory of fixed size, forgetting allowed

`J` cells; `Mem`: ANY finite set of memory states. At tick `t`: any list of gates, turns and shifts and a cell `i`, chosen
from the memory; one contact of `i` with the window: `x` of `i` is learnt, `p` of `i` changes places with the window
digit; the memory becomes ANY function of the old one and of `x` (also many-to-one). All this may depend on `t`. -/
section KickWorld
variable {K J : Type*} [Field K] [DecidableEq J]

inductive Move (K J : Type*)
  | gate (a b : J) (ne : a ≠ b) (α β : K)
  | turn (a : J)
  | shift (a : J) (c : K × K)

def Move.act : Move K J → (J → K × K) → J → K × K
  | .gate a b _ α β => Kick.gate a b α β
  | .turn a => Kick.turn a
  | .shift a c => Kick.shift a c

def acts : List (Move K J) → (J → K × K) → J → K × K
  | [], z => z
  | m :: l, z => acts l (m.act z)

/-- a plan of the insiders -/
structure Insiders (K J Mem : Type*) where
  /-- gates, turns, shifts before the contact of tick `t`, and the cell shown -/
  act : ℕ → Mem → List (Move K J) × J
  /-- the memory after the contact -/
  learn : ℕ → Mem → K → Mem

variable {Mem : Type*}

/-- one tick on window and outside -/
def tick (M : Insiders K J Mem) (t : ℕ) (v : K × ((J → K × K) × Mem)) : K × ((J → K × K) × Mem) :=
  let c := M.act t v.2.2
  let z := acts c.1 v.2.1
  ((z c.2).2, (fun j => if j = c.2 then ((z j).1, v.1) else z j, M.learn t v.2.2 (z c.2).1))

variable {T : ℕ}

/-- the same plan written as a plan of `Kick.lean`, with one fresh token for every tick -/
def moves (l : List (Move K J)) (next : Kick.Plan K J (Fin T)) : Kick.Plan K J (Fin T) :=
  l.foldr (fun m n => match m with
    | .gate a b ne α β => .gate a b ne α β n
    | .turn a => .turn a n
    | .shift a c => .shift a c n) next

theorem run_moves (l : List (Move K J)) (next : Kick.Plan K J (Fin T)) (used : Finset (Fin T)) :
    ∀ z d, Kick.run (moves l next) used (z, d) = Kick.run next used (acts l z, d) := by
  induction l with
  | nil => intro z d; rfl
  | cons m l ih => intro z d; cases m <;> exact ih _ d

def tree (M : Insiders K J Mem) : ℕ → ℕ → Mem → Kick.Plan K J (Fin T)
  | 0, _, _ => .stop
  | n + 1, t, h => if ht : t < T then
      moves (M.act t h).1 (.shows (M.act t h).2 ⟨t, ht⟩ fun x => tree M n (t + 1) (M.learn t h x)) else .stop

/-- the final memory, from the complete list of all facts -/
def fill (M : Insiders K J Mem) : ℕ → ℕ → Mem → List K → Mem
  | 0, _, h, _ => h
  | n + 1, t, h, l => fill M n (t + 1) (M.learn t h (l.headD 0)) l.tail

/-- the final memory is a function of the facts that `Kick.lean` lists for the same plan -/
theorem same_facts (M : Insiders K J Mem) (a0 : (J → K × K) × Mem) (w : Fin T → K) :
    ∀ n t (htn : t + n = T) (d : Fin T → K) (used : Finset (Fin T)),
      (∀ s, t ≤ s.val → d s = w s) → (∀ s ∈ used, s.val < t) →
      let a := drawn (tick M) a0 t fun i => w (Fin.castLE (by omega) i)
      fill M n t a.2 (Kick.run (tree M n t a.2) used (a.1, d)) = (drawn (tick M) a0 T w).2 := by
  intro n
  induction n with
  | zero =>
    intro t htn d used _ _
    obtain rfl : t = T := by omega
    rfl
  | succ n ih =>
    intro t htn d used hd hu
    have ht : t < T := by omega
    have nu : (⟨t, ht⟩ : Fin T) ∉ used := fun h => lt_irrefl _ (hu _ h)
    intro a
    have next := ih (t + 1) (by omega)
      (fun l => if l = ⟨t, ht⟩ then (acts (M.act t a.2).1 a.1 (M.act t a.2).2).2 else d l)
      (insert ⟨t, ht⟩ used)
      (fun s hs => by
        have : s ≠ ⟨t, ht⟩ := fun e => by rw [e] at hs; simp at hs
        simp only [if_neg this]; exact hd s (by omega))
      (fun s hs => by
        rcases Finset.mem_insert.1 hs with rfl | h
        · simp
        · exact (hu s h).trans (Nat.lt_succ_self t))
    have stepd : drawn (tick M) a0 (t + 1) (fun i => w (Fin.castLE (by omega) i))
        = (tick M t (w ⟨t, ht⟩, a)).2 := rfl
    simp only [stepd] at next
    simp only [tick] at next
    rw [← next, tree, dif_pos ht, run_moves, Kick.run, if_neg nu, fill]
    simp only [List.headD_cons, List.tail_cons, Kick.swapIn, hd ⟨t, ht⟩ le_rfl]

variable [Fintype K] [DecidableEq K] {N H : Type*} [Fintype N] [DecidableEq N] [Fintype H] [DecidableEq H]
  [Fintype Mem] [DecidableEq Mem]

/-- the start of the outside: records `N` open in both digits (`u.1`), all other cells `H` with `x` known (`x0`)
and `p` open (`u.2`); the memory in one known state `m0` -/
def begin_ (m0 : Mem) (x0 : H → K) (u : (N → K × K) × (H → K)) : ((N ⊕ H) → K × K) × Mem :=
  (Sum.elim u.1 fun i => (x0 i, u.2 i), m0)

/-- in the ideal world the limit holds, for any number `T` of ticks -/
theorem ideal_limit (m0 : Mem) (x0 : H → K) (M : Insiders K (N ⊕ H) Mem) (guess : Mem → N → K × K) :
    (∑ u : (N → K × K) × (H → K), ∑ a ∈ univ.filter fun a => guess a.2 = u.1, ideal (tick M) (begin_ m0 x0 u) T a)
      / Fintype.card ((N → K × K) × (H → K)) ≤ 1 / (Fintype.card K : ℚ) ^ Fintype.card N := by
  have k := Kick.kick_names (N := N) (H := H) (T := Fin T) (K := K) LinearMap.id (fun _ _ => rfl)
    (fun _ => ⟨rfl, rfl⟩) x0 (tree M T 0 m0) fun l => guess (fill M T 0 m0 l)
  have st : ∀ o : Kick.Open K N H (Fin T), Kick.start LinearMap.id x0 o = ((begin_ m0 x0 (o.1, o.2.1)).1, o.2.2) := by
    intro o
    refine Prod.ext (funext fun j => ?_) rfl
    refine Prod.ext ((Kick.val_ex _ _).trans ?_) ((Kick.val_ep _ _).trans ?_) <;> rcases j with j | j <;> rfl
  have fa : ∀ o : Kick.Open K N H (Fin T), fill M T 0 m0 (Kick.run (tree M T 0 m0) ∅ (Kick.start LinearMap.id x0 o))
      = (drawn (tick M) (begin_ m0 x0 (o.1, o.2.1)) T o.2.2).2 := by
    intro o
    rw [st]
    exact same_facts M (begin_ m0 x0 (o.1, o.2.1)) o.2.2 T 0 (by omega) o.2.2 ∅ (fun _ _ => rfl) (by simp)
  simp only [fa] at k
  have q : (0 : ℚ) < Fintype.card K := by exact_mod_cast Fintype.card_pos
  have uc : (0 : ℚ) < Fintype.card ((N → K × K) × (H → K)) := by exact_mod_cast Fintype.card_pos
  have inner : ∀ u : (N → K × K) × (H → K),
      ∑ a ∈ univ.filter fun a => guess a.2 = u.1, ideal (tick M) (begin_ m0 x0 u) T a
        = (univ.filter fun w : Fin T → K => guess (drawn (tick M) (begin_ m0 x0 u) T w).2 = u.1).card
          / (Fintype.card K : ℚ) ^ T := by
    intro u
    simp only [ideal_counts]
    rw [← Finset.sum_div, ← Nat.cast_sum]
    congr 2
    rw [Finset.card_eq_sum_card_fiberwise (f := fun w => drawn (tick M) (begin_ m0 x0 u) T w)
      (t := univ.filter fun a => guess a.2 = u.1)]
    · refine Finset.sum_congr rfl fun a ha => ?_
      have ha := (Finset.mem_filter.1 ha).2
      congr 1; ext w
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · intro h; exact ⟨by rw [h, ha], h⟩
      · exact fun h => h.2
    · intro w hw
      exact Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_univ _, (Finset.mem_filter.1 (Finset.mem_coe.1 hw)).2⟩)
  have tot : ({o : Kick.Open K N H (Fin T) | guess (drawn (tick M) (begin_ m0 x0 (o.1, o.2.1)) T o.2.2).2 = o.1}).ncard
      = ∑ u : (N → K × K) × (H → K),
        (univ.filter fun w : Fin T → K => guess (drawn (tick M) (begin_ m0 x0 u) T w).2 = u.1).card := by
    rw [← Finset.card_sigma, ← Set.ncard_coe_finset]
    refine Set.ncard_congr (fun o _ => ⟨(o.1, o.2.1), o.2.2⟩) ?_ ?_ ?_
    · intro o ho; simpa using ho
    · rintro ⟨a, b, c⟩ ⟨a', b', c'⟩ _ _ e
      simp only [Sigma.mk.injEq, Prod.mk.injEq, heq_eq_eq] at e
      obtain ⟨⟨rfl, rfl⟩, rfl⟩ := e; rfl
    · rintro ⟨⟨a, b⟩, c⟩ h; exact ⟨(a, b, c), by simpa using h, rfl⟩
  rw [tot, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card] at k
  have oc : Fintype.card (Kick.Open K N H (Fin T)) = Fintype.card ((N → K × K) × (H → K)) * Fintype.card K ^ T := by
    simp only [Kick.Open, Fintype.card_prod, Fintype.card_fun, Fintype.card_fin]; ring
  rw [oc] at k
  have k' : ((∑ u : (N → K × K) × (H → K),
      (univ.filter fun w : Fin T → K => guess (drawn (tick M) (begin_ m0 x0 u) T w).2 = u.1).card : ℕ) : ℚ)
        * (Fintype.card K : ℚ) ^ Fintype.card N
      ≤ Fintype.card ((N → K × K) × (H → K)) * (Fintype.card K : ℚ) ^ T := by exact_mod_cast k
  simp only [inner]
  rw [← Finset.sum_div, ← Nat.cast_sum, div_div, div_le_div_iff₀ (by positivity) (by positivity)]
  linarith

/-- **Everything together, ratio 1.** Digits in a finite field `K` with `q` elements, window one digit, key `U`, store
`K × U` uniform and hidden. If `|U|` is large enough (condition `big`) there are tables, one per tick, such that for
EVERY plan with KICK's contacts and a memory of fixed size (forgetting allowed; made knowing all tables), every start of
memory and known digits, and every way of guessing from the memory after `T` ticks: the contents of all `n = |N|`
records (`2n` digits) are named rightly with chance at most `q^(-n) + ε`. -/
theorem whole {U : Type*} [Fintype U] [DecidableEq U] [Nonempty U] [Nonempty Mem] (hT : 0 < T) (ε : ℚ) (hε : 0 ≤ ε)
    (big : 8 * (T : ℝ) ^ 2 * ((Fintype.card (K × (((N ⊕ H) → K × K) × Mem)) * T + 1)
          * Real.log (Fintype.card (K × (((N ⊕ H) → K × K) × Mem))) + Fintype.card (K × (((N ⊕ H) → K × K) × Mem)))
      ≤ Fintype.card U * (ε : ℝ) ^ 2) :
    ∃ c : ℕ → U → K, ∀ (m0 : Mem) (x0 : H → K) (M : Insiders K (N ⊕ H) Mem) (guess : Mem → N → K × K),
      (∑ u : (N → K × K) × (H → K),
        ∑ a ∈ univ.filter fun a => guess a.2 = u.1, out (stir c) (tick M) (begin_ m0 x0 u) T a)
        / Fintype.card ((N → K × K) × (H → K)) ≤ 1 / (Fintype.card K : ℚ) ^ Fintype.card N + ε := by
  obtain ⟨c, h⟩ := good_eps (W := K) (U := U) (A := ((N ⊕ H) → K × K) × Mem) T hT ε hε big
  refine ⟨c, fun m0 x0 M guess => ?_⟩
  have uc : (0 : ℚ) < Fintype.card ((N → K × K) × (H → K)) := by exact_mod_cast Fintype.card_pos
  have lim := ideal_limit (T := T) m0 x0 M guess
  have ev := Finset.sum_le_sum fun u (_ : u ∈ (univ : Finset ((N → K × K) × (H → K)))) =>
    events (stir c) (tick M) (begin_ m0 x0 u) (ε / T) T (fun t ht => h (tick M) _ t ht)
      (univ.filter fun a => guess a.2 = u.1)
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    mul_div_cancel₀ _ (by exact_mod_cast hT.ne' : (T : ℚ) ≠ 0)] at ev
  rw [div_le_iff₀ uc] at lim ⊢
  linarith

/-- **In bits**: key `k` bits (the store has one more: the window), everything else with the window `m` bits, `2^τ` ticks,
`m ≤ 2^l`: `k ≥ m + 3 τ + 2 e + l + 5` is enough for chance at most `q^(-n) + 2^(-e)`. -/
theorem whole_in_bits {U : Type*} [Fintype U] [DecidableEq U] [Nonempty U] [Nonempty Mem] (k m τ e l : ℕ) (hm : 1 ≤ m)
    (hl : m ≤ 2 ^ l) (key : Fintype.card U = 2 ^ k)
    (outside : Fintype.card (K × (((N ⊕ H) → K × K) × Mem)) = 2 ^ m) (enough : m + 3 * τ + 2 * e + l + 5 ≤ k) :
    ∃ c : ℕ → U → K, ∀ (m0 : Mem) (x0 : H → K) (M : Insiders K (N ⊕ H) Mem) (guess : Mem → N → K × K),
      (∑ u : (N → K × K) × (H → K),
        ∑ a ∈ univ.filter fun a => guess a.2 = u.1, out (stir c) (tick M) (begin_ m0 x0 u) (2 ^ τ) a)
        / Fintype.card ((N → K × K) × (H → K)) ≤ 1 / (Fintype.card K : ℚ) ^ Fintype.card N + 1 / 2 ^ e :=
  whole (by positivity) (1 / 2 ^ e) (by positivity) (bits k m τ e l hm hl key outside enough)

instance : Fact (Nat.Prime 2) := ⟨by decide⟩

/-- **Example**, digits are bits: one record, 13 more cells, 1000 bits of memory: 1029 bits with the window. A key of
1119 bits, less than 9 percent more, protects for 1048576 ticks: chance at most 1/2 + 1/128. -/
example : ∃ c : ℕ → Fin (2 ^ 1119) → ZMod 2, ∀ (m0 : Fin (2 ^ 1000)) (x0 : Fin 13 → ZMod 2)
      (M : Insiders (ZMod 2) (Fin 1 ⊕ Fin 13) (Fin (2 ^ 1000))) (guess : Fin (2 ^ 1000) → Fin 1 → ZMod 2 × ZMod 2),
    (∑ u : (Fin 1 → ZMod 2 × ZMod 2) × (Fin 13 → ZMod 2),
      ∑ a ∈ univ.filter fun a => guess a.2 = u.1, out (stir c) (tick M) (begin_ m0 x0 u) (2 ^ 20) a)
      / Fintype.card ((Fin 1 → ZMod 2 × ZMod 2) × (Fin 13 → ZMod 2))
      ≤ 1 / (Fintype.card (ZMod 2) : ℚ) ^ Fintype.card (Fin 1) + 1 / 2 ^ 7 :=
  whole_in_bits (K := ZMod 2) (N := Fin 1) (H := Fin 13) (Mem := Fin (2 ^ 1000)) (U := Fin (2 ^ 1119))
    1119 1029 20 7 11 (by norm_num) (by norm_num) (Fintype.card_fin _)
    (by
      rw [Fintype.card_prod, Fintype.card_prod, Fintype.card_fun, Fintype.card_sum, Fintype.card_prod, ZMod.card,
        Fintype.card_fin, Fintype.card_fin, Fintype.card_fin,
        show (2 * 2) ^ (1 + 13) = 2 ^ 28 by norm_num, ← pow_add, ← pow_succ'])
    (by norm_num)

/-- show the record; show a helper cell, which takes over the record's `p`; turn the helper and show it -/
def attack : Insiders (ZMod 2) (Fin 1 ⊕ Fin 1) (ZMod 2 × ZMod 2) where
  act t _ := if t = 0 then ([], .inl 0) else if t = 1 then ([], .inr 0) else ([.turn (.inr 0)], .inr 0)
  learn t m x := if t = 0 then (x, m.2) else (m.1, x)

/-- **Control: with tables that are all 0 the limit falls at once** (here with two keys): after three ticks both digits of
the record are named with chance 1. -/
theorem control_no_stirring :
    (∑ u : (Fin 1 → ZMod 2 × ZMod 2) × (Fin 1 → ZMod 2),
      ∑ a ∈ univ.filter fun a : ((Fin 1 ⊕ Fin 1) → ZMod 2 × ZMod 2) × (ZMod 2 × ZMod 2) => (fun _ : Fin 1 => a.2) = u.1,
        out (stir fun _ (_ : Fin 2) => 0) (tick attack) (begin_ (0, 0) (fun _ => 0) u) 3 a)
      / Fintype.card ((Fin 1 → ZMod 2 × ZMod 2) × (Fin 1 → ZMod 2)) = 1 := by
  decide +kernel

end KickWorld
end Ratio


/-! # The other side: every closed store with a known law falls
KICK's world, unchanged (`real`, `tick`, `Move`, `Insiders`, `begin_`, `out`). The law of the store is ANY family of maps
`mix t : K × R → K × R` (window digit, rest): it may depend on the time, be non-linear, and need not be one-to-one. -/

/-! ## Counting (N9/MAIN/Need.lean, taken over) -/
set_option linter.unusedSectionVars false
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

/-- for every start and any length of time: `2 ^ wrong ≤` number of starts -/
theorem few_wrong (w : ℕ → S → A) (T : ℕ) (s : S) : 2 ^ wrong w T s ≤ Fintype.card S := by
  have h : 0 < (poss w T s).card := card_pos.mpr ⟨s, by simp [poss]⟩
  exact (Nat.le_mul_of_pos_right _ h).trans (halving w s T)

/-- **the best tick**: among `T` ticks there is one at which at most the share `log2 (card S) / T` of the starts is
foretold wrongly -/
theorem best_tick (w : ℕ → S → A) (T : ℕ) (hT : 0 < T) : ∃ i < T,
    T * (univ.filter fun s => forecast w i s ≠ w i s).card ≤ Fintype.card S * Nat.log 2 (Fintype.card S) := by
  have total : ∑ i ∈ range T, (univ.filter fun s => forecast w i s ≠ w i s).card
      ≤ Fintype.card S * Nat.log 2 (Fintype.card S) := by
    simp_rw [card_filter]
    rw [sum_comm]
    calc _ ≤ ∑ _s : S, Nat.log 2 (Fintype.card S) := by
          refine sum_le_sum fun s _ => ?_
          rw [← card_filter]
          exact Nat.le_log_of_pow_le (by norm_num) (few_wrong w T s)
      _ = _ := by simp
  by_contra no
  push Not at no
  have h := sum_lt_sum_of_nonempty (s := range T) ⟨0, by simpa using hT⟩ (fun i hi => no i (by simpa using hi))
  rw [sum_const, card_range, smul_eq_mul, ← mul_sum] at h
  exact absurd (Nat.lt_of_mul_lt_mul_left h) (by omega)
end Need

namespace Falls
open Finset Frame Ratio

/-! ## 1. The plan, start by start -/
section Attack
variable {K J R F : Type*} [Field K] [DecidableEq J]

/-- the store as long as 0 is fed at every tick -/
def store (mix : ℕ → K × R → K × R) (s : K × R) : ℕ → K × R
  | 0 => s
  | t + 1 => (0, (mix t (store mix s t)).2)

/-- the window digit that comes out at tick `t`, a function of the start alone -/
def digit (mix : ℕ → K × R → K × R) (t : ℕ) (s : K × R) : K := (mix t (store mix s t)).1

/-- a way to foretell: how the notes change with digit number `t`, and what they say about the next digit -/
structure Teller (K F : Type*) where
  note : ℕ → F → K → F
  say : F → K

/-- the notes after the digits number `0 … t-1` -/
def notes (g : Teller K F) (f : F) (w : ℕ → K) : ℕ → F
  | 0 => f
  | t + 1 => g.note t (notes g f w t) (w t)

/-- **The plan.** Record `r`, reader `c` whose `x0` is known. Memory: the notes and two digits.
Ticks `0 … i`: turn the reader, shift its known half to 0, show it: this reads the last window digit and feeds 0.
Tick `i+1`: do NOT read; clear the known half, gate reader and record, show the reader: the fact is the record's `x`.
Tick `i+2`: turn the record and show it: the fact is the record's `p` minus the unread digit; add the forecast.
Afterwards: rest. -/
def plan (g : Teller K F) (r c : J) (h : c ≠ r) (x0 : K) (i : ℕ) : Insiders K J (F × K × K) where
  act t m :=
    if t ≤ i then ([.turn c, .shift c (0, if t = 0 then x0 else m.2.1)], c)
    else if t = i + 1 then ([.shift c (-m.2.1, 0), .gate c r h 1 0], c)
    else if t = i + 2 then ([.turn r], r)
    else ([], c)
  learn t m d :=
    if t ≤ i then ((if t = 0 then m.1 else g.note (t - 1) m.1 d), d, m.2.2)
    else if t = i + 1 then (m.1, d, m.2.2)
    else if t = i + 2 then (m.1, m.2.1, d + g.say m.1)
    else m

/-- the unread half of the reader before tick `t` -/
def unread (mix : ℕ → K × R → K × R) (s : K × R) (p : K) : ℕ → K
  | 0 => p
  | t + 1 => digit mix t s

/-- the known half of the reader before tick `t` -/
def known (mix : ℕ → K × R → K × R) (s : K × R) (x0 p : K) : ℕ → K
  | 0 => x0
  | t + 1 => unread mix s p t

variable (mix : ℕ → K × R → K × R) (g : Teller K F) (r c : J) (h : c ≠ r) (x0 : K) (i : ℕ)

/-- while waiting: store, cells and memory are what the plan says -/
theorem waiting (z : J → K × K) (hz : (z c).1 = x0) (m0 : F × K × K) (s : K × R) : ∀ t ≤ i + 1,
    real mix (tick (plan g r c h x0 i)) (z, m0) s t =
      (store mix s t, (fun j => if j = c then (known mix s x0 (z c).2 t, unread mix s (z c).2 t) else z j,
        (notes g m0.1 (fun u => digit mix u s) (t - 1), if t = 0 then m0.2.1 else known mix s x0 (z c).2 t, m0.2.2)))
  | 0, _ => by
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    funext j; by_cases e : j = c
    · subst e; simp [← hz, real, known, unread]
    · simp [e, real]
  | t + 1, ht => by
    have ht' : t ≤ i := by omega
    rw [real]
    simp only [waiting z hz m0 s t (by omega)]
    rcases t with _ | t
    · simp only [tick, plan, ht', if_true, acts, Move.act, Kick.turn, Kick.shift, store, known, unread, digit]
      refine Prod.ext (Prod.ext ?_ rfl) (Prod.ext ?_ ?_)
      · simp
      · funext j; by_cases e : j = c <;> simp [e]
      · simp
    · simp only [tick, plan, ht', if_true, acts, Move.act, Kick.turn, Kick.shift, store, known, unread, digit]
      refine Prod.ext (Prod.ext ?_ rfl) (Prod.ext ?_ ?_)
      · simp
      · funext j; by_cases e : j = c <;> simp [e]
      · simp [notes]

/-- **After tick `i+2`, for ever, the memory holds: the record's `x`; the record's `p` minus window digit `i` plus the
forecast of it.** For every start of store, record, reader and memory. -/
theorem holds (z : J → K × K) (hz : (z c).1 = x0) (m0 : F × K × K) (s : K × R) (T : ℕ) (hT : i + 3 ≤ T) :
    (real mix (tick (plan g r c h x0 i)) (z, m0) s T).2.2.2 =
      ((z r).1, (z r).2 - digit mix i s + g.say (notes g m0.1 (fun u => digit mix u s) i)) := by
  induction T, hT using Nat.le_induction with
  | base =>
    have a1 : ¬ i + 1 ≤ i := by omega
    have a2 : ¬ i + 2 ≤ i := by omega
    rw [real, real]
    simp only [waiting mix g r c h x0 i z hz m0 s (i + 1) le_rfl]
    simp [tick, plan, acts, Move.act, Kick.turn, Kick.shift, Kick.gate, a1, a2, h.symm, unread]
  | succ T hT ih =>
    rw [real]
    have a1 : ¬ T ≤ i := by omega
    have a2 : ¬ T = i + 1 := by omega
    have a3 : ¬ T = i + 2 := by omega
    simp only [tick, plan, a1, a2, a3, if_false]
    exact ih

/-- **Both digits are named exactly when the unread window digit was foretold.** -/
theorem named_iff (z : J → K × K) (hz : (z c).1 = x0) (m0 : F × K × K) (s : K × R) (T : ℕ) (hT : i + 3 ≤ T) :
    (real mix (tick (plan g r c h x0 i)) (z, m0) s T).2.2.2 = z r ↔
      g.say (notes g m0.1 (fun u => digit mix u s) i) = digit mix i s := by
  rw [holds mix g r c h x0 i z hz m0 s T hT]
  constructor
  · intro e
    have := congrArg Prod.snd e
    simp only at this
    linear_combination this
  · intro e; rw [e]; ext <;> simp

/-! ## 2. The memory -/

/-- the same plan with another memory, if the old one fits in -/
def moved {A B : Type*} (M : Insiders K J A) (put : A → B) (get : B → A) : Insiders K J B where
  act t m := M.act t (get m)
  learn t m d := put (M.learn t (get m) d)

theorem moved_same {A B : Type*} (M : Insiders K J A) (put : A → B) (get : B → A) (fits : ∀ a, get (put a) = a)
    (z : J → K × K) (m0 : B) (s : K × R) (t : ℕ) :
    (real mix (tick M) (z, get m0) s t) = ((real mix (tick (moved M put get)) (z, m0) s t).1,
      ((real mix (tick (moved M put get)) (z, m0) s t).2.1, get (real mix (tick (moved M put get)) (z, m0) s t).2.2)) := by
  induction t with
  | zero => rfl
  | succ t ih => rw [real, ih, real]; simp only [tick, moved, fits]; rfl

/-- notes for any law: ONE start of the store that fits everything seen; so the notes have as many values as the store
has states. New digit: go over to a start that fits this one too. -/
noncomputable def anyLaw [Fintype K] [DecidableEq K] [Fintype R] [DecidableEq R] (i : ℕ) : Teller K (K × R) where
  note t f d := by
    classical
    exact if e : ∃ s', (∀ u < t, digit mix u s' = digit mix u f) ∧ digit mix t s' = d then e.choose else f
  say f := Need.forecast (digit mix) i f

theorem anyLaw_fits [Fintype K] [DecidableEq K] [Fintype R] [DecidableEq R] (f s : K × R) (t : ℕ) :
    ∀ u < t, digit mix u (notes (anyLaw mix i) f (fun u => digit mix u s) t) = digit mix u s := by
  induction t with
  | zero => intro u hu; omega
  | succ t ih =>
    intro u hu
    have e : ∃ s', (∀ u < t, digit mix u s' = digit mix u (notes (anyLaw mix i) f (fun u => digit mix u s) t))
        ∧ digit mix t s' = digit mix t s := ⟨s, fun u hu => (ih u hu).symm, rfl⟩
    have e' : notes (anyLaw mix i) f (fun u => digit mix u s) (t + 1) = e.choose := by
      rw [notes]; exact dif_pos e
    rw [e']
    rcases Nat.lt_succ_iff_lt_or_eq.mp hu with a | rfl
    · exact (e.choose_spec.1 u a).trans (ih u a)
    · exact e.choose_spec.2

end Attack

/-! ## 3. The chance -/
section Chance
variable {K R N H Mem : Type*} [Field K] [Fintype K] [DecidableEq K] [Fintype R] [DecidableEq R] [Fintype N] [DecidableEq N]
  [Fintype H] [DecidableEq H] [Fintype Mem] [DecidableEq Mem]

/-- **Chance to name both digits of record `r` after `T` ticks**, guessing from the memory. Uniform and hidden: the start of
the store, all records, the `p` of all other cells. Known: the memory's start `m0`, the `x` of all other cells. -/
def chance (mix : ℕ → K × R → K × R) (M : Insiders K (N ⊕ H) Mem) (m0 : Mem) (x0 : H → K) (r : N) (guess : Mem → K × K)
    (T : ℕ) : ℚ :=
  (∑ u : (N → K × K) × (H → K),
    ∑ a ∈ univ.filter fun a : ((N ⊕ H) → K × K) × Mem => guess a.2 = u.1 r, out mix (tick M) (begin_ m0 x0 u) T a)
    / Fintype.card ((N → K × K) × (H → K))

omit [DecidableEq R] in
theorem out_sum (mix : ℕ → K × R → K × R) (P : ℕ → K × (((N ⊕ H) → K × K) × Mem) → K × (((N ⊕ H) → K × K) × Mem))
    (a0 : ((N ⊕ H) → K × K) × Mem) (T : ℕ) (Q : ((N ⊕ H) → K × K) × Mem → Prop) [DecidablePred Q] :
    ∑ a ∈ univ.filter Q, out mix P a0 T a
      = (univ.filter fun s => Q (real mix P a0 s T).2).card / Fintype.card (K × R) := by
  simp only [out]
  rw [← sum_div, ← Nat.cast_sum]
  congr 2
  rw [card_eq_sum_card_fiberwise (f := fun s => (real mix P a0 s T).2) (t := univ.filter Q)
    (fun s hs => by simpa using hs)]
  refine sum_congr rfl fun a ha => congrArg card ?_
  ext s
  simp only [mem_filter, mem_univ, true_and] at ha ⊢
  exact ⟨fun e => ⟨by rw [e]; exact ha, e⟩, fun e => e.2⟩

/-- if for every start of the rest the record is named exactly for the store starts in `Q`, the chance is the share of `Q` -/
theorem chance_eq [Nonempty R] (mix : ℕ → K × R → K × R) (M : Insiders K (N ⊕ H) Mem) (m0 : Mem) (x0 : H → K) (r : N)
    (guess : Mem → K × K) (T : ℕ) (Q : K × R → Prop) [DecidablePred Q]
    (all : ∀ u s, guess (real mix (tick M) (begin_ m0 x0 u) s T).2.2 = u.1 r ↔ Q s) :
    chance mix M m0 x0 r guess T = (univ.filter Q).card / Fintype.card (K × R) := by
  unfold chance
  have h : ∀ u : (N → K × K) × (H → K), (∑ a ∈ univ.filter fun a : ((N ⊕ H) → K × K) × Mem => guess a.2 = u.1 r,
      out mix (tick M) (begin_ m0 x0 u) T a) = (univ.filter Q).card / Fintype.card (K × R) := fun u => by
    rw [out_sum]
    simp only [all]
  rw [sum_congr rfl fun u _ => h u, sum_const, card_univ, nsmul_eq_mul]
  have : (Fintype.card ((N → K × K) × (H → K)) : ℚ) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
  field_simp

/-- **Every closed store with a known law falls.** Any maps `mix`. If the memory has room for one state of the store and two
digits, then for every number `T` of waiting ticks there is a plan that from tick `T+2` on, for ever, names both digits of
the chosen record with chance at least `1 - log2 (number of store states) / T`. -/
theorem every_store_falls [Nonempty R] (room : Fintype.card (K × R) * Fintype.card K ^ 2 ≤ Fintype.card Mem)
    (mix : ℕ → K × R → K × R) (r : N) (c : H) (x0 : H → K) (T : ℕ) (hT : 0 < T) :
    ∃ (M : Insiders K (N ⊕ H) Mem) (guess : Mem → K × K), ∀ (m0 : Mem) (L : ℕ), T + 2 ≤ L →
      1 - (Nat.log 2 (Fintype.card (K × R)) : ℚ) / T ≤ chance mix M m0 x0 r guess L := by
  obtain ⟨i, hi, few⟩ := Need.best_tick (digit mix) T hT
  obtain ⟨put⟩ : Nonempty ((K × R) × K × K ↪ Mem) := Function.Embedding.nonempty_of_card_le (by
    rw [Fintype.card_prod (K × R), Fintype.card_prod K K, ← sq]; exact room)
  have fits : ∀ a, Function.invFun put (put a) = a := Function.leftInverse_invFun put.injective
  refine ⟨moved (plan (anyLaw mix i) (.inl r) (.inr c) (by simp) (x0 c) i) put (Function.invFun put),
    fun m => (Function.invFun put m).2, fun m0 L hL => ?_⟩
  rw [chance_eq _ _ _ _ _ _ _ (fun s => Need.forecast (digit mix) i s = digit mix i s) fun u s => ?_]
  · have split := card_filter_add_card_filter_not (s := (univ : Finset (K × R)))
      (fun s => Need.forecast (digit mix) i s = digit mix i s)
    rw [card_univ] at split
    have pos : (0 : ℚ) < Fintype.card (K × R) := Nat.cast_pos.2 Fintype.card_pos
    have pT : (0 : ℚ) < T := Nat.cast_pos.2 hT
    rw [le_div_iff₀ pos, sub_mul, one_mul, div_mul_eq_mul_div, sub_le_iff_le_add, ← sub_le_iff_le_add', le_div_iff₀ pT]
    have few' : (T : ℚ) * (univ.filter fun s => ¬ Need.forecast (digit mix) i s = digit mix i s).card
        ≤ Fintype.card (K × R) * Nat.log 2 (Fintype.card (K × R)) := by exact_mod_cast few
    have split' : ((univ.filter fun s => Need.forecast (digit mix) i s = digit mix i s).card : ℚ)
        + (univ.filter fun s => ¬ Need.forecast (digit mix) i s = digit mix i s).card = Fintype.card (K × R) := by
      exact_mod_cast split
    nlinarith
  · have a := moved_same mix (plan (anyLaw mix i) (.inl r) (.inr c) (by simp) (x0 c) i) put (Function.invFun put) fits
      (begin_ m0 x0 u).1 m0 s L
    have b := named_iff mix (anyLaw mix i) (.inl r) (.inr c) (by simp) (x0 c) i (begin_ m0 x0 u).1 rfl
      (Function.invFun put m0) s L (by omega)
    rw [a] at b
    refine b.trans ?_
    have e : (anyLaw mix i).say (notes (anyLaw mix i) (Function.invFun put m0).1 (fun u => digit mix u s) i)
        = Need.forecast (digit mix) i s :=
      Need.forecast_uses_past _ _ _ _ (anyLaw_fits mix i _ s i)
    rw [e]

/-! ## 4. A linear law that stays the same: three digits of memory are enough, for any size of the store -/
open Module in
/-- **A linear closed store protects nothing.** The same linear map at every tick (one-to-one or not), store of `n` digits:
the window digit number `n` is a fixed combination of the digits `0 … n-1` (Cayley-Hamilton), so ONE running digit foretells
it. From tick `n+3` on, for ever, the chosen record is named with chance 1; the memory needs three digits. -/
theorem linear_store_falls [AddCommGroup R] [Module K R] (mix : K × R →ₗ[K] K × R)
    (room : Fintype.card K ^ 3 ≤ Fintype.card Mem) (r : N) (c : H) (x0 : H → K) :
    ∃ (M : Insiders K (N ⊕ H) Mem) (guess : Mem → K × K), ∀ (m0 : Mem) (T : ℕ), finrank K (K × R) + 3 ≤ T →
      chance (fun _ => mix) M m0 x0 r guess T = 1 := by
  have : Module.Finite K R := inferInstance
  set A : K × R →ₗ[K] K × R := LinearMap.inr K K R ∘ₗ LinearMap.snd K K R ∘ₗ mix with hA
  have pos : 0 < finrank K (K × R) := finrank_pos
  set n := finrank K (K × R) with hn
  have st : ∀ (s : K × R) (t : ℕ), store (fun _ => mix) s t = (A ^ t) s := by
    intro s t
    induction t with
    | zero => rfl
    | succ t ih => rw [store, ih, pow_succ']; rfl
  let a : ℕ → K := fun j => (Polynomial.X ^ n %ₘ A.charpoly).coeff j
  have recur : ∀ s : K × R, digit (fun _ => mix) n s = ∑ j ∈ range n, a j * digit (fun _ => mix) j s := by
    intro s
    have deg : (Polynomial.X ^ n %ₘ A.charpoly).natDegree < n := by
      rw [hn, ← A.charpoly_natDegree]
      refine Polynomial.natDegree_modByMonic_lt _ A.charpoly_monic fun e => pos.ne' ?_
      rw [hn, ← A.charpoly_natDegree, e, Polynomial.natDegree_one]
    simp only [digit, st]
    rw [LinearMap.pow_eq_aeval_mod_charpoly, Polynomial.aeval_eq_sum_range' deg, LinearMap.sum_apply, map_sum,
      Prod.fst_sum]
    refine sum_congr rfl fun j _ => ?_
    simp [a]
  let g : Teller K K := { note := fun t f d => (if t = 0 then 0 else f) + a t * d, say := fun f => f }
  have run : ∀ (f : K) (w : ℕ → K) (t : ℕ), notes g f w (t + 1) = ∑ j ∈ range (t + 1), a j * w j := by
    intro f w t
    induction t with
    | zero => simp [notes, g]
    | succ t ih => rw [notes, ih, sum_range_succ _ (t + 1)]; simp [g]
  obtain ⟨put⟩ : Nonempty (K × K × K ↪ Mem) := Function.Embedding.nonempty_of_card_le (by
    rw [Fintype.card_prod K, Fintype.card_prod K K, ← sq, ← pow_succ']; exact room)
  have fits : ∀ a, Function.invFun put (put a) = a := Function.leftInverse_invFun put.injective
  refine ⟨moved (plan g (.inl r) (.inr c) (by simp) (x0 c) n) put (Function.invFun put),
    fun m => (Function.invFun put m).2, fun m0 T hT => ?_⟩
  rw [chance_eq _ _ _ _ _ _ _ (fun _ => True) fun u s => ?_]
  · have : (Fintype.card (K × R) : ℚ) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
    simp
  · have e := moved_same (fun _ => mix) (plan g (.inl r) (.inr c) (by simp) (x0 c) n) put (Function.invFun put) fits
      (begin_ m0 x0 u).1 m0 s T
    have b := named_iff (fun _ => mix) g (.inl r) (.inr c) (by simp) (x0 c) n (begin_ m0 x0 u).1 rfl
      (Function.invFun put m0) s T hT
    rw [e] at b
    refine b.trans (iff_true_intro ?_)
    obtain ⟨k, hk⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    show notes g _ _ n = _
    rw [recur s, hk, run]

end Chance

/-! ## Controls (digits are bits; one record, one reader; the law changes window and rest: `(w, ρ) ↦ (ρ, w)`) -/
/-- a teller that always says 0 -/
def zero : Teller (ZMod 2) (Fin 1) := ⟨fun _ f _ => f, fun _ => 0⟩

/-- **Control: not foretold, not opened.** Digit 0 of this law is a hidden fresh bit, so the same plan at `i = 0` has only
chance 1/2: the premise "foretold" can't be dropped. -/
theorem control_blind : chance (fun _ (x : ZMod 2 × ZMod 2) => (x.2, x.1))
    (plan zero (.inl 0) (.inr 0) (by simp) 0 0 : Insiders (ZMod 2) (Fin 1 ⊕ Fin 1) _) (0, 0, 0) (fun _ => 0) 0
    (fun m => m.2) 3 = 1 / 2 := by decide +kernel

/-- the same law, teller and plan one digit further on (`i = 2`): the hidden bits are used up, digit 2 is 0, chance 1 -/
theorem control_used_up : chance (fun _ (x : ZMod 2 × ZMod 2) => (x.2, x.1))
    (plan zero (.inl 0) (.inr 0) (by simp) 0 2 : Insiders (ZMod 2) (Fin 1 ⊕ Fin 1) _) (0, 0, 0) (fun _ => 0) 0
    (fun m => m.2) 5 = 1 := by decide +kernel
end Falls

/-! # The border, both sides -/
namespace Border
open Finset Frame Ratio Falls

/-- **Both sides.** Digits in a finite field `K` with `q` elements; one contact per tick; start of the store uniform and
hidden, law known. Outside: one record, one reader, a memory; together with the window digit `m` bits. `chance`: both
digits of the record are named from the memory.
(1) Some stores of `k` bits besides the window protect for `2^τ` ticks against EVERY plan, if `k ≥ m + 3τ + 2e + l + 5`.
(2) NO store with at most `2^m / q^7` states protects, whatever its law: some plan names the record with chance at least
`1 - log2 (number of store states) / T` from tick `T+2` on, for ever. -/
theorem border {K Mem : Type*} [Field K] [Fintype K] [DecidableEq K] [Fintype Mem] [DecidableEq Mem] (m : ℕ) (hm : 1 ≤ m)
    (outside : Fintype.card (K × (((Fin 1 ⊕ Fin 1) → K × K) × Mem)) = 2 ^ m) :
    (∀ (U : Type*) [Fintype U] [DecidableEq U] [Nonempty U] (k τ e l : ℕ), Fintype.card U = 2 ^ k → m ≤ 2 ^ l →
      m + 3 * τ + 2 * e + l + 5 ≤ k →
      ∃ c : ℕ → U → K, ∀ (m0 : Mem) (x0 : Fin 1 → K) (M : Insiders K (Fin 1 ⊕ Fin 1) Mem) (guess : Mem → K × K),
        chance (stir c) M m0 x0 0 guess (2 ^ τ) ≤ 1 / (Fintype.card K : ℚ) + 1 / 2 ^ e) ∧
    (∀ (R : Type*) [Fintype R] [DecidableEq R] [Nonempty R], Fintype.card (K × R) * Fintype.card K ^ 7 ≤ 2 ^ m →
      ∀ (mix : ℕ → K × R → K × R) (x0 : Fin 1 → K) (T : ℕ), 0 < T →
      ∃ (M : Insiders K (Fin 1 ⊕ Fin 1) Mem) (guess : Mem → K × K), ∀ (m0 : Mem) (L : ℕ), T + 2 ≤ L →
        1 - (Nat.log 2 (Fintype.card (K × R)) : ℚ) / T ≤ chance mix M m0 x0 0 guess L) := by
  have size : Fintype.card (K × (((Fin 1 ⊕ Fin 1) → K × K) × Mem)) = Fintype.card K ^ 5 * Fintype.card Mem := by
    simp only [Fintype.card_prod, Fintype.card_fun, Fintype.card_sum, Fintype.card_fin]; ring
  constructor
  · intro U _ _ _ k τ e l key hl enough
    haveI : Nonempty Mem := by
      rw [← Fintype.card_pos_iff]
      rcases Nat.eq_zero_or_pos (Fintype.card Mem) with h | h
      · rw [size, h, mul_zero] at outside
        exact absurd outside (by positivity)
      · exact h
    obtain ⟨c, hc⟩ := whole_in_bits (K := K) (N := Fin 1) (H := Fin 1) (Mem := Mem) (U := U) k m τ e l hm hl key outside enough
    refine ⟨c, fun m0 x0 M guess => ?_⟩
    have a := hc m0 x0 M (fun a _ => guess a)
    rw [Fintype.card_fin, pow_one] at a
    refine le_trans (le_of_eq ?_) a
    unfold chance
    congr 1
    refine sum_congr rfl fun u _ => sum_congr ?_ fun _ _ => rfl
    ext a
    simp only [mem_filter, mem_univ, true_and]
    exact ⟨fun h => funext fun j => by rw [Subsingleton.elim j 0]; exact h, fun h => congrFun h 0⟩
  · intro R _ _ _ small mix x0 T hT
    refine every_store_falls ?_ mix 0 0 x0 T hT
    rw [← outside, size] at small
    refine Nat.le_of_mul_le_mul_left (c := Fintype.card K ^ 5) ?_ (pow_pos Fintype.card_pos 5)
    calc _ = Fintype.card (K × R) * Fintype.card K ^ 7 := by ring
      _ ≤ _ := small

/-- **In numbers.** Bits; outside with the window 1029 bits (one record, one reader, 1024 bits of memory); after 1048576
ticks. Some store of 1120 bits: no plan does better than 1/2 + 1/128. Every store of 1022 bits: some plan reaches 0.998. -/
theorem in_numbers :
    (∃ c : ℕ → Fin (2 ^ 1119) → ZMod 2, ∀ (m0 : Fin (2 ^ 1024)) (x0 : Fin 1 → ZMod 2)
      (M : Insiders (ZMod 2) (Fin 1 ⊕ Fin 1) (Fin (2 ^ 1024))) (guess : Fin (2 ^ 1024) → ZMod 2 × ZMod 2),
      chance (stir c) M m0 x0 0 guess (2 ^ 20) ≤ 1 / 2 + 1 / 2 ^ 7) ∧
    (∀ (mix : ℕ → ZMod 2 × Fin (2 ^ 1021) → ZMod 2 × Fin (2 ^ 1021)) (x0 : Fin 1 → ZMod 2),
      ∃ (M : Insiders (ZMod 2) (Fin 1 ⊕ Fin 1) (Fin (2 ^ 1024))) (guess : Fin (2 ^ 1024) → ZMod 2 × ZMod 2),
        ∀ m0 : Fin (2 ^ 1024), 998 / 1000 ≤ chance mix M m0 x0 0 guess (2 ^ 20)) := by
  have two : Fintype.card (ZMod 2) = 2 := rfl
  have b := border (K := ZMod 2) (Mem := Fin (2 ^ 1024)) 1029 (by norm_num) (by
    rw [Fintype.card_prod, Fintype.card_prod, Fintype.card_fun, Fintype.card_prod, Fintype.card_sum, two,
      Fintype.card_fin, Fintype.card_fin, show (2 * 2) ^ (1 + 1) = 2 ^ 4 by norm_num, ← pow_add, ← pow_succ'])
  constructor
  · have h := b.1 (Fin (2 ^ 1119)) 1119 20 7 11 (Fintype.card_fin _) (by norm_num) (by norm_num)
    rw [two] at h
    exact_mod_cast h
  · intro mix x0
    have states : Fintype.card (ZMod 2 × Fin (2 ^ 1021)) = 2 ^ 1022 := by
      rw [Fintype.card_prod, two, Fintype.card_fin, ← pow_succ']
    obtain ⟨M, guess, h⟩ := b.2 (Fin (2 ^ 1021)) (by rw [states, two, ← pow_add]) mix x0 (2 ^ 19) (by positivity)
    refine ⟨M, guess, fun m0 => le_trans ?_ (h m0 (2 ^ 20) (by norm_num))⟩
    rw [states, Nat.log_pow (by norm_num)]
    norm_num
end Border

#print axioms Need.best_tick
#print axioms Falls.named_iff
#print axioms Falls.every_store_falls
#print axioms Falls.linear_store_falls
#print axioms Falls.control_blind
#print axioms Falls.control_used_up
#print axioms Border.border
#print axioms Border.in_numbers
