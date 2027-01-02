import Mathlib
/-! Late pairs. A has asked with setting x. Before B asks, the world consists of two parts: M (its contents can be
collected at a place A's ordinary news has not reached) and W (everything else, which its inhabitants can reset).
mu x a m w = chance of A's answer a and contents m, w after setting x.  Resetting W to w0 may move each average by at
most eta (else whoever resets signals); the contents of M may depend on x by at most eps (else A signals). -/
namespace Late
open Finset
variable {M W : Type*} [Fintype M] [Fintype W]
def sg (b : Bool) : ℝ := if b then -1 else 1

theorem late_pairs (mu : Bool → Bool → M → W → ℝ) (hpos : ∀ x a m w, 0 ≤ mu x a m w)
    (hone : ∀ x, ∑ m, ∑ a, ∑ w, mu x a m w = 1) (b : Bool → M → W → Bool) (w0 : W) (eta eps : ℝ)
    (hreset : ∀ x y, |∑ m, ∑ a, ∑ w, mu x a m w * (sg a * sg (b y m w))
        - ∑ m, ∑ a, ∑ w, mu x a m w * (sg a * sg (b y m w0))| ≤ eta)
    (hread : ∑ m, |∑ a, ∑ w, mu false a m w - ∑ a, ∑ w, mu true a m w| ≤ eps) :
    (∑ m, ∑ a, ∑ w, mu false a m w * (sg a * sg (b false m w)))
      + (∑ m, ∑ a, ∑ w, mu false a m w * (sg a * sg (b true m w)))
      + (∑ m, ∑ a, ∑ w, mu true a m w * (sg a * sg (b false m w)))
      - (∑ m, ∑ a, ∑ w, mu true a m w * (sg a * sg (b true m w))) ≤ 2 + 4 * eta + eps := by
  let A : Bool → M → ℝ := fun x m => ∑ a, ∑ w, mu x a m w * sg a
  let n : Bool → M → ℝ := fun x m => ∑ a, ∑ w, mu x a m w
  have hA : ∀ x m, |A x m| ≤ n x m := by
    intro x m
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun a _ => (abs_sum_le_sum_abs _ _).trans
      (sum_le_sum fun w _ => ?_))
    rw [abs_mul, abs_of_nonneg (hpos x a m w)]
    have : |sg a| = 1 := by cases a <;> simp [sg]
    rw [this, mul_one]
  have hf : ∀ x y, ∑ m, ∑ a, ∑ w, mu x a m w * (sg a * sg (b y m w0)) = ∑ m, A x m * sg (b y m w0) := by
    intro x y; refine sum_congr rfl fun m _ => ?_
    simp only [A, sum_mul]
    exact sum_congr rfl fun a _ => sum_congr rfl fun w _ => by ring
  have h1 := abs_le.1 (hreset false false); have h2 := abs_le.1 (hreset false true)
  have h3 := abs_le.1 (hreset true false); have h4 := abs_le.1 (hreset true true)
  rw [hf] at h1 h2 h3 h4
  have core : ∑ m, A false m * sg (b false m w0) + ∑ m, A false m * sg (b true m w0)
      + ∑ m, A true m * sg (b false m w0) - ∑ m, A true m * sg (b true m w0)
      ≤ ∑ m, (n false m + n true m + |n false m - n true m|) := by
    rw [← sum_add_distrib, ← sum_add_distrib, ← sum_sub_distrib]
    refine sum_le_sum fun m _ => ?_
    have a0 := abs_le.1 (hA false m); have a1 := abs_le.1 (hA true m)
    have d1 := le_abs_self (n false m - n true m); have d2 := neg_abs_le (n false m - n true m)
    cases b false m w0 <;> cases b true m w0 <;> simp only [sg] <;> norm_num <;> linarith [a0.1, a0.2, a1.1, a1.2]
  rw [sum_add_distrib, sum_add_distrib] at core
  have e0 : ∑ m, n false m = 1 := hone false
  have e1 : ∑ m, n true m = 1 := hone true
  have e2 : ∑ m, |n false m - n true m| ≤ eps := hread
  linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2, h4.1, h4.2]
#print axioms late_pairs
end Late
