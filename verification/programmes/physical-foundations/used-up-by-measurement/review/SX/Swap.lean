import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
/- The obstruction of stage 3 as a statement of finite chances. Ω = all runs (hidden contents AND chance draws), weights p.
F o b, G o d = what the two far partners answer to b, d in run o: each depends on its own question only (no act on one far
partner reaches the other). s, t = the two near joint answers, free functions of the whole run; they don't depend on b, d.
Independence is needed only for "are this partner's two would-be answers equal?". Silence isn't used. -/
open Finset
namespace SX3
variable {Ω : Type} [Fintype Ω]
theorem joint_first (p : Ω → ℝ) (p0 : ∀ o, 0 ≤ p o) (p1 : ∑ o, p o = 1)
    (F G : Ω → Bool → ℝ) (s t : Ω → ℝ)
    (hF : ∀ o b, F o b = 1 ∨ F o b = -1) (hG : ∀ o b, G o b = 1 ∨ G o b = -1)
    (hs : ∀ o, s o = 1 ∨ s o = -1) (ht : ∀ o, t o = 1 ∨ t o = -1)
    (u : ℝ) (hu : ∑ o, p o * ((F o false + F o true) ^ 2 / 4) = u)
    (hu' : ∑ o, p o * ((G o false + G o true) ^ 2 / 4) = u)
    (ind : ∑ o, p o * ((F o false + F o true) ^ 2 / 4 * ((G o false + G o true) ^ 2 / 4)) = u * u)
    (cz cx : Bool → ℝ)
    (mz : ∀ b d, ∑ o, p o * (s o * F o b * G o d) = cz b * cz d)
    (mx : ∀ b d, ∑ o, p o * (t o * F o b * G o d) = cx b * cx d) :
    cz false + cz true + cx false - cx true ≤ 2 := by
  have z : (cz false + cz true) ^ 2 ≤ 4 * (u * u) := by
    have e : (cz false + cz true) ^ 2 = ∑ o, p o * (s o * (F o false + F o true) * (G o false + G o true)) := by
      have : (cz false + cz true) ^ 2 = cz false * cz false + cz false * cz true + cz true * cz false + cz true * cz true := by ring
      rw [this, ← mz, ← mz, ← mz, ← mz, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
      exact sum_congr rfl fun o _ => by ring
    rw [e, ← ind, mul_sum]
    refine sum_le_sum fun o _ => ?_
    have h : s o * (F o false + F o true) * (G o false + G o true) ≤
        4 * ((F o false + F o true) ^ 2 / 4 * ((G o false + G o true) ^ 2 / 4)) := by
      rcases hs o with a | a <;> rcases hF o false with b | b <;> rcases hF o true with c | c <;>
        rcases hG o false with d | d <;> rcases hG o true with f | f <;> rw [a, b, c, d, f] <;> norm_num
    have := mul_le_mul_of_nonneg_left h (p0 o); linarith
  have x : (cx false - cx true) ^ 2 ≤ 4 * ((1 - u) * (1 - u)) := by
    have e : (cx false - cx true) ^ 2 = ∑ o, p o * (t o * (F o false - F o true) * (G o false - G o true)) := by
      have : (cx false - cx true) ^ 2 = cx false * cx false - cx false * cx true - cx true * cx false + cx true * cx true := by ring
      rw [this, ← mx, ← mx, ← mx, ← mx, ← sum_sub_distrib, ← sum_sub_distrib, ← sum_add_distrib]
      exact sum_congr rfl fun o _ => by ring
    have q : (1 - u) * (1 - u) = ∑ o, p o * ((1 - (F o false + F o true) ^ 2 / 4) * (1 - (G o false + G o true) ^ 2 / 4)) := by
      have r : ∑ o, p o * ((1 - (F o false + F o true) ^ 2 / 4) * (1 - (G o false + G o true) ^ 2 / 4))
          = ∑ o, p o - ∑ o, p o * ((F o false + F o true) ^ 2 / 4) - ∑ o, p o * ((G o false + G o true) ^ 2 / 4)
            + ∑ o, p o * ((F o false + F o true) ^ 2 / 4 * ((G o false + G o true) ^ 2 / 4)) := by
        rw [← sum_sub_distrib, ← sum_sub_distrib, ← sum_add_distrib]
        exact sum_congr rfl fun o _ => by ring
      rw [r, p1, hu, hu', ind]; ring
    rw [e, q, mul_sum]
    refine sum_le_sum fun o _ => ?_
    have h : t o * (F o false - F o true) * (G o false - G o true) ≤
        4 * ((1 - (F o false + F o true) ^ 2 / 4) * (1 - (G o false + G o true) ^ 2 / 4)) := by
      rcases ht o with a | a <;> rcases hF o false with b | b <;> rcases hF o true with c | c <;>
        rcases hG o false with d | d <;> rcases hG o true with f | f <;> rw [a, b, c, d, f] <;> norm_num
    have := mul_le_mul_of_nonneg_left h (p0 o); linarith
  have u0 : 0 ≤ u := by rw [← hu]; exact sum_nonneg fun o _ => mul_nonneg (p0 o) (by positivity)
  have u1 : u ≤ 1 := by
    rw [← hu, ← p1]
    refine sum_le_sum fun o _ => ?_
    have : (F o false + F o true) ^ 2 / 4 ≤ 1 := by
      rcases hF o false with b | b <;> rcases hF o true with c | c <;> rw [b, c] <;> norm_num
    have := mul_le_mul_of_nonneg_left this (p0 o); linarith
  have a : cz false + cz true ≤ 2 * u := by nlinarith [z, u0]
  have b : cx false - cx true ≤ 2 * (1 - u) := by nlinarith [x, u1]
  linarith
end SX3
#print axioms SX3.joint_first
