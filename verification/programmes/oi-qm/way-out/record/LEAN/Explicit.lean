import KickBase
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.FieldTheory.Finite.GaloisField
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

/-! ## Explicit store, core: Nisan's generator, with averages instead of bad shares -/
namespace Hash
open Finset

section Core
variable {E S : Type*} [Field E] [Fintype E] [DecidableEq E] [Fintype S] [DecidableEq S]

/-- the affine map with key `h = (a, b)` (`a = 0` allowed) -/
def hash (h : E × E) (z : E) : E := h.1 * z + h.2

omit [DecidableEq E] in
/-- two different places get independent, evenly spread values -/
theorem two_places (φ : E → ℚ) (z z' : E) (ne : z ≠ z') :
    ∑ h : E × E, φ (hash h z) * φ (hash h z') = (∑ u, φ u) ^ 2 := by
  have inj : Function.Injective fun h : E × E => (hash h z, hash h z') := by
    rintro ⟨a, b⟩ ⟨a', b'⟩ e
    simp only [hash, Prod.mk.injEq] at e
    have : (a - a') * (z - z') = 0 := by linear_combination e.1 - e.2
    rcases mul_eq_zero.1 this with h | h
    · have aa := sub_eq_zero.1 h; subst aa; rw [add_left_cancel e.1]
    · exact absurd (sub_eq_zero.1 h) ne
  have b : Function.Bijective fun h : E × E => (hash h z, hash h z') := Finite.injective_iff_bijective.1 inj
  rw [b.sum_comp (fun w : E × E => φ w.1 * φ w.2), Fintype.sum_prod_type, sq, Finset.sum_mul_sum]

omit [DecidableEq E] in
/-- one place gets evenly spread values -/
theorem one_place (φ : E → ℚ) (z : E) : ∑ h : E × E, φ (hash h z) = Fintype.card E * ∑ u, φ u := by
  rw [Fintype.sum_prod_type]
  simp only [hash]
  refine (Finset.sum_congr rfl fun a _ => Equiv.sum_comp (Equiv.addLeft (a * z)) φ).trans ?_
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

/-- **`hash_mix`.** For any sets `A`, `B`: the share of `z` in `A` with `a z + b` in `B` is the product of the two
shares, up to a second moment (mean over `a, b`) of at most `|A||B|/|E|³`, which is at most `1/|E|`. -/
theorem hash_mix (A B : Finset E) :
    ∑ h : E × E, (((A.filter fun z => hash h z ∈ B).card : ℚ) / Fintype.card E
      - (A.card : ℚ) / Fintype.card E * (B.card / Fintype.card E)) ^ 2 ≤ (A.card : ℚ) * B.card / Fintype.card E := by
  have M : (0 : ℚ) < Fintype.card E := by exact_mod_cast Fintype.card_pos
  obtain ⟨φ, hφ⟩ : ∃ φ : E → ℚ, φ = fun u => (if u ∈ B then 1 else 0) - (B.card : ℚ) / Fintype.card E := ⟨_, rfl⟩
  have s1 : ∑ u : E, (if u ∈ B then (1 : ℚ) else 0) = B.card := by simp
  have s0 : ∑ u, φ u = 0 := by
    rw [hφ, Finset.sum_sub_distrib, s1, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_div_cancel₀ _ M.ne', sub_self]
  have s2 : ∑ u, φ u ^ 2 ≤ B.card := by
    have e : ∑ u, φ u ^ 2 = ∑ u, φ u * (if u ∈ B then (1 : ℚ) else 0) - (B.card : ℚ) / Fintype.card E * ∑ u, φ u := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun u _ => by rw [hφ]; ring
    rw [e, s0, mul_zero, sub_zero, ← s1]
    refine Finset.sum_le_sum fun u _ => ?_
    have : 0 ≤ (B.card : ℚ) / Fintype.card E := by positivity
    rw [hφ]; dsimp only; split_ifs <;> linarith
  have x : ∀ h, ((A.filter fun z => hash h z ∈ B).card : ℚ) / Fintype.card E
      - (A.card : ℚ) / Fintype.card E * (B.card / Fintype.card E) = (∑ z ∈ A, φ (hash h z)) / Fintype.card E := by
    intro h
    rw [hφ, Finset.sum_sub_distrib, Finset.sum_boole, Finset.sum_const, nsmul_eq_mul]; ring
  simp only [x, div_pow]
  rw [← Finset.sum_div]
  have t : ∑ h : E × E, (∑ z ∈ A, φ (hash h z)) ^ 2 = A.card * (Fintype.card E * ∑ u, φ u ^ 2) := by
    simp only [sq, Finset.sum_mul_sum]
    rw [Finset.sum_comm]
    rw [Finset.sum_congr rfl fun z hz => (Finset.sum_comm.trans (Finset.sum_eq_single z
      (fun z' _ ne => by rw [two_places φ z z' ne.symm, s0]; norm_num) fun h => absurd hz h))]
    rw [Finset.sum_congr rfl fun z _ => one_place (fun u => φ u * φ u) z, Finset.sum_const, nsmul_eq_mul]
  rw [t, div_le_div_iff₀ (by positivity) M]
  have := mul_le_mul_of_nonneg_left s2 (by positivity : (0 : ℚ) ≤ A.card * Fintype.card E * Fintype.card E)
  nlinarith

/-- chance that `F` takes `p` to `q`, seed uniform -/
def mat (F : E → S → S) (p q : S) : ℚ := (univ.filter fun z => F z p = q).card / Fintype.card E

omit [DecidableEq E] [Fintype S] in
theorem mat_nonneg (F : E → S → S) (p q : S) : 0 ≤ mat F p q := by unfold mat; positivity

omit [DecidableEq E] in
theorem mat_sum (F : E → S → S) (p : S) : ∑ q, mat F p q = 1 := by
  have M : (Fintype.card E : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [mat]
  rw [← Finset.sum_div, ← Nat.cast_sum, ← Finset.card_eq_sum_card_fiberwise fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _),
    Finset.card_univ, div_self M]

/-- **One level.** First stretch reads `z`, second reads `a z + b`. On average over `(a, b)` the sum over `q` of the
differences to "both seeds fresh" is at most `δ`, if `|S|² ≤ δ² |E|`: only ONE factor `|S|`, for each start `p`. -/
theorem one_level (F G : E → S → S) (p : S) (δ : ℚ) (hδ : 0 ≤ δ) (big : (Fintype.card S : ℚ) ^ 2 ≤ δ ^ 2 * Fintype.card E) :
    ∑ h : E × E, ∑ q, |mat (fun z => G (hash h z) ∘ F z) p q - ∑ r, mat F p r * mat G r q|
      ≤ (Fintype.card E : ℚ) ^ 2 * δ := by
  have M : (0 : ℚ) < Fintype.card E := by exact_mod_cast Fintype.card_pos
  let A : S → Finset E := fun r => univ.filter fun z => F z p = r
  let B : S → S → Finset E := fun r q => univ.filter fun z => G z r = q
  let Y : (E × E) × (S × S) → ℚ := fun i =>
    (((A i.2.1).filter fun z => hash i.1 z ∈ B i.2.1 i.2.2).card : ℚ) / Fintype.card E
      - ((A i.2.1).card : ℚ) / Fintype.card E * ((B i.2.1 i.2.2).card / Fintype.card E)
  have split : ∀ h q, mat (fun z => G (hash h z) ∘ F z) p q - ∑ r, mat F p r * mat G r q = ∑ r, Y (h, r, q) := by
    intro h q
    have first : mat (fun z => G (hash h z) ∘ F z) p q
        = ∑ r, (((A r).filter fun z => hash h z ∈ B r q).card : ℚ) / Fintype.card E := by
      rw [mat, ← Finset.sum_div, ← Nat.cast_sum]
      congr 2
      rw [Finset.card_eq_sum_card_fiberwise (f := fun z => F z p) (t := univ) fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _)]
      refine Finset.sum_congr rfl fun r _ => ?_
      congr 1; ext z
      simp only [A, B, Finset.mem_filter, Finset.mem_univ, true_and, Function.comp_apply]
      constructor
      · rintro ⟨h1, h2⟩; exact ⟨h2, by rw [← h2]; exact h1⟩
      · rintro ⟨h1, h2⟩; exact ⟨by rw [h1]; exact h2, h1⟩
    simp only [Y]
    rw [Finset.sum_sub_distrib, ← first]; rfl
  have le : ∑ h : E × E, ∑ q, |mat (fun z => G (hash h z) ∘ F z) p q - ∑ r, mat F p r * mat G r q| ≤ ∑ i, |Y i| := by
    rw [Fintype.sum_prod_type (f := fun i => |Y i|)]
    refine Finset.sum_le_sum fun h _ => ?_
    rw [Fintype.sum_prod_type (f := fun i => |Y (h, i)|), Finset.sum_comm]
    refine Finset.sum_le_sum fun q _ => ?_
    rw [split]; exact Finset.abs_sum_le_sum_abs _ _
  have fibA : ∑ r, ((A r).card : ℚ) = Fintype.card E := by
    rw [← Nat.cast_sum, ← Finset.card_eq_sum_card_fiberwise fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _), Finset.card_univ]
  have fibB : ∀ r, ∑ q, ((B r q).card : ℚ) = Fintype.card E := fun r => by
    rw [← Nat.cast_sum, ← Finset.card_eq_sum_card_fiberwise fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _), Finset.card_univ]
  have sq2 : ∑ i, |Y i| ^ 2 ≤ Fintype.card E := by
    simp only [sq_abs]
    rw [Fintype.sum_prod_type, Finset.sum_comm]
    calc _ ≤ ∑ i : S × S, ((A i.1).card : ℚ) * (B i.1 i.2).card / Fintype.card E :=
          Finset.sum_le_sum fun i _ => hash_mix (A i.1) (B i.1 i.2)
      _ = Fintype.card E := by
          rw [← Finset.sum_div, Fintype.sum_prod_type]
          simp only [← Finset.mul_sum, fibB]
          rw [← Finset.sum_mul, fibA, mul_div_assoc, div_self M.ne', mul_one]
  have cs := sq_sum_le_card_mul_sum_sq (s := (univ : Finset ((E × E) × (S × S)))) (f := fun i => |Y i|)
  rw [Finset.card_univ] at cs
  simp only [Fintype.card_prod, Nat.cast_mul] at cs
  refine le.trans ?_
  refine le_of_sq_le_sq ?_ (by positivity)
  calc _ ≤ ((Fintype.card E : ℚ) * Fintype.card E * (Fintype.card S * Fintype.card S)) * Fintype.card E :=
        cs.trans (mul_le_mul_of_nonneg_left sq2 (by positivity))
    _ = (Fintype.card E : ℚ) ^ 3 * (Fintype.card S : ℚ) ^ 2 := by ring
    _ ≤ (Fintype.card E : ℚ) ^ 3 * (δ ^ 2 * Fintype.card E) := mul_le_mul_of_nonneg_left big (by positivity)
    _ = _ := by ring

/-- the last key among `j + 1` summed first -/
theorem sum_last {X : Type*} [Fintype X] (j : ℕ) (φ : (Fin j → X) → X → ℚ) :
    ∑ h : Fin (j + 1) → X, φ (Fin.init h) (h (Fin.last j)) = ∑ h, ∑ x, φ h x := by
  rw [← Equiv.sum_comp (Fin.snocEquiv fun _ : Fin (j + 1) => X), Fintype.sum_prod_type, Finset.sum_comm]
  refine Finset.sum_congr rfl fun h _ => Finset.sum_congr rfl fun x _ => ?_
  have e : (Fin.snocEquiv fun _ : Fin (j + 1) => X) (x, h) = (Fin.snoc h x : Fin (j + 1) → X) := rfl
  rw [e, Fin.init_snoc, Fin.snoc_last]

/-- a stretch of `2^j` blocks from block `n` on, seed `z`; block `i` acts by `f i` -/
def stretch (f : ℕ → E → S → S) : (j : ℕ) → (Fin j → E × E) → ℕ → E → S → S
  | 0, _, n, z => f n z
  | j + 1, h, n, z => stretch f j (Fin.init h) (n + 2 ^ j) (hash (h (Fin.last j)) z) ∘ stretch f j (Fin.init h) n z

/-- the same with a fresh seed for every block -/
def free (f : ℕ → E → S → S) : ℕ → ℕ → S → S → ℚ
  | 0, n => mat (f n)
  | j + 1, n => fun p q => ∑ r, free f j n p r * free f j (n + 2 ^ j) r q

omit [DecidableEq E] in
theorem free_nonneg (f : ℕ → E → S → S) (j : ℕ) : ∀ n p q, 0 ≤ free f j n p q := by
  induction j with
  | zero => intro n p q; exact mat_nonneg _ _ _
  | succ j ih => intro n p q; exact Finset.sum_nonneg fun r _ => mul_nonneg (ih _ _ _) (ih _ _ _)

omit [DecidableEq E] in
theorem free_sum (f : ℕ → E → S → S) (j : ℕ) : ∀ n p, ∑ q, free f j n p q = 1 := by
  induction j with
  | zero => intro n p; exact mat_sum _ _
  | succ j ih =>
    intro n p
    simp only [free]
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, ih, mul_one]

