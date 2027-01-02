import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
/-! LF: audit of CX/Starts. Weaker premises for the same conclusion. -/
open Finset
set_option maxHeartbeats 60000
namespace AuditStarts
variable {Ω : Type*} [Fintype Ω]
/-- Any reference spread `m` instead of an even one, and only the *difference* of the two starts need be checkable: μ - ν = m·u with u a combination of looks. -/
theorem starts_weighted {L : Set (Ω → ℝ)} {m μ ν u : Ω → ℝ} (hm : ∀ x, 0 ≤ m x) (hu : u ∈ Submodule.span ℝ L)
    (d : ∀ x, μ x - ν x = m x * u x) (alike : ∀ t ∈ L, ∑ x, μ x * t x = ∑ x, ν x * t x) : μ = ν := by
  have all : ∀ t ∈ Submodule.span ℝ L, ∑ x, (m x * u x) * t x = 0 := by
    intro t ht
    induction ht using Submodule.span_induction with
    | mem t h => have := alike t h; simp only [← d, sub_mul, sum_sub_distrib]; linarith
    | zero => simp
    | add a b _ _ ha hb => simp only [Pi.add_apply, mul_add, sum_add_distrib, ha, hb, add_zero]
    | smul c a _ ha => have : ∑ x, (m x * u x) * (c • a) x = c * ∑ x, (m x * u x) * a x := by
                         rw [mul_sum]; exact sum_congr rfl fun x _ => by simp only [Pi.smul_apply, smul_eq_mul]; ring
                       rw [this, ha, mul_zero]
  have z := (sum_eq_zero_iff_of_nonneg fun x _ => by rw [mul_assoc]; exact mul_nonneg (hm x) (mul_self_nonneg _)).1 (all u hu)
  funext x; have h := z x (mem_univ x); have e := d x
  rcases mul_eq_zero.1 h with h | h
  · linarith
  · rw [h, mul_zero] at e; linarith
/-- **The sentence "¼, ¼, ¾ is impossible" as a theorem.** What is used of the starts: the two even mixtures are the same spread. -/
theorem no_quarter {qy qn my mn f g : Ω → ℝ} (same : ∀ x, qy x + qn x = my x + mn x)
    (pos : ∀ x, 0 ≤ qy x ∧ 0 ≤ qn x ∧ 0 ≤ my x ∧ 0 ≤ mn x) (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (hg : ∀ x, 0 ≤ g x ∧ g x ≤ 1)
    (sure : ∑ x, (my x * (1 - f x) + mn x * f x) = 0)
    (c1 : ∑ x, (qy x * (1 - f x) + qn x * f x) = 1/4) (c2 : ∑ x, (my x * (1 - g x) + mn x * g x) = 1/4) :
    ∑ x, (qy x * (1 - g x) + qn x * g x) ≠ 3/4 := by
  have r := (sum_eq_zero_iff_of_nonneg fun x _ => add_nonneg (mul_nonneg (pos x).2.2.1 (sub_nonneg.2 (hf x).2)) (mul_nonneg (pos x).2.2.2 (hf x).1)).1 sure
  have : ∑ x, (qy x * (1 - g x) + qn x * g x) ≤ ∑ x, ((qy x * (1 - f x) + qn x * f x) + (my x * (1 - g x) + mn x * g x)) := by
    refine sum_le_sum fun x _ => ?_
    obtain ⟨a, b, c, e⟩ := pos x; obtain ⟨f0, f1⟩ := hf x; obtain ⟨g0, g1⟩ := hg x
    have s := same x; have rx := r x (mem_univ x)
    have p1 := mul_nonneg c (sub_nonneg.2 f1); have p2 := mul_nonneg e f0
    have u : my x * (1 - f x) = 0 := by linarith
    have v : mn x * f x = 0 := by linarith
    have q1 := mul_nonneg a (mul_nonneg f0 g0); have q2 := mul_nonneg b (mul_nonneg (sub_nonneg.2 f1) (sub_nonneg.2 g1))
    have q3 := mul_nonneg a (mul_nonneg (sub_nonneg.2 f1) g0); have q4 := mul_nonneg b (mul_nonneg f0 (sub_nonneg.2 g1))
    -- right minus left = 2·qn·f·(1-g) + 2·qy·(1-f)·g
    linear_combination 2 * q4 + 2 * q3 + (g x + f x - 2 * f x * g x) * s - (1 - 2 * g x) * u + (1 - 2 * g x) * v
  have t := this.trans_eq (sum_add_distrib (s := univ) (f := fun x => qy x * (1 - f x) + qn x * f x) (g := fun x => my x * (1 - g x) + mn x * g x))
  rw [c1, c2] at t; intro k; rw [k] at t; norm_num at t
end AuditStarts
#print axioms AuditStarts.starts_weighted
#print axioms AuditStarts.no_quarter
