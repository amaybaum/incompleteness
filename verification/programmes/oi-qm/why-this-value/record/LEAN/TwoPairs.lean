import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-! # Two pairs asked jointly
A pair is a table `c P Q`: mean of the product of the results of question `P` on the left half and `Q` on the right half.
Questions: `0` = none (always 1), `1` = x, `2` = Y, `3` = p. -/
namespace TwoPairs
open Finset

abbrev Table := Fin 4 → Fin 4 → ℝ
def sgn (r : Bool) : ℝ := if r then -1 else 1

/-- Both parities (xx and pp) of two cells asked jointly, results `s`, `t`: result for the parity question `P P`.
Twisted sign: YY has the result `-s t`. -/
def k (s t : ℝ) : Fin 4 → ℝ := ![1, s, -(s * t), t]

/-- Chance of the results: left halves `(s, t)`, right halves `(s', t')`. `m P Q`: mean of (parity PP left) * (parity QQ right) -/
noncomputable def chance (m : Table) (s t s' t' : Bool) : ℝ :=
  (∑ P, ∑ Q, k (sgn s) (sgn t) P * k (sgn s') (sgn t') Q * m P Q) / 16

/-- two independent pairs: the means multiply -/
def joined (c c' : Table) : Table := fun P Q => c P Q * c' P Q

/-- all 16 chances are not negative -/
def Passes (c c' : Table) : Prop := ∀ s t s' t', 0 ≤ chance (joined c c') s t s' t'

/-- value of the Bell test -/
def S (c : Table) : ℝ := c 1 1 + c 1 3 + c 3 1 - c 3 3

/-! ## Why this is the formula -/

/-- Independent pairs: results `a l * b l` of one pair and `a' l' * b' l'` of the other; the mean of the product of the left
parity `a a'` and the right parity `b b'` is the product of the two means. -/
theorem means_multiply {L L' : Type*} [Fintype L] [Fintype L'] (μ : L → ℝ) (ν : L' → ℝ) (a b : L → ℝ) (a' b' : L' → ℝ) :
    ∑ l, ∑ l', μ l * ν l' * ((a l * a' l') * (b l * b' l')) = (∑ l, μ l * (a l * b l)) * ∑ l', ν l' * (a' l' * b' l') := by
  rw [sum_mul_sum]; exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-- mean of (parity P left) * (parity Q right), if the four results have chances `q` -/
def mean (q : Bool → Bool → Bool → Bool → ℝ) (P Q : Fin 4) : ℝ :=
  ∑ s, ∑ t, ∑ s', ∑ t', q s t s' t' * (k (sgn s) (sgn t) P * k (sgn s') (sgn t') Q)

theorem back (f : Bool → Bool → ℝ) (s t : Bool) :
    ∑ P, k (sgn s) (sgn t) P * ∑ a, ∑ b, f a b * k (sgn a) (sgn b) P = 4 * f s t := by
  simp only [Fin.sum_univ_four, Fintype.sum_bool]
  cases s <;> cases t <;> simp [k, sgn] <;> ring

theorem forth (g : Fin 4 → ℝ) (P : Fin 4) :
    ∑ s, ∑ t, k (sgn s) (sgn t) P * ∑ P', k (sgn s) (sgn t) P' * g P' = 4 * g P := by
  simp only [Fin.sum_univ_four, Fintype.sum_bool]
  fin_cases P <;> simp [k, sgn] <;> ring

theorem chance_eq (m : Table) (s t s' t' : Bool) : chance m s t s' t' =
    (∑ P, k (sgn s) (sgn t) P * ∑ Q, k (sgn s') (sgn t') Q * m P Q) / 16 := by
  simp only [chance, mul_sum, mul_assoc]

/-- **The formula is forced:** chances of the four results with the means `m` are given by `chance m` and by nothing else. -/
theorem chance_unique (q : Bool → Bool → Bool → Bool → ℝ) (m : Table) (h : ∀ P Q, mean q P Q = m P Q) (s t s' t' : Bool) :
    q s t s' t' = chance m s t s' t' := by
  have r : ∀ P Q, m P Q = ∑ a', ∑ b', (∑ a, ∑ b, q a b a' b' * k (sgn a) (sgn b) P) * k (sgn a') (sgn b') Q := by
    intro P Q
    rw [← h, mean]
    simp only [Fintype.sum_bool]; ring
  rw [chance_eq]
  simp only [r, back]
  have e := back (fun a b => q a b s' t') s t
  simp only [mul_left_comm _ (4 : ℝ), ← mul_sum] at e ⊢
  rw [e]; ring

/-- and it does have these means -/
theorem chance_means (m : Table) (P Q : Fin 4) : mean (chance m) P Q = m P Q := by
  have r : ∀ s t s' t', chance m s t s' t' * (k (sgn s) (sgn t) P * k (sgn s') (sgn t') Q) = k (sgn s) (sgn t) P / 16 *
      (k (sgn s') (sgn t') Q * ∑ Q', k (sgn s') (sgn t') Q' * ∑ P', k (sgn s) (sgn t) P' * m P' Q') := by
    intro s t s' t'
    simp only [chance, Fin.sum_univ_four]; ring
  simp only [mean, r, ← mul_sum, forth]
  have e := forth (fun P' => m P' Q) P
  simp only [Fintype.sum_bool] at e ⊢
  linarith

/-! ## The limit -/

theorem expand (m : Table) (s t s' t' : Bool) (h : 0 ≤ chance m s t s' t') :
    0 ≤ m 0 0 + sgn s' * m 0 1 - sgn s' * sgn t' * m 0 2 + sgn t' * m 0 3
      + sgn s * (m 1 0 + sgn s' * m 1 1 - sgn s' * sgn t' * m 1 2 + sgn t' * m 1 3)
      - sgn s * sgn t * (m 2 0 + sgn s' * m 2 1 - sgn s' * sgn t' * m 2 2 + sgn t' * m 2 3)
      + sgn t * (m 3 0 + sgn s' * m 3 1 - sgn s' * sgn t' * m 3 2 + sgn t' * m 3 3) := by
  have e := mul_nonneg h (by norm_num : (0 : ℝ) ≤ 16)
  rw [chance, div_mul_cancel₀ _ (by norm_num)] at e
  simp only [Fin.sum_univ_four, k] at e
  simp at e
  linarith

/-- for any means `m`: from (e,e,-e,-e) and (e,e,e,e) -/
theorem four_means (m : Table) (one : m 0 0 = 1) (h : ∀ s t s' t', 0 ≤ chance m s t s' t') :
    |m 1 1 + m 1 3 + m 3 1 + m 3 3| ≤ 1 + m 2 2 - m 2 0 - m 0 2 := by
  have a := expand m _ _ _ _ (h false false true true)
  have b := expand m _ _ _ _ (h true true false false)
  have c := expand m _ _ _ _ (h false false false false)
  have d := expand m _ _ _ _ (h true true true true)
  simp only [sgn, if_true, Bool.false_eq_true, if_false] at a b c d
  rw [abs_le]; constructor <;> linarith

/-- the mean of (YY left)(YY right) is at most 1: this too follows from the 16 chances -/
theorem YY_le (m : Table) (one : m 0 0 = 1) (h : ∀ s t s' t', 0 ≤ chance m s t s' t') : m 2 2 ≤ 1 := by
  have a1 := expand m _ _ _ _ (h false false false true)
  have a2 := expand m _ _ _ _ (h false false true false)
  have a3 := expand m _ _ _ _ (h true true false true)
  have a4 := expand m _ _ _ _ (h true true true false)
  have b1 := expand m _ _ _ _ (h false true false false)
  have b2 := expand m _ _ _ _ (h true false false false)
  have b3 := expand m _ _ _ _ (h false true true true)
  have b4 := expand m _ _ _ _ (h true false true true)
  simp only [sgn, if_true, Bool.false_eq_true, if_false] at a1 a2 a3 a4 b1 b2 b3 b4
  linarith

/-- **Two different pairs** -/
theorem two_pairs (c c' : Table) (one : c 0 0 = 1) (one' : c' 0 0 = 1) (h : Passes c c') :
    |c 1 1 * c' 1 1 + c 1 3 * c' 1 3 + c 3 1 * c' 3 1 + c 3 3 * c' 3 3|
        ≤ 1 + c 2 2 * c' 2 2 - c 2 0 * c' 2 0 - c 0 2 * c' 0 2 ∧ c 2 2 * c' 2 2 ≤ 1 := by
  have o : joined c c' 0 0 = 1 := by simp [joined, one, one']
  exact ⟨four_means _ o h, YY_le _ o h⟩