/-- **All levels.** For ANY family `f` of maps and every start `p`: averaged over the keys of the `j` levels, the
difference to fresh seeds is at most `(2^j - 1) δ`, if `|S|² ≤ δ² |E|`. -/
theorem all_levels (f : ℕ → E → S → S) (δ : ℚ) (hδ : 0 ≤ δ) (big : (Fintype.card S : ℚ) ^ 2 ≤ δ ^ 2 * Fintype.card E)
    (j : ℕ) : ∀ n p, ∑ h : Fin j → E × E, ∑ q, |mat (stretch f j h n) p q - free f j n p q|
      ≤ ((Fintype.card E : ℚ) ^ 2) ^ j * ((2 ^ j - 1) * δ) := by
  induction j with
  | zero => intro n p; simp [stretch, free]
  | succ j ih =>
    intro n p
    have s := sum_last (X := E × E) j fun h x =>
      ∑ q, |mat (fun z => stretch f j h (n + 2 ^ j) (hash x z) ∘ stretch f j h n z) p q - free f (j + 1) n p q|
    refine (le_of_eq s).trans ?_
    have M : (0 : ℚ) < Fintype.card E := by exact_mod_cast Fintype.card_pos
    have each : ∀ h : Fin j → E × E, ∑ x : E × E,
        ∑ q, |mat (fun z => stretch f j h (n + 2 ^ j) (hash x z) ∘ stretch f j h n z) p q - free f (j + 1) n p q|
        ≤ (Fintype.card E : ℚ) ^ 2 * δ + (Fintype.card E : ℚ) ^ 2 *
          (∑ q, |mat (stretch f j h n) p q - free f j n p q|
            + ∑ r, free f j n p r * ∑ q, |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q|) := by
      intro h
      have two : ∑ q, |∑ r, mat (stretch f j h n) p r * mat (stretch f j h (n + 2 ^ j)) r q - free f (j + 1) n p q|
          ≤ ∑ q, |mat (stretch f j h n) p q - free f j n p q|
            + ∑ r, free f j n p r * ∑ q, |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q| := by
        calc _ ≤ ∑ q, ∑ r, (|mat (stretch f j h n) p r - free f j n p r| * mat (stretch f j h (n + 2 ^ j)) r q
                + free f j n p r * |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q|) := by
              refine Finset.sum_le_sum fun q _ => ?_
              rw [free, ← Finset.sum_sub_distrib]
              refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun r _ => ?_)
              rw [show mat (stretch f j h n) p r * mat (stretch f j h (n + 2 ^ j)) r q
                  - free f j n p r * free f j (n + 2 ^ j) r q
                  = (mat (stretch f j h n) p r - free f j n p r) * mat (stretch f j h (n + 2 ^ j)) r q
                  + free f j n p r * (mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q) by ring]
              refine (abs_add_le _ _).trans (le_of_eq ?_)
              rw [abs_mul, abs_mul, abs_of_nonneg (mat_nonneg _ _ _), abs_of_nonneg (free_nonneg _ _ _ _ _)]
          _ = _ := by
              rw [Finset.sum_comm]
              simp only [Finset.sum_add_distrib, ← Finset.mul_sum, mat_sum, mul_one]
      calc _ ≤ ∑ x : E × E, (∑ q, |mat (fun z => stretch f j h (n + 2 ^ j) (hash x z) ∘ stretch f j h n z) p q
                - ∑ r, mat (stretch f j h n) p r * mat (stretch f j h (n + 2 ^ j)) r q|
              + ∑ q, |∑ r, mat (stretch f j h n) p r * mat (stretch f j h (n + 2 ^ j)) r q - free f (j + 1) n p q|) := by
            refine Finset.sum_le_sum fun x _ => ?_
            rw [← Finset.sum_add_distrib]
            exact Finset.sum_le_sum fun q _ => abs_sub_le _ _ _
        _ ≤ _ := by
            rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, Fintype.card_prod, Nat.cast_mul, ← sq]
            exact add_le_add (one_level _ _ p δ hδ big) (mul_le_mul_of_nonneg_left two (by positivity))
    refine (Finset.sum_le_sum fun h _ => each h).trans ?_
    have comm : ∑ h : Fin j → E × E, ∑ r, free f j n p r *
          ∑ q, |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q|
        = ∑ r, free f j n p r * ∑ h : Fin j → E × E,
          ∑ q, |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q| := by
      rw [Finset.sum_comm]; simp only [← Finset.mul_sum]
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Finset.mul_sum, Finset.sum_add_distrib,
      comm]
    have c : ((Fintype.card (Fin j → E × E) : ℕ) : ℚ) = ((Fintype.card E : ℚ) ^ 2) ^ j := by
      rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_prod]; push_cast; ring
    have second : ∑ r, free f j n p r * ∑ h : Fin j → E × E,
        ∑ q, |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q|
        ≤ ((Fintype.card E : ℚ) ^ 2) ^ j * ((2 ^ j - 1) * δ) := by
      refine (Finset.sum_le_sum fun r _ => mul_le_mul_of_nonneg_left (ih (n + 2 ^ j) r) (free_nonneg _ _ _ _ _)).trans ?_
      rw [← Finset.sum_mul, free_sum, one_mul]
    rw [c]
    have := mul_le_mul_of_nonneg_left (add_le_add (ih n p) second) (by positivity : (0 : ℚ) ≤ (Fintype.card E : ℚ) ^ 2)
    refine (add_le_add_right this _).trans (le_of_eq ?_)
    ring

