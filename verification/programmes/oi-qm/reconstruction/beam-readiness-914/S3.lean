import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith

/-!
# One delayed writer pulse against the clean two-wait target

At short and long waits p and q are the vacancy fractions without an
accepted delayed pulse. The opposite address has probability c at either
wait. The two groups of three inequalities are the two total variation
tests on the four registered endings relative to the first writer.
-/
namespace DelayedWriter

set_option autoImplicit false

def Fits (p q t : ℝ) : Prop :=
  ∃ c : ℝ, 0 ≤ c ∧ c ≤ 1 ∧
    1 - p ≤ t ∧ 1 / 2 - c * p ≤ t ∧ 1 / 2 - (1 - c) * p ≤ t ∧
    c - 1 / 4 ≤ t ∧ c * q ≤ t ∧ 1 / 4 - c * (1 - q) ≤ t

/-- Exact threshold for one fixed pair of admissible vacancy rates. -/
theorem common {p q t : ℝ} (hp : 0 ≤ p) (hp1 : p ≤ 1)
    (hq : 0 ≤ q) (hq1 : q ≤ 1) :
    Fits p q t ↔ 1 - p ≤ t ∧ 2 - p ≤ 4 * (1 + p) * t ∧
      q ≤ 2 * (p + q) * t := by
  constructor
  · rintro ⟨c, _, _, base, s, _, l, live, _⟩
    have a := mul_le_mul_of_nonneg_right (show c ≤ 1 / 4 + t by linarith only [l]) hp
    have b := mul_le_mul_of_nonneg_right (show 1 / 2 - t ≤ c * p by linarith only [s]) hq
    have d := mul_le_mul_of_nonneg_right live hp
    exact ⟨base, by linarith only [a, s], by linarith only [b, d]⟩
  rintro ⟨base, h, k⟩
  have ht : 0 ≤ t := by linarith only [hp1, base]
  have lim : 1 / 4 * q ≤ t := by
    have a := mul_le_mul_of_nonneg_right (show p + q ≤ 2 by linarith only [hp1, hq1]) ht
    linarith only [a, k]
  obtain ⟨c, lo, hi, s, l, live⟩ : ∃ c : ℝ, 1 / 4 ≤ c ∧ c ≤ 1 / 2 ∧
      1 / 2 - c * p ≤ t ∧ c - 1 / 4 ≤ t ∧ c * q ≤ t := by
    rcases eq_or_lt_of_le hp with he | pos
    · subst p
      exact ⟨1 / 4, le_refl _, by linarith, by linarith only [base],
        by linarith only [ht], lim⟩
    let r := (1 / 2 - t) / p
    have a : r ≤ 1 / 2 := (div_le_iff₀ pos).mpr (by linarith only [base, hp1])
    have b : r ≤ 1 / 4 + t := (div_le_iff₀ pos).mpr (by linarith only [h])
    have d : r * q ≤ t := by
      unfold r
      rw [div_mul_eq_mul_div, div_le_iff₀ pos]
      linarith only [k]
    have u : 1 / 2 - t ≤ max (1 / 4) r * p :=
      (div_le_iff₀ pos).mp (show r ≤ max (1 / 4) r from le_max_right _ _)
    have v : max (1 / 4) r ≤ 1 / 4 + t := max_le (by linarith only [ht]) b
    refine ⟨max (1 / 4) r, le_max_left _ _, max_le (by linarith) a,
      by linarith only [u], by linarith only [v], ?_⟩
    rcases le_total (1 / 4 : ℝ) r with f | f
    · rw [max_eq_right f]
      exact d
    · rw [max_eq_left f]
      exact lim
  have peer := mul_le_mul_of_nonneg_right (show c ≤ 1 - c by linarith only [hi]) hp
  exact ⟨c, by linarith only [lo], by linarith only [hi], base, s,
    by linarith only [peer, s], l, live, by linarith only [lo, live]⟩

/-- Only an upper limit u on the long delayed fraction is imposed.
Achieving the bound uses no short delay and the full long allowance. -/
theorem bounded {u t : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1) :
    (∃ p q, 0 ≤ p ∧ p ≤ 1 ∧ 1 - u ≤ q ∧ q ≤ 1 ∧ Fits p q t) ↔
      1 ≤ 8 * t ∧ 1 - u ≤ (4 - 2 * u) * t := by
  constructor
  · rintro ⟨p, q, _, hp, hq, _, c, hc, _, _, s, _, l, live, _⟩
    have a := mul_le_mul_of_nonneg_left hp hc
    have b : 1 / 2 - t ≤ c := by linarith only [a, s]
    have d := mul_le_mul_of_nonneg_right b (sub_nonneg.mpr h1)
    have e := (mul_le_mul_of_nonneg_left hq hc).trans live
    exact ⟨by linarith only [b, l], by linarith only [d, e]⟩
  rintro ⟨a, b⟩
  have hi : 1 - u ≤ 1 := sub_le_self _ h0
  refine ⟨1, 1 - u, zero_le_one, le_refl _, le_refl _, hi, ?_⟩
  exact (common zero_le_one (le_refl _) (sub_nonneg.mpr h1) hi).mpr
    ⟨by linarith only [a], by linarith only [a], by linarith only [b]⟩

end DelayedWriter

#print axioms DelayedWriter.common
#print axioms DelayedWriter.bounded
