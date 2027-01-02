import Bridge
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
/-! FROM THE MATRICES TO THE BOUND OF 2, REAL NUMBERS.  Written by F1.  `point` and `own_contents` are NR's (#2188, `NR/Own.lean`), repeated. -/
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Bridge
open Matrix Kronecker
section more
variable {K : Type} [Field K] [CharZero K]
/-- Several further bodies, one after the other. "all n said yes", read on the device side, is the matrix yes n. -/
def yes : ℕ → M K
  | 0 => 1
  | n+1 => (5/8 : K) • yes n + (3/8 : K) • (X * yes n)
theorem yes_eq (n : ℕ) : (yes n : M K) = ((1 + (1/4)^n)/2 : K) • (1 : M K) + ((1 - (1/4)^n)/2 : K) • X := by
  induction n with
  | zero => ext i j; simp [yes]
  | succ n ih =>
    rw [yes, ih, mul_add, Matrix.mul_smul, Matrix.mul_smul, XX, Matrix.mul_one]
    ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
theorem yes_comm (n : ℕ) : (X : M K) * yes n = yes n * X := by
  rw [yes_eq, mul_add, add_mul, Matrix.mul_smul, Matrix.mul_smul, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_one, Matrix.one_mul]
/-- One more body D, prepared yes along 0°, meets the device and answers yes; then B is asked of the device. B commutes with X. -/
theorem yes_step (s : K) (r : MM K) (A B : M K) (hB : X * B = B * X) :
    trace (D s * (r ⊗ₖ P0) * D s * ((A ⊗ₖ B) ⊗ₖ P0)) = trace (r * (A ⊗ₖ ((5/8 : K) • B + (3/8 : K) • (X * B)))) := by
  have t1 : trace (P60 s * P0 * P60 s * P0) = 9/16 := by simp [P60, P0, trace_fin_two]; norm_num
  have t2 : trace (P60 s * P0 * N60 s * P0) = 3/16 := by simp [P60, N60, P0, trace_fin_two]; norm_num
  have t3 : trace (N60 s * P0 * P60 s * P0) = 3/16 := by simp [P60, N60, P0, trace_fin_two]; norm_num
  have t4 : trace (N60 s * P0 * N60 s * P0) = 1/16 := by simp [N60, P0, trace_fin_two]; norm_num
  have u2 : trace (r * ((1 : M K) ⊗ₖ X) * (A ⊗ₖ B)) = trace (r * (A ⊗ₖ (X * B))) := by
    rw [Matrix.mul_assoc, ← mul_kronecker_mul, Matrix.one_mul]
  have u3 : trace (((1 : M K) ⊗ₖ X) * r * (A ⊗ₖ B)) = trace (r * (A ⊗ₖ (X * B))) := by
    rw [Matrix.mul_assoc, trace_mul_comm, Matrix.mul_assoc, ← mul_kronecker_mul, Matrix.mul_one, hB]
  have u4 : trace (((1 : M K) ⊗ₖ X) * r * ((1 : M K) ⊗ₖ X) * (A ⊗ₖ B)) = trace (r * (A ⊗ₖ B)) := by
    have e : X * (B * X) = B := by rw [← hB, ← Matrix.mul_assoc, XX, Matrix.one_mul]
    rw [Matrix.mul_assoc, Matrix.mul_assoc, trace_mul_comm, Matrix.mul_assoc, Matrix.mul_assoc, ← mul_kronecker_mul, ← mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one, e]
  simp only [D, add_mul, mul_add, ← mul_kronecker_mul, trace_add, trace_kronecker, Matrix.one_mul, Matrix.mul_one, t1, t2, t3, t4, u2, u3, u4, Matrix.mul_smul, kronecker_add, kronecker_smul, trace_smul, smul_eq_mul]
  ring
