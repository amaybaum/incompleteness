import Mathlib.Data.Real.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-! # A limit from "no signal"
Only chances of visible results occur: no hidden digits, no determinism. Idea: N12/OPP/REPORT.md, section 2; it belongs to
Masanes, Acin, Gisin, quant-ph/0508016. -/
namespace LimitFromSignals
open Finset

def sgn (r : Bool) : ℝ := if r then -1 else 1

/-- chances: not negative, together 1 -/
def IsLaw {Λ : Type*} [Fintype Λ] (μ : Λ → ℝ) : Prop := (∀ l, 0 ≤ μ l) ∧ ∑ l, μ l = 1

/-- correlation of two results -/
def corr (q : Bool × Bool → ℝ) : ℝ := ∑ v, q v * (sgn v.1 * sgn v.2)

/-- value of the Bell test; `q a b`: chances of (left result, right result) at settings `a`, `b` -/
def S (q : Bool → Bool → Bool × Bool → ℝ) : ℝ :=
  corr (q false false) + corr (q false true) + corr (q true false) - corr (q true true)

/-- **The reader.** `p a (A, B0, B1)`: chances when the left side asks `a` and the right side gets BOTH answers.
What left result and copy `b` show together: -/
def seen (p : Bool → Bool × Bool × Bool → ℝ) (a b : Bool) (v : Bool × Bool) : ℝ :=
  if b then ∑ x, p a (v.1, x, v.2) else ∑ x, p a (v.1, v.2, x)

/-- **No signal from left to right:** the chances of the right side's pair `(B0, B1)` don't depend on `a` -/
def NoSignal (p : Bool → Bool × Bool × Bool → ℝ) : Prop :=
  ∀ B, ∑ A, p false (A, B) = ∑ A, p true (A, B)

/-- **error**: distance between two laws, half the sum of the differences of the chances -/
noncomputable def dist (q q' : Bool × Bool → ℝ) : ℝ := (∑ v, |q v - q' v|) / 2

/-- If true answer and copy exist together (`j (A, true, copy)`), the distance is at most the chance that they differ. -/
theorem dist_le_differ (j : Bool × Bool × Bool → ℝ) (pos : ∀ v, 0 ≤ j v) :
    dist (fun v => ∑ x, j (v.1, v.2, x)) (fun v => ∑ x, j (v.1, x, v.2)) ≤ ∑ v, if v.2.1 ≠ v.2.2 then j v else 0 := by
  have h1 := pos (false, false, true); have h2 := pos (false, true, false)
  have h3 := pos (true, false, true); have h4 := pos (true, true, false)
  simp only [dist, Fintype.sum_prod_type, Fintype.sum_bool]
  simp
  have b : ∀ x y : ℝ, 0 ≤ x → 0 ≤ y → |x - y| ≤ x + y := fun x y hx hy => by
    rw [abs_le]; constructor <;> linarith
  linarith [b _ _ h4 h3, b _ _ h3 h4, b _ _ h2 h1, b _ _ h1 h2]

theorem corr_close (q q' : Bool × Bool → ℝ) : |corr q - corr q'| ≤ 2 * dist q q' := by
  have : corr q - corr q' = ∑ v, (q v - q' v) * (sgn v.1 * sgn v.2) := by
    rw [corr, corr, ← sum_sub_distrib]; exact sum_congr rfl fun v _ => by ring
  rw [this, dist, mul_div_cancel₀ _ (two_ne_zero)]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun v _ => ?_)
  rw [abs_mul]
  have : |sgn v.1 * sgn v.2| = 1 := by rcases v with ⟨x, y⟩; cases x <;> cases y <;> norm_num [sgn]
  rw [this, mul_one]

/-- whoever gets both answers without signals sees a value of at most 2 -/
theorem both_answers (p : Bool → Bool × Bool × Bool → ℝ) (law : ∀ a, IsLaw (p a)) (ns : NoSignal p) : |S (seen p)| ≤ 2 := by
  have n1 := ns (false, false); have n2 := ns (false, true); have n3 := ns (true, false); have n4 := ns (true, true)
  have t0 := (law false).2; have t1 := (law true).2
  have p0 := (law false).1; have p1 := (law true).1
  simp only [Fintype.sum_prod_type, Fintype.sum_bool] at n1 n2 n3 n4 t0 t1
  simp only [S, corr, seen, Fintype.sum_prod_type, Fintype.sum_bool, sgn, if_true, Bool.false_eq_true, if_false]
  have q := fun a b c => p0 (a, b, c)
  have q' := fun a b c => p1 (a, b, c)
  have a1 := q false false false; have a2 := q false false true; have a3 := q false true false; have a4 := q false true true
  have a5 := q true false false; have a6 := q true false true; have a7 := q true true false; have a8 := q true true true
  have b1 := q' false false false; have b2 := q' false false true; have b3 := q' false true false
  have b4 := q' false true true
  have b5 := q' true false false; have b6 := q' true false true; have b7 := q' true true false; have b8 := q' true true true
  rw [abs_le]; constructor <;> linarith