/-- **Two equal pairs** -/
theorem equal_pairs (c : Table) (one : c 0 0 = 1) (h : Passes c c) :
    c 1 1 ^ 2 + c 1 3 ^ 2 + c 3 1 ^ 2 + c 3 3 ^ 2 ≤ 1 + c 2 2 ^ 2 - c 2 0 ^ 2 - c 0 2 ^ 2 ∧
    c 1 1 ^ 2 + c 1 3 ^ 2 + c 3 1 ^ 2 + c 3 3 ^ 2 ≤ 2 := by
  obtain ⟨a, b⟩ := two_pairs c c one one h
  have a := (abs_le.1 a).2
  constructor <;> nlinarith [sq_nonneg (c 2 0), sq_nonneg (c 0 2)]

/-- **The quantum limit from two equal pairs** -/
theorem limit (c : Table) (one : c 0 0 = 1) (h : Passes c c) : |S c| ≤ 2 * √2 := by
  have q := (equal_pairs c one h).2
  have r : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine abs_le_of_sq_le_sq ?_ (by positivity)
  rw [mul_pow, r, S]
  nlinarith [sq_nonneg (c 1 1 - c 1 3), sq_nonneg (c 1 1 - c 3 1), sq_nonneg (c 1 1 + c 3 3), sq_nonneg (c 1 3 - c 3 1),
    sq_nonneg (c 1 3 + c 3 3), sq_nonneg (c 3 1 + c 3 3)]

