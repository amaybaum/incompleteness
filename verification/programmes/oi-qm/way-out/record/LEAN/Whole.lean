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

/-! # Good stirrings exist (section 2 on), and the frame of BUILD's Theorem A (section 1, word for word N8/LEAN/Frame.lean)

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


/-! ## 2. A random one-to-one map is at least as even as independent draws -/
namespace Stir
open Finset Frame

section Draws
variable {X : Type*} [Fintype X] [DecidableEq X]

/-- exchanging the names `x`, `y` before the map only renames the maps -/
theorem renamed (g : Equiv.Perm X → ℝ) (x y : X) : ∑ π, g (π * Equiv.swap x y) = ∑ π, g π :=
  Equiv.sum_comp (Equiv.mulRight (Equiv.swap x y)) g

/-- one more place in the product: at most the mean value as a factor -/
theorem one_more (f : X → ℝ) (hf : ∀ x, 0 ≤ f x) (F : Finset X) (x : X) (hx : x ∉ F) :
    Fintype.card X * ∑ π : Equiv.Perm X, f (π x) * ∏ z ∈ F, f (π z)
      ≤ (∑ z, f z) * ∑ π : Equiv.Perm X, ∏ z ∈ F, f (π z) := by
  have key : ∀ y, ∑ π : Equiv.Perm X, f (π x) * ∏ z ∈ F, f (π z)
      ≤ ∑ π : Equiv.Perm X, f (π y) * ∏ z ∈ F, f (π z) := by
    intro y
    by_cases hy : y ∈ F
    · have e : ∀ π : Equiv.Perm X, ∏ z ∈ F, f (π z) = f (π y) * ∏ z ∈ F.erase y, f (π z) :=
        fun π => (Finset.mul_prod_erase F (fun z => f (π z)) hy).symm
      have s := renamed (fun π => f (π y) ^ 2 * ∏ z ∈ F.erase y, f (π z)) x y
      have s' : ∑ π : Equiv.Perm X, f (π x) ^ 2 * ∏ z ∈ F.erase y, f (π z)
          = ∑ π : Equiv.Perm X, f (π y) ^ 2 * ∏ z ∈ F.erase y, f (π z) := by
        rw [← s]
        refine Finset.sum_congr rfl fun π _ => ?_
        have h2 : ∏ z ∈ F.erase y, f ((π * Equiv.swap x y) z) = ∏ z ∈ F.erase y, f (π z) := by
          refine Finset.prod_congr rfl fun z hz => ?_
          rw [Equiv.Perm.mul_apply, Equiv.swap_apply_of_ne_of_ne
            (fun h => hx (by rw [← h]; exact Finset.mem_of_mem_erase hz)) (Finset.ne_of_mem_erase hz)]
        rw [h2, Equiv.Perm.mul_apply, Equiv.swap_apply_right]
      have amgm : ∑ π : Equiv.Perm X, 2 * (f (π x) * ∏ z ∈ F, f (π z))
          ≤ ∑ π : Equiv.Perm X, (f (π x) ^ 2 * ∏ z ∈ F.erase y, f (π z)
            + f (π y) ^ 2 * ∏ z ∈ F.erase y, f (π z)) := by
        refine Finset.sum_le_sum fun π _ => ?_
        have p : 0 ≤ ∏ z ∈ F.erase y, f (π z) := Finset.prod_nonneg fun z _ => hf _
        rw [e]
        nlinarith [mul_nonneg (sq_nonneg (f (π x) - f (π y))) p]
      rw [Finset.sum_add_distrib, s', ← Finset.mul_sum] at amgm
      have t : ∑ π : Equiv.Perm X, f (π y) * ∏ z ∈ F, f (π z)
          = ∑ π : Equiv.Perm X, f (π y) ^ 2 * ∏ z ∈ F.erase y, f (π z) :=
        Finset.sum_congr rfl fun π _ => by rw [e]; ring
      rw [t]; linarith
    · refine le_of_eq ?_
      rw [← renamed (fun π => f (π y) * ∏ z ∈ F, f (π z)) x y]
      refine Finset.sum_congr rfl fun π _ => ?_
      have h2 : ∏ z ∈ F, f ((π * Equiv.swap x y) z) = ∏ z ∈ F, f (π z) := by
        refine Finset.prod_congr rfl fun z hz => ?_
        rw [Equiv.Perm.mul_apply, Equiv.swap_apply_of_ne_of_ne (fun h => hx (by rw [← h]; exact hz)) (fun h => hy (by rw [← h]; exact hz))]
      rw [h2, Equiv.Perm.mul_apply, Equiv.swap_apply_right]
  have := Finset.sum_le_sum fun y (_ : y ∈ (univ : Finset X)) => key y
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, Finset.sum_comm] at this
  refine this.trans (le_of_eq ?_)
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun π _ => ?_
  rw [← Finset.sum_mul, Equiv.sum_comp π f]

/-- **Drawing without putting back is no lumpier than drawing with putting back** (all maps one-to-one, any
`f ≥ 0`): the mean of the product over `F` is at most (mean of `f`)^|F|. -/
theorem products (f : X → ℝ) (hf : ∀ x, 0 ≤ f x) (m : ℝ) (hm : ∑ z, f z ≤ Fintype.card X * m) (F : Finset X) :
    ∑ π : Equiv.Perm X, ∏ z ∈ F, f (π z) ≤ Fintype.card (Equiv.Perm X) * m ^ F.card := by
  induction F using Finset.induction_on with
  | empty => simp
  | insert x F hx ih =>
    have c : (0 : ℝ) < Fintype.card X := by exact_mod_cast Fintype.card_pos_iff.2 ⟨x⟩
    have m0 : 0 ≤ m := by
      have := (Finset.sum_nonneg fun z _ => hf z).trans hm
      exact nonneg_of_mul_nonneg_right this c
    simp only [Finset.prod_insert hx]
    rw [Finset.card_insert_of_notMem hx]
    refine le_of_mul_le_mul_left ?_ c
    calc _ ≤ (∑ z, f z) * ∑ π : Equiv.Perm X, ∏ z ∈ F, f (π z) := one_more f hf F x hx
      _ ≤ (Fintype.card X * m) * (Fintype.card (Equiv.Perm X) * m ^ F.card) :=
          mul_le_mul hm ih (Finset.sum_nonneg fun π _ => Finset.prod_nonneg fun z _ => hf _)
            (mul_nonneg c.le m0)
      _ = _ := by ring

