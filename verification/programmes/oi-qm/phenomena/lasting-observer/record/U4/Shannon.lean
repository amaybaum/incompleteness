import Mathlib
/-! If the faults are independent of the start, every bit by which the disorder outside exceeds the whole disorder at the start is
information about the faults.  No reversibility, no unbiased noise, no size limit needed. -/
namespace Shannon
open Finset Real
variable {S E O : Type*} [Fintype S] [Fintype E] [Fintype O] [DecidableEq O]

noncomputable def H {A : Type*} [Fintype A] (p : A → ℝ) : ℝ := ∑ a, negMulLog (p a)
/-- law of f when s has law p -/
def push {A B : Type*} [Fintype A] [DecidableEq B] (f : A → B) (p : A → ℝ) (b : B) : ℝ := ∑ a with f a = b, p a

theorem negMulLog_add_le {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) : negMulLog (a+b) ≤ negMulLog a + negMulLog b := by
  rcases ha.eq_or_lt with rfl | ha
  · simp
  rcases hb.eq_or_lt with rfl | hb
  · simp
  have h1 := log_le_log ha (by linarith : a ≤ a + b)
  have h2 := log_le_log hb (by linarith : b ≤ a + b)
  unfold negMulLog; nlinarith
theorem negMulLog_sum_le {A : Type*} (s : Finset A) (p : A → ℝ) (h : ∀ a, 0 ≤ p a) : negMulLog (∑ a ∈ s, p a) ≤ ∑ a ∈ s, negMulLog (p a) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [sum_insert ha, sum_insert ha]
    exact (negMulLog_add_le (h a) (sum_nonneg fun i _ => h i)).trans (by linarith)
/-- a function of s is no more uncertain than s -/
theorem H_push_le {A B : Type*} [Fintype A] [Fintype B] [DecidableEq B] (f : A → B) (p : A → ℝ) (h : ∀ a, 0 ≤ p a) : H (push f p) ≤ H p := by
  unfold H push
  calc _ ≤ ∑ b, ∑ a with f a = b, negMulLog (p a) := sum_le_sum fun b _ => negMulLog_sum_le _ p h
    _ = _ := sum_fiberwise _ _ _

/-- outside at the end: W e s for faults e and start s (observer and outside together) -/
noncomputable def outLaw (W : E → S → O) (ν : E → ℝ) (μ : S → ℝ) (o : O) : ℝ := ∑ e, ν e * push (W e) μ o
/-- information of the outside about the faults -/
noncomputable def info (W : E → S → O) (ν : E → ℝ) (μ : S → ℝ) : ℝ := H (outLaw W ν μ) - ∑ e, ν e * H (push (W e) μ)

/-- **Exported disorder is a record of the faults.** -/
theorem disorder_is_record (W : E → S → O) (ν : E → ℝ) (μ : S → ℝ) (hν : ∀ e, 0 ≤ ν e) (h1 : ∑ e, ν e = 1) (hμ : ∀ s, 0 ≤ μ s) :
    H (outLaw W ν μ) - H μ ≤ info W ν μ := by
  unfold info
  have : ∑ e, ν e * H (push (W e) μ) ≤ ∑ e, ν e * H μ := sum_le_sum fun e _ => mul_le_mul_of_nonneg_left (H_push_le _ _ hμ) (hν e)
  rw [← sum_mul, h1, one_mul] at this
  linarith
end Shannon
#print axioms Shannon.disorder_is_record
