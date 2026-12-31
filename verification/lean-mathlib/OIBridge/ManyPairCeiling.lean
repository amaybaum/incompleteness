import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Floor.Ring
/-!
# A bound on the CHSH values of many pairs

`I` is a finite set of pairs, unlike and dependent in any way.  One wing (the far wing) asks one of two questions
on its half of every pair; a list `σ : I → Bool` says which.  The other wing (the near wing) has three kinds of runs,
each with its own table of chances for every list `σ`:

* `mX` : question x on every near half; far answers `aX`, near answers `x`.
* `mP` : question p on every near half; far answers `aP`, near answers `p`.
* `w σ i j` : the near halves `i` and `j` are compared.  `n.1` : do the two x agree, `n.2.1` : do the two p agree,
  `n.2.2` : product of the two far answers.

`World d e` asks that every comparison keeps the relation to the product of the far answers up to `d`, and that the mean of
the product of its two notes depends on the far questions by at most `e`.  `S W i` is the CHSH value of pair `i`,
the far questions on the other pairs being uniform and independent.

* `parity_bound` : the inequality for a set `T` of pairs and a whole number `m` of the opposite parity.
* `two_pairs_le_six` : the values of two pairs add up to at most 6 (`d = e = 0`).
* `at_most_eight_pairs` : at most eight pairs reach 3 (`d = e = 0`).
* `few_pairs` : `n (s² - 8 - 8 (2 d + e)) ≤ 8` if `n` pairs reach `s ≥ 0`.
* `mean_value_le` : the mean over `n` pairs is at most `√(8 + 8 / n)` (`d = e = 0`).
* `two_pairs_attained` : a world with two pairs, fair far answers, and value 3 for both pairs.

Not stated: that a comparison with these properties exists in a given dynamics; that the bounds for more than two pairs
are attained (this is in `ManyPairAttained`); anything about the values when the far questions on the other pairs are held fixed.
-/
open Finset
namespace ManyPairCeiling
def sg (b : Bool) : ℝ := if b then -1 else 1
theorem sgs (b : Bool) : sg b * sg b = 1 := by cases b <;> simp [sg]
variable {I H : Type*} [Fintype I] [DecidableEq I] [Fintype H]
abbrev Ask (I : Type*) := I → Bool

/-- `d`: error allowed in each comparison, `e`: signal allowed in the two notes. `d = e = 0`: exact. -/
structure World (I H : Type*) [Fintype I] [DecidableEq I] [Fintype H] (d e : ℝ) where
  mX : Ask I → H → ℝ
  mP : Ask I → H → ℝ
  aX : Ask I → H → I → Bool
  x : Ask I → H → I → Bool
  aP : Ask I → H → I → Bool
  p : Ask I → H → I → Bool
  w : Ask I → I → I → Bool × Bool × Bool → ℝ
  X0 : ∀ σ h, 0 ≤ mX σ h
  X1 : ∀ σ, ∑ h, mX σ h = 1
  P0 : ∀ σ h, 0 ≤ mP σ h
  P1 : ∀ σ, ∑ h, mP σ h = 1
  w0 : ∀ σ i j n, 0 ≤ w σ i j n
  w1 : ∀ σ i j, ∑ n, w σ i j n = 1
  /-- the comparison keeps the relation to the far side: x -/
  keepX : ∀ σ i j, i ≠ j → |∑ n, w σ i j n * (sg n.1 * sg n.2.2) -
    ∑ h, mX σ h * ((sg (aX σ h i) * sg (x σ h i)) * (sg (aX σ h j) * sg (x σ h j)))| ≤ d
  /-- the same for p -/
  keepP : ∀ σ i j, i ≠ j → |∑ n, w σ i j n * (sg n.2.1 * sg n.2.2) -
    ∑ h, mP σ h * ((sg (aP σ h i) * sg (p σ h i)) * (sg (aP σ h j) * sg (p σ h j)))| ≤ d
  /-- B's two notes together don't show what A asked -/
  silent : ∀ σ τ i j, i ≠ j → |∑ n, w σ i j n * (sg n.1 * sg n.2.1) - ∑ n, w τ i j n * (sg n.1 * sg n.2.1)| ≤ e