/-- **Hoeffding's count for one-to-one maps.** `c`: numbers between -1 and 1 with sum 0. Of all one-to-one maps
`π` at most the share `exp(-y²/(2|X|))` has `∑ over F of c(π x) ≥ y`. -/
theorem few_bad [Nonempty X] (c : X → ℝ) (c0 : ∑ x, c x = 0) (c1 : ∀ x, |c x| ≤ 1) (F : Finset X) (y : ℝ) (hy : 0 ≤ y) :
    ((univ.filter fun π : Equiv.Perm X => y ≤ ∑ x ∈ F, c (π x)).card : ℝ)
      ≤ Fintype.card (Equiv.Perm X) * Real.exp (-(y ^ 2 / (2 * Fintype.card X))) := by
  have q : (0 : ℝ) < Fintype.card X := by exact_mod_cast Fintype.card_pos
  obtain ⟨l, hl⟩ : ∃ l, l = y / Fintype.card X := ⟨_, rfl⟩
  have l0 : 0 ≤ l := hl ▸ div_nonneg hy q.le
  have mean : ∑ x, Real.exp (c x * l) ≤ Fintype.card X * Real.exp (l ^ 2 / 2) := by
    calc _ ≤ ∑ x, (Real.cosh l + c x * Real.sinh l) :=
          Finset.sum_le_sum fun x _ => Real.exp_mul_le_cosh_add_mul_sinh (c1 x) l
      _ = Fintype.card X * Real.cosh l := by
          rw [Finset.sum_add_distrib, ← Finset.sum_mul, c0, zero_mul, add_zero, Finset.sum_const,
            Finset.card_univ, nsmul_eq_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_left (Real.cosh_le_exp_half_sq l) q.le
  have p := products (fun x => Real.exp (c x * l)) (fun x => (Real.exp_pos _).le) _ mean F
  have pw : Real.exp (l ^ 2 / 2) ^ F.card ≤ Real.exp (Fintype.card X * (l ^ 2 / 2)) := by
    rw [← Real.exp_nat_mul]
    refine Real.exp_le_exp.2 (mul_le_mul_of_nonneg_right ?_ (by positivity))
    exact_mod_cast Finset.card_le_univ F
  have mk : ((univ.filter fun π : Equiv.Perm X => y ≤ ∑ x ∈ F, c (π x)).card : ℝ) * Real.exp (y * l)
      ≤ ∑ π : Equiv.Perm X, ∏ x ∈ F, Real.exp (c (π x) * l) := by
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    refine (Finset.sum_le_sum fun π hπ => ?_).trans
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
        fun π _ _ => Finset.prod_nonneg fun x _ => (Real.exp_pos _).le)
    rw [← Real.exp_sum, ← Finset.sum_mul]
    exact Real.exp_le_exp.2 (mul_le_mul_of_nonneg_right (Finset.mem_filter.1 hπ).2 l0)
  have all := mk.trans (p.trans (mul_le_mul_of_nonneg_left pw (Nat.cast_nonneg _)))
  rw [← le_div_iff₀ (Real.exp_pos _), mul_div_assoc, ← Real.exp_sub] at all
  refine all.trans (le_of_eq ?_)
  congr 2
  rw [hl]; field_simp; ring

/-- **(a) One map for a whole family of tests.** Test `i`: a set `F i` and numbers `c i`. If the family is smaller
than `exp(y²/(2|X|))`, one one-to-one map passes every test: every sum is below `y`. -/
theorem one_for_all [Nonempty X] {I : Type*} [Fintype I] (F : I → Finset X) (c : I → X → ℝ)
    (c0 : ∀ i, ∑ x, c i x = 0) (c1 : ∀ i x, |c i x| ≤ 1) (y : ℝ) (hy : 0 ≤ y)
    (few : (Fintype.card I : ℝ) * Real.exp (-(y ^ 2 / (2 * Fintype.card X))) < 1) :
    ∃ π : Equiv.Perm X, ∀ i, ∑ x ∈ F i, c i (π x) < y := by
  classical
  by_contra no
  push Not at no
  have cover : (univ : Finset (Equiv.Perm X))
      ⊆ univ.biUnion fun i => univ.filter fun π : Equiv.Perm X => y ≤ ∑ x ∈ F i, c i (π x) := by
    intro π _
    obtain ⟨i, hi⟩ := no π
    exact Finset.mem_biUnion.2 ⟨i, Finset.mem_univ _, Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩⟩
  have h : (Fintype.card (Equiv.Perm X) : ℝ)
      ≤ ∑ i, ((univ.filter fun π : Equiv.Perm X => y ≤ ∑ x ∈ F i, c i (π x)).card : ℝ) := by
    exact_mod_cast (Finset.card_le_card cover).trans Finset.card_biUnion_le
  have h2 := h.trans (Finset.sum_le_sum fun i _ => few_bad (c i) (c0 i) (c1 i) (F i) y hy)
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at h2
  have p : (0 : ℝ) < Fintype.card (Equiv.Perm X) := by exact_mod_cast Fintype.card_pos
  nlinarith

end Draws

/-! ## 3. One tick: one stirring for all plans and all starts of the outside -/
section Ticks
variable {W R A : Type*} [Fintype W] [Fintype R] [Fintype A] [DecidableEq W] [DecidableEq R] [DecidableEq A]

/-- a plan: at every tick a one-to-one map of window and outside -/
abbrev Plans (W A : Type*) := ℕ → Equiv.Perm (W × A)
/-- the stirrings: at every tick a one-to-one map of the store -/
abbrev Mixes (W R : Type*) := ℕ → Equiv.Perm (W × R)

/-- the functions behind them, as section 1 wants them -/
abbrev fn {X : Type*} (g : ℕ → Equiv.Perm X) : ℕ → X → X := fun t => g t

