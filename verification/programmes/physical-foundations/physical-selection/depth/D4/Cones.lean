import Mathlib
/-! Counting cones and locking of two waves. -/
namespace Cones
open Finset

/-- One flow density `p`, any finite number of other densities `x`. Rates of change per unit slope:
`x` is driven by `p` alone, `p` by a combination of the `x`. -/
def E {ι : Type*} [Fintype ι] (a b : ι → ℝ) (s : (ι → ℝ) × ℝ) : (ι → ℝ) × ℝ :=
  (fun i => a i * s.2, ∑ i, b i * s.1 i)

/-- However many densities there are: E³ = c² E with one number c². So the only speeds are 0, c, -c. -/
theorem one_cone {ι : Type*} [Fintype ι] (a b : ι → ℝ) (s : (ι → ℝ) × ℝ) :
    E a b (E a b (E a b s)) = (∑ i, b i * a i) • E a b s := by
  have h : ∀ r : ℝ, ∑ i, b i * (a i * r) = (∑ i, b i * a i) * r := by
    intro r; rw [Finset.sum_mul]; exact Finset.sum_congr rfl (fun i _ => by ring)
  unfold E; ext i
  · simp only [h, Prod.smul_fst, Pi.smul_apply, smul_eq_mul]; ring
  · simp only [h, Prod.smul_snd, smul_eq_mul]

theorem speeds {ι : Type*} [Fintype ι] (a b : ι → ℝ) (s : (ι → ℝ) × ℝ) (v : ℝ) (hs : s ≠ 0)
    (h : E a b s = v • s) : v = 0 ∨ v ^ 2 = ∑ i, b i * a i := by
  have h2 := one_cone a b s
  have hl : ∀ (r : ℝ) t, E a b (r • t) = r • E a b t := by
    intro r t; unfold E; ext i
    · simp; ring
    · simp [Finset.mul_sum]; exact Finset.sum_congr rfl (fun i _ => by ring)
  rw [h, hl, h, hl, hl, h, smul_smul, smul_smul, smul_smul] at h2
  have h3 : (v * v * v - (∑ i, b i * a i) * v) • s = 0 := by rw [sub_smul, h2, sub_self]
  rcases smul_eq_zero.1 h3 with h4 | h4
  · have : v * (v ^ 2 - ∑ i, b i * a i) = 0 := by linear_combination h4
    rcases mul_eq_zero.1 this with h5 | h5
    · exact Or.inl h5
    · exact Or.inr (by linarith)
  · exact absurd h4 hs

/-- Two waves with squared frequencies `a`, `b` alone and conversion `K`: the lower branch is the mean, up to (a-b)²/8K. -/
theorem locked {a b K l : ℝ} (hK : 0 < K) (h : (a + K - l) * (b + K - l) = K ^ 2) (low : l ≤ (a + b) / 2 + K) :
    (a + b) / 2 - (a - b) ^ 2 / (8 * K) ≤ l ∧ l ≤ (a + b) / 2 := by
  have hy : ((a + b) / 2 + K - l) ^ 2 = K ^ 2 + ((a - b) / 2) ^ 2 := by linear_combination h
  have h0 : 0 ≤ (a + b) / 2 + K - l := by linarith
  constructor
  · have : (a - b) ^ 2 / (8 * K) = ((a - b) / 2) ^ 2 / (2 * K) := by field_simp; ring
    rw [this]
    have h1 : (a + b) / 2 + K - l ≤ K + ((a - b) / 2) ^ 2 / (2 * K) := by
      apply abs_le_of_sq_le_sq' _ (by positivity) |>.2
      rw [hy]; have : (K + ((a - b) / 2) ^ 2 / (2 * K)) ^ 2
        = K ^ 2 + ((a - b) / 2) ^ 2 + (((a - b) / 2) ^ 2 / (2 * K)) ^ 2 := by field_simp; ring
      rw [this]; nlinarith [sq_nonneg (((a - b) / 2) ^ 2 / (2 * K))]
    linarith
  · by_contra hc; push Not at hc
    nlinarith [sq_nonneg ((a - b) / 2)]

/-- No self-reading, nearest neighbours only: every kind of wave (own number `m`, |m| ≤ 1), at every wavelength and
in every direction, has squared group speed at most 1/3. `s`, `c` are sines and cosines of the three wave numbers. -/
theorem group_speed {m s1 s2 s3 c1 c2 c3 : ℝ} (hm : m ^ 2 ≤ 1)
    (h1 : s1 ^ 2 + c1 ^ 2 = 1) (h2 : s2 ^ 2 + c2 ^ 2 = 1) (h3 : s3 ^ 2 + c3 ^ 2 = 1) :
    m ^ 2 * (s1 ^ 2 + s2 ^ 2 + s3 ^ 2) / 9 ≤ (1 / 3) * (1 - (m * (c1 + c2 + c3) / 3) ^ 2) := by
  have h : (c1 + c2 + c3) ^ 2 ≤ 3 * (c1 ^ 2 + c2 ^ 2 + c3 ^ 2) := by
    nlinarith [sq_nonneg (c1 - c2), sq_nonneg (c2 - c3), sq_nonneg (c1 - c3)]
  have h' := mul_le_mul_of_nonneg_left h (sq_nonneg m)
  have e : (m * (c1 + c2 + c3) / 3) ^ 2 = m ^ 2 * (c1 + c2 + c3) ^ 2 / 9 := by ring
  have k : m ^ 2 * (s1 ^ 2 + s2 ^ 2 + s3 ^ 2) = m ^ 2 * 3 - m ^ 2 * (c1 ^ 2 + c2 ^ 2 + c3 ^ 2) := by
    linear_combination m ^ 2 * h1 + m ^ 2 * h2 + m ^ 2 * h3
  rw [e, k]; linarith
end Cones
#print axioms Cones.one_cone
#print axioms Cones.speeds
#print axioms Cones.locked
#print axioms Cones.group_speed