end Core
end Hash

/-! ## The store that runs the generator -/
namespace Explicit
open Finset Frame Hash

section Walk
variable {S : Type*}
/-- `F 0`, then `F 1`, ..., then `F (t-1)`, started in `p` -/
def go (F : ℕ → S → S) (p : S) : ℕ → S
  | 0 => p
  | t + 1 => F t (go F p t)

theorem go_add (F : ℕ → S → S) (p : S) (a b : ℕ) : go F p (a + b) = go (fun i => F (a + i)) (go F p a) b := by
  induction b with
  | zero => rfl
  | succ b ih => rw [← add_assoc, go, go, ih]

theorem go_congr (F F' : ℕ → S → S) (p : S) (t : ℕ) (h : ∀ i < t, F i = F' i) : go F p t = go F' p t := by
  induction t with
  | zero => rfl
  | succ t ih => rw [go, go, ih fun i hi => h i (by omega), h t (by omega)]
end Walk

section Blocks
variable {E S : Type*} [Field E]

/-- **Block number `i < 2^j` of the generator**: seed `z`, `j` affine maps; the top binary digit of `i` says whether the
last map is used, and so on down. -/
def block : (j : ℕ) → (Fin j → E × E) → ℕ → E → E
  | 0, _, _, z => z
  | j + 1, h, i, z => if i < 2 ^ j then block j (Fin.init h) i z
      else block j (Fin.init h) (i - 2 ^ j) (hash (h (Fin.last j)) z)