omit [Fintype W] [Fintype R] [Fintype A] [DecidableEq W] [DecidableEq R] [DecidableEq A] in
/-- what is before tick `t` depends on earlier stirrings and earlier steps only -/
theorem past (mix mix' : Mixes W R) (P P' : Plans W A) (a0 : A) (s : W × R) (t : ℕ)
    (h : ∀ i < t, mix i = mix' i) (h' : ∀ i < t, P i = P' i) :
    real (fn mix) (fn P) a0 s t = real (fn mix') (fn P') a0 s t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    have := ih (fun i hi => h i (by omega)) (fun i hi => h' i (by omega))
    simp only [real, this, fn, h t (by omega), h' t (by omega)]

omit [Fintype W] [Fintype R] [Fintype A] [DecidableEq W] [DecidableEq R] [DecidableEq A] in
/-- different starts stay different -/
theorem real_injective (mix : Mixes W R) (P : Plans W A) (a0 : A) (t : ℕ) :
    Function.Injective fun s => real (fn mix) (fn P) a0 s t := by
  induction t with
  | zero => intro s s' h; exact congrArg Prod.fst h
  | succ t ih =>
    intro s s' h
    simp only [real, fn, Prod.mk.injEq] at h
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    have v := (P t).injective (Prod.ext h1 h3)
    simp only [Prod.mk.injEq] at v
    exact ih (Prod.ext ((mix t).injective (Prod.ext v.1 h2)) v.2)

/-- the test numbers for window content `w` -/
noncomputable def bias (w : W) (x : W × R) : ℝ := (if x.1 = w then 1 else 0) - 1 / Fintype.card W

omit [Fintype R] [DecidableEq R] in
theorem bias_le [Nonempty W] (w : W) (x : W × R) : |bias w x| ≤ 1 := by
  have c : (1 : ℝ) ≤ Fintype.card W := by exact_mod_cast Fintype.card_pos
  have h1 : 1 / (Fintype.card W : ℝ) ≤ 1 := (div_le_one (by linarith)).2 c
  have h0 : 0 ≤ 1 / (Fintype.card W : ℝ) := by positivity
  rw [bias, abs_le]; split_ifs <;> constructor <;> linarith

omit [DecidableEq R] in
theorem bias_sum [Nonempty W] (w : W) : ∑ x : W × R, bias w x = 0 := by
  have c : (Fintype.card W : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [bias]
  rw [Fintype.sum_prod_type]
  have h : ∑ x : W, ∑ _y : R, (if x = w then (1 : ℝ) else 0) = Fintype.card R := by
    rw [Finset.sum_comm]; simp
  simp only [Finset.sum_sub_distrib]
  rw [h]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  field_simp; ring

/-- store states that go with the outside state `a` before tick `t` -/
def with_ (mix : Mixes W R) (P : Plans W A) (a0 a : A) (t : ℕ) : Finset (W × R) :=
  (univ.filter fun s => (real (fn mix) (fn P) a0 s t).2 = a).image fun s => (real (fn mix) (fn P) a0 s t).1

omit [Fintype A] in
/-- the difference to "window fresh" is one test sum, divided by the number of store states -/
theorem diff_eq [Nonempty W] [Nonempty R] (mix : Mixes W R) (P : Plans W A) (a0 : A) (t : ℕ) (v : W × A) :
    ((stirred (fn mix) (fn P) a0 t v - fresh (out (fn mix) (fn P) a0 t) v : ℚ) : ℝ)
      = (∑ x ∈ with_ mix P a0 v.2 t, bias v.1 (mix t x)) / Fintype.card (W × R) := by
  have inj : Set.InjOn (fun s => (real (fn mix) (fn P) a0 s t).1)
      (univ.filter fun s => (real (fn mix) (fn P) a0 s t).2 = v.2 : Finset (W × R)) := by
    intro s hs s' hs' e
    have hs := (Finset.mem_filter.1 (Finset.mem_coe.1 hs)).2
    have hs' := (Finset.mem_filter.1 (Finset.mem_coe.1 hs')).2
    exact real_injective mix P a0 t (Prod.ext e (hs.trans hs'.symm))
  rw [with_, Finset.sum_image inj]
  simp only [bias]
  rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, Finset.sum_boole, Finset.filter_filter]
  have e : (univ.filter fun s => ((fn mix t (real (fn mix) (fn P) a0 s t).1).1, (real (fn mix) (fn P) a0 s t).2) = v)
      = univ.filter fun s => (real (fn mix) (fn P) a0 s t).2 = v.2 ∧ (mix t (real (fn mix) (fn P) a0 s t).1).1 = v.1 := by
    ext s; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Prod.ext_iff, fn]; tauto
  rw [stirred, e, fresh, out]
  push_cast
  ring

/-- **(b) One tick.** The stirrings before tick `t` are fixed. There is a next one that is `d`-good at tick `t` for
EVERY plan and EVERY start of the outside at once, if `V = |W||A|`, `Q = |W||R|` and
`2 |A| V (V!)^t exp(-(d/V)² Q/2) < 1`. (`(V!)^t`: the number of pasts a plan can have.) -/
theorem next_stirring [Nonempty W] [Nonempty R] [Nonempty A] (mix : Mixes W R) (t : ℕ) (d : ℚ) (hd : 0 ≤ d)
    (few : (2 * Fintype.card A * Fintype.card (W × A) * Fintype.card (Equiv.Perm (W × A)) ^ t : ℝ)
      * Real.exp (-((d / Fintype.card (W × A)) ^ 2 * Fintype.card (W × R) / 2)) < 1) :
    ∃ π : Equiv.Perm (W × R), ∀ mix' : Mixes W R, (∀ i < t, mix' i = mix i) → mix' t = π →
      ∀ (P : Plans W A) (a0 : A), Good (fn mix') (fn P) a0 d t := by
  have V : (0 : ℝ) < Fintype.card (W × A) := by exact_mod_cast Fintype.card_pos
  have Q : (0 : ℝ) < Fintype.card (W × R) := by exact_mod_cast Fintype.card_pos
  have hd' : (0 : ℝ) ≤ d := by exact_mod_cast hd
  let ext (p : Fin t → Equiv.Perm (W × A)) : Plans W A := fun i => if h : i < t then p ⟨i, h⟩ else 1
  let I := (Bool × A × (W × A)) × (Fin t → Equiv.Perm (W × A))
  let F : I → Finset (W × R) := fun i => with_ mix (ext i.2) i.1.2.1 i.1.2.2.2 t
  let c : I → W × R → ℝ := fun i x => (if i.1.1 then 1 else -1) * bias i.1.2.2.1 x
  obtain ⟨π, hπ⟩ := one_for_all F c (fun i => by simp only [c]; rw [← Finset.mul_sum, bias_sum, mul_zero])
    (fun i x => by
      simp only [c]; rw [abs_mul]
      have := bias_le i.1.2.2.1 x
      split_ifs <;> simpa using this)
    (Fintype.card (W × R) * (d / Fintype.card (W × A))) (by positivity) (by
      refine lt_of_eq_of_lt ?_ few
      congr 1
      · simp only [I, Fintype.card_prod, Fintype.card_bool, Fintype.card_fun, Fintype.card_fin]; push_cast; ring
      · congr 2; field_simp)
  refine ⟨π, fun mix' hm hπ' P a0 => ?_⟩
  let p : Fin t → Equiv.Perm (W × A) := fun i => P i
  have same : ∀ a, with_ mix' P a0 a t = with_ mix (ext p) a0 a t := fun a => by
    have : ∀ s, real (fn mix') (fn P) a0 s t = real (fn mix) (fn (ext p)) a0 s t := fun s =>
      past _ _ _ _ _ _ _ hm fun i hi => by simp [ext, p, hi]
    simp only [with_, this]
  have each : ∀ v, |stirred (fn mix') (fn P) a0 t v - fresh (out (fn mix') (fn P) a0 t) v| ≤ d / Fintype.card (W × A) := by
    intro v
    have r : ((|stirred (fn mix') (fn P) a0 t v - fresh (out (fn mix') (fn P) a0 t) v| : ℚ) : ℝ)
        ≤ ((d / Fintype.card (W × A) : ℚ) : ℝ) := by
      rw [Rat.cast_abs, diff_eq, abs_le, same, hπ']
      have h1 := hπ ((true, a0, v), p)
      have h2 := hπ ((false, a0, v), p)
      simp only [F, c, if_true, one_mul, Bool.false_eq_true, if_false, neg_mul, Finset.sum_neg_distrib] at h1 h2
      push_cast
      constructor
      · rw [le_div_iff₀ Q]; linarith
      · rw [div_le_iff₀ Q]; linarith
    exact_mod_cast r
  refine (Finset.sum_le_sum fun v _ => each v).trans (le_of_eq ?_)
  have V' : (Fintype.card (W × A) : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_div_cancel₀ _ V']

/-! ## 4. `T` stirrings, and the join with the frame -/

/-- **(b) `T` stirrings**, chosen one after the other, `d`-good at every tick for every plan (the plan may be made
knowing all of them) and every start of the outside. -/
theorem good_stirrings [Nonempty W] [Nonempty R] [Nonempty A] (T : ℕ) (d : ℚ) (hd : 0 ≤ d)
    (few : (2 * Fintype.card A * Fintype.card (W × A) * Fintype.card (Equiv.Perm (W × A)) ^ T : ℝ)
      * Real.exp (-((d / Fintype.card (W × A)) ^ 2 * Fintype.card (W × R) / 2)) < 1) :
    ∃ mix : Mixes W R, ∀ (P : Plans W A) (a0 : A), ∀ t < T, Good (fn mix) (fn P) a0 d t := by
  have main : ∀ n ≤ T, ∃ mix : Mixes W R, ∀ (P : Plans W A) (a0 : A), ∀ t < n, Good (fn mix) (fn P) a0 d t := by
    intro n
    induction n with
    | zero => intro _; exact ⟨fun _ => 1, fun P a0 t ht => absurd ht (by omega)⟩
    | succ n ih =>
      intro hn
      obtain ⟨mix, hmix⟩ := ih (by omega)
      have one : (1 : ℝ) ≤ Fintype.card (Equiv.Perm (W × A)) := by exact_mod_cast Fintype.card_pos
      obtain ⟨π, hπ⟩ := next_stirring (A := A) mix n d hd (by
        refine lt_of_le_of_lt ?_ few
        gcongr ?_ * _
        refine mul_le_mul_of_nonneg_left (pow_le_pow_right₀ one (by omega)) (by positivity))
      refine ⟨Function.update mix n π, fun P a0 t ht => ?_⟩
      have old : ∀ i < n, Function.update mix n π i = mix i := fun i hi =>
        Function.update_of_ne (by omega) _ _
      rcases Nat.lt_succ_iff_lt_or_eq.1 ht with h | rfl
      · have r : ∀ s, real (fn (Function.update mix n π)) (fn P) a0 s t = real (fn mix) (fn P) a0 s t := fun s =>
          past _ _ _ _ _ _ _ (fun i hi => old i (by omega)) fun _ _ => rfl
        have g := hmix P a0 t h
        have o : out (fn (Function.update mix n π)) (fn P) a0 t = out (fn mix) (fn P) a0 t := by
          funext a; simp only [out, r]
        rw [Good, o]
        simp only [Good, stirred, r, fn, old t h] at g ⊢
        exact g
      · exact hπ _ old (Function.update_self _ _ _) P a0
  exact main T le_rfl

omit [DecidableEq R] in
/-- the condition in logarithms: `Q (d/V)² ≥ 2 ((V T + 2) ln V + 1)` is enough -/
theorem enough [Nonempty W] [Nonempty R] [Nonempty A] (T : ℕ) (d : ℝ)
    (big : 2 * ((Fintype.card (W × A) * T + 2) * Real.log (Fintype.card (W × A)) + 1)
      ≤ (d / Fintype.card (W × A)) ^ 2 * Fintype.card (W × R)) :
    (2 * Fintype.card A * Fintype.card (W × A) * Fintype.card (Equiv.Perm (W × A)) ^ T : ℝ)
      * Real.exp (-((d / Fintype.card (W × A)) ^ 2 * Fintype.card (W × R) / 2)) < 1 := by
  obtain ⟨V, hV⟩ : ∃ V, V = Fintype.card (W × A) := ⟨_, rfl⟩
  have V0 : 0 < V := hV ▸ Fintype.card_pos
  have a : Fintype.card A ≤ V := by
    rw [hV, Fintype.card_prod]; exact Nat.le_mul_of_pos_left _ Fintype.card_pos
  have f : Fintype.card (Equiv.Perm (W × A)) ≤ V ^ V := by
    rw [Fintype.card_perm, ← hV]; exact Nat.factorial_le_pow V
  rw [← hV] at big ⊢
  have V1 : (0 : ℝ) < V := by exact_mod_cast V0
  have e : (V : ℝ) ^ (V * T + 2) = Real.exp ((V * T + 2) * Real.log V) := by
    rw [mul_comm _ (Real.log V), ← Real.rpow_def_of_pos V1, ← Real.rpow_natCast]; push_cast; rfl
  have b : (2 * Fintype.card A * V * Fintype.card (Equiv.Perm (W × A)) ^ T : ℝ) ≤ 2 * (V : ℝ) ^ (V * T + 2) := by
    have : Fintype.card A * V * Fintype.card (Equiv.Perm (W × A)) ^ T ≤ V ^ (V * T + 2) := by
      calc _ ≤ V * V * (V ^ V) ^ T := by gcongr
        _ = _ := by ring
    have : (Fintype.card A * V * Fintype.card (Equiv.Perm (W × A)) ^ T : ℝ) ≤ V ^ (V * T + 2) := by exact_mod_cast this
    linarith
  have two : (2 : ℝ) < Real.exp 1 := by
    have := Real.add_one_lt_exp (one_ne_zero : (1 : ℝ) ≠ 0); linarith
  calc _ ≤ 2 * Real.exp ((V * T + 2) * Real.log V) * Real.exp (-((d / V) ^ 2 * Fintype.card (W × R) / 2)) := by
        rw [← e]; gcongr
    _ < Real.exp 1 * Real.exp ((V * T + 2) * Real.log V) * Real.exp (-((d / V) ^ 2 * Fintype.card (W × R) / 2)) := by
        gcongr
    _ = Real.exp (1 + (V * T + 2) * Real.log V + -((d / V) ^ 2 * Fintype.card (W × R) / 2)) := by
        rw [Real.exp_add, Real.exp_add]
    _ ≤ 1 := Real.exp_le_one_iff.2 (by linarith)

theorem good_eps [Nonempty W] [Nonempty R] [Nonempty A] (T : ℕ) (hT : 0 < T) (ε : ℚ) (hε : 0 ≤ ε)
    (big : 2 * (T : ℝ) ^ 2 * Fintype.card (W × A) ^ 2
        * ((Fintype.card (W × A) * T + 2) * Real.log (Fintype.card (W × A)) + 1)
      ≤ Fintype.card (W × R) * (ε : ℝ) ^ 2) :
    ∃ mix : Mixes W R, ∀ (P : Plans W A) (a0 : A), ∀ t < T, Good (fn mix) (fn P) a0 (ε / T) t := by
  have T0 : (0 : ℝ) < T := by exact_mod_cast hT
  have V : (0 : ℝ) < Fintype.card (W × A) := by exact_mod_cast Fintype.card_pos
  refine good_stirrings T (ε / T) (by positivity) (enough T _ ?_)
  push_cast
  rw [div_div, div_pow, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  linarith

/-- **(c) Good stirring exists, joined with the frame.** `Q = |W||R|` store states, `V = |W||A|` states of window and
outside, `T` ticks, error `ε`. If `Q ε² ≥ 2 T² V² ((V T + 2) ln V + 1)`, there are one-to-one stirrings such that for
EVERY one-to-one plan, EVERY start of the outside, at EVERY tick up to `T`, the outside differs from the world
with ever fresh windows by at most `ε` (all differences added up). -/
theorem protection_exists [Nonempty W] [Nonempty R] [Nonempty A] (T : ℕ) (ε : ℚ) (hε : 0 ≤ ε)
    (big : 2 * (T : ℝ) ^ 2 * Fintype.card (W × A) ^ 2
        * ((Fintype.card (W × A) * T + 2) * Real.log (Fintype.card (W × A)) + 1)
      ≤ Fintype.card (W × R) * (ε : ℝ) ^ 2) :
    ∃ mix : Mixes W R, ∀ (P : Plans W A) (a0 : A), ∀ t ≤ T,
      ∑ a, |out (fn mix) (fn P) a0 t a - ideal (fn P) a0 t a| ≤ ε := by
  rcases Nat.eq_zero_or_pos T with rfl | hT
  · refine ⟨fun _ => 1, fun P a0 t ht => ?_⟩
    obtain rfl : t = 0 := by omega
    refine (frame (fn _) (fn P) a0 0 0 fun t ht => absurd ht (by omega)).trans (by simpa using hε)
  have T0' : (0 : ℚ) < T := by exact_mod_cast hT
  obtain ⟨mix, h⟩ := good_eps (W := W) (R := R) (A := A) T hT ε hε big
  refine ⟨mix, fun P a0 t ht => ?_⟩
  refine (frame (fn mix) (fn P) a0 (ε / T) t fun i hi => h P a0 i (by omega)).trans ?_
  rw [mul_div_assoc', div_le_iff₀ T0', mul_comm]
  exact mul_le_mul_of_nonneg_left (by exact_mod_cast ht) hε

omit [DecidableEq W] [DecidableEq R] [DecidableEq A] in
/-- the condition in bits -/
theorem bits (N m τ e l : ℕ) (hm : 1 ≤ m) (hl : m ≤ 2 ^ l)
    (store : Fintype.card (W × R) = 2 ^ N) (outside : Fintype.card (W × A) = 2 ^ m)
    (enough : 3 * m + 3 * τ + 2 * e + l + 3 ≤ N) :
    2 * ((2 ^ τ : ℕ) : ℝ) ^ 2 * Fintype.card (W × A) ^ 2
        * ((Fintype.card (W × A) * ((2 ^ τ : ℕ) : ℝ) + 2) * Real.log (Fintype.card (W × A)) + 1)
      ≤ Fintype.card (W × R) * ((1 / 2 ^ e : ℚ) : ℝ) ^ 2 := by
  rw [store, outside]
  push_cast
  have lg : Real.log ((2 : ℝ) ^ m) ≤ m := by
    rw [Real.log_pow]
    have : Real.log 2 ≤ 1 := by have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 2 by norm_num); linarith
    calc _ ≤ (m : ℝ) * 1 := mul_le_mul_of_nonneg_left this (Nat.cast_nonneg m)
      _ = _ := mul_one _
  have m1 : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have p1 : (1 : ℝ) ≤ 2 ^ m * 2 ^ τ := one_le_mul_of_one_le_of_one_le (one_le_pow₀ one_le_two) (one_le_pow₀ one_le_two)
  have ml : (m : ℝ) ≤ 2 ^ l := by exact_mod_cast hl
  have inner : ((2 : ℝ) ^ m * 2 ^ τ + 2) * Real.log (2 ^ m) + 1 ≤ 4 * (2 ^ m * 2 ^ τ) * 2 ^ l := by
    calc _ ≤ ((2 : ℝ) ^ m * 2 ^ τ + 2) * m + 1 := by gcongr
      _ ≤ 4 * (2 ^ m * 2 ^ τ) * m := by nlinarith
      _ ≤ _ := by gcongr
  rw [one_div, inv_pow, ← div_eq_mul_inv, le_div_iff₀ (by positivity)]
  calc _ ≤ 2 * ((2 : ℝ) ^ τ) ^ 2 * (2 ^ m) ^ 2 * (4 * (2 ^ m * 2 ^ τ) * 2 ^ l) * (2 ^ e) ^ 2 := by gcongr
    _ = 2 ^ (3 * m + 3 * τ + 2 * e + l + 3) := by ring
    _ ≤ _ := pow_le_pow_right₀ one_le_two enough

/-- **In bits.** Window and outside together `m` bits, store `N` bits (window included), life `2^τ` ticks, error
`2^-e`, `m ≤ 2^l`: `N ≥ 3 m + 3 τ + 2 e + l + 3` is enough. So the life is at least `2^((N - 3m - 2e - l - 3)/3)`:
exponential in the hidden bits once they are more than three times the outside's. -/
theorem protection_in_bits [Nonempty W] [Nonempty R] [Nonempty A] (N m τ e l : ℕ) (hm : 1 ≤ m) (hl : m ≤ 2 ^ l)
    (store : Fintype.card (W × R) = 2 ^ N) (outside : Fintype.card (W × A) = 2 ^ m)
    (enough : 3 * m + 3 * τ + 2 * e + l + 3 ≤ N) :
    ∃ mix : Mixes W R, ∀ (P : Plans W A) (a0 : A), ∀ t ≤ 2 ^ τ,
      ∑ a, |out (fn mix) (fn P) a0 t a - ideal (fn P) a0 t a| ≤ 1 / 2 ^ e := by
  exact protection_exists (2 ^ τ) (1 / 2 ^ e) (by positivity) (bits N m τ e l hm hl store outside enough)

/-- an example: outside and window 41 bits, 1048576 ticks, error 1/128: 206 hidden bits are enough -/
example : ∃ mix : Mixes (Fin 2) (Fin (2 ^ 205)), ∀ (P : Plans (Fin 2) (Fin (2 ^ 40))) (a0 : Fin (2 ^ 40)), ∀ t ≤ 2 ^ 20,
    ∑ a, |out (fn mix) (fn P) a0 t a - ideal (fn P) a0 t a| ≤ 1 / 2 ^ 7 :=
  protection_in_bits 206 41 20 7 6 (by norm_num) (by norm_num) (by simp only [Fintype.card_prod, Fintype.card_fin]; norm_num)
    (by simp only [Fintype.card_prod, Fintype.card_fin]; norm_num) (by norm_num)

/-- **The limit passes over**: with these stirrings any guess read off the outside, right in the ideal world with
chance at most `g` on average over the contents `u` of the records, is right with chance at most `g + ε`. -/
theorem limit_survives [Nonempty W] [Nonempty R] [Nonempty A] (T : ℕ) (hT : 0 < T) (ε : ℚ) (hε : 0 ≤ ε)
    (big : 2 * (T : ℝ) ^ 2 * Fintype.card (W × A) ^ 2
        * ((Fintype.card (W × A) * T + 2) * Real.log (Fintype.card (W × A)) + 1)
      ≤ Fintype.card (W × R) * (ε : ℝ) ^ 2)
    {U : Type*} [Fintype U] [Nonempty U] [DecidableEq U] :
    ∃ mix : Mixes W R, ∀ (P : Plans W A) (start : U → A) (guess : A → U) (g : ℚ),
      (∑ u, ∑ a ∈ univ.filter fun a => guess a = u, ideal (fn P) (start u) T a) / Fintype.card U ≤ g →
      (∑ u, ∑ a ∈ univ.filter fun a => guess a = u, out (fn mix) (fn P) (start u) T a) / Fintype.card U ≤ g + ε := by
  obtain ⟨mix, h⟩ := good_eps (W := W) (R := R) (A := A) T hT ε hε big
  refine ⟨mix, fun P start guess g lim => ?_⟩
  have := limit_passes (fn mix) (fn P) start guess (ε / T) g T (fun u t ht => h P (start u) t ht) lim
  rwa [mul_div_cancel₀ _ (by exact_mod_cast hT.ne' : (T : ℚ) ≠ 0)] at this

/-! ## 5. One unchanging law with a clock; what the ideal world is -/

/-- **One law.** Store and clock (`T` positions) together make at every tick the SAME one-to-one step `K`: the clock
goes one on, the store is stirred in a way that depends on the clock. For `T` ticks, clock starting at 0, the
protection holds. (`K` is a table, not a simple or local rule.) -/
theorem one_law_with_clock [Nonempty W] [Nonempty R] [Nonempty A] (T : ℕ) [NeZero T] (ε : ℚ) (hε : 0 ≤ ε)
    (big : 2 * (T : ℝ) ^ 2 * Fintype.card (W × A) ^ 2
        * ((Fintype.card (W × A) * T + 2) * Real.log (Fintype.card (W × A)) + 1)
      ≤ Fintype.card (W × R) * (ε : ℝ) ^ 2) :
    ∃ K : Equiv.Perm ((W × R) × ZMod T), (∀ x c, (K (x, c)).2 = c + 1) ∧
      ∀ (P : Plans W A) (a0 : A), ∀ t ≤ T,
        ∑ a, |out (fun t x => (K (x, (t : ZMod T))).1) (fn P) a0 t a - ideal (fn P) a0 t a| ≤ ε := by
  obtain ⟨mix, h⟩ := protection_exists (W := W) (R := R) (A := A) T ε hε big
  refine ⟨⟨fun z => (mix z.2.val z.1, z.2 + 1), fun z => ((mix (z.2 - 1).val).symm z.1, z.2 - 1),
    fun z => by simp, fun z => by simp⟩, fun x c => rfl, fun P a0 t ht => ?_⟩
  refine le_trans (le_of_eq ?_) (h P a0 t ht)
  have r : ∀ s, ∀ n ≤ T, real (fun t x => (mix (t : ZMod T).val x, (t : ZMod T) + 1).1) (fn P) a0 s n
      = real (fn mix) (fn P) a0 s n := by
    intro s n
    induction n with
    | zero => intro _; rfl
    | succ n ih =>
      intro hn
      have v : (n : ZMod T).val = n := ZMod.val_cast_of_lt (by omega)
      have := ih (by omega)
      simp only at this
      simp only [real, this, v, fn]
  refine Finset.sum_congr rfl fun a _ => ?_
  have o : out (fun t x => (mix (t : ZMod T).val x, (t : ZMod T) + 1).1) (fn P) a0 t a = out (fn mix) (fn P) a0 t a := by
    have := fun s => r s t ht
    simp only [out, this]
  exact congrArg (fun z => |z - ideal (fn P) a0 t a|) o

/-- the outside after `t` ticks when the window shows the digits `w 0, w 1, ...` -/
def drawn (P : ℕ → W × A → W × A) (a0 : A) : (t : ℕ) → (Fin t → W) → A
  | 0, _ => a0
  | t + 1, w => (P t (w (Fin.last t), drawn P a0 t (Fin.init w))).2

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

end Ticks
end Stir


/-! ## 6. KICK's contacts, any reversible plan with a memory of fixed size: the limit holds in the REAL world

`J` cells; memory of the insiders: `S × (F → K)` (`S`: any finite set of states that steers; `F`: fact places).
At tick `t`: any list of gates, turns and shifts and a cell `i`, chosen from the steering part `s`; one contact of `i`
with the window: a fact place, also chosen from `s`, gets `x` of `i` added, and `p` of `i` changes places with the
window digit; then ANY one-to-one change of the whole memory. All this may depend on `t`. -/
namespace Stir
open Finset Frame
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

theorem act_injective (m : Move K J) : Function.Injective m.act := by
  cases m with
  | gate a b ne α β =>
    refine Function.LeftInverse.injective (g := Kick.gate a b (-α) (-β)) fun z => funext fun j => ?_
    have ne' := ne.symm
    by_cases ja : j = a
    · subst ja; refine Prod.ext ?_ ?_ <;> simp [Move.act, Kick.gate, ne, ne'] <;> ring
    · by_cases jb : j = b
      · subst jb; refine Prod.ext ?_ ?_ <;> simp [Move.act, Kick.gate, ne, ne'] <;> ring
      · refine Prod.ext ?_ ?_ <;> simp [Move.act, Kick.gate, ja, jb]
  | turn a =>
    intro z z' h; funext j
    have := congrFun h j
    by_cases ja : j = a
    · subst ja; simp only [Move.act, Kick.turn, if_true, Prod.mk.injEq, neg_inj] at this
      exact Prod.ext this.2 this.1
    · simpa [Move.act, Kick.turn, ja] using this
  | shift a c =>
    intro z z' h; funext j
    have := congrFun h j
    by_cases ja : j = a
    · subst ja; simpa [Move.act, Kick.shift] using this
    · simpa [Move.act, Kick.shift, ja] using this

theorem acts_injective (l : List (Move K J)) : Function.Injective (acts l) := by
  induction l with
  | nil => exact fun _ _ h => h
  | cons m l ih => exact fun _ _ h => act_injective m (ih h)

/-- the memory -/
abbrev Mem (K S F : Type*) := S × (F → K)

/-- a reversible plan of the insiders -/
structure Insiders (K J S F : Type*) where
  /-- gates, turns, shifts before the contact of tick `t`, the cell shown, the fact place written to -/
  act : ℕ → S → List (Move K J) × J × F
  /-- the change of the memory after the contact -/
  think : ℕ → Equiv.Perm (Mem K S F)

variable {S F : Type*} [DecidableEq F]

/-- memory after a contact that showed `x` -/
def Insiders.learn (M : Insiders K J S F) (t : ℕ) (m : Mem K S F) (x : K) : Mem K S F :=
  M.think t (m.1, Function.update m.2 (M.act t m.1).2.2 (m.2 (M.act t m.1).2.2 + x))

/-- one tick on window and outside -/
def tick (M : Insiders K J S F) (t : ℕ) (v : K × ((J → K × K) × Mem K S F)) : K × ((J → K × K) × Mem K S F) :=
  let c := M.act t v.2.2.1
  let z := acts c.1 v.2.1
  ((z c.2.1).2, (fun j => if j = c.2.1 then ((z j).1, v.1) else z j, M.learn t v.2.2 (z c.2.1).1))

theorem tick_injective (M : Insiders K J S F) (t : ℕ) : Function.Injective (tick M t) := by
  rintro ⟨w, z, s, h⟩ ⟨w', z', s', h'⟩ e
  simp only [tick, Insiders.learn, Prod.mk.injEq, EmbeddingLike.apply_eq_iff_eq] at e
  obtain ⟨e1, e2, rfl, e3⟩ := e
  obtain ⟨m, hm⟩ : ∃ m, m = M.act t s := ⟨_, rfl⟩
  rw [← hm] at e1 e2 e3
  have i := congrFun e2 m.2.1
  simp only [if_true, Prod.mk.injEq] at i
  have zz : acts m.1 z = acts m.1 z' := by
    funext j
    by_cases hj : j = m.2.1
    · subst hj; exact Prod.ext i.1 e1
    · have := congrFun e2 j; simpa [hj] using this
  have hh : h = h' := by
    funext s
    by_cases hs : s = m.2.2
    · subst hs; have := congrFun e3 m.2.2
      rw [Function.update_self, Function.update_self, i.1] at this
      exact add_right_cancel this
    · have := congrFun e3 s; simpa [hs] using this
  rw [i.2, acts_injective _ zz, hh]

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

def tree (M : Insiders K J S F) : ℕ → ℕ → Mem K S F → Kick.Plan K J (Fin T)
  | 0, _, _ => .stop
  | n + 1, t, h => if ht : t < T then
      moves (M.act t h.1).1 (.shows (M.act t h.1).2.1 ⟨t, ht⟩ fun x => tree M n (t + 1) (M.learn t h x)) else .stop

/-- the final memory, from the complete list of all facts -/
def fill (M : Insiders K J S F) : ℕ → ℕ → Mem K S F → List K → Mem K S F
  | 0, _, h, _ => h
  | n + 1, t, h, l => fill M n (t + 1) (M.learn t h (l.headD 0)) l.tail

/-- the final memory is a function of the facts that `Kick.lean` lists for the same plan -/
theorem same_facts (M : Insiders K J S F) (a0 : (J → K × K) × Mem K S F) (w : Fin T → K) :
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
      (fun l => if l = ⟨t, ht⟩ then (acts (M.act t a.2.1).1 a.1 (M.act t a.2.1).2.1).2 else d l)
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
  [Fintype S] [DecidableEq S] [Fintype F]

/-- the start of the outside: records `N` open in both digits (`u.1`), all other cells `H` with `x` known (`x0`)
and `p` open (`u.2`); the memory in one known state `m0` -/
def begin_ (m0 : Mem K S F) (x0 : H → K) (u : (N → K × K) × (H → K)) : ((N ⊕ H) → K × K) × Mem K S F :=
  (Sum.elim u.1 fun i => (x0 i, u.2 i), m0)

/-- in the ideal world the limit holds, for any number `T` of ticks -/
theorem ideal_limit (m0 : Mem K S F) (x0 : H → K) (M : Insiders K (N ⊕ H) S F) (guess : Mem K S F → N → K × K) :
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

/-- **Everything together.** Digits in a finite field `K` with `q` elements; the window holds one digit; the store
`K × R` starts uniform and hidden. If `|K × R|` is large enough (condition `big`), there are one-to-one stirrings, one
per tick, such that for EVERY reversible plan of the insiders (KICK's gates, turns, shifts, one contact per tick,
steered by a memory of fixed size, made in full knowledge of the stirrings), every start of memory and known digits,
and every way of guessing from the memory after `T` ticks: the contents of all `n = |N|` records (`2n` digits) are named rightly with chance at most `q^(-n) + ε`. -/
theorem whole {R : Type*} [Fintype R] [DecidableEq R] [Nonempty R] [Nonempty S] (hT : 0 < T) (ε : ℚ) (hε : 0 ≤ ε)
    (big : 2 * (T : ℝ) ^ 2 * Fintype.card (K × (((N ⊕ H) → K × K) × Mem K S F)) ^ 2
        * ((Fintype.card (K × (((N ⊕ H) → K × K) × Mem K S F)) * T + 2)
          * Real.log (Fintype.card (K × (((N ⊕ H) → K × K) × Mem K S F))) + 1)
      ≤ Fintype.card (K × R) * (ε : ℝ) ^ 2) :
    ∃ mix : Mixes K R, ∀ (m0 : Mem K S F) (x0 : H → K) (M : Insiders K (N ⊕ H) S F)
        (guess : Mem K S F → N → K × K),
      (∑ u : (N → K × K) × (H → K),
        ∑ a ∈ univ.filter fun a => guess a.2 = u.1, out (fn mix) (tick M) (begin_ m0 x0 u) T a)
        / Fintype.card ((N → K × K) × (H → K)) ≤ 1 / (Fintype.card K : ℚ) ^ Fintype.card N + ε := by
  obtain ⟨mix, h⟩ := good_eps (W := K) (R := R) (A := ((N ⊕ H) → K × K) × Mem K S F) T hT ε hε big
  refine ⟨mix, fun m0 x0 M guess => ?_⟩
  let P : Plans K (((N ⊕ H) → K × K) × Mem K S F) := fun t =>
    Equiv.ofBijective (tick M t) (Finite.injective_iff_bijective.1 (tick_injective M t))
  have eP : fn P = tick M := rfl
  have uc : (0 : ℚ) < Fintype.card ((N → K × K) × (H → K)) := by exact_mod_cast Fintype.card_pos
  have lim := ideal_limit (T := T) m0 x0 M guess
  have ev := Finset.sum_le_sum fun u (_ : u ∈ (univ : Finset ((N → K × K) × (H → K)))) =>
    events (fn mix) (fn P) (begin_ m0 x0 u) (ε / T) T (fun t ht => h P _ t ht) (univ.filter fun a => guess a.2 = u.1)
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, eP,
    mul_div_cancel₀ _ (by exact_mod_cast hT.ne' : (T : ℚ) ≠ 0)] at ev
  rw [div_le_iff₀ uc] at lim ⊢
  linarith

/-- **The same in bits**: everything outside the store plus the window (cells, facts, steering) takes `m` bits, the
store `N` bits: for `2^τ` ticks the chance is at most `q^(-n) + 2^(-e)` if `N ≥ 3 m + 3 τ + 2 e + l + 3`, `m ≤ 2^l`. -/
theorem whole_in_bits {R : Type*} [Fintype R] [DecidableEq R] [Nonempty R] (bitsN m τ e l : ℕ) (hm : 1 ≤ m)
    (hl : m ≤ 2 ^ l) (store : Fintype.card (K × R) = 2 ^ bitsN)
    (outside : Fintype.card (K × (((N ⊕ H) → K × K) × Mem K S F)) = 2 ^ m)
    (enough : 3 * m + 3 * τ + 2 * e + l + 3 ≤ bitsN) [Nonempty S] :
    ∃ mix : Mixes K R, ∀ (m0 : Mem K S F) (x0 : H → K) (M : Insiders K (N ⊕ H) S F)
        (guess : Mem K S F → N → K × K),
      (∑ u : (N → K × K) × (H → K),
        ∑ a ∈ univ.filter fun a => guess a.2 = u.1, out (fn mix) (tick M) (begin_ m0 x0 u) (2 ^ τ) a)
        / Fintype.card ((N → K × K) × (H → K)) ≤ 1 / (Fintype.card K : ℚ) ^ Fintype.card N + 1 / 2 ^ e :=
  whole (by positivity) (1 / 2 ^ e) (by positivity) (bits bitsN m τ e l hm hl store outside enough)

instance : Fact (Nat.Prime 2) := ⟨by decide⟩

/-- **Example**, digits are bits: one record, five more cells, 4 fact places, 4 steering states: 19 bits with the
window. 139 hidden bits protect for 1048576 ticks: both digits of the record are named with chance at most
1/2 + 1/128. -/
example : ∃ mix : Mixes (ZMod 2) (Fin (2 ^ 138)), ∀ (m0 : Mem (ZMod 2) (Fin 4) (Fin 4)) (x0 : Fin 5 → ZMod 2)
      (M : Insiders (ZMod 2) (Fin 1 ⊕ Fin 5) (Fin 4) (Fin 4))
      (guess : Mem (ZMod 2) (Fin 4) (Fin 4) → Fin 1 → ZMod 2 × ZMod 2),
    (∑ u : (Fin 1 → ZMod 2 × ZMod 2) × (Fin 5 → ZMod 2),
      ∑ a ∈ univ.filter fun a => guess a.2 = u.1, out (fn mix) (tick M) (begin_ m0 x0 u) (2 ^ 20) a)
      / Fintype.card ((Fin 1 → ZMod 2 × ZMod 2) × (Fin 5 → ZMod 2))
      ≤ 1 / (Fintype.card (ZMod 2) : ℚ) ^ Fintype.card (Fin 1) + 1 / 2 ^ 7 :=
  whole_in_bits (K := ZMod 2) (N := Fin 1) (H := Fin 5) (S := Fin 4) (F := Fin 4) (R := Fin (2 ^ 138))
    139 19 20 7 5 (by norm_num) (by norm_num)
    (by simp only [Fintype.card_prod, Fintype.card_fin, ZMod.card]; norm_num)
    (by simp only [Mem, Fintype.card_prod, Fintype.card_fun, Fintype.card_sum, Fintype.card_fin, ZMod.card]; norm_num)
    (by norm_num)

example : 1 / (Fintype.card (ZMod 2) : ℚ) ^ Fintype.card (Fin 1) + 1 / 2 ^ 7 = 1 / 2 + 1 / 128 := by
  rw [ZMod.card, Fintype.card_fin]; norm_num

/-- the attack for the control: show the record; show a helper cell, which takes over the record's `p`; turn the helper
and show it -/
def attack : Insiders (ZMod 2) (Fin 1 ⊕ Fin 1) Unit (Fin 2) where
  act t _ := if t = 0 then ([], .inl 0, 0) else if t = 1 then ([], .inr 0, 1) else ([.turn (.inr 0)], .inr 0, 1)
  think _ := 1

/-- **Control: without stirring the limit falls at once.** Store = the window alone, never stirred: after three ticks
this plan, allowed by the same rules, names both digits of the record with chance 1. -/
theorem control_no_stirring :
    (∑ u : (Fin 1 → ZMod 2 × ZMod 2) × (Fin 1 → ZMod 2),
      ∑ a ∈ univ.filter fun a : ((Fin 1 ⊕ Fin 1) → ZMod 2 × ZMod 2) × Mem (ZMod 2) Unit (Fin 2) =>
          (fun _ : Fin 1 => (a.2.2 0, a.2.2 1)) = u.1,
        out (R := Unit) (fun _ x => x) (tick attack) (begin_ ((), 0) (fun _ => 0) u) 3 a)
      / Fintype.card ((Fin 1 → ZMod 2 × ZMod 2) × (Fin 1 → ZMod 2)) = 1 := by
  decide +kernel

end KickWorld
end Stir

#print axioms Stir.same_facts
#print axioms Stir.tick_injective
#print axioms Stir.ideal_limit
#print axioms Stir.whole
#print axioms Stir.whole_in_bits
#print axioms Stir.protection_exists
#print axioms Stir.control_no_stirring
