import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-! # Two links asked jointly, correlated in any way: `S + S' <= 6`.
Links A-B and A'-B'. Question `false` = x, `true` = p; result `true` = -1. `K`: any ordered field, e.g. the real numbers. -/
namespace Joined
open Finset
abbrev Four := Bool × Bool × Bool × Bool
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
def sgn (K : Type*) [Field K] (r : Bool) : K := if r then -1 else 1
def mean (p : Four → K) (f : Four → K) : K := ∑ w, p w * f w
/-- chances: nonnegative, total 1 -/
def Chance (p : Four → K) : Prop := (∀ w, 0 ≤ p w) ∧ ∑ w, p w = 1

/-- limits for the mean of a product of two signs -/
theorem mean_prod {p : Four → K} (h : Chance p) (x y : Four → K) (hx : ∀ w, x w = 1 ∨ x w = -1) (hy : ∀ w, y w = 1 ∨ y w = -1) :
    mean p x + mean p y - 1 ≤ mean p (fun w => x w * y w) ∧ -mean p x - mean p y - 1 ≤ mean p (fun w => x w * y w) ∧
    mean p (fun w => x w * y w) ≤ 1 - mean p x + mean p y ∧ mean p (fun w => x w * y w) ≤ 1 + mean p x - mean p y := by
  have key : ∀ b c d : K, (∀ w, 0 ≤ 1 + b * x w + c * y w + d * (x w * y w)) →
      0 ≤ 1 + b * mean p x + c * mean p y + d * mean p (fun w => x w * y w) := by
    intro b c d g
    have : 1 + b * mean p x + c * mean p y + d * mean p (fun w => x w * y w) =
        ∑ w, p w * (1 + b * x w + c * y w + d * (x w * y w)) := by
      conv_lhs => rw [← h.2]
      simp only [mean, mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun w _ => by ring
    rw [this]; exact sum_nonneg fun w _ => mul_nonneg (h.1 w) (g w)
  have k1 := key (-1) (-1) 1 fun w => by rcases hx w with a | a <;> rcases hy w with b | b <;> rw [a, b] <;> norm_num
  have k2 := key 1 1 1 fun w => by rcases hx w with a | a <;> rcases hy w with b | b <;> rw [a, b] <;> norm_num
  have k3 := key (-1) 1 (-1) fun w => by rcases hx w with a | a <;> rcases hy w with b | b <;> rw [a, b] <;> norm_num
  have k4 := key 1 (-1) (-1) fun w => by rcases hx w with a | a <;> rcases hy w with b | b <;> rw [a, b] <;> norm_num
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- separate asking, results `(n, n', m, m')`: near halves A, A', far halves B, B' -/
def link1 (w : Four) : K := sgn K w.1 * sgn K w.2.2.1
def link2 (w : Four) : K := sgn K w.2.1 * sgn K w.2.2.2
/-- joint asking, results `(a, b, m, m')`: `a` answers xx, `b` answers pp of the near halves; compared with the far results -/
def first (w : Four) : K := sgn K w.1 * (sgn K w.2.2.1 * sgn K w.2.2.2)
def second (w : Four) : K := sgn K w.2.1 * (sgn K w.2.2.1 * sgn K w.2.2.2)
def bell (E : Bool → Bool → K) : K := E false false + E false true + E true false - E true true
omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem sg (r : Bool) : sgn K r = 1 ∨ sgn K r = -1 := by cases r <;> simp [sgn]
omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem sq1 (r : Bool) : sgn K r * sgn K r = 1 := by cases r <;> simp [sgn]
omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem pm {a b : K} (h : a = 1 ∨ a = -1) (g : b = 1 ∨ b = -1) : a * b = 1 ∨ a * b = -1 := by
  rcases h with rfl | rfl <;> rcases g with rfl | rfl <;> simp

/-- **Theorem.** `P q q' s t`: separate asking, near `q, q'`, far `s, t`. `J s t`: near halves asked xx and pp together.
Premises: chances; link values depend only on the link's own two questions; joint answers agree with separate ones (compared with the
far results); the far choice isn't seen in whether the two joint answers agree. NOT needed: independent links. -/
theorem sum_six (P : Bool → Bool → Bool → Bool → Four → K) (J : Bool → Bool → Four → K) (E E' : Bool → Bool → K)
    (hP : ∀ q q' s t, Chance (P q q' s t)) (hJ : ∀ s t, Chance (J s t))
    (h1 : ∀ q q' s t, mean (P q q' s t) link1 = E q s) (h2 : ∀ q q' s t, mean (P q q' s t) link2 = E' q' t)
    (xx : ∀ s t, mean (J s t) first = mean (P false false s t) fun w => link1 w * link2 w)
    (pp : ∀ s t, mean (J s t) second = mean (P true true s t) fun w => link1 w * link2 w)
    (nosignal : ∀ s t s' t', mean (J s t) (fun w => first w * second w) = mean (J s' t') fun w => first w * second w) :
    bell E + bell E' ≤ 6 := by
  have a := fun q s t => mean_prod (hP q q s t) link1 link2 (fun w => pm (sg _) (sg _)) fun w => pm (sg _) (sg _)
  have j := fun s t => mean_prod (hJ s t) first second (fun w => pm (sg _) (pm (sg _) (sg _))) fun w => pm (sg _) (pm (sg _) (sg _))
  have x := a false
  have y := a true
  simp only [h1, h2, ← xx] at x
  simp only [h1, h2, ← pp] at y
  have n1 := nosignal true true false false
  have n2 := nosignal false true false false
  have n3 := nosignal true false false false
  have x0 := (x false false).1
  have x1 := (x true true).1
  have x2 := (x false true).1
  have x3 := (x true false).1
  have y0 := (y false false).1
  have y1 := (y true true).2.1
  have y2 := (y false true).2.2.2
  have y3 := (y true false).2.2.1
  have y2' := (y false true).2.2.1
  have y3' := (y true false).2.2.2
  have j0 := (j false false).1
  have j1 := (j true true).1
  have j2 := (j false true).2.2.1
  have j3 := (j true false).2.2.1
  unfold bell; linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- the product compared above is the agreement of the two joint answers, visible on the near side alone -/