theorem stretch_go (f : ℕ → E → S → S) (j : ℕ) : ∀ (h : Fin j → E × E) (n : ℕ) (z : E) (p : S),
    stretch f j h n z p = go (fun i => f (n + i) (block j h i z)) p (2 ^ j) := by
  induction j with
  | zero => intro h n z p; rfl
  | succ j ih =>
    intro h n z p
    rw [pow_succ, mul_two, go_add]
    simp only [stretch, Function.comp_apply, ih]
    rw [go_congr (fun i => f (n + i) (block (j + 1) h i z)) (fun i => f (n + i) (block j (Fin.init h) i z)) p _
      fun i hi => by simp only [block, if_pos hi]]
    refine go_congr _ _ _ _ fun i _ => ?_
    have : ¬ 2 ^ j + i < 2 ^ j := by omega
    simp only [block, if_neg this, Nat.add_sub_cancel_left, add_assoc]
end Blocks

section Chain
variable {E S : Type*} [Field E] [Fintype E] [Fintype S] [DecidableEq S]

/-- chances after `t` blocks with fresh seeds, from block `n` on, start `p` -/
def ch (f : ℕ → E → S → S) (n : ℕ) (p : S) : ℕ → S → ℚ
  | 0 => fun q => if p = q then 1 else 0
  | t + 1 => fun q => ∑ r, ch f n p t r * mat (f (n + t)) r q

