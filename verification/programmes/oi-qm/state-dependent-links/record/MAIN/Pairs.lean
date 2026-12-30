import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
/-!
Two equal linked pairs. `H`: hidden states of one pair, `m` their chances. After side A has asked question `s`, its answer is `a s h`,
and B's half holds definite signs `x s h`, `p s h` (they may depend on `s`: that is the link).
-/
open Finset
namespace Pairs
variable {H : Type*} [Fintype H]
def Sign (f : H → ℝ) : Prop := ∀ h, f h = 1 ∨ f h = -1
def E (m f : H → ℝ) : ℝ := ∑ h, m h * f h
/-- Bell's value: A asks 0 or 1, B asks x or p -/
def S (m : H → ℝ) (a x p : Bool → H → ℝ) : ℝ :=
  E m (fun h => a false h * x false h) + E m (fun h => a false h * p false h)
  + E m (fun h => a true h * x true h) - E m (fun h => a true h * p true h)
/-- mean of the parity sign of B's half after A asked `s` -/
def e (m : H → ℝ) (x p : Bool → H → ℝ) (s : Bool) : ℝ := E m (fun h => x s h * p s h)

/-- One pair: the value above 2 is paid for by a shift of the parity of the far half. -/
theorem value_le_shift (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) (a x p : Bool → H → ℝ)
    (ha : ∀ s, Sign (a s)) (hx : ∀ s, Sign (x s)) (hp : ∀ s, Sign (p s)) :
    S m a x p ≤ 2 + e m x p false - e m x p true := by
  have h2 : (2:ℝ) = ∑ h, m h * 2 := by rw [← Finset.sum_mul, m1, one_mul]
  rw [h2]; simp only [S, e, E, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_le_sum fun h _ => ?_
  have : a false h * x false h + a false h * p false h + a true h * x true h - a true h * p true h
      ≤ 2 + x false h * p false h - x true h * p true h := by
    rcases ha false h with h1 | h1 <;> rcases ha true h with h2 | h2 <;> rcases hx false h with h3 | h3 <;>
      rcases hx true h with h4 | h4 <;> rcases hp false h with h5 | h5 <;> rcases hp true h with h6 | h6 <;>
      rw [h1, h2, h3, h4, h5, h6] <;> norm_num
  nlinarith [mul_le_mul_of_nonneg_left this (m0 h)]

/-- mean of the joint question "do the parities of the two halves agree?" when A asked `s` on pair 1 and `t` on pair 2 -/
def joint (m : H → ℝ) (x p : Bool → H → ℝ) (s t : Bool) : ℝ :=
  ∑ g : H × H, (m g.1 * m g.2) * ((x s g.1 * p s g.1) * (x t g.2 * p t g.2))

theorem joint_eq (m : H → ℝ) (x p : Bool → H → ℝ) (s t : Bool) : joint m x p s t = e m x p s * e m x p t := by
  simp only [joint, e, E, Fintype.sum_prod_type, Finset.sum_mul_sum]
  exact Finset.sum_congr rfl fun g _ => Finset.sum_congr rfl fun k _ => by ring

/-- The joint question is nothing more than two agreements noted together and then compared: "do the x's agree?", "do the p's agree?". -/
theorem joint_from_agreements (m : H → ℝ) (x p : Bool → H → ℝ) (s t : Bool) :
    joint m x p s t = ∑ g : H × H, (m g.1 * m g.2) * ((x s g.1 * x t g.2) * (p s g.1 * p t g.2)) := by
  unfold joint; exact Finset.sum_congr rfl fun g _ => by ring

/-- **Two equal, independent pairs with definite digits whose joint parity can be asked: no signals force the value to 2.** -/
theorem two_pairs (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) (a x p : Bool → H → ℝ)
    (ha : ∀ s, Sign (a s)) (hx : ∀ s, Sign (x s)) (hp : ∀ s, Sign (p s))
    (ns : ∀ s t s' t', joint m x p s t = joint m x p s' t') : S m a x p ≤ 2 := by
  have h1 := ns false false false true
  have h2 := ns true true false true
  rw [joint_eq, joint_eq] at h1 h2
  have h3 : (e m x p false - e m x p true) ^ 2 = 0 := by nlinarith
  have h4 : e m x p false - e m x p true = 0 := by simpa using h3
  linarith [value_le_shift m m0 m1 a x p ha hx hp]

/-- With numbers: some choice of A shifts the mean of the joint answer by at least `(S-2)^2/2`, its chance by `(S-2)^2/4`. -/
theorem two_pairs_signal (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) (a x p : Bool → H → ℝ)
    (ha : ∀ s, Sign (a s)) (hx : ∀ s, Sign (x s)) (hp : ∀ s, Sign (p s)) (big : 2 ≤ S m a x p) :
    ∃ s, (S m a x p - 2) ^ 2 / 2 ≤ |joint m x p s s - joint m x p false true| := by
  set u := e m x p false; set v := e m x p true
  have hs : S m a x p - 2 ≤ u - v := by linarith [value_le_shift m m0 m1 a x p ha hx hp]
  have hq : (S m a x p - 2) ^ 2 ≤ (u - v) ^ 2 := by nlinarith
  by_contra hn; push Not at hn
  have h1 := (abs_lt.mp (hn false)).2
  have h2 := (abs_lt.mp (hn true)).2
  rw [joint_eq, joint_eq] at h1 h2
  change u * u - u * v < _ at h1
  change v * v - u * v < _ at h2
  nlinarith

/-- **Control.** The premises can be met with value 4, and then the joint question shows A's choice: `H` = one even digit. -/
def sg (b : Bool) : ℝ := if b then -1 else 1
theorem control : ∃ (a x p : Bool → Bool → ℝ), (∀ s, Sign (a s)) ∧ (∀ s, Sign (x s)) ∧ (∀ s, Sign (p s)) ∧
    S (fun _ => 1/2) a x p = 4 ∧ (∀ s, E (fun _ => 1/2) (x s) = 0 ∧ E (fun _ => 1/2) (p s) = 0) ∧
    joint (fun _ => 1/2) x p false false = 1 ∧ joint (fun _ => 1/2) x p false true = -1 := by
  refine ⟨fun _ h => sg h, fun _ h => sg h, fun s h => sg s * sg h, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro s h; cases h <;> simp [sg]
  · intro s h; cases h <;> simp [sg]
  · intro s h; cases h <;> cases s <;> simp [sg]
  · simp [S, E, sg]; norm_num
  · intro s; cases s <;> simp [E, sg]
  · simp [joint, sg, Fintype.sum_prod_type]; norm_num
  · simp [joint, sg, Fintype.sum_prod_type]; norm_num
end Pairs
#print axioms Pairs.value_le_shift
#print axioms Pairs.joint_from_agreements
#print axioms Pairs.two_pairs
#print axioms Pairs.two_pairs_signal
#print axioms Pairs.control