variable {d e : ℝ} (W : World I H d e)
def U (σ : Ask I) (h : H) (i : I) : Bool := xor (W.aX σ h i) (W.x σ h i)
def V (σ : Ask I) (h : H) (i : I) : Bool := xor (σ i) (xor (W.aP σ h i) (W.p σ h i))
theorem sgx (a b : Bool) : sg (xor a b) = sg a * sg b := by cases a <;> cases b <;> simp [sg]
/-- Bell's value of pair `i`, A's questions on the other pairs drawn by fair coins -/
noncomputable def S (i : I) : ℝ := 2 / Fintype.card (Ask I) * ∑ σ : Ask I,
  (∑ h, W.mX σ h * (sg (W.aX σ h i) * sg (W.x σ h i)) + sg (σ i) * ∑ h, W.mP σ h * (sg (W.aP σ h i) * sg (W.p σ h i)))

theorem balanced (i j : I) (h : i ≠ j) : ∑ σ : Ask I, sg (σ i) * sg (σ j) = 0 := by
  let e : Ask I ≃ Ask I := ⟨fun σ => Function.update σ i (!σ i), fun σ => Function.update σ i (!σ i),
    fun σ => by funext k; by_cases q : k = i <;> simp [Function.update, q], fun σ => by funext k; by_cases q : k = i <;> simp [Function.update, q]⟩
  have a : ∑ σ : Ask I, sg (σ i) * sg (σ j) = ∑ σ : Ask I, -(sg (σ i) * sg (σ j)) := by
    refine (Equiv.sum_comp e _).symm.trans (sum_congr rfl fun σ _ => ?_)
    have h1 : (e σ) i = !σ i := by simp [e]
    have h2 : (e σ) j = σ j := by simp [e, Function.update, h.symm]
    rw [h1, h2]; cases σ i <;> cases σ j <;> norm_num [sg]
  rw [sum_neg_distrib] at a; linarith

theorem pair (σ : Ask I) (i j : I) (h : i ≠ j) :
    ∑ g, W.mX σ g * (sg (U W σ g i) * sg (U W σ g j)) + ∑ g, W.mP σ g * (sg (V W σ g i) * sg (V W σ g j))
      ≤ 1 + (2 * d + e) + sg (σ i) * sg (σ j) * ∑ n, W.w (fun _ => false) i j n * (sg n.1 * sg n.2.1) := by
  have e1 : ∑ g, W.mX σ g * (sg (U W σ g i) * sg (U W σ g j)) ≤ ∑ n, W.w σ i j n * (sg n.1 * sg n.2.2) + d := by
    have := (abs_le.1 (W.keepX σ i j h)).1
    have q : ∑ g, W.mX σ g * (sg (U W σ g i) * sg (U W σ g j)) = ∑ h, W.mX σ h * ((sg (W.aX σ h i) * sg (W.x σ h i)) * (sg (W.aX σ h j) * sg (W.x σ h j))) :=
      sum_congr rfl fun g _ => by simp only [U, sgx]
    rw [q]; linarith
  have s1 : sg (σ i) * sg (σ j) = 1 ∨ sg (σ i) * sg (σ j) = -1 := by cases σ i <;> cases σ j <;> norm_num [sg]
  have e2 : ∑ g, W.mP σ g * (sg (V W σ g i) * sg (V W σ g j)) ≤ sg (σ i) * sg (σ j) * ∑ n, W.w σ i j n * (sg n.2.1 * sg n.2.2) + d := by
    have := abs_le.1 (W.keepP σ i j h)
    have q : ∑ g, W.mP σ g * (sg (V W σ g i) * sg (V W σ g j)) = sg (σ i) * sg (σ j) * ∑ h, W.mP σ h * ((sg (W.aP σ h i) * sg (W.p σ h i)) * (sg (W.aP σ h j) * sg (W.p σ h j))) := by
      rw [mul_sum]; exact sum_congr rfl fun g _ => by simp only [V, sgx]; ring
    rw [q]; rcases s1 with t | t <;> rw [t] <;> linarith [this.1, this.2]
  have e3 : sg (σ i) * sg (σ j) * ∑ n, W.w σ i j n * (sg n.1 * sg n.2.1) ≤
      sg (σ i) * sg (σ j) * ∑ n, W.w (fun _ => false) i j n * (sg n.1 * sg n.2.1) + e := by
    have := abs_le.1 (W.silent σ (fun _ => false) i j h)
    rcases s1 with t | t <;> rw [t] <;> linarith [this.1, this.2]
  have e4 : ∑ n, W.w σ i j n * (sg n.1 * sg n.2.2) + sg (σ i) * sg (σ j) * ∑ n, W.w σ i j n * (sg n.2.1 * sg n.2.2)
      ≤ 1 + sg (σ i) * sg (σ j) * ∑ n, W.w σ i j n * (sg n.1 * sg n.2.1) := by
    rw [← W.w1 σ i j, mul_sum, mul_sum, ← sum_add_distrib, ← sum_add_distrib]
    refine sum_le_sum fun n _ => ?_
    have : sg n.1 * sg n.2.2 + sg (σ i) * sg (σ j) * (sg n.2.1 * sg n.2.2) ≤ 1 + sg (σ i) * sg (σ j) * (sg n.1 * sg n.2.1) := by
      cases n.1 <;> cases n.2.1 <;> cases n.2.2 <;> cases σ i <;> cases σ j <;> norm_num [sg]
    nlinarith [mul_le_mul_of_nonneg_left this (W.w0 σ i j n)]
  linarith

