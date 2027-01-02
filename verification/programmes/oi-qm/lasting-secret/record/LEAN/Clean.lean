import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! # Noting must disturb
B asks 0, notes the answer, undoes the act, asks 1. `r y x`: B's answer without any noting; `r' x`: the second answer after the noting. -/
namespace Clean
open Finset
section core
variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] {Z : Type*} [Fintype Z]
def sgn (r : Bool) : R := if r then -1 else 1
/-- chance (weight) that two digits differ -/
def differ (μ : Z → R) (a b : Z → Bool) : R := ∑ z, if a z = b z then 0 else μ z
/-- Bell value of one run. `s x`: A result; `r y x`: B result for question y when A did x -/
def S (μ : Z → R) (s : Bool → Z → Bool) (r : Bool → Bool → Z → Bool) : R :=
  ∑ x, ∑ y, sgn (x && y) * ∑ z, μ z * (sgn (s x z) * sgn (r y x z))
theorem minus (m : R) (h : 0 ≤ m) (s b d k : Bool) : m * (sgn s * sgn b) - m * (sgn s * sgn d) ≤ 2 * (if b = k then 0 else m) + 2 * (if d = k then 0 else m) := by
  cases s <;> cases b <;> cases d <;> cases k <;> simp [sgn] <;> linarith
theorem plus (m : R) (h : 0 ≤ m) (s b d k : Bool) : m * (sgn s * sgn b) + m * (sgn s * sgn d) ≤ 2 * m - 2 * (if d = k then 0 else m) + 2 * (if b = k then 0 else m) := by
  cases s <;> cases b <;> cases d <;> cases k <;> simp [sgn] <;> linarith
theorem S_eq (μ : Z → R) (s r) : S μ s r = ∑ z, (μ z * (sgn (s true z) * sgn (r false true z)) - μ z * (sgn (s true z) * sgn (r true true z)))
    + ∑ z, (μ z * (sgn (s false z) * sgn (r false false z)) + μ z * (sgn (s false z) * sgn (r true false z))) := by
  simp only [S, Fintype.sum_bool, Bool.and_true, Bool.and_false, sgn, if_true, Bool.false_eq_true, if_false, sum_add_distrib, sum_sub_distrib]; ring
end core

section main
variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] {Z : Type*} [Fintype Z]
/-- `S <= 2 + 2(e1 - e0) + 2(d0 + d1)`: `e x` = chance that B's two noted digits differ when A did x, `d x` = chance that the noting changed the second answer -/
theorem disturb (μ : Z → R) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (s : Bool → Z → Bool) (r : Bool → Bool → Z → Bool) (r' : Bool → Z → Bool) :
    S μ s r ≤ 2 + 2 * (differ μ (r false true) (r' true) - differ μ (r false false) (r' false)) + 2 * (differ μ (r true false) (r' false) + differ μ (r true true) (r' true)) := by
  have h1 := sum_le_sum fun z (_ : z ∈ univ) => minus (μ z) (pos z) (s true z) (r false true z) (r true true z) (r' true z)
  have h0 := sum_le_sum fun z (_ : z ∈ univ) => plus (μ z) (pos z) (s false z) (r true false z) (r false false z) (r' false z)
  have e0 : ∑ z, (μ z * (sgn (s false z) * sgn (r true false z)) + μ z * (sgn (s false z) * sgn (r false false z))) =
      ∑ z, (μ z * (sgn (s false z) * sgn (r false false z)) + μ z * (sgn (s false z) * sgn (r true false z))) := sum_congr rfl fun z _ => add_comm _ _
  rw [e0] at h0; rw [S_eq]
  simp only [sum_add_distrib, sum_sub_distrib, ← mul_sum, one] at h1 h0 ⊢
  unfold differ; linarith
/-- **No signal and S > 2: noting changes the second answer, in total with chance at least (S-2)/2.** -/
theorem must_disturb (μ : Z → R) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (s : Bool → Z → Bool) (r : Bool → Bool → Z → Bool) (r' : Bool → Z → Bool)
    (ns : differ μ (r false true) (r' true) = differ μ (r false false) (r' false)) :
    (S μ s r - 2) / 2 ≤ differ μ (r true false) (r' false) + differ μ (r true true) (r' true) := by
  have := disturb μ pos one s r r'; rw [ns] at this; linarith
end main
/-- control, reached by a signal: S = 4, clean noting (d = 0), the two digits differ exactly if A did 1 -/
theorem reached_signal : S (R := ℚ) (Z := Bool) (fun _ => 1/2) (fun _ z => z) (fun y x z => xor z (x && y)) = 4 ∧
    differ (R := ℚ) (fun _ : Bool => 1/2) (fun z => z) (fun z => xor z true) = 1 ∧ differ (R := ℚ) (fun _ : Bool => 1/2) (fun z => z) (fun z => z) = 0 := by decide +kernel
/-- control, reached by disturbance: S = 4, second answer after noting always repeats the first; no signal; d0 = 0, d1 = 1 -/
theorem reached_disturb : S (R := ℚ) (Z := Bool) (fun _ => 1/2) (fun _ z => z) (fun y x z => xor z (x && y)) = 4 ∧
    (∀ x : Bool, differ (R := ℚ) (fun _ : Bool => 1/2) (fun z => xor z (x && false)) (fun z => z) = 0) ∧
    (∀ x : Bool, differ (R := ℚ) (fun _ : Bool => 1/2) (fun z => xor z (x && true)) (fun z => z) = if x then 1 else 0) := by decide +kernel
end Clean
#print axioms Clean.disturb
#print axioms Clean.must_disturb
#print axioms Clean.reached_signal
#print axioms Clean.reached_disturb
