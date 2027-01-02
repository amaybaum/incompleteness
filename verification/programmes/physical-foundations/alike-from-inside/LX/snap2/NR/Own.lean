import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
/-! ONE BODY AND ITS DEVICE, EACH WITH CONTENTS OF ITS OWN.  Written by NR.
After a contact the body holds b, the device d, spread w in ANY way (linked as you like; the contact may be lossy, one-to-one or have chance).
Afterwards they don't meet. `A`, `A'`: average answer (between -1 and 1) of body contents b read along 0 / along 120.
`Z`: average pointer of device contents d.  `H`: average answer when the device first meets a second body, which is then read. Fresh helpers and chance are averaged in. -/
namespace Own
open Finset
variable {B D : Type} [Fintype B] [Fintype D]
noncomputable def E (w : B → D → ℝ) (f : B → ℝ) (g : D → ℝ) : ℝ := ∑ b, ∑ d, w b d * (f b * g d)
theorem point {a a' z h : ℝ} (a1 : -1 ≤ a) (a2 : a ≤ 1) (b1 : -1 ≤ a') (b2 : a' ≤ 1) (z1 : -1 ≤ z) (z2 : z ≤ 1) (h1 : -1 ≤ h) (h2 : h ≤ 1) :
    a * z + a' * z + a * h - a' * h ≤ 2 := by
  rcases le_total 0 (a + a') with p | p <;> rcases le_total 0 (a - a') with q | q
  · nlinarith [mul_nonneg p (sub_nonneg.2 z2), mul_nonneg q (sub_nonneg.2 h2)]
  · nlinarith [mul_nonneg p (sub_nonneg.2 z2), mul_nonneg (neg_nonneg.2 q) (by linarith : (0:ℝ) ≤ 1 + h)]
  · nlinarith [mul_nonneg (neg_nonneg.2 p) (by linarith : (0:ℝ) ≤ 1 + z), mul_nonneg q (sub_nonneg.2 h2)]
  · nlinarith [mul_nonneg (neg_nonneg.2 p) (by linarith : (0:ℝ) ≤ 1 + z), mul_nonneg (neg_nonneg.2 q) (by linarith : (0:ℝ) ≤ 1 + h)]
theorem own_contents (w : B → D → ℝ) (w0 : ∀ b d, 0 ≤ w b d) (w1 : ∑ b, ∑ d, w b d = 1) (A A' : B → ℝ) (Z H : D → ℝ)
    (hA : ∀ b, -1 ≤ A b ∧ A b ≤ 1) (hA' : ∀ b, -1 ≤ A' b ∧ A' b ≤ 1) (hZ : ∀ d, -1 ≤ Z d ∧ Z d ≤ 1) (hH : ∀ d, -1 ≤ H d ∧ H d ≤ 1) :
    E w A Z + E w A' Z + E w A H - E w A' H ≤ 2 := by
  have : E w A Z + E w A' Z + E w A H - E w A' H ≤ ∑ b, ∑ d, w b d * 2 := by
    unfold E; simp only [← sum_add_distrib, ← sum_sub_distrib]
    apply sum_le_sum; intro b _; apply sum_le_sum; intro d _
    have := mul_le_mul_of_nonneg_left (point (hA b).1 (hA b).2 (hA' b).1 (hA' b).2 (hZ d).1 (hZ d).2 (hH d).1 (hH d).2) (w0 b d)
    linarith
  simp only [← sum_mul, w1] at this; linarith
/-- The quantum averages 1/2, 1/2, 5/8, -1/2 add up to 17/8: no such world has them. -/
theorem no_own_contents (w : B → D → ℝ) (w0 : ∀ b d, 0 ≤ w b d) (w1 : ∑ b, ∑ d, w b d = 1) (A A' : B → ℝ) (Z H : D → ℝ)
    (hA : ∀ b, -1 ≤ A b ∧ A b ≤ 1) (hA' : ∀ b, -1 ≤ A' b ∧ A' b ≤ 1) (hZ : ∀ d, -1 ≤ Z d ∧ Z d ≤ 1) (hH : ∀ d, -1 ≤ H d ∧ H d ≤ 1) :
    ¬ (E w A Z = 1/2 ∧ E w A' Z = 1/2 ∧ E w A H = 5/8 ∧ E w A' H = -1/2) := by
  rintro ⟨a, b, c, d⟩; have := own_contents w w0 w1 A A' Z H hA hA' hZ hH; rw [a, b, c, d] at this; norm_num at this
#print axioms own_contents
#print axioms no_own_contents
end Own