omit [Fintype I] [DecidableEq I] in
/-- a sum of `N` signs differs from any whole number of the other parity by at least 1 -/
theorem parity (T : Finset I) (f : I → Bool) (m : ℤ) (odd : Odd ((T.card : ℤ) - m)) :
    2 * (m:ℝ) * ∑ i ∈ T, sg (f i) ≤ ∑ i ∈ T, ∑ j ∈ T, sg (f i) * sg (f j) + ((m:ℝ) ^ 2 - 1) := by
  have e : ∑ i ∈ T, sg (f i) = (((T.card : ℤ) - 2 * ((T.filter fun i => f i = true).card : ℤ) : ℤ) : ℝ) := by
    have : ∀ i, sg (f i) = 1 - 2 * (if f i = true then 1 else 0 : ℝ) := fun i => by cases f i <;> norm_num [sg]
    simp only [this, sum_sub_distrib, ← mul_sum, sum_boole, sum_const, nsmul_eq_mul]; push_cast; ring
  rw [← sum_mul_sum, e]
  set c : ℤ := ((T.filter fun i => f i = true).card : ℤ)
  obtain ⟨q, hq⟩ := odd
  have hz : (1:ℤ) ≤ ((T.card : ℤ) - 2 * c - m) ^ 2 := by
    have : (T.card : ℤ) - 2 * c - m = 2 * (q - c) + 1 := by linarith
    rw [this]; nlinarith [mul_self_nonneg (q - c), Int.le_self_sq (-(q-c)), Int.le_self_sq (q-c)]
  have hr : (1:ℝ) ≤ ((((T.card : ℤ) - 2 * c : ℤ) : ℝ) - m) ^ 2 := by exact_mod_cast hz
  nlinarith

