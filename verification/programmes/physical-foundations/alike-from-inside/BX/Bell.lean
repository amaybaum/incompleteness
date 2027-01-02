/- Opponent of line B: the bound 2 for own contents with REAL weights and averages (NR's file has rational ones). -/
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
open Finset
theorem own_real {B D : Type} [Fintype B] [Fintype D] (w : B → D → ℝ) (w0 : ∀ b d, 0 ≤ w b d) (w1 : ∑ b, ∑ d, w b d = 1) (A A' : B → ℝ) (Z H : D → ℝ)
    (hA : ∀ b, |A b| ≤ 1) (hA' : ∀ b, |A' b| ≤ 1) (hZ : ∀ d, |Z d| ≤ 1) (hH : ∀ d, |H d| ≤ 1) :
    ∑ b, ∑ d, w b d * (A b * Z d + A' b * Z d + A b * H d - A' b * H d) ≤ 2 := by
  have : ∑ b, ∑ d, w b d * (A b * Z d + A' b * Z d + A b * H d - A' b * H d) ≤ ∑ b, ∑ d, w b d * 2 := by
    refine sum_le_sum fun b _ => sum_le_sum fun d _ => mul_le_mul_of_nonneg_left ?_ (w0 b d)
    have a := abs_le.1 (hA b); have a' := abs_le.1 (hA' b); have z := abs_le.1 (hZ d); have h := abs_le.1 (hH d)
    rcases le_total 0 (A b + A' b) with p | p <;> rcases le_total 0 (A b - A' b) with q | q
    · nlinarith [mul_nonneg p (sub_nonneg.2 z.2), mul_nonneg q (sub_nonneg.2 h.2)]
    · nlinarith [mul_nonneg p (sub_nonneg.2 z.2), mul_nonneg (neg_nonneg.2 q) (by linarith [h.1] : (0:ℝ) ≤ 1 + H d)]
    · nlinarith [mul_nonneg (neg_nonneg.2 p) (by linarith [z.1] : (0:ℝ) ≤ 1 + Z d), mul_nonneg q (sub_nonneg.2 h.2)]
    · nlinarith [mul_nonneg (neg_nonneg.2 p) (by linarith [z.1] : (0:ℝ) ≤ 1 + Z d), mul_nonneg (neg_nonneg.2 q) (by linarith [h.1] : (0:ℝ) ≤ 1 + H d)]
  simpa only [← sum_mul, w1, one_mul] using this
#print axioms own_real