/-- **The limit from "no signal".** `q a b`: what the normal test shows, value `S q`. `p`: the right side reads both answers
from one pair, without signals from the left. The four errors together are at least `(|S| - 2) / 2`. -/
theorem errors_together (q : Bool → Bool → Bool × Bool → ℝ) (p : Bool → Bool × Bool × Bool → ℝ) (law : ∀ a, IsLaw (p a))
    (ns : NoSignal p) : (|S q| - 2) / 2 ≤ dist (q false false) (seen p false false) + dist (q false true) (seen p false true)
      + dist (q true false) (seen p true false) + dist (q true true) (seen p true true) := by
  have h := abs_le.1 (both_answers p law ns)
  have c := fun a b => abs_le.1 (corr_close (q a b) (seen p a b))
  have c1 := c false false; have c2 := c false true; have c3 := c true false; have c4 := c true true
  have s : |S q| ≤ 2 + 2 * (dist (q false false) (seen p false false) + dist (q false true) (seen p false true)
      + dist (q true false) (seen p true false) + dist (q true true) (seen p true true)) := by
    unfold S at h ⊢
    rw [abs_le]; constructor <;> linarith [h.1, h.2, c1.1, c1.2, c2.1, c2.2, c3.1, c3.2, c4.1, c4.2]
  linarith

/-- **with one error `e b` per answer**, whatever the left side asks: `e 0 + e 1 ≥ (|S| - 2) / 4` -/
theorem limit_from_no_signal (q : Bool → Bool → Bool × Bool → ℝ) (p : Bool → Bool × Bool × Bool → ℝ)
    (law : ∀ a, IsLaw (p a)) (ns : NoSignal p) (e : Bool → ℝ) (err : ∀ a b, dist (q a b) (seen p a b) ≤ e b) :
    (|S q| - 2) / 4 ≤ e false + e true := by
  have h := errors_together q p law ns
  linarith [err false false, err false true, err true false, err true true]

/-- **Above 2 nobody reads both answers without error.** -/
theorem never_both (q : Bool → Bool → Bool × Bool → ℝ) (above : 2 < |S q|) (p : Bool → Bool × Bool × Bool → ℝ)
    (law : ∀ a, IsLaw (p a)) (ns : NoSignal p) : ¬ ∀ a b, seen p a b = q a b := by
  intro all
  have h := limit_from_no_signal q p law ns (fun _ => 0) fun a b => by rw [all]; simp [dist]
  linarith

/-- the largest quantum value: the errors together are at least `(√2 - 1) / 2`, more than 0.2 -/
theorem quantum_value (q : Bool → Bool → Bool × Bool → ℝ) (p : Bool → Bool × Bool × Bool → ℝ)
    (law : ∀ a, IsLaw (p a)) (ns : NoSignal p) (e : Bool → ℝ) (err : ∀ a b, dist (q a b) (seen p a b) ≤ e b)
    (h : S q = 2 * √2) : (√2 - 1) / 2 ≤ e false + e true ∧ 0.2 < e false + e true := by
  have b := limit_from_no_signal q p law ns e err
  have r : (1.41 : ℝ) < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  rw [h, abs_of_pos (by positivity)] at b
  constructor <;> linarith