/-- **Main inequality**, for any set `T` of pairs and any whole number `m` of the parity opposite to the size of `T`. -/
theorem parity_bound (T : Finset I) (m : ℤ) (odd : Odd ((T.card : ℤ) - m)) :
    (m:ℝ) * ∑ i ∈ T, S W i ≤ (T.card : ℝ) ^ 2 + T.card - 2 + 2 * (m:ℝ) ^ 2 + (2 * d + e) * (T.card * (T.card - 1)) := by
  have C : (0:ℝ) < Fintype.card (Ask I) := by exact_mod_cast Fintype.card_pos
  -- one list of questions
  have one : ∀ (μ : H → ℝ) (_ : ∀ h, 0 ≤ μ h) (_ : ∑ h, μ h = 1) (f : H → I → Bool),
      2 * (m:ℝ) * ∑ i ∈ T, ∑ h, μ h * sg (f h i) ≤ ∑ i ∈ T, ∑ j ∈ T, ∑ h, μ h * (sg (f h i) * sg (f h j)) + ((m:ℝ) ^ 2 - 1) := by
    intro μ p0 p1 f
    have r : ∑ i ∈ T, ∑ j ∈ T, ∑ h, μ h * (sg (f h i) * sg (f h j)) = ∑ h, μ h * ∑ i ∈ T, ∑ j ∈ T, sg (f h i) * sg (f h j) := by
      calc _ = ∑ i ∈ T, ∑ h, ∑ j ∈ T, μ h * (sg (f h i) * sg (f h j)) := sum_congr rfl fun i _ => sum_comm
        _ = ∑ h, ∑ i ∈ T, ∑ j ∈ T, μ h * (sg (f h i) * sg (f h j)) := sum_comm
        _ = _ := by simp only [mul_sum]
    have l : ∑ i ∈ T, ∑ h, μ h * sg (f h i) = ∑ h, μ h * ∑ i ∈ T, sg (f h i) := by rw [sum_comm]; simp only [mul_sum]
    have k : (m:ℝ) ^ 2 - 1 = ∑ h, μ h * ((m:ℝ) ^ 2 - 1) := by rw [← sum_mul, p1, one_mul]
    rw [r, l, k, mul_sum, ← sum_add_distrib]
    refine sum_le_sum fun h _ => ?_
    have := mul_le_mul_of_nonneg_left (parity T (f h) m odd) (p0 h)
    linarith
  have dia : ∀ (μ : H → ℝ) (_ : ∑ h, μ h = 1) (f : H → I → Bool) i, ∑ h, μ h * (sg (f h i) * sg (f h i)) = 1 := by
    intro μ p1 f i; simp only [sgs, mul_one, p1]
  let k : I → I → ℝ := fun i j => ∑ n, W.w (fun _ => false) i j n * (sg n.1 * sg n.2.1)
  have step : ∀ σ : Ask I, 2 * (m:ℝ) * ∑ i ∈ T, (∑ h, W.mX σ h * sg (U W σ h i) + ∑ h, W.mP σ h * sg (V W σ h i))
      ≤ ∑ i ∈ T, ∑ j ∈ T, (if i = j then 2 else 1 + (2 * d + e) + sg (σ i) * sg (σ j) * k i j) + 2 * ((m:ℝ) ^ 2 - 1) := by
    intro σ
    have a := one (W.mX σ) (W.X0 σ) (W.X1 σ) (U W σ)
    have b := one (W.mP σ) (W.P0 σ) (W.P1 σ) (V W σ)
    have c : ∑ i ∈ T, ∑ j ∈ T, (∑ h, W.mX σ h * (sg (U W σ h i) * sg (U W σ h j)) + ∑ h, W.mP σ h * (sg (V W σ h i) * sg (V W σ h j)))
        ≤ ∑ i ∈ T, ∑ j ∈ T, (if i = j then 2 else 1 + (2 * d + e) + sg (σ i) * sg (σ j) * k i j) := by
      refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
      by_cases h : i = j
      · subst h; rw [if_pos rfl, dia _ (W.X1 σ), dia _ (W.P1 σ)]; norm_num
      · rw [if_neg h]; exact pair W σ i j h
    simp only [sum_add_distrib] at c ⊢; linarith
  have tot := sum_le_sum fun σ (_ : σ ∈ (univ : Finset (Ask I))) => step σ
  have lhs : ∑ σ : Ask I, 2 * (m:ℝ) * ∑ i ∈ T, (∑ h, W.mX σ h * sg (U W σ h i) + ∑ h, W.mP σ h * sg (V W σ h i))
      = Fintype.card (Ask I) * ((m:ℝ) * ∑ i ∈ T, S W i) := by
    have : ∀ i, Fintype.card (Ask I) * S W i = 2 * ∑ σ : Ask I, (∑ h, W.mX σ h * sg (U W σ h i) + ∑ h, W.mP σ h * sg (V W σ h i)) := by
      intro i; unfold S; rw [← mul_assoc, mul_div_cancel₀ _ C.ne']; congr 1
      refine sum_congr rfl fun σ _ => ?_
      simp only [U, V, sgx, mul_sum]; congr 1; exact sum_congr rfl fun h _ => by ring
    rw [mul_left_comm, mul_sum (s := T)]; simp only [this]
    rw [← mul_sum, ← mul_sum, sum_comm]; ring
  have rhs : ∑ σ : Ask I, (∑ i ∈ T, ∑ j ∈ T, (if i = j then 2 else 1 + (2 * d + e) + sg (σ i) * sg (σ j) * k i j) + 2 * ((m:ℝ) ^ 2 - 1))
      = Fintype.card (Ask I) * ((T.card : ℝ) ^ 2 + T.card - 2 + 2 * (m:ℝ) ^ 2 + (2 * d + e) * (T.card * (T.card - 1))) := by
    have t : ∀ i j, ∑ σ : Ask I, (if i = j then (2:ℝ) else 1 + (2 * d + e) + sg (σ i) * sg (σ j) * k i j) = Fintype.card (Ask I) * ((1 + (2 * d + e)) + if i = j then (1 - (2 * d + e)) else 0) := by
      intro i j
      by_cases h : i = j
      · simp only [h, if_true, sum_const, card_univ, nsmul_eq_mul]; ring
      · simp only [h, if_false, sum_add_distrib, ← sum_mul, balanced i j h, sum_const, card_univ, nsmul_eq_mul]; ring
    rw [sum_add_distrib, sum_comm]
    have : ∀ i ∈ T, ∑ σ : Ask I, ∑ j ∈ T, (if i = j then (2:ℝ) else 1 + (2 * d + e) + sg (σ i) * sg (σ j) * k i j) = Fintype.card (Ask I) * (T.card * (1 + (2 * d + e)) + (1 - (2 * d + e))) := by
      intro i hi; rw [sum_comm]; simp only [t, ← mul_sum, sum_add_distrib, sum_ite_eq, hi, if_true]; simp only [sum_const, nsmul_eq_mul]; ring
    rw [sum_congr rfl this]; simp only [sum_const, card_univ, nsmul_eq_mul]; ring
  rw [lhs, rhs] at tot
  exact le_of_mul_le_mul_left tot C

/-- the same if every pair of the set reaches `s` -/
theorem all_reach (T : Finset I) (m : ℤ) (odd : Odd ((T.card : ℤ) - m)) (m0 : 0 < m) (s : ℝ) (h : ∀ i ∈ T, s ≤ S W i) :
    (m:ℝ) * (T.card * s) ≤ (T.card : ℝ) ^ 2 + T.card - 2 + 2 * (m:ℝ) ^ 2 + (2 * d + e) * (T.card * (T.card - 1)) := by
  refine le_trans (mul_le_mul_of_nonneg_left ?_ (by exact_mod_cast m0.le)) (parity_bound W T m odd)
  have := card_nsmul_le_sum T (S W) s h; rwa [nsmul_eq_mul] at this

/-- **Two pairs:** the values add up to at most 6, so at most one pair in the world has `S > 3`. -/
theorem two_pairs_le_six (W : World I H 0 0) (i j : I) (h : i ≠ j) : S W i + S W j ≤ 6 := by
  have := parity_bound W {i, j} 1 (by rw [card_pair h]; decide)
  rw [sum_pair h, card_pair h] at this; push_cast at this; linarith

/-- **At most eight pairs reach 3.** -/
theorem at_most_eight_pairs (W : World I H 0 0) (T : Finset I) (h : ∀ i ∈ T, 3 ≤ S W i) : T.card ≤ 8 := by
  by_contra q; push Not at q
  obtain ⟨T', sub, c⟩ := exists_subset_card_eq (s := T) (n := 9) q
  have := all_reach W T' 6 (by rw [c]; decide) (by norm_num) 3 fun i hi => h i (sub hi)
  rw [c] at this; norm_num at this

/-- **The mean over many pairs:** if the values on `T` add up to at least `n s` with `s ≥ 0`, then `n (s² - 8 - 8 (2d+e)) ≤ 8`. -/
theorem sum_margin (d0 : 0 ≤ d) (e0 : 0 ≤ e) (T : Finset I) (s : ℝ) (s0 : 0 ≤ s) (hs : (T.card : ℝ) * s ≤ ∑ i ∈ T, S W i) : T.card * (s ^ 2 - 8 - 8 * (2 * d + e)) ≤ 8 := by
  have z0 : 0 ≤ 2 * d + e := by linarith
  rcases Nat.eq_zero_or_pos T.card with z | pos
  · rw [z]; norm_num
  by_cases big : s ^ 2 ≤ 8
  · have : (T.card:ℝ) * (s ^ 2 - 8 - 8 * (2 * d + e)) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith)
    linarith
  push Not at big
  have s2 : 2 < s := by nlinarith
  have n0 : (1:ℝ) ≤ T.card := by exact_mod_cast pos
  -- choose the whole number of the right parity next to r = n s / 4 : |m - r| ≤ 1
  set n : ℝ := (T.card : ℝ)
  set r : ℝ := n * s / 4
  have r0 : 0 ≤ r := by positivity
  obtain ⟨m, odd, dd⟩ : ∃ m : ℤ, Odd ((T.card : ℤ) - m) ∧ (r - m) ^ 2 ≤ 1 := by
    set f : ℤ := ⌊r⌋
    have a := Int.floor_le r; have b := Int.lt_floor_add_one r
    rcases Int.even_or_odd ((T.card : ℤ) - f) with e | o
    · refine ⟨f + 1, ?_, ?_⟩
      · obtain ⟨q, hq⟩ := e; exact ⟨q - 1, by linarith⟩
      · push_cast; nlinarith
    · exact ⟨f, o, by nlinarith⟩
  have m0 : (0:ℝ) ≤ m := by
    have r1 : 1/2 < r := by simp only [r]; nlinarith
    have : (-1:ℝ) < m := by nlinarith [abs_le.1 (abs_le_one_iff_mul_self_le_one.2 (by nlinarith : (r - m) * (r - m) ≤ 1))]
    have : (-1:ℤ) < m := by exact_mod_cast this
    exact_mod_cast (by omega : (0:ℤ) ≤ m)
  have key := (mul_le_mul_of_nonneg_left hs m0).trans (parity_bound W T m odd)
  have er : n * s = 4 * r := by simp only [r]; ring
  rw [er] at key
  -- 4 m r <= n^2 + n - 2 + 2 m^2  and (r-m)^2 <= 1  give  2 r^2 <= n^2 + n
  have nn : (2 * d + e) * (n * (n - 1)) ≤ (2 * d + e) * n ^ 2 := mul_le_mul_of_nonneg_left (by nlinarith) z0
  have q : 2 * r ^ 2 ≤ n ^ 2 + n + (2 * d + e) * n ^ 2 := by nlinarith
  have q2 : n * (n * s ^ 2) ≤ n * (8 * (n + 1) + 8 * (2 * d + e) * n) := by
    have : r ^ 2 = n ^ 2 * s ^ 2 / 16 := by simp only [r]; ring
    nlinarith
  have := le_of_mul_le_mul_left q2 (by linarith); linarith