/-- The test with n further bodies. -/
theorem S_n (s v : K) (h : s*s = 3) (n : ℕ) :
    EZ (deph v (after s)) Q0 + EZ (deph v (after s)) (Q120 s) + trace (deph v (after s) * (Q0 ⊗ₖ (yes n + yes n - 1))) - trace (deph v (after s) * (Q120 s ⊗ₖ (yes n + yes n - 1)))
      = 1 + 3/2 * (1 - (1/4)^n) * v := by
  have e : (yes n + yes n - 1 : M K) = !![(1/4)^n, 1 - (1/4)^n; 1 - (1/4)^n, (1/4)^n] := by
    rw [yes_eq]; ext i j; fin_cases i <;> fin_cases j <;> simp [X] <;> ring
  rw [EZ0 s v h, EZ120 s v h, e, Q0, Q120, pair_avg s v h, pair_avg s v h]
  linear_combination (-(1/8) * (1/4)^n + v * (1 - (1/4)^n) / 8) * h
/-- Body read along the directions ±θ about the contact (c = cos θ, d = sin θ), device side pointer or H. -/
def dir (s c d : K) : M K := c • !![1/2, s/2; s/2, -(1/2)] + d • !![s/2, -(1/2); -(1/2), -(s/2)]
theorem S_dir (s v c d : K) (h : s*s = 3) :
    EZ (deph v (after s)) (dir s c d) + EZ (deph v (after s)) (dir s c (-d)) + EH s (deph v (after s)) (dir s c d) - EH s (deph v (after s)) (dir s c (-d))
      = 2*c + 3*s/4 * d * v := by
  have e : ∀ d : K, dir s c d = !![c/2 + d*s/2, c*s/2 - d/2; c*s/2 - d/2, -(c/2 + d*s/2)] := by
    intro d; ext i j; fin_cases i <;> fin_cases j <;> simp [dir] <;> ring
  rw [H_effect s h, H_effect s h, EZ, EZ, e, e, Z, X, one_eq]
  simp only [pair_avg s v h]
  linear_combination (c/2) * h
end more

/-! Real numbers -/
open Finset
noncomputable def r3 : ℝ := Real.sqrt 3
theorem r3_sq : r3 * r3 = 3 := Real.mul_self_sqrt (by norm_num)
theorem above_iff (v : ℝ) : 2 < S r3 (deph v (after r3)) ↔ 8/9 < v := by
  rw [S_v _ _ r3_sq]; constructor <;> intro h <;> linarith
/-- recombination share p = (1 + average)/2 -/
theorem above_iff_share (v : ℝ) : 2 < S r3 (deph v (after r3)) ↔ 23/24 < (1 + back r3 (deph v (after r3)))/2 := by
  rw [above_iff, back_v _ _ r3_sq]; constructor <;> intro h <;> linarith
/-- No universal threshold: for every v > 0 two directions of the body close to the contact give more than 2, with the same H. -/
theorem no_threshold (v : ℝ) (v0 : 0 < v) : ∃ c d : ℝ, c*c + d*d = 1 ∧
    2 < EZ (deph v (after r3)) (dir r3 c d) + EZ (deph v (after r3)) (dir r3 c (-d)) + EH r3 (deph v (after r3)) (dir r3 c d) - EH r3 (deph v (after r3)) (dir r3 c (-d)) := by
  have p : 0 < r3 := Real.sqrt_pos.2 (by norm_num)
  have pv : 0 < r3 * v := mul_pos p v0
  have q : (0:ℝ) < 1 + (r3*v/4)^2 := by positivity
  refine ⟨(1 - (r3*v/4)^2)/(1 + (r3*v/4)^2), 2*(r3*v/4)/(1 + (r3*v/4)^2), by field_simp; ring, ?_⟩
  rw [S_dir _ _ _ _ r3_sq, ← sub_pos]
  have : 2*((1 - (r3*v/4)^2)/(1 + (r3*v/4)^2)) + 3*r3/4*(2*(r3*v/4)/(1 + (r3*v/4)^2))*v - 2 = (r3*v)^2/8/(1 + (r3*v/4)^2) := by field_simp; ring
  rw [this]; positivity
