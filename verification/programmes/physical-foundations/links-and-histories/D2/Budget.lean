import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
/-! CARRIED OR SENT?  Written by D2.
After the contact the couple is in contents j (finitely many), with spread w.  J is ANY set: j may belong to the couple and to neither partner.
First one partner is asked question a (0/1).  The law may use chance: with chance K a j r the course r happens; it shows the answer s r (between -1 and 1) and leaves the couple in contents (next r).
Then the other partner is asked b; its average answer in contents j is β b j.  Choices are independent of j (w doesn't depend on a, b); every run is counted. -/
namespace Budget
open Finset
variable {J R : Type} [Fintype J] [Fintype R]
structure Law (J R : Type) [Fintype J] [Fintype R] where
  w : J → ℝ
  w0 : ∀ j, 0 ≤ w j
  w1 : ∑ j, w j = 1
  K : Bool → J → R → ℝ
  K0 : ∀ a j r, 0 ≤ K a j r
  K1 : ∀ a j, ∑ r, K a j r = 1
  s : R → ℝ
  sb : ∀ r, -1 ≤ s r ∧ s r ≤ 1
  next : R → J
  β : Bool → J → ℝ
  βb : ∀ b j, -1 ≤ β b j ∧ β b j ≤ 1
namespace Law
variable (L : Law J R)
/-- average of the product of the two answers -/
def E (a b : Bool) : ℝ := ∑ j, L.w j * ∑ r, L.K a j r * (L.s r * L.β b (L.next r))
/-- mean size of the change which the act a makes, after parting, in the other partner's average answer to b -/
def change (a b : Bool) : ℝ := ∑ j, L.w j * ∑ r, L.K a j r * |L.β b (L.next r) - L.β b j|
def S : ℝ := L.E false false + L.E true false + L.E false true - L.E true true
def alpha (a : Bool) (j : J) : ℝ := ∑ r, L.K a j r * L.s r
theorem point {a a' z h : ℝ} (a1 : -1 ≤ a) (a2 : a ≤ 1) (b1 : -1 ≤ a') (b2 : a' ≤ 1) (z1 : -1 ≤ z) (z2 : z ≤ 1) (h1 : -1 ≤ h) (h2 : h ≤ 1) :
    a * z + a' * z + a * h - a' * h ≤ 2 := by
  rcases le_total 0 (a + a') with p | p <;> rcases le_total 0 (a - a') with q | q
  · nlinarith [mul_nonneg p (sub_nonneg.2 z2), mul_nonneg q (sub_nonneg.2 h2)]
  · nlinarith [mul_nonneg p (sub_nonneg.2 z2), mul_nonneg (neg_nonneg.2 q) (by linarith : (0:ℝ) ≤ 1 + h)]
  · nlinarith [mul_nonneg (neg_nonneg.2 p) (by linarith : (0:ℝ) ≤ 1 + z), mul_nonneg q (sub_nonneg.2 h2)]
  · nlinarith [mul_nonneg (neg_nonneg.2 p) (by linarith : (0:ℝ) ≤ 1 + z), mul_nonneg (neg_nonneg.2 q) (by linarith : (0:ℝ) ≤ 1 + h)]
theorem alpha_bd (a : Bool) (j : J) : -1 ≤ L.alpha a j ∧ L.alpha a j ≤ 1 := by
  have h := L.K1 a j
  constructor
  · have : ∑ r, L.K a j r * (-1) ≤ L.alpha a j := sum_le_sum fun r _ => mul_le_mul_of_nonneg_left (L.sb r).1 (L.K0 a j r)
    rw [← sum_mul, h] at this; linarith
  · have : L.alpha a j ≤ ∑ r, L.K a j r * 1 := sum_le_sum fun r _ => mul_le_mul_of_nonneg_left (L.sb r).2 (L.K0 a j r)
    rw [← sum_mul, h] at this; linarith
theorem near (a b : Bool) : |L.E a b - ∑ j, L.w j * (L.alpha a j * L.β b j)| ≤ L.change a b := by
  have e : L.E a b - ∑ j, L.w j * (L.alpha a j * L.β b j) = ∑ j, L.w j * ∑ r, L.K a j r * (L.s r * (L.β b (L.next r) - L.β b j)) := by
    unfold E alpha; rw [← sum_sub_distrib]; refine sum_congr rfl fun j _ => ?_
    rw [← mul_sub, sum_mul, ← sum_sub_distrib]; congr 1; exact sum_congr rfl fun r _ => by ring
  rw [e]; refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun j _ => ?_)
  rw [abs_mul, abs_of_nonneg (L.w0 j)]; refine mul_le_mul_of_nonneg_left ((abs_sum_le_sum_abs _ _).trans (sum_le_sum fun r _ => ?_)) (L.w0 j)
  rw [abs_mul, abs_of_nonneg (L.K0 a j r), abs_mul]
  refine mul_le_mul_of_nonneg_left ?_ (L.K0 a j r)
  have := mul_le_mul_of_nonneg_right (abs_le.2 (L.sb r)) (abs_nonneg (L.β b (L.next r) - L.β b j)); linarith
/-- **Budget.** What S has above 2 is paid, one for one, by changes that one partner's act makes in the other's answers after parting. Joint contents alone pay nothing. -/
theorem budget : L.S ≤ 2 + (L.change false false + L.change true false + L.change false true + L.change true true) := by
  have p : ∑ j, L.w j * (L.alpha false j * L.β false j) + ∑ j, L.w j * (L.alpha true j * L.β false j) + ∑ j, L.w j * (L.alpha false j * L.β true j)
      - ∑ j, L.w j * (L.alpha true j * L.β true j) ≤ ∑ j, L.w j * 2 := by
    rw [← sum_add_distrib, ← sum_add_distrib, ← sum_sub_distrib]; refine sum_le_sum fun j _ => ?_
    have := mul_le_mul_of_nonneg_left (point (L.alpha_bd false j).1 (L.alpha_bd false j).2 (L.alpha_bd true j).1 (L.alpha_bd true j).2
      (L.βb false j).1 (L.βb false j).2 (L.βb true j).1 (L.βb true j).2) (L.w0 j)
    linarith
  rw [← sum_mul, L.w1] at p
  have a := abs_le.1 (L.near false false); have b := abs_le.1 (L.near true false); have c := abs_le.1 (L.near false true); have d := abs_le.1 (L.near true true)
  unfold S; linarith [a.2, b.2, c.2, d.1]
/-- **Carried only.** If no act on one partner changes the other's average answers, then S ≤ 2, whatever the two share. -/
theorem carried_only (h : ∀ a b j r, L.K a j r ≠ 0 → L.β b (L.next r) = L.β b j) : L.S ≤ 2 := by
  have z : ∀ a b, L.change a b = 0 := fun a b => by
    unfold change; refine sum_eq_zero fun j _ => ?_
    rw [sum_eq_zero fun r _ => ?_, mul_zero]
    by_cases k : L.K a j r = 0
    · rw [k, zero_mul]
    · rw [h a b j r k, sub_self, abs_zero, mul_zero]
  have := L.budget; simp only [z] at this; linarith
theorem uncopied (h : L.S = 17/8) : 1/8 ≤ L.change false false + L.change true false + L.change false true + L.change true true := by
  have := L.budget; rw [h] at this; linarith
end Law
/-- A law that meets the hypotheses with S = 4, without dice, and silent for the fair spread: contents (r, heard), r fair.
The act a shows r and leaves (r, a); the other partner then shows r, turned over if a and b are both 1. -/
noncomputable def loud : Law (Bool × Bool) (Bool × Bool) where
  w j := if j.2 then 0 else 1/2
  w0 j := by split_ifs <;> norm_num
  w1 := by simp [Fintype.sum_prod_type]; try norm_num
  K a j r := if r = (j.1, a) then 1 else 0
  K0 a j r := by split_ifs <;> norm_num
  K1 a j := by simp
  s r := if r.1 then -1 else 1
  sb r := by split_ifs <;> norm_num
  next r := r
  β b j := if (j.1 ^^ (j.2 && b)) then -1 else 1
  βb b j := by split_ifs <;> norm_num
theorem loud_four : loud.S = 4 := by
  simp only [Law.S, Law.E, loud, Fintype.sum_prod_type, Fintype.sum_bool]; norm_num
/-- the far act never changes how often the other partner answers what -/
theorem loud_silent (a b : Bool) : ∑ j, loud.w j * ∑ r, loud.K a j r * loud.β b (loud.next r) = 0 ∧ ∑ j, loud.w j * loud.β b j = 0 := by
  cases a <;> cases b <;> simp only [loud, Fintype.sum_prod_type, Fintype.sum_bool] <;> norm_num

/-! ### Sent only: a stranger can't serve as well as the partner -/
/-- One act a on body 1; listeners 2 and 3 hold answers y, z together.  Spread p a c over the answers (x,y,z): listener 2 is asked c, listener 3 the other question.
If 2 and 3 together can't notice the far choice in the average of y·z (`quiet`), their two S values together are at most 4. (Known: Toner 2009.) -/
theorem two_listeners (p : Bool → Bool → Bool × Bool × Bool → ℝ) (p0 : ∀ a c t, 0 ≤ p a c t) (p1 : ∀ a c, ∑ t, p a c t = 1)
    (sg : Bool → ℝ) (hs : ∀ b, sg b = 1 ∨ sg b = -1)
    (quiet : ∀ c, ∑ t, p false c t * (sg t.2.1 * sg t.2.2) = ∑ t, p true c t * (sg t.2.1 * sg t.2.2)) :
    (∑ t, p false false t * (sg t.1 * sg t.2.1) + ∑ t, p true false t * (sg t.1 * sg t.2.1) + ∑ t, p false true t * (sg t.1 * sg t.2.1) - ∑ t, p true true t * (sg t.1 * sg t.2.1))
    + (∑ t, p false true t * (sg t.1 * sg t.2.2) + ∑ t, p true true t * (sg t.1 * sg t.2.2) + ∑ t, p false false t * (sg t.1 * sg t.2.2) - ∑ t, p true false t * (sg t.1 * sg t.2.2)) ≤ 4 := by
  have up : ∀ a c, ∑ t, p a c t * (sg t.1 * sg t.2.1) + ∑ t, p a c t * (sg t.1 * sg t.2.2) ≤ 1 + ∑ t, p a c t * (sg t.2.1 * sg t.2.2) := by
    intro a c; rw [← p1 a c, ← sum_add_distrib, ← sum_add_distrib]; refine sum_le_sum fun t _ => ?_
    have := p0 a c t
    rcases hs t.1 with x | x <;> rcases hs t.2.1 with y | y <;> rcases hs t.2.2 with z | z <;> rw [x, y, z] <;> linarith
  have dn : ∀ a c, |∑ t, p a c t * (sg t.1 * sg t.2.1) - ∑ t, p a c t * (sg t.1 * sg t.2.2)| ≤ 1 - ∑ t, p a c t * (sg t.2.1 * sg t.2.2) := by
    intro a c; rw [abs_le]; constructor
    all_goals
      rw [← p1 a c, ← sum_sub_distrib, ← sum_sub_distrib]
      first
        | rw [← sum_neg_distrib]; refine sum_le_sum fun t _ => ?_
        | refine sum_le_sum fun t _ => ?_
      have := p0 a c t
      rcases hs t.1 with x | x <;> rcases hs t.2.1 with y | y <;> rcases hs t.2.2 with z | z <;> rw [x, y, z] <;> linarith
  have q0 := quiet false; have q1 := quiet true
  have a := up false false; have b := (abs_le.1 (dn true false)).2; have c := up false true; have d := (abs_le.1 (dn true true)).1
  linarith
#print axioms Law.budget
#print axioms Law.carried_only
#print axioms loud_four
#print axioms loud_silent
#print axioms two_listeners
end Budget