/-- **Any margin above 2√2 is met by few pairs only,** however many pairs there are. -/
theorem few_pairs (d0 : 0 ≤ d) (e0 : 0 ≤ e) (T : Finset I) (s : ℝ) (s0 : 0 ≤ s) (h : ∀ i ∈ T, s ≤ S W i) :
    T.card * (s ^ 2 - 8 - 8 * (2 * d + e)) ≤ 8 :=
  sum_margin W d0 e0 T s s0 (by have := card_nsmul_le_sum T (S W) s h; rwa [nsmul_eq_mul] at this)

/-- **Mean value** of the pairs in a nonempty set: at most `√(8 + 8 / n)`, which tends to `2√2`. -/
theorem mean_value_le (W : World I H 0 0) (T : Finset I) (ne : T.Nonempty) :
    (∑ i ∈ T, S W i) / T.card ≤ √(8 + 8 / T.card) := by
  have pos : (0:ℝ) < T.card := by exact_mod_cast ne.card_pos
  rcases le_total 0 ((∑ i ∈ T, S W i) / T.card) with z | z
  · refine Real.le_sqrt_of_sq_le ?_
    have := sum_margin W le_rfl le_rfl T _ z (by rw [mul_div_cancel₀ _ pos.ne'])
    set s := (∑ i ∈ T, S W i) / T.card
    have : s ^ 2 - 8 ≤ 8 / T.card := by rw [le_div_iff₀ pos]; linarith
    linarith
  · exact z.trans (Real.sqrt_nonneg _)

/-! ### The bound for two pairs is attained -/

/-- Hidden: the two far answers (fair and independent) and one of four equally likely cases. -/
abbrev Hid := (Bool × Bool) × (Bool × Bool)
def ans (h : Hid) (i : Bool) : Bool := if i then h.1.1 else h.1.2
/-- In two of the four cases both p answers fit, in the other two exactly one does. -/
def miss (h : Hid) (i : Bool) : Bool := h.2.2 && (h.2.1 == i)

noncomputable def twoWorld : World Bool Hid 0 0 where
  mX := fun _ _ => 1 / 16
  mP := fun _ _ => 1 / 16
  aX := fun _ h i => ans h i
  x := fun _ h i => ans h i
  aP := fun _ h i => ans h i
  p := fun σ h i => xor (ans h i) (xor (σ i) (miss h i))
  w := fun _ _ _ n => if n.1 = n.2.2 then 1 / 4 else 0
  X0 := fun _ _ => by norm_num
  X1 := fun _ => by simp [Fintype.card_prod]
  P0 := fun _ _ => by norm_num
  P1 := fun _ => by simp [Fintype.card_prod]
  w0 := fun _ _ _ n => by split_ifs <;> norm_num
  w1 := fun _ _ _ => by simp [Fintype.sum_prod_type]; norm_num
  keepX := fun σ i j h => by
    cases i <;> cases j <;> first | exact absurd rfl h | skip
    all_goals simp [Fintype.sum_prod_type, ans, sg]; norm_num
  keepP := fun σ i j h => by
    cases i <;> cases j <;> first | exact absurd rfl h | skip
    all_goals
      cases h1 : σ true <;> cases h0 : σ false <;>
        simp [Fintype.sum_prod_type, ans, miss, sg, h1, h0] <;> norm_num
  silent := fun σ τ i j _ => by simp

theorem two_pairs_attained : ∀ i, S twoWorld i = 3 := by
  intro i
  have X : ∀ σ : Ask Bool, ∑ h, twoWorld.mX σ h * (sg (twoWorld.aX σ h i) * sg (twoWorld.x σ h i)) = 1 := fun σ => by
    cases i <;> simp [twoWorld, sgs, Fintype.card_prod] <;> norm_num
  have P : ∀ σ : Ask Bool, sg (σ i) * ∑ h, twoWorld.mP σ h * (sg (twoWorld.aP σ h i) * sg (twoWorld.p σ h i)) = 1 / 2 := fun σ => by
    cases i <;> [cases q : σ false; cases q : σ true] <;>
      simp [twoWorld, Fintype.sum_prod_type, ans, miss, sg, q] <;> norm_num
  unfold S; simp only [X, P, sum_const, card_univ, nsmul_eq_mul]
  have C : (Fintype.card (Ask Bool) : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  field_simp; norm_num
end ManyPairCeiling

#print axioms ManyPairCeiling.parity_bound
#print axioms ManyPairCeiling.two_pairs_le_six
#print axioms ManyPairCeiling.at_most_eight_pairs
#print axioms ManyPairCeiling.few_pairs
#print axioms ManyPairCeiling.mean_value_le
#print axioms ManyPairCeiling.two_pairs_attained