theorem agreement (w : Four) : (first w * second w : K) = sgn K w.1 * sgn K w.2.1 := by
  unfold first second
  linear_combination (sgn K w.1 * sgn K w.2.1 * sgn K w.2.2.1 * sgn K w.2.2.1) * sq1 (K := K) w.2.2.2 + (sgn K w.1 * sgn K w.2.1) * sq1 (K := K) w.2.2.1

/-! ## Controls -/
def xr (l : List Bool) : Bool := l.foldl xor false
/-- links that fail with chance 1/8 each, never both at once; relative to the pattern of value 4 -/
def P3 (q q' s t : Bool) (w : Four) : ℚ := match xr [w.1, w.2.2.1, q && s], xr [w.2.1, w.2.2.2, q' && t] with
  | false, false => 3/16 | true, true => 0 | _, _ => 1/32
def J3 (s t : Bool) (w : Four) : ℚ := match xr [w.1, w.2.2.1, w.2.2.2], xr [w.2.1, w.2.2.1, w.2.2.2, s, t] with
  | false, false => 1/8 | true, true => 0 | _, _ => 1/16
def E3 (q s : Bool) : ℚ := if q && s then -3/4 else 3/4
/-- 3 and 3 pass all premises, so 6 can't be lowered under these premises -/
theorem control_three : ((∀ q q' s t w, 0 ≤ P3 q q' s t w) ∧ ∀ q q' s t, ∑ w, P3 q q' s t w = 1) ∧ ((∀ s t w, 0 ≤ J3 s t w) ∧ ∀ s t, ∑ w, J3 s t w = 1) ∧
    (∀ q q' s t, mean (P3 q q' s t) link1 = E3 q s) ∧ (∀ q q' s t, mean (P3 q q' s t) link2 = E3 q' t) ∧
    (∀ s t, mean (J3 s t) first = mean (P3 false false s t) fun w => link1 w * link2 w) ∧
    (∀ s t, mean (J3 s t) second = mean (P3 true true s t) fun w => link1 w * link2 w) ∧
    (∀ s t, mean (J3 s t) (fun w => first w * second w) = 0) ∧ bell E3 + bell E3 = 6 := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel
/-- two links with 4: all premises but "no signal" hold, and whether the joint answers agree shows the far choice with certainty -/
def P4 (q q' s t : Bool) (w : Four) : ℚ := if xr [w.1, w.2.2.1, q && s] || xr [w.2.1, w.2.2.2, q' && t] then 0 else 1/4
def J4 (s t : Bool) (w : Four) : ℚ := if xr [w.1, w.2.2.1, w.2.2.2] || xr [w.2.1, w.2.2.1, w.2.2.2, s, t] then 0 else 1/4
def E4 (q s : Bool) : ℚ := if q && s then -1 else 1
theorem control_four : ((∀ q q' s t w, 0 ≤ P4 q q' s t w) ∧ ∀ q q' s t, ∑ w, P4 q q' s t w = 1) ∧ ((∀ s t w, 0 ≤ J4 s t w) ∧ ∀ s t, ∑ w, J4 s t w = 1) ∧
    (∀ q q' s t, mean (P4 q q' s t) link1 = E4 q s) ∧ (∀ q q' s t, mean (P4 q q' s t) link2 = E4 q' t) ∧
    (∀ s t, mean (J4 s t) first = mean (P4 false false s t) fun w => link1 w * link2 w) ∧
    (∀ s t, mean (J4 s t) second = mean (P4 true true s t) fun w => link1 w * link2 w) ∧
    bell E4 + bell E4 = 8 ∧ ∀ s t, mean (J4 s t) (fun w => first w * second w) = if xor s t then -1 else 1 := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel
end Joined
#print axioms Joined.sum_six
#print axioms Joined.agreement
#print axioms Joined.control_three
#print axioms Joined.control_four