/-- **No perfect copy.** Suppose the right half could be turned into two halves, each of which answers every question like the
original: `P a b b' (A, B, B')`, asked `b` and `b'`. Without signals from the left: `|S| ≤ 2`. -/
theorem no_perfect_copy (q : Bool → Bool → Bool × Bool → ℝ) (P : Bool → Bool → Bool → Bool × Bool × Bool → ℝ)
    (law : ∀ a b b', IsLaw (P a b b')) (ns : ∀ b b', NoSignal fun a => P a b b')
    (first : ∀ a b b' v, ∑ x, P a b b' (v.1, v.2, x) = q a b v) (second : ∀ a b b' v, ∑ x, P a b b' (v.1, x, v.2) = q a b' v) :
    |S q| ≤ 2 := by
  by_contra above
  refine never_both q (not_le.1 above) (fun a => P a false true) (fun a => law a _ _) (ns _ _) fun a b => funext fun v => ?_
  cases b
  · simpa [seen] using first a false true v
  · simpa [seen] using second a false true v

/-! ## Controls: reached for every value from 2 to 4 -/
/-- normal test: the two results are the same, but for both settings 1 they differ with chance `t` -/
noncomputable def test (t : ℝ) (a b : Bool) (v : Bool × Bool) : ℝ :=
  (if v.1 = v.2 then (if a && b then 1 - t else 1) else (if a && b then t else 0)) / 2
/-- the reader: answer 0 right, answer 1 = answer 0, turned round with chance `t/2`; `a` plays no part -/
noncomputable def reader (t : ℝ) (_ : Bool) (v : Bool × Bool × Bool) : ℝ :=
  (if v.1 = v.2.1 then (if v.2.1 = v.2.2 then 1 - t / 2 else t / 2) else 0) / 2

theorem control_reached (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    (∀ a b, IsLaw (test t a b)) ∧ (∀ a, IsLaw (reader t a)) ∧ NoSignal (reader t) ∧ S (test t) = 2 + 2 * t ∧
    (∀ a, dist (test t a false) (seen (reader t) a false) = 0) ∧
    (∀ a, dist (test t a true) (seen (reader t) a true) = t / 2) := by
  have ab : |t / 4| = t / 4 := abs_of_nonneg (by linarith)
  have ab' : |-(t / 4)| = t / 4 := by rw [abs_neg, ab]
  refine ⟨fun a b => ⟨fun v => ?_, ?_⟩, fun a => ⟨fun v => ?_, ?_⟩, fun B => rfl, ?_, fun a => ?_, fun a => ?_⟩
  · unfold test; split_ifs <;> linarith
  · cases a <;> cases b <;> simp [test, Fintype.sum_prod_type] <;> ring
  · unfold reader; split_ifs <;> linarith
  · simp [reader, Fintype.sum_prod_type]; ring
  · simp [S, corr, test, Fintype.sum_prod_type, sgn]; ring
  · have : test t a false = seen (reader t) a false := by
      funext ⟨x, y⟩; cases a <;> cases x <;> cases y <;> simp [test, seen, reader] <;> ring
    rw [this]; simp [dist]
  · have : ∀ v : Bool × Bool, |test t a true v - seen (reader t) a true v| = t / 4 := by
      rintro ⟨x, y⟩
      cases a <;> cases x <;> cases y <;> simp only [test, seen, reader, Fintype.sum_bool] <;> simp <;>
        first
          | (rw [← ab]; congr 1; ring1)
          | (rw [← ab']; congr 1; ring1)
    simp only [dist, this, sum_const, card_univ, Fintype.card_prod, Fintype.card_bool, nsmul_eq_mul]
    push_cast; ring

/-- `S = 4`: one answer right, the other a pure guess (error 1/2); `S = 2`: both read without error -/
theorem control_ends : S (test 1) = 4 ∧ S (test 0) = 2 ∧ (∀ a b, dist (test 0 a b) (seen (reader 0) a b) = 0) := by
  obtain ⟨_, _, _, s, _, _⟩ := control_reached 1 zero_le_one le_rfl
  obtain ⟨_, _, _, s', z, z'⟩ := control_reached 0 le_rfl zero_le_one
  refine ⟨by rw [s]; norm_num, by rw [s']; norm_num, fun a b => ?_⟩
  cases b
  · exact z a
  · rw [z' a]; norm_num

/-- **Control: "no signal" is needed.** At `S = 4` a reader who gets the left setting reads both answers without error. -/
noncomputable def told (a : Bool) (v : Bool × Bool × Bool) : ℝ := if v.2.1 = v.1 ∧ v.2.2 = xor v.1 a then 1 / 2 else 0
theorem control_signal : (∀ a, IsLaw (told a)) ∧ (∀ a b, seen told a b = test 1 a b) ∧ ¬ NoSignal told := by
  refine ⟨fun a => ⟨fun v => ?_, ?_⟩, fun a b => funext fun ⟨x, y⟩ => ?_, fun h => ?_⟩
  · unfold told; split_ifs <;> norm_num
  · cases a <;> simp [told, Fintype.sum_prod_type] <;> norm_num
  · cases a <;> cases b <;> cases x <;> cases y <;> simp [told, seen, test]
  · have := h (false, false); simp [told] at this
end LimitFromSignals

#print axioms LimitFromSignals.dist_le_differ
#print axioms LimitFromSignals.both_answers
#print axioms LimitFromSignals.errors_together
#print axioms LimitFromSignals.limit_from_no_signal
#print axioms LimitFromSignals.never_both
#print axioms LimitFromSignals.quantum_value
#print axioms LimitFromSignals.no_perfect_copy
#print axioms LimitFromSignals.control_reached
#print axioms LimitFromSignals.control_ends
#print axioms LimitFromSignals.control_signal
