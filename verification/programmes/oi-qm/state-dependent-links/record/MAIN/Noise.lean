import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
/-! A hidden sign that is the product (parity) of `n` independent signs with small remaining knowledge. Known as the piling-up lemma. -/
open Finset
namespace Noise
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
def sg (b : Bool) : ℝ := if b then -1 else 1
/-- chance of digit `b` if its sign has mean `e` -/
noncomputable def w (e : ℝ) (b : Bool) : ℝ := (1 + e * sg b) / 2
/-- mean of the parity sign = product of the means -/
theorem parity_mean (e : ι → ℝ) : ∑ s : ι → Bool, (∏ i, w (e i) (s i)) * ∏ i, sg (s i) = ∏ i, e i := by
  have h : ∀ i, ∑ b : Bool, w (e i) b * sg b = e i := by intro i; simp [w, sg]; ring
  calc _ = ∑ s : ι → Bool, ∏ i, (w (e i) (s i) * sg (s i)) := by simp [Finset.prod_mul_distrib]
    _ = ∏ i, ∑ b : Bool, w (e i) b * sg b := (Fintype.prod_sum fun i b => w (e i) b * sg b).symm
    _ = _ := Finset.prod_congr rfl fun i _ => h i
/-- If at least `k` of the digits are known to at most `r`, the parity is known to at most `r^k`, whatever is known about the others. -/
theorem parity_small (e : ι → ℝ) (r : ℝ) (r0 : 0 ≤ r) (e1 : ∀ i, |e i| ≤ 1) (K : Finset ι) (hK : ∀ i ∈ K, |e i| ≤ r) :
    |∑ s : ι → Bool, (∏ i, w (e i) (s i)) * ∏ i, sg (s i)| ≤ r ^ K.card := by
  rw [parity_mean, Finset.abs_prod, ← Finset.prod_mul_prod_compl K]
  calc _ ≤ (∏ _i ∈ K, r) * ∏ _i ∈ Kᶜ, (1:ℝ) :=
        mul_le_mul (Finset.prod_le_prod (fun i _ => abs_nonneg _) hK)
          (Finset.prod_le_prod (fun i _ => abs_nonneg _) fun i _ => e1 i)
          (Finset.prod_nonneg fun i _ => abs_nonneg _) (Finset.prod_nonneg fun _ _ => r0)
    _ = _ := by simp
/-- control: one digit left open completely makes the parity completely open; all digits known makes it known -/
theorem parity_open (e : ι → ℝ) (i : ι) (h : e i = 0) : ∑ s : ι → Bool, (∏ i, w (e i) (s i)) * ∏ i, sg (s i) = 0 := by
  rw [parity_mean]; exact Finset.prod_eq_zero (mem_univ i) h
theorem parity_known (e : ι → ℝ) (h : ∀ i, e i = 1) : ∑ s : ι → Bool, (∏ i, w (e i) (s i)) * ∏ i, sg (s i) = 1 := by
  rw [parity_mean]; simp [h]
end Noise
#print axioms Noise.parity_mean
#print axioms Noise.parity_small
