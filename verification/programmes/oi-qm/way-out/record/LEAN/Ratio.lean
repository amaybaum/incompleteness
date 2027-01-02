import KickBase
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

#print axioms Ratio.few_bad_tables
#print axioms Ratio.never_lumpy
#print axioms Ratio.next_table
#print axioms Ratio.good_tables
#print axioms Ratio.protection_ratio_one
#print axioms Ratio.ideal_limit
#print axioms Ratio.whole
#print axioms Ratio.whole_in_bits
#print axioms Ratio.control_no_stirring
