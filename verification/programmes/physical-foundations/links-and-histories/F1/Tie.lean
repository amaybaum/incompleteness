import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Fin
/-! RECOMBINATION AND S WITHOUT QUANTUM THEORY.  Written by F1.
A couple (body that has met its device; the two are apart). K lists unlinked couples; the couple counts like a WEIGHTED combination of them, weights c may be NEGATIVE
("tables of separate looks tell everything, also what happens when the two meet again").
For each unlinked couple k: a k, a' k = average answers of the body along 0°, 120°; z k = average pointer;
h k = average answer of a fresh body (yes along 0°) after meeting this device; u k = average answer along 0° of the body after it met this device again. -/
namespace Tie
open Finset
/-- Three countable facts about UNLINKED couples fix u, if u is linear in the body's two averages (mixing):
body sure along 0°: u = h (that is what h means); body sure along 60°: u = 1/2 (a repeated reading changes nothing); evenly mixed body: u = 0. -/
theorem unlinked (al be ga h : ℝ) (sure0 : al*1 + be*(-1/2) + ga = h) (sure60 : al*(1/2) + be*(1/2) + ga = 1/2) (even : al*0 + be*0 + ga = 0) (a a' : ℝ) :
    al*a + be*a' + ga = ((1+2*h)*a + (2-2*h)*a')/3 := by
  have g : ga = 0 := by linarith
  have b : be = (2-2*h)/3 := by linarith
  have c : al = (1+2*h)/3 := by linarith
  rw [g, b, c]; ring
variable {K : Type} [Fintype K] (c a a' z h u : K → ℝ)
def av (f : K → ℝ) : ℝ := ∑ k, c k * f k
def S : ℝ := av c (fun k => a k * z k) + av c (fun k => a' k * z k) + av c (fun k => a k * h k) - av c (fun k => a' k * h k)
def Again : Prop := ∀ k, u k = ((1 + 2*h k)*a k + (2 - 2*h k)*a' k)/3
theorem tie (hu : Again a a' h u) :
    S c a a' z h = av c (fun k => a k * z k) + av c (fun k => a' k * z k) + 3/2 * av c u - 1/2 * av c a - av c a' := by
  unfold S av
  have : ∑ k, c k * u k = 1/3 * ∑ k, c k * a k + 2/3 * ∑ k, c k * a' k + 2/3 * (∑ k, c k * (a k * h k) - ∑ k, c k * (a' k * h k)) := by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]; apply sum_congr rfl; intro k _; rw [hu k]; ring
  rw [this]; ring
/-- The countable numbers of the first test and of the pointer. -/
structure Numbers : Prop where
  ma : av c a = 1/4
  ma' : av c a' = 1/4
  az : av c (fun k => a k * z k) = 1/2
  az' : av c (fun k => a' k * z k) = 1/2