omit [Field E] in
theorem ch_add (f : ℕ → E → S → S) (n : ℕ) (p : S) (a b : ℕ) (q : S) :
    ch f n p (a + b) q = ∑ r, ch f n p a r * ch f (n + a) r b q := by
  induction b generalizing q with
  | zero => simp [ch]
  | succ b ih =>
    rw [← add_assoc]
    simp only [ch, ih, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun r' _ => ?_
    rw [add_assoc, mul_assoc]

omit [Field E] in
theorem free_ch (f : ℕ → E → S → S) (j : ℕ) : ∀ n p q, free f j n p q = ch f n p (2 ^ j) q := by
  induction j with
  | zero => intro n p q; simp [free, ch]
  | succ j ih => intro n p q; rw [pow_succ, mul_two, ch_add]; simp only [free, ih]
end Chain

section Store
variable {E W R A : Type*} [Field E] [Fintype E] [DecidableEq E] [AddCommGroup W] [Fintype W] [Fintype R] [Fintype A]
  [DecidableEq W] [DecidableEq A]

/-- the hidden key: one seed and `k` pairs `(a, b)`, all in the field `E` -/
abbrev Key (E : Type*) (k : ℕ) := E × (Fin k → E × E)

/-- **The rule of the store, written out.** At tick `t` the window gets the first part of block number `t` added.
(`split`: any way to write an element of `E` as a window digit and a rest.) -/
def rule (split : E ≃ W × R) (k : ℕ) (t : ℕ) (u : Key E k) : W := (split (block k u.2 t u.1)).1

/-- one tick up to time `T`, then nothing: what a block does to window and outside -/
def act (split : E ≃ W × R) (P : ℕ → W × A → W × A) (T : ℕ) (i : ℕ) (e : E) (v : W × A) : W × A :=
  if i < T then P i (v.1 + (split e).1, v.2) else v

omit [Fintype E] [DecidableEq E] [Fintype W] [Fintype R] [Fintype A] [DecidableEq W] [DecidableEq A] in
theorem real_go (split : E ≃ W × R) (k : ℕ) (P : ℕ → W × A → W × A) (T : ℕ) (a0 : A) (w0 : W) (u : Key E k) :
    ∀ t ≤ T, ((real (Ratio.stir (rule split k)) P a0 (w0, u) t).1.1, (real (Ratio.stir (rule split k)) P a0 (w0, u) t).2)
      = go (fun i => act split P T i (block k u.2 i u.1)) (w0, a0) t := by
  intro t
  induction t with
  | zero => intro _; rfl
  | succ t ih =>
    intro ht
    have k0 := Ratio.key_kept (rule split k) P a0 (w0, u) t
    rw [go, ← ih (by omega)]
    simp only [real, Ratio.stir, act, if_pos (show t < T by omega), k0, rule]

omit [Fintype E] [DecidableEq E] [Fintype W] [Fintype R] [Fintype A] [DecidableEq W] [DecidableEq A] [Field E] in
theorem go_stop (split : E ≃ W × R) (P : ℕ → W × A → W × A) (T : ℕ) (g : ℕ → E) (p : W × A) (d : ℕ) :
    go (fun i => act split P T i (g i)) p (T + d) = go (fun i => act split P T i (g i)) p T := by
  induction d with
  | zero => rfl
  | succ d ih => rw [← add_assoc, go, ih, act, if_neg (by omega)]

omit [DecidableEq E] [AddCommGroup W] [Fintype R] [Fintype A] [Field E] in
theorem marg (F : E → W × A → W × A) (p : W × A) (a : A) :
    ∑ w, mat F p (w, a) = ((univ.filter fun z => (F z p).2 = a).card : ℚ) / Fintype.card E := by
  simp only [mat]
  rw [← Finset.sum_div, ← Nat.cast_sum]
  congr 2
  rw [Finset.card_eq_sum_card_fiberwise (f := fun z => (F z p).1) (t := univ) fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _)]
  refine Finset.sum_congr rfl fun w _ => ?_
  congr 1; ext z
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Prod.ext_iff]; tauto

