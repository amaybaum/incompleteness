import Mathlib
/-! Averaging step for the pair bound. For each product test `i` of an orbit, `s i` is the shift of its
value at the inner centre and `q i` the outer form on the matched vector. -/
namespace Cert
theorem tangent (r l : ℝ) (hr : 0 < r) (hl : 0 < l) : 3 / (2 * l) - r ^ 2 / (2 * l ^ 3) ≤ 1 / r := by
  have e : 1 / r - (3 / (2 * l) - r ^ 2 / (2 * l ^ 3)) = (r - l) ^ 2 * (r + 2 * l) / (2 * l ^ 3 * r) := by
    field_simp; ring
  have : 0 ≤ (r - l) ^ 2 * (r + 2 * l) / (2 * l ^ 3 * r) := by positivity
  linarith
/-- Weights `p` on product tests; the shifts `s` of the centre cancel in the mean. -/
theorem average {ι : Type*} [Fintype ι] (p s r : ι → ℝ) (C l : ℝ) (hC : 0 ≤ C) (hl : 0 < l)
    (hp : ∀ i, 0 ≤ p i) (hp1 : ∑ i, p i = 1) (hr : ∀ i, 0 < r i) (hs : ∑ i, p i * s i = 0)
    (hq : ∑ i, p i * r i ^ 2 ≤ l ^ 2) (h : ∀ i, C ≤ (1 + s i) * r i) : C ≤ l := by
  have P : ∀ i, C * (3 / (2 * l)) * p i - C / (2 * l ^ 3) * (p i * r i ^ 2) ≤ p i + p i * s i := fun i => by
    have a : C * (3 / (2 * l) - r i ^ 2 / (2 * l ^ 3)) ≤ 1 + s i :=
      (mul_le_mul_of_nonneg_left (tangent _ l (hr i) hl) hC).trans (by
        rw [mul_one_div, div_le_iff₀ (hr i)]; exact h i)
    calc _ = p i * (C * (3 / (2 * l) - r i ^ 2 / (2 * l ^ 3))) := by ring
      _ ≤ p i * (1 + s i) := mul_le_mul_of_nonneg_left a (hp i)
      _ = _ := by ring
  have S := Finset.sum_le_sum fun i (_ : i ∈ Finset.univ) => P i
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hs, hp1] at S
  have m := mul_le_mul_of_nonneg_left hq (show 0 ≤ C / (2 * l ^ 3) by positivity)
  have e : C * (3 / (2 * l)) * 1 - C / (2 * l ^ 3) * l ^ 2 = C / l := by field_simp; ring
  have g : C / l ≤ 1 := by linarith
  rwa [div_le_one hl] at g
end Cert
#print axioms Cert.average