theorem tie_numbers (hu : Again a a' h u) (n : Numbers c a a' z) (p : ℝ) (hp : p = (1 + av c u)/2) : S c a a' z h = 3*p - 7/8 := by
  rw [tie c a a' z h u hu, n.ma, n.ma', n.az, n.az', hp]; ring
/-- No share exceeds 1, so S can't exceed 17/8; perfect recombination gives exactly 17/8. -/
theorem ceiling (hu : Again a a' h u) (n : Numbers c a a' z) (p : ℝ) (hp : p = (1 + av c u)/2) (p1 : p ≤ 1) : S c a a' z h ≤ 17/8 ∧ (S c a a' z h = 17/8 ↔ p = 1) := by
  rw [tie_numbers c a a' z h u hu n p hp]; exact ⟨by linarith, by constructor <;> intro _ <;> linarith⟩
theorem point {a a' z h : ℝ} (a1 : -1 ≤ a) (a2 : a ≤ 1) (b1 : -1 ≤ a') (b2 : a' ≤ 1) (z1 : -1 ≤ z) (z2 : z ≤ 1) (h1 : -1 ≤ h) (h2 : h ≤ 1) :
    a * z + a' * z + a * h - a' * h ≤ 2 := by
  rcases le_total 0 (a + a') with p | p <;> rcases le_total 0 (a - a') with q | q
  · nlinarith [mul_nonneg p (sub_nonneg.2 z2), mul_nonneg q (sub_nonneg.2 h2)]
  · nlinarith [mul_nonneg p (sub_nonneg.2 z2), mul_nonneg (neg_nonneg.2 q) (by linarith : (0:ℝ) ≤ 1 + h)]
  · nlinarith [mul_nonneg (neg_nonneg.2 p) (by linarith : (0:ℝ) ≤ 1 + z), mul_nonneg q (sub_nonneg.2 h2)]
  · nlinarith [mul_nonneg (neg_nonneg.2 p) (by linarith : (0:ℝ) ≤ 1 + z), mul_nonneg (neg_nonneg.2 q) (by linarith : (0:ℝ) ≤ 1 + h)]
/-- ordinary weights, readings between -1 and 1 -/
structure Plain : Prop where
  c0 : ∀ k, 0 ≤ c k
  c1 : ∑ k, c k = 1
  ha : ∀ k, -1 ≤ a k ∧ a k ≤ 1
  ha' : ∀ k, -1 ≤ a' k ∧ a' k ≤ 1
  hz : ∀ k, -1 ≤ z k ∧ z k ≤ 1
  hh : ∀ k, -1 ≤ h k ∧ h k ≤ 1
theorem avg_le (c0 : ∀ k, 0 ≤ c k) (c1 : ∑ k, c k = 1) (f : K → ℝ) (m : ℝ) (hf : ∀ k, f k ≤ m) : av c f ≤ m := by
  calc av c f ≤ ∑ k, c k * m := sum_le_sum fun k _ => mul_le_mul_of_nonneg_left (hf k) (c0 k)
    _ = m := by rw [← sum_mul, c1, one_mul]
theorem S_eq : S c a a' z h = av c (fun k => a k * z k + a' k * z k + a k * h k - a' k * h k) := by
  unfold S av; simp only [← sum_add_distrib, ← sum_sub_distrib]; apply sum_congr rfl; intro k _; ring
/-- Own contents (c ≥ 0) that obey the rule for a second meeting: recombination at most 23/24. -/
theorem own_23_24 (q : Plain c a a' z h) (hu : Again a a' h u) (n : Numbers c a a' z) (p : ℝ) (hp : p = (1 + av c u)/2) : p ≤ 23/24 := by
  have s : S c a a' z h ≤ 2 := by
    rw [S_eq]; exact avg_le c q.c0 q.c1 _ _ fun k => point (q.ha k).1 (q.ha k).2 (q.ha' k).1 (q.ha' k).2 (q.hz k).1 (q.hz k).2 (q.hh k).1 (q.hh k).2
  rw [tie_numbers c a a' z h u hu n p hp] at s; linarith
/-- If no content of a device may turn the share of a body sure along 120° (average 1/2 - h) above 1, then h ≥ -1/2, and the limit is 7/8. -/
theorem own_7_8 (q : Plain c a a' z h) (h2 : ∀ k, -(1/2) ≤ h k) (hu : Again a a' h u) (n : Numbers c a a' z) (p : ℝ) (hp : p = (1 + av c u)/2) : p ≤ 7/8 := by
  have s : av c (fun k => a k * z k + a' k * z k + a k * ((4*h k - 1)/3) - a' k * ((4*h k - 1)/3)) ≤ 2 :=
    avg_le c q.c0 q.c1 _ _ fun k => point (q.ha k).1 (q.ha k).2 (q.ha' k).1 (q.ha' k).2 (q.hz k).1 (q.hz k).2 (by linarith [h2 k]) (by linarith [(q.hh k).2])
  have e : av c (fun k => a k * z k + a' k * z k + a k * ((4*h k - 1)/3) - a' k * ((4*h k - 1)/3)) =
      -(1/3) * av c (fun k => a k * z k) + -(1/3) * av c (fun k => a' k * z k) + 4/3 * S c a a' z h - 1/3 * av c a + 1/3 * av c a' := by
    unfold S av; simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]; apply sum_congr rfl; intro k _; ring
  rw [e, n.ma, n.ma', n.az, n.az', tie_numbers c a a' z h u hu n p hp] at s; linarith
/-- Ordinary mixture of unlinked couples whose bodies obey the one-body rule "sure along 60° means average ±1/2 along 0° and 120°", with a pointer that is always right about 60°
(average along 60° is a + a'): the second meeting brings nothing back, p = 5/8 exactly. So any p above 5/8 shows a link. -/
theorem unlinked_5_8 (q : Plain c a a' z h) (r1 : ∀ k, -1 ≤ a k + a' k ∧ a k + a' k ≤ 1) (one : ∀ k, (a k + a' k)*(a k + a' k) = 1 → a k = (a k + a' k)/2)
    (hu : Again a a' h u) (n : Numbers c a a' z) (p : ℝ) (hp : p = (1 + av c u)/2) : p = 5/8 := by
  have t : ∑ k, c k * (1 - (a k + a' k) * z k) = 0 := by
    have : ∑ k, c k * (1 - (a k + a' k) * z k) = ∑ k, c k - (av c (fun k => a k * z k) + av c (fun k => a' k * z k)) := by
      unfold av; simp only [← sum_add_distrib, ← sum_sub_distrib]; apply sum_congr rfl; intro k _; ring
    rw [this, q.c1, n.az, n.az']; norm_num
  have nn : ∀ k ∈ univ, 0 ≤ c k * (1 - (a k + a' k) * z k) := fun k _ => mul_nonneg (q.c0 k) (by nlinarith [r1 k, q.hz k])
  have zk := (sum_eq_zero_iff_of_nonneg nn).1 t
  have uk : av c u = 1/2 * (av c a + av c a') := by
    unfold av; rw [← sum_add_distrib, mul_sum]; apply sum_congr rfl; intro k hk
    rcases mul_eq_zero.1 (zk k hk) with e | e
    · simp [e]
    · have s : (a k + a' k)*(a k + a' k) = 1 := by nlinarith [r1 k, q.hz k, mul_self_nonneg (a k + a' k - z k), mul_self_nonneg (a k + a' k + z k)]
      have o := one k s
      have o' : a' k = a k := by linarith
      rw [hu k, o']; ring
  rw [hp, uk, n.ma, n.ma']; norm_num
/-- The rule is needed: with the numbers, ordinary weights and p = 1, but without `Again` (the world of locks has these counts: a used device does nothing to a fresh body, h = 1). -/
example : ∃ (c a a' z h u : Bool → ℝ), Plain c a a' z h ∧ Numbers c a a' z ∧ (1 + av c u)/2 = 1 ∧ S c a a' z h = 1 :=
  ⟨fun b => if b then 3/4 else 1/4, fun b => if b then 1/2 else -1/2, fun b => if b then 1/2 else -1/2, fun b => if b then 1 else -1, fun _ => 1, fun _ => 1,
   ⟨by intro b; cases b <;> norm_num, by simp; norm_num, by intro b; cases b <;> norm_num, by intro b; cases b <;> norm_num, by intro b; cases b <;> norm_num, by intro b; norm_num⟩,
   ⟨by simp [av]; norm_num, by simp [av]; norm_num, by simp [av]; norm_num, by simp [av]; norm_num⟩, by simp [av]; norm_num, by simp [S, av]; norm_num⟩
/-- All hypotheses together, with negative weights, p = 1 and S = 17/8: six unlinked couples; each of the answers a, a', z, h, u lies between -1 and 1. -/
example : ∃ (c a a' z h u : Fin 6 → ℝ), (∑ k, c k = 1) ∧ Again a a' h u ∧ Numbers c a a' z ∧ (1 + av c u)/2 = 1 ∧ S c a a' z h = 17/8 :=
  ⟨![3/4, 1/4, 1/4, -1/4, -1/4, 1/4], ![1/2, -1/2, 1, 1, -1/2, -1/2], ![1/2, -1/2, -1/2, -1/2, 1, 1], ![1, -1, 0, 0, 0, 0],
   ![1/4, 1/4, 1, -1/2, 1, -1/2], ![1/2, -1/2, 1, -1/2, -1/2, 1],
   by simp [Fin.sum_univ_succ]; norm_num, by intro k; fin_cases k <;> simp <;> norm_num,
   ⟨by simp [av, Fin.sum_univ_succ]; norm_num, by simp [av, Fin.sum_univ_succ]; norm_num, by simp [av, Fin.sum_univ_succ]; norm_num, by simp [av, Fin.sum_univ_succ]; norm_num⟩,
   by simp [av, Fin.sum_univ_succ]; norm_num, by simp [S, av, Fin.sum_univ_succ]; norm_num⟩
/-- NO RULE FOR A SECOND MEETING NEEDED.  Somebody copies the pointer, and the device is still used on the further body: answers s (body), z (copy), h (further body) of one run.
T: body asked along 0°, T': along 120°. If the choice on the body's side doesn't change the counts of (z,h), the four averages taken AFTER copying give at most 2. -/
def sg (b : Bool) : ℝ := if b then 1 else -1
theorem copied (T T' : Bool → Bool → Bool → ℝ) (t0 : ∀ s z h, 0 ≤ T s z h) (t0' : ∀ s z h, 0 ≤ T' s z h) (t1 : ∑ s, ∑ z, ∑ h, T s z h = 1)
    (silent : ∀ z h, ∑ s, T s z h = ∑ s, T' s z h) :
    (∑ s, ∑ z, ∑ h, T s z h * (sg s * sg z)) + (∑ s, ∑ z, ∑ h, T' s z h * (sg s * sg z)) + (∑ s, ∑ z, ∑ h, T s z h * (sg s * sg h)) - (∑ s, ∑ z, ∑ h, T' s z h * (sg s * sg h)) ≤ 2 := by
  have a := silent true true; have b := silent true false; have c := silent false true; have d := silent false false
  simp only [Fintype.sum_bool] at *; norm_num [sg]
  linarith [t0 true true true, t0 true true false, t0 true false true, t0 true false false, t0 false true true, t0 false true false, t0 false false true, t0 false false false,
    t0' true true true, t0' true true false, t0' true false true, t0' true false false, t0' false true true, t0' false true false, t0' false false true, t0' false false false]
/-- So S can exceed 2 only by what copying changes in the two averages with the further body (pointer averages are the same with the copy). -/
theorem copy_price (eaz ebz eah ebh eah' ebh' : ℝ) (after : eaz + ebz + eah' - ebh' ≤ 2) : (eaz + ebz + eah - ebh) - 2 ≤ (eah - eah') - (ebh - ebh') := by linarith
#print axioms unlinked
#print axioms tie
#print axioms ceiling
#print axioms own_23_24
#print axioms own_7_8
#print axioms unlinked_5_8
#print axioms copied
end Tie
