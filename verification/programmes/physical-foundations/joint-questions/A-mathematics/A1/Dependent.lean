import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
/-! n equally treated pairs with any dependence; far questions chosen at random, pair by pair.  S² ≤ 8 + 8/n (proof by AY, formalised by A1). -/
open Finset
namespace Dependent
/-- second moment of a sum of n equally treated ±1 variables -/
theorem moment {n : ℕ} (n0 : 0 < n) {Ω : Type} [Fintype Ω] (d : Ω → ℝ) (dn : ∀ x, 0 ≤ d x) (d1 : ∑ x, d x = 1) (Y : Fin n → Ω → ℝ)
    (Y2 : ∀ i x, Y i x ^ 2 = 1) (m q : ℝ) (hm : ∀ i, ∑ x, d x * Y i x = m) (hq : ∀ i j, i ≠ j → ∑ x, d x * (Y i x * Y j x) = q) :
    m ^ 2 ≤ q + (1 - q) / n := by
  have G : (0 : ℝ) < n := by exact_mod_cast n0
  have mV : ∑ x, d x * ∑ i, Y i x = n * m := by simp_rw [mul_sum]; rw [sum_comm]; simp [hm]
  have sV : ∑ x, d x * (∑ i, Y i x) ^ 2 = n * (1 - q) + n ^ 2 * q := by
    have h : ∀ i j, ∑ x, d x * (Y i x * Y j x) = (if i = j then 1 - q else 0) + q := fun i j => by
      split_ifs with e
      · subst e; simp_rw [← sq, Y2, mul_one]; rw [d1]; ring
      · rw [hq i j e]; ring
    calc _ = ∑ i, ∑ j, ∑ x, d x * (Y i x * Y j x) := by
          simp_rw [sq, sum_mul_sum, mul_sum]; rw [sum_comm]; exact sum_congr rfl fun i _ => sum_comm
      _ = _ := by simp_rw [h, sum_add_distrib]; simp; ring
  have v : 0 ≤ ∑ x, d x * (∑ i, Y i x - n * m) ^ 2 := sum_nonneg fun x _ => mul_nonneg (dn x) (sq_nonneg _)
  have e : ∑ x, d x * (∑ i, Y i x - n * m) ^ 2 = ∑ x, d x * (∑ i, Y i x) ^ 2 - 2 * (n * m) * ∑ x, d x * ∑ i, Y i x + (n * m) ^ 2 * ∑ x, d x := by
    rw [mul_sum, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]; exact sum_congr rfl fun x _ => by ring
  rw [e, sV, mV, d1] at v
  have : m ^ 2 * n ^ 2 ≤ (q + (1 - q) / n) * n ^ 2 := by
    have e : (q + (1 - q) / n) * (n : ℝ) ^ 2 = q * n ^ 2 + (1 - q) * n := by field_simp
    rw [e]; nlinarith
  exact le_of_mul_le_mul_right this (by positivity)

/-- a = false: near asks X on all pairs, a = true: Z.  x: a run, with the far questions in it; D i x: near × far on pair i, for Z reversed when the far question is 1.
k a b b': mean of (comparison a) × (far answers) in the joint question on two pairs; e: mean of the product of the two comparisons, the same for all far choices
(silence).  `facet`: what one silent near record forces (proved as `Robust.Run.facet`).  `pair`: the comparison matches the JOINT averages of singly asked pairs. -/
theorem many_random {n : ℕ} (n0 : 0 < n) {Ω : Type} [Fintype Ω] (d : Bool → Ω → ℝ) (dn : ∀ a x, 0 ≤ d a x) (d1 : ∀ a, ∑ x, d a x = 1)
    (D : Bool → Fin n → Ω → ℝ) (D2 : ∀ a i x, D a i x ^ 2 = 1) (c : Bool → Bool → ℝ) (k : Bool → Bool → Bool → ℝ) (e : ℝ)
    (m0 : ∀ i, ∑ x, d false x * D false i x = (c false false + c false true) / 2)
    (m1 : ∀ i, ∑ x, d true x * D true i x = (c true false - c true true) / 2)
    (p0 : ∀ i j, i ≠ j → ∑ x, d false x * (D false i x * D false j x) = (k false false false + k false false true + k false true false + k false true true) / 4)
    (p1 : ∀ i j, i ≠ j → ∑ x, d true x * (D true i x * D true j x) = (k true false false - k true false true - k true true false + k true true true) / 4)
    (facet : ∀ b b', |k false b b' + k true b b'| ≤ 1 + e ∧ |k false b b' - k true b b'| ≤ 1 - e) :
    (c false false + c false true + c true false - c true true) ^ 2 ≤ 8 + 8 / n := by
  have G : (1 : ℝ) ≤ n := by exact_mod_cast n0
  have a := moment n0 (d false) (dn _) (d1 _) (D false) (D2 _) _ _ m0 p0
  have b := moment n0 (d true) (dn _) (d1 _) (D true) (D2 _) _ _ m1 p1
  have f1 := (abs_le.1 (facet false false).1).2; have f2 := (abs_le.1 (facet true true).1).2
  have f3 := (abs_le.1 (facet false true).2).2; have f4 := (abs_le.1 (facet true false).2).2
  generalize hA : (k false false false + k false false true + k false true false + k false true true) / 4 = A at *
  generalize hB : (k true false false - k true false true - k true true false + k true true true) / 4 = B at *
  have AB : A + B ≤ 1 := by linarith
  have r0 : (0 : ℝ) < 1 / n := by positivity
  have r1 : 1 / (n : ℝ) ≤ 1 := by rw [div_le_one (by linarith)]; exact G
  have ea : (1 - A) / n = (1 - A) * (1 / n) := by ring
  have eb : (1 - B) / n = (1 - B) * (1 / n) := by ring
  have e8 : (8 : ℝ) / n = 8 * (1 / n) := by ring
  rw [ea] at a; rw [eb] at b; rw [e8]
  generalize 1 / (n : ℝ) = r at *
  nlinarith [mul_nonneg (sub_nonneg.2 AB) (sub_nonneg.2 r1), sq_nonneg (c false false + c false true - (c true false - c true true))]
end Dependent
#print axioms Dependent.many_random