/-! ## Controls: pairs with xx = xp = px = r, pp = -r, YY = 1, rest 0; value 4 r -/
def tab (r : ℝ) : Table := ![![1, 0, 0, 0], ![0, r, 0, r], ![0, 0, 1, 0], ![0, r, 0, -r]]
theorem entries (r : ℝ) : tab r 0 0 = 1 ∧ tab r 1 0 = 0 ∧ tab r 2 0 = 0 ∧ tab r 3 0 = 0 ∧ tab r 0 1 = 0 ∧ tab r 0 2 = 0 ∧
    tab r 0 3 = 0 ∧ tab r 1 1 = r ∧ tab r 1 2 = 0 ∧ tab r 1 3 = r ∧ tab r 2 1 = 0 ∧ tab r 2 2 = 1 ∧ tab r 2 3 = 0 ∧
    tab r 3 1 = r ∧ tab r 3 2 = 0 ∧ tab r 3 3 = -r :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
theorem S_tab (r : ℝ) : S (tab r) = 4 * r := by simp only [S, entries]; ring

theorem chance_tab (r r' : ℝ) (s t s' t' : Bool) : chance (joined (tab r) (tab r')) s t s' t' =
    (1 + r * r' * ((sgn s + sgn t) * (sgn s' + sgn t')) + sgn s * sgn t * sgn s' * sgn t') / 16 := by
  have k0 : ∀ a b, k a b 0 = 1 := fun _ _ => rfl
  have k1 : ∀ a b, k a b 1 = a := fun _ _ => rfl
  have k2 : ∀ a b, k a b 2 = -(a * b) := fun _ _ => rfl
  have k3 : ∀ a b, k a b 3 = b := fun _ _ => rfl
  simp only [chance, joined, Fin.sum_univ_four, entries, k0, k1, k2, k3]; ring

/-- two such pairs pass exactly when `|r r'| ≤ 1/2`, that is `|S S'| ≤ 8` -/
theorem tab_passes (r r' : ℝ) : Passes (tab r) (tab r') ↔ |r * r'| ≤ 1 / 2 := by
  rw [abs_le]
  constructor
  · intro h
    have a := h false false true true
    have b := h false false false false
    rw [chance_tab] at a b
    simp only [sgn, if_true, Bool.false_eq_true, if_false] at a b
    constructor <;> linarith
  · rintro ⟨a, b⟩ s t s' t'
    rw [chance_tab]
    cases s <;> cases t <;> cases s' <;> cases t' <;> simp only [sgn, if_true, Bool.false_eq_true, if_false] <;> linarith

theorem half : √2 / 2 * (√2 / 2) = 1 / 2 := by
  have : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  linarith

/-- **Control quantum:** passes and reaches the limit -/
theorem control_quantum : Passes (tab (√2 / 2)) (tab (√2 / 2)) ∧ S (tab (√2 / 2)) = 2 * √2 := by
  refine ⟨(tab_passes _ _).2 ?_, by rw [S_tab]; ring⟩
  rw [half]; norm_num

/-- **One quantum pair is enough:** whatever can be asked jointly with it has at most the quantum value. -/
theorem limit_from_quantum_partner (c : Table) (one : c 0 0 = 1) (h : Passes c (tab (√2 / 2))) : |S c| ≤ 2 * √2 := by
  obtain ⟨a, b⟩ := two_pairs c _ one rfl h
  simp only [entries, mul_one, mul_zero, sub_zero, mul_neg] at a b
  have e : c 1 1 * (√2 / 2) + c 1 3 * (√2 / 2) + c 3 1 * (√2 / 2) + -(c 3 3 * (√2 / 2)) = S c * (√2 / 2) := by
    rw [S]; ring
  rw [e, abs_mul, abs_of_pos (by positivity : 0 < √2 / 2)] at a
  have r : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have m := mul_le_mul_of_nonneg_right (a.trans (by linarith : 1 + c 2 2 ≤ 2)) (Real.sqrt_nonneg 2)
  have : |S c| * (√2 / 2) * √2 = |S c| := by linear_combination |S c| / 2 * r
  linarith

/-- **All 15 joint questions of ONE pair** (its two halves brought together): 9 with one question on each half, 6 with two
parities; the third parity has the sign of the twisted rule. -/
def OnePair (c : Table) : Prop := ∀ s' t' : Bool, let s := sgn s'; let t := sgn t'
  (∀ P Q, P ≠ 0 → Q ≠ 0 → 0 ≤ (1 + s * c P 0 + t * c 0 Q + s * t * c P Q) / 4) ∧
  0 ≤ (1 + s * c 1 1 + t * c 3 3 - s * t * c 2 2) / 4 ∧ 0 ≤ (1 + s * c 1 3 + t * c 3 1 + s * t * c 2 2) / 4 ∧
  0 ≤ (1 + s * c 3 2 + t * c 2 3 + s * t * c 1 1) / 4 ∧ 0 ≤ (1 + s * c 1 2 + t * c 2 1 + s * t * c 3 3) / 4 ∧
  0 ≤ (1 + s * c 1 3 + t * c 3 2 - s * t * c 2 1) / 4 ∧ 0 ≤ (1 + s * c 1 2 + t * c 2 3 - s * t * c 3 1) / 4

theorem tab_one_pair (r : ℝ) (h : |r| ≤ 1) : OnePair (tab r) := by
  obtain ⟨h1, h2⟩ := abs_le.1 h
  have F : ∀ p : Fin 4 → Prop, p 1 → p 2 → p 3 → ∀ P, P ≠ 0 → p P := by
    intro p h1 h2 h3 P hP
    match P, hP with
    | 0, hP => exact absurd rfl hP
    | 1, _ => exact h1
    | 2, _ => exact h2
    | 3, _ => exact h3
  intro s t
  refine ⟨fun P Q hP hQ => ?_, ?_⟩
  · revert Q
    revert P
    refine F _ (F _ ?_ ?_ ?_) (F _ ?_ ?_ ?_) (F _ ?_ ?_ ?_) <;>
      simp only [entries] <;>
      cases s <;> cases t <;> simp only [sgn, if_true, Bool.false_eq_true, if_false] <;> linarith
  · simp only [entries]
    cases s <;> cases t <;> simp only [sgn, if_true, Bool.false_eq_true, if_false] <;>
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- **Control 4:** value 4, one pair alone shows nothing wrong, two pairs give the chance -1/8. With a pair of value 2 it passes. -/
theorem control_four : S (tab 1) = 4 ∧ OnePair (tab 1) ∧ chance (joined (tab 1) (tab 1)) false false true true = -1 / 8 ∧
    Passes (tab 1) (tab (1 / 2)) ∧ S (tab (1 / 2)) = 2 := by
  refine ⟨by rw [S_tab]; ring, tab_one_pair 1 (by rw [abs_one]), ?_, (tab_passes _ _).2 ?_, by rw [S_tab]; ring⟩
  · rw [chance_tab]; simp only [sgn, if_true, Bool.false_eq_true, if_false]; ring
  · rw [one_mul, abs_of_pos (by norm_num)]

/-! ## Additive sign -/
/-- one pair, YY has the result `+s t` for both joint questions {xx, pp} and {xp, px} -/
def OneAdditive (c : Table) : Prop := ∀ s t : Bool,
  0 ≤ (1 + sgn s * c 1 1 + sgn t * c 3 3 + sgn s * sgn t * c 2 2) / 4 ∧
  0 ≤ (1 + sgn s * c 1 3 + sgn t * c 3 1 + sgn s * sgn t * c 2 2) / 4

/-- **With the additive sign one pair alone gives at most 2.** -/
theorem additive_limit (c : Table) (h : OneAdditive c) : |S c| ≤ 2 := by
  have a := (h true false).1; have b := (h true true).2
  have a' := (h false true).1; have b' := (h false false).2
  simp only [sgn, if_true, Bool.false_eq_true, if_false] at a b a' b'
  rw [S, abs_le]; constructor <;> linarith

/-- reached by the table with all results 1, which the twisted sign forbids for one pair already; and tab 1 (value 4) fails -/
theorem control_additive : OneAdditive (fun _ _ => 1) ∧ S (fun _ _ => 1) = 2 ∧ ¬ OnePair (fun _ _ => 1) ∧
    ¬ OneAdditive (tab 1) := by
  refine ⟨fun s t => ?_, by norm_num [S], fun h => ?_, fun h => ?_⟩
  · cases s <;> cases t <;> norm_num [sgn]
  · have := (h true true).2.1; norm_num [sgn] at this
  · have := additive_limit _ h; rw [S_tab] at this; norm_num at this

/-! ## Where the sign comes from (control: the quantum rule is written in here, only here) -/
open Matrix Kronecker in
/-- If `X`, `Z` spoil each other with `Z X = -X Z` and `Y = i X Z`, then on two cells (XX)(ZZ) = -YY and (XZ)(ZX) = +YY. -/
theorem quantum_sign {n : Type*} [Fintype n] [DecidableEq n] (X Z Y : Matrix n n ℂ) (anti : Z * X = -(X * Z))
    (y : Y = Complex.I • (X * Z)) :
    (X ⊗ₖ X) * (Z ⊗ₖ Z) = -(Y ⊗ₖ Y) ∧ (X ⊗ₖ Z) * (Z ⊗ₖ X) = Y ⊗ₖ Y := by
  have e : Y ⊗ₖ Y = -((X * Z) ⊗ₖ (X * Z)) := by
    rw [y, smul_kronecker, kronecker_smul, smul_smul, Complex.I_mul_I, neg_one_smul]
  have g : (X * Z) ⊗ₖ (-(X * Z)) = -((X * Z) ⊗ₖ (X * Z)) := by
    ext i j; simp [kroneckerMap_apply]
  rw [← mul_kronecker_mul, ← mul_kronecker_mul, anti, e, neg_neg, g]
  exact ⟨rfl, rfl⟩
end TwoPairs

#print axioms TwoPairs.means_multiply
#print axioms TwoPairs.chance_unique
#print axioms TwoPairs.chance_means
#print axioms TwoPairs.four_means
#print axioms TwoPairs.YY_le
#print axioms TwoPairs.two_pairs
#print axioms TwoPairs.equal_pairs
#print axioms TwoPairs.limit
#print axioms TwoPairs.tab_passes
#print axioms TwoPairs.control_quantum
#print axioms TwoPairs.limit_from_quantum_partner
#print axioms TwoPairs.tab_one_pair
#print axioms TwoPairs.control_four
#print axioms TwoPairs.additive_limit
#print axioms TwoPairs.control_additive
#print axioms TwoPairs.quantum_sign