variable {B E : Type} [Fintype B] [Fintype E]
noncomputable def Ex (w : B → E → ℝ) (f : B → ℝ) (g : E → ℝ) : ℝ := ∑ b, ∑ d, w b d * (f b * g d)
theorem point {a a' z h : ℝ} (a1 : -1 ≤ a) (a2 : a ≤ 1) (b1 : -1 ≤ a') (b2 : a' ≤ 1) (z1 : -1 ≤ z) (z2 : z ≤ 1) (h1 : -1 ≤ h) (h2 : h ≤ 1) :
    a * z + a' * z + a * h - a' * h ≤ 2 := by
  rcases le_total 0 (a + a') with p | p <;> rcases le_total 0 (a - a') with q | q
  · nlinarith [mul_nonneg p (sub_nonneg.2 z2), mul_nonneg q (sub_nonneg.2 h2)]
  · nlinarith [mul_nonneg p (sub_nonneg.2 z2), mul_nonneg (neg_nonneg.2 q) (by linarith : (0:ℝ) ≤ 1 + h)]
  · nlinarith [mul_nonneg (neg_nonneg.2 p) (by linarith : (0:ℝ) ≤ 1 + z), mul_nonneg q (sub_nonneg.2 h2)]
  · nlinarith [mul_nonneg (neg_nonneg.2 p) (by linarith : (0:ℝ) ≤ 1 + z), mul_nonneg (neg_nonneg.2 q) (by linarith : (0:ℝ) ≤ 1 + h)]
/-- contents of body and device apart: spread w; readings between -1 and 1 -/
structure Own (w : B → E → ℝ) (A A' : B → ℝ) (Zz H : E → ℝ) : Prop where
  w0 : ∀ b d, 0 ≤ w b d
  w1 : ∑ b, ∑ d, w b d = 1
  hA : ∀ b, -1 ≤ A b ∧ A b ≤ 1
  hA' : ∀ b, -1 ≤ A' b ∧ A' b ≤ 1
  hZ : ∀ d, -1 ≤ Zz d ∧ Zz d ≤ 1
  hH : ∀ d, -1 ≤ H d ∧ H d ≤ 1
theorem own_contents {w : B → E → ℝ} {A A' : B → ℝ} {Zz H : E → ℝ} (o : Own w A A' Zz H) :
    Ex w A Zz + Ex w A' Zz + Ex w A H - Ex w A' H ≤ 2 := by
  have : Ex w A Zz + Ex w A' Zz + Ex w A H - Ex w A' H ≤ ∑ b, ∑ d, w b d * 2 := by
    unfold Ex; simp only [← sum_add_distrib, ← sum_sub_distrib]
    apply sum_le_sum; intro b _; apply sum_le_sum; intro d _
    have := mul_le_mul_of_nonneg_left (point (o.hA b).1 (o.hA b).2 (o.hA' b).1 (o.hA' b).2 (o.hZ d).1 (o.hZ d).2 (o.hH d).1 (o.hH d).2) (o.w0 b d)
    linarith
  simp only [← sum_mul, o.w1] at this; linarith
/-- The whole chain: matrices with more than 8/9 of the coherence can't be matched by contents that belong to body and device apart. -/
theorem chain (v : ℝ) (hv : 8/9 < v) (w : B → E → ℝ) (A A' : B → ℝ) (Zz H : E → ℝ) (o : Own w A A' Zz H) :
    ¬ (Ex w A Zz = EZ (deph v (after r3)) Q0 ∧ Ex w A' Zz = EZ (deph v (after r3)) (Q120 r3) ∧
       Ex w A H = EH r3 (deph v (after r3)) Q0 ∧ Ex w A' H = EH r3 (deph v (after r3)) (Q120 r3)) := by
  rintro ⟨a, b, c, d⟩
  have h1 := own_contents o; have h2 := (above_iff v).2 hv
  rw [a, b, c, d] at h1; unfold S at h2; linarith
#print axioms yes_step
#print axioms S_n
#print axioms S_dir
#print axioms above_iff
#print axioms above_iff_share
#print axioms no_threshold
#print axioms chain
end Bridge