omit [DecidableEq E] in
/-- a fresh block gives a fresh window -/
theorem step_fresh [Nonempty W] [Nonempty R] (split : E ≃ W × R) (P : ℕ → W × A → W × A) (T t : ℕ) (ht : t < T) (r : W × A) (a : A) :
    ∑ w, mat (act split P T t) r (w, a) = ((univ.filter fun w => (P t (w, r.2)).2 = a).card : ℚ) / Fintype.card W := by
  have W0 : (Fintype.card W : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have R0 : (Fintype.card R : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have ce : (Fintype.card E : ℚ) = Fintype.card W * Fintype.card R := by
    rw [Fintype.card_congr split, Fintype.card_prod]; push_cast; rfl
  rw [marg]
  simp only [act, if_pos ht]
  have c : ((univ.filter fun z : E => (P t (r.1 + (split z).1, r.2)).2 = a).card : ℚ)
      = Fintype.card R * (univ.filter fun w => (P t (w, r.2)).2 = a).card := by
    rw [← Finset.sum_boole, ← Finset.sum_boole]
    rw [Equiv.sum_comp split fun y : W × R => if (P t (r.1 + y.1, r.2)).2 = a then (1 : ℚ) else 0, Fintype.sum_prod_type]
    rw [Finset.sum_comm]
    refine (Finset.sum_congr rfl fun y _ =>
      Equiv.sum_comp (Equiv.addLeft r.1) fun w => if (P t (w, r.2)).2 = a then (1 : ℚ) else 0).trans ?_
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [c, ce]; field_simp

omit [DecidableEq E] in
/-- fresh blocks give the ideal world -/
theorem ideal_ch [Nonempty W] [Nonempty R] (split : E ≃ W × R) (P : ℕ → W × A → W × A) (T : ℕ) (a0 : A) (w0 : W) :
    ∀ t ≤ T, ∀ a, ∑ w, ch (act split P T) 0 (w0, a0) t (w, a) = ideal P a0 t a := by
  intro t
  induction t with
  | zero =>
    intro _ a
    simp only [ch, ideal, Prod.mk.injEq]
    by_cases h : a = a0
    · subst h; simp
    · simp [h, Ne.symm h]
  | succ t ih =>
    intro ht a
    have ih := ih (by omega)
    simp only [ch, zero_add]
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, step_fresh split P T t (by omega)]
    rw [Fintype.sum_prod_type, Finset.sum_comm]
    simp only [← Finset.sum_mul, ih]
    rw [ideal, push, Finset.sum_filter, Fintype.sum_prod_type, Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => ?_
    simp only [fresh]
    rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]; ring

omit [DecidableEq E] [Fintype R] in
theorem ch_stop (split : E ≃ W × R) (P : ℕ → W × A → W × A) (T : ℕ) (p : W × A) (d : ℕ) :
    ch (act split P T) 0 p (T + d) = ch (act split P T) 0 p T := by
  have M : (Fintype.card E : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [← add_assoc]; funext q
    have m : ∀ r, mat (act split P T (0 + (T + d))) r q = if r = q then 1 else 0 := by
      intro r
      simp only [mat, act, if_neg (show ¬ 0 + (T + d) < T by omega)]
      by_cases h : r = q <;> simp [h, M]
    simp only [ch, m, ih]; simp

/-- **An explicit store protects.** Key: `2k + 1` elements of the field `E`, uniform, hidden, never changed. Rule: `rule`,
the same formula for every tick, no table. If `V² 4^k ≤ ε² |E|`, `V = |W||A|`, then for EVERY plan (any maps, erasing
allowed, made knowing the rule), EVERY start of the outside and EVERY tick up to `2^k` the outside differs from the
world of ever fresh windows by at most `ε`. -/
theorem explicit_store [Nonempty W] [Nonempty R] (split : E ≃ W × R) (k : ℕ) (ε : ℚ) (hε : 0 ≤ ε)
    (big : (Fintype.card (W × A) : ℚ) ^ 2 * 4 ^ k ≤ ε ^ 2 * Fintype.card E)
    (P : ℕ → W × A → W × A) (a0 : A) (T : ℕ) (hT : T ≤ 2 ^ k) :
    ∑ a, |out (Ratio.stir (rule split k)) P a0 T a - ideal P a0 T a| ≤ ε := by
  have M : (0 : ℚ) < Fintype.card E := by exact_mod_cast Fintype.card_pos
  have W0 : (0 : ℚ) < Fintype.card W := by exact_mod_cast Fintype.card_pos
  have H0 : (0 : ℚ) < Fintype.card (Fin k → E × E) := by exact_mod_cast Fintype.card_pos
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hT
  let f := act split P T
  let F : (Fin k → E × E) → E → W × A → W × A := fun h => stretch f k h 0
  have p2 : ((2 : ℚ) ^ k) ^ 2 = 4 ^ k := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
  have lev : ∀ w0, ∑ h : Fin k → E × E, ∑ q, |mat (F h) (w0, a0) q - free f k 0 (w0, a0) q|
      ≤ Fintype.card (Fin k → E × E) * ε := by
    intro w0
    refine (all_levels f (ε / 2 ^ k) (by positivity) ?_ k 0 (w0, a0)).trans ?_
    · rw [div_pow, p2, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]; exact big
    · have c : ((Fintype.card (Fin k → E × E) : ℕ) : ℚ) = ((Fintype.card E : ℚ) ^ 2) ^ k := by
        rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_prod]; push_cast; ring
      rw [c]
      refine mul_le_mul_of_nonneg_left ?_ (by positivity)
      have : (0 : ℚ) < 2 ^ k := by positivity
      rw [mul_div_assoc', div_le_iff₀ this]; nlinarith
  have fin_ : ∀ w0 h x, (real (Ratio.stir (rule split k)) P a0 (w0, (x, h)) T).2 = (F h x (w0, a0)).2 := by
    intro w0 h x
    have g := real_go split k P T a0 w0 (x, h) T le_rfl
    simp only [F, stretch_go, f, zero_add]
    rw [hd, go_stop split P T (fun i => block k h i x), ← g]
  have o : ∀ a, out (Ratio.stir (rule split k)) P a0 T a
      = (∑ w0 : W, ∑ h : Fin k → E × E, ∑ w, mat (F h) (w0, a0) (w, a))
        / (Fintype.card W * Fintype.card (Fin k → E × E)) := by
    intro a
    have cnt : ∑ s : W × Key E k, (if (real (Ratio.stir (rule split k)) P a0 s T).2 = a then (1 : ℚ) else 0)
        = ∑ w0 : W, ∑ h : Fin k → E × E, ((univ.filter fun z => (F h z (w0, a0)).2 = a).card : ℚ) := by
      rw [Fintype.sum_prod_type]
      refine Finset.sum_congr rfl fun w0 _ => ?_
      rw [Fintype.sum_prod_type, Finset.sum_comm]
      refine Finset.sum_congr rfl fun h _ => ?_
      simp only [fin_]
      exact Finset.sum_boole _ _
    simp only [marg, ← Finset.sum_div]
    rw [out, ← Finset.sum_boole, cnt, div_div, Fintype.card_prod, Fintype.card_prod]
    congr 1; push_cast; ring
  have i : ∀ a, ideal P a0 T a = (∑ w0 : W, ∑ h : Fin k → E × E, ∑ w, free f k 0 (w0, a0) (w, a))
        / (Fintype.card W * Fintype.card (Fin k → E × E)) := by
    intro a
    have : ∀ w0 : W, ∑ w, free f k 0 (w0, a0) (w, a) = ideal P a0 T a := fun w0 => by
      simp only [free_ch, hd, f, ch_stop]; exact ideal_ch split P T a0 w0 T le_rfl a
    simp only [this, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    rw [← mul_assoc, mul_div_cancel_left₀ _ (by positivity)]
  have b : ∀ a, |out (Ratio.stir (rule split k)) P a0 T a - ideal P a0 T a|
      ≤ (∑ w0 : W, ∑ h : Fin k → E × E, ∑ w, |mat (F h) (w0, a0) (w, a) - free f k 0 (w0, a0) (w, a)|)
        / (Fintype.card W * Fintype.card (Fin k → E × E)) := by
    intro a
    rw [o, i, ← sub_div, abs_div, abs_of_pos (mul_pos W0 H0)]
    refine div_le_div_of_nonneg_right ?_ (mul_pos W0 H0).le
    simp only [← Finset.sum_sub_distrib]
    exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun w0 _ => (Finset.abs_sum_le_sum_abs _ _).trans
      (Finset.sum_le_sum fun h _ => Finset.abs_sum_le_sum_abs _ _))
  refine (Finset.sum_le_sum fun a _ => b a).trans ?_
  rw [← Finset.sum_div, div_le_iff₀ (mul_pos W0 H0), Finset.sum_comm]
  calc _ = ∑ w0 : W, ∑ h : Fin k → E × E, ∑ q, |mat (F h) (w0, a0) q - free f k 0 (w0, a0) q| := by
        refine Finset.sum_congr rfl fun w0 _ => ?_
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun h _ => ?_
        rw [Fintype.sum_prod_type, Finset.sum_comm]
    _ ≤ ∑ _w0 : W, (Fintype.card (Fin k → E × E) * ε) := Finset.sum_le_sum fun w0 _ => lev w0
    _ = _ := by rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; ring

end Store
end Explicit

/-! ## The explicit store and KICK -/
namespace Explicit
open Finset Frame Ratio

section Join
variable {K N H Mem E R : Type*} [Field K] [Fintype K] [DecidableEq K] [Fintype N] [DecidableEq N] [Fintype H]
  [DecidableEq H] [Fintype Mem] [DecidableEq Mem] [Field E] [Fintype E] [DecidableEq E] [Fintype R] [Nonempty R]

/-- **The explicit store keeps KICK's limit.** Window: one digit of `K` (`q` elements); key: `2k + 1` elements of `E`. If
`V² 4^k ≤ ε² |E|` (`V`: states of window, cells and memory), then for every plan with KICK's contacts and a memory of
fixed size (forgetting allowed, rule known), at every tick `T ≤ 2^k`, any guess from the memory names all `n`
records with chance at most `q^(-n) + ε`. -/
theorem whole_explicit (split : E ≃ K × R) (k : ℕ) (ε : ℚ) (hε : 0 ≤ ε)
    (big : (Fintype.card (K × (((N ⊕ H) → K × K) × Mem)) : ℚ) ^ 2 * 4 ^ k ≤ ε ^ 2 * Fintype.card E)
    (T : ℕ) (hT : T ≤ 2 ^ k) (m0 : Mem) (x0 : H → K) (M : Insiders K (N ⊕ H) Mem) (guess : Mem → N → K × K) :
    (∑ u : (N → K × K) × (H → K),
      ∑ a ∈ univ.filter fun a => guess a.2 = u.1, out (stir (rule split k)) (tick M) (begin_ m0 x0 u) T a)
      / Fintype.card ((N → K × K) × (H → K)) ≤ 1 / (Fintype.card K : ℚ) ^ Fintype.card N + ε := by
  have uc : (0 : ℚ) < Fintype.card ((N → K × K) × (H → K)) := by exact_mod_cast Fintype.card_pos
  have lim := ideal_limit (T := T) m0 x0 M guess
  have ev : ∀ u : (N → K × K) × (H → K),
      ∑ a ∈ univ.filter fun a => guess a.2 = u.1, out (stir (rule split k)) (tick M) (begin_ m0 x0 u) T a
      ≤ ∑ a ∈ univ.filter fun a => guess a.2 = u.1, ideal (tick M) (begin_ m0 x0 u) T a + ε := by
    intro u
    have h := explicit_store split k ε hε big (tick M) (begin_ m0 x0 u) T hT
    have : ∑ a ∈ univ.filter fun a => guess a.2 = u.1,
        (out (stir (rule split k)) (tick M) (begin_ m0 x0 u) T a - ideal (tick M) (begin_ m0 x0 u) T a)
        ≤ ∑ a, |out (stir (rule split k)) (tick M) (begin_ m0 x0 u) T a - ideal (tick M) (begin_ m0 x0 u) T a| :=
      (Finset.sum_le_sum fun a _ => le_abs_self _).trans
        (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun _ _ _ => abs_nonneg _)
    rw [Finset.sum_sub_distrib] at this
    linarith
  have all := Finset.sum_le_sum fun u (_ : u ∈ (univ : Finset ((N → K × K) × (H → K)))) => ev u
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at all
  rw [div_le_iff₀ uc] at lim ⊢
  linarith

/-- **In bits**: window, cells and memory `m` bits, `2^k` ticks, error `2^-e`: a field with `2^M` elements,
`M ≥ 2 m + 2 k + 2 e`, is enough. Hidden: `(2 k + 1) M` bits and the window. -/
theorem whole_explicit_bits (split : E ≃ K × R) (k m e M' : ℕ)
    (outside : Fintype.card (K × (((N ⊕ H) → K × K) × Mem)) = 2 ^ m) (field : Fintype.card E = 2 ^ M')
    (enough : 2 * m + 2 * k + 2 * e ≤ M')
    (T : ℕ) (hT : T ≤ 2 ^ k) (m0 : Mem) (x0 : H → K) (M : Insiders K (N ⊕ H) Mem) (guess : Mem → N → K × K) :
    (∑ u : (N → K × K) × (H → K),
      ∑ a ∈ univ.filter fun a => guess a.2 = u.1, out (stir (rule split k)) (tick M) (begin_ m0 x0 u) T a)
      / Fintype.card ((N → K × K) × (H → K)) ≤ 1 / (Fintype.card K : ℚ) ^ Fintype.card N + 1 / 2 ^ e := by
  refine whole_explicit split k (1 / 2 ^ e) (by positivity) ?_ T hT m0 x0 M guess
  rw [outside, field]
  push_cast
  rw [div_pow, one_pow, div_mul_eq_mul_div, one_mul, le_div_iff₀ (by positivity)]
  calc _ = (2 : ℚ) ^ (2 * m + 2 * k + 2 * e) := by
        rw [show (4 : ℚ) ^ k = 2 ^ (2 * k) by rw [pow_mul]; norm_num]; ring
    _ ≤ _ := pow_le_pow_right₀ one_le_two enough
end Join

/-- fields of every size `2^M` exist, and their elements can be written as one bit and a rest -/
theorem exists_for_all_sizes (M : ℕ) (hM : 1 ≤ M) : ∃ (E : Type) (_ : Field E) (_ : Fintype E),
    Fintype.card E = 2 ^ M ∧ Nonempty (E ≃ ZMod 2 × Fin (2 ^ (M - 1))) := by
  have c := GaloisField.card 2 M (by omega)
  have : Finite (GaloisField 2 M) := Nat.finite_of_card_ne_zero (by rw [c]; positivity)
  have : Fintype (GaloisField 2 M) := Fintype.ofFinite _
  rw [Nat.card_eq_fintype_card] at c
  refine ⟨GaloisField 2 M, inferInstance, this, c, ⟨Fintype.equivOfCardEq ?_⟩⟩
  rw [c, Fintype.card_prod, ZMod.card, Fintype.card_fin, ← pow_succ']
  congr 1; omega

end Explicit

#print axioms Hash.hash_mix
#print axioms Hash.one_level
#print axioms Hash.all_levels
#print axioms Explicit.explicit_store
#print axioms Explicit.whole_explicit
#print axioms Explicit.whole_explicit_bits
#print axioms Explicit.exists_for_all_sizes
