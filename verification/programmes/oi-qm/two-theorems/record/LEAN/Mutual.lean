import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
set_option linter.unusedVariables false

/-! # Give and take limits links
No sign rule and no quantum formula is used. `a` is the parity of A's two x answers, `b` the parity of her two p answers after the copy.
Give and take is used in ONE place: a and b can be read on two different cells, so together with B's product they have one joint table. -/
namespace Mutual
open Finset
def s (b : Bool) : ℝ := if b then -1 else 1

/-- joint table of (a, b, B's product). `W` = chances of (a, b), which may not depend on B's questions (no signal). `u`, `v` = averages of a·B and b·B. -/
structure Joint (W : Bool → Bool → ℝ) (u v : ℝ) where
  w : Bool → Bool → Bool → ℝ
  pos : ∀ a b c, 0 ≤ w a b c
  same : ∀ a b, w a b true + w a b false = W a b
  aB : ∑ a, ∑ b, ∑ c, w a b c * (s a * s c) = u
  bB : ∑ a, ∑ b, ∑ c, w a b c * (s b * s c) = v

/-- one table: the sum is limited by "a = b", the difference by "a ≠ b" -/
theorem bounds {W u v} (t : Joint W u v) : u + v ≤ 2 * (W true true + W false false) ∧ u - v ≤ 2 * (W true false + W false true) := by
  obtain ⟨w, pos, same, h1, h2⟩ := t
  simp only [Fintype.sum_bool, s, if_true, Bool.false_eq_true, if_false] at h1 h2
  constructor <;> linarith [pos true true true, pos true true false, pos true false true, pos true false false, pos false true true, pos false true false,
    pos false false true, pos false false false, same true true, same true false, same false true, same false false]

/-- **(a) Two alike independent links.** `xs xt ps pt`: averages of A's x or p with B's question s or t in ONE link.
B asks (s,s), (t,t) or (s,t) at his two cells; each time there is a joint table with the same chances of (a, b). -/
theorem two_links {W : Bool → Bool → ℝ} (one : W true true + W true false + W false true + W false false = 1) {xs xt ps pt : ℝ}
    (ss : Joint W (xs * xs) (ps * ps)) (tt : Joint W (xt * xt) (pt * pt)) (st : Joint W (xs * xt) (ps * pt)) :
    (xs + xt) ^ 2 + (ps - pt) ^ 2 ≤ 4 := by
  nlinarith [(bounds ss).1, (bounds tt).1, (bounds st).2]
theorem tsirelson {W : Bool → Bool → ℝ} (one : W true true + W true false + W false true + W false false = 1) {xs xt ps pt : ℝ}
    (ss : Joint W (xs * xs) (ps * ps)) (tt : Joint W (xt * xt) (pt * pt)) (st : Joint W (xs * xt) (ps * pt)) :
    |xs + xt + ps - pt| ≤ 2 * √2 := by
  have h := two_links one ss tt st
  have q : (2 * √2) ^ 2 = 8 := by rw [mul_pow, Real.sq_sqrt (by norm_num)]; norm_num
  exact abs_le_of_sq_le_sq (by rw [q]; nlinarith [sq_nonneg ((xs + xt) - (ps - pt))]) (by positivity)
/-- unlike links: B asks (s,s') , (t,t') , (s,t') , (t,s'); primes belong to link 2 -/
theorem two_unlike {W : Bool → Bool → ℝ} (one : W true true + W true false + W false true + W false false = 1) {xs xt ps pt xs' xt' ps' pt' : ℝ}
    (ss : Joint W (xs * xs') (ps * ps')) (tt : Joint W (xt * xt') (pt * pt')) (st : Joint W (xs * xt') (ps * pt')) (ts : Joint W (xt * xs') (pt * ps')) :
    (xs + xt) * (xs' + xt') + (ps - pt) * (ps' - pt') ≤ 4 := by
  nlinarith [(bounds ss).1, (bounds tt).1, (bounds st).2, (bounds ts).2]

/-- **(b) One link and one independent note cell** with averages rx, rp of its x and p; B has one cell. -/
theorem link_note {W : Bool → Bool → ℝ} (one : W true true + W true false + W false true + W false false = 1) {xs xt ps pt rx rp : ℝ}
    (hs : Joint W (xs * rx) (ps * rp)) (ht : Joint W (xt * rx) (pt * rp)) : rx * (xs + xt) + rp * (ps - pt) ≤ 2 := by
  linarith [(bounds hs).1, (bounds ht).2]
theorem link_note_r {W : Bool → Bool → ℝ} (one : W true true + W true false + W false true + W false false = 1) {xs xt ps pt r : ℝ} (hr : 0 < r)
    (hs : Joint W (xs * r) (ps * r)) (ht : Joint W (xt * r) (pt * r)) : xs + xt + ps - pt ≤ 2 / r := by
  rw [le_div_iff₀ hr]; linarith [link_note one hs ht]

/-! ## Where the averages come from -/
/-- two independent pairs (A1,B1), (A2,B2): the average of the product of all four answers is the product of the averages -/
theorem independent (f g : Bool × Bool → ℝ) : ∑ z, ∑ z', f z * g z' * ((s z.1 * s z'.1) * (s z.2 * s z'.2)) = (∑ z, f z * (s z.1 * s z.2)) * ∑ z', g z' * (s z'.1 * s z'.2) := by
  rw [sum_mul_sum]; exact sum_congr rfl fun z _ => sum_congr rfl fun z' _ => by ring

/-! ## Controls -/
/-- a link with S = 4 has no such tables -/
theorem four_fails {W : Bool → Bool → ℝ} (one : W true true + W true false + W false true + W false false = 1)
    (ss : Joint W (1 * 1) (1 * 1)) (tt : Joint W (1 * 1) (-1 * -1)) (st : Joint W (1 * 1) (1 * -1)) : False := by
  have := two_links one ss tt st; norm_num at this
/-- **Without give and take** only a or b can be read. Then separate tables are enough, and S = 4 passes:
for every pair of B's questions there are fair tables of (a, B) and of (b, B) with the right averages and a, b, B even. -/
theorem without_joint : ∀ e : ℝ, (e = 1 ∨ e = -1) → ∃ w : Bool → Bool → ℝ, (∀ a c, 0 ≤ w a c) ∧ (∀ a, w a true + w a false = 1/2) ∧ (∀ c, w true c + w false c = 1/2) ∧
    ∑ a, ∑ c, w a c * (s a * s c) = e := by
  rintro e (rfl | rfl)
  · refine ⟨fun a c => if a = c then 1/2 else 0, ?_, ?_, ?_, ?_⟩
    · intro a c; dsimp only; split_ifs <;> norm_num
    · intro a; cases a <;> simp
    · intro a; cases a <;> simp
    · simp [s]; norm_num
  · refine ⟨fun a c => if a = c then 0 else 1/2, ?_, ?_, ?_, ?_⟩
    · intro a c; dsimp only; split_ifs <;> norm_num
    · intro a; cases a <;> simp
    · intro a; cases a <;> simp
    · simp [s]; norm_num
/-- even chances for (a, b); B follows a whenever (a = b) is `k`, else he is even -/
noncomputable def ex (k : Bool) : Joint (fun _ _ => 1/4) (1/2) (if k then 1/2 else -1/2) where
  w a b c := if (a == b) = k then (if a = c then 1/4 else 0) else 1/8
  pos a b c := by split_ifs <;> norm_num
  same a b := by cases a <;> cases b <;> cases k <;> norm_num
  aB := by cases k <;> simp [s] <;> norm_num
  bB := by cases k <;> simp [s] <;> norm_num
/-- the limit is reached: averages 1/√2, 1/√2, 1/√2, -1/√2 pass, with S = 2√2 -/
theorem reached : Nonempty (Joint (fun _ _ => 1/4) (√2/2 * (√2/2)) (√2/2 * (√2/2))) ∧ Nonempty (Joint (fun _ _ => 1/4) (√2/2 * (√2/2)) (-(√2/2) * -(√2/2))) ∧
    Nonempty (Joint (fun _ _ => 1/4) (√2/2 * (√2/2)) (√2/2 * -(√2/2))) ∧ √2/2 + √2/2 + √2/2 - -(√2/2) = 2 * √2 := by
  have r : √2 / 2 * (√2 / 2) = 1 / 2 := by nlinarith [Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]
  have r1 : -(√2 / 2) * -(√2 / 2) = 1 / 2 := by rw [neg_mul_neg, r]
  have r2 : √2 / 2 * -(√2 / 2) = -1 / 2 := by rw [mul_neg, r]; norm_num
  rw [r1, r2, r]
  exact ⟨⟨by simpa using ex true⟩, ⟨by simpa using ex true⟩, ⟨by simpa using ex false⟩, by ring⟩
end Mutual
#print axioms Mutual.bounds
#print axioms Mutual.two_links
#print axioms Mutual.tsirelson
#print axioms Mutual.two_unlike
#print axioms Mutual.link_note_r
#print axioms Mutual.independent
#print axioms Mutual.four_fails
#print axioms Mutual.without_joint
#print axioms Mutual.reached
