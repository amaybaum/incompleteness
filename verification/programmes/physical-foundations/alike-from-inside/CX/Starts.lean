import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
/-! CX: clause 3 of JT's mirror theorem ("every start can be checked by looks") already does the work for starts.
`Ω`: contents of whatever one likes: one body, or body and device together, a pair of contents or not. `L`: all tests (looks, also after any acts). No reversal, no own contents. -/
open Finset
namespace CX
variable {Ω : Type*} [Fintype Ω]
/-- Checkable spreads that pass all tests alike are the same spread. -/
theorem starts_enough {L : Set (Ω → ℝ)} {μ ν : Ω → ℝ} (hμ : μ ∈ Submodule.span ℝ L) (hν : ν ∈ Submodule.span ℝ L)
    (alike : ∀ t ∈ L, ∑ x, μ x * t x = ∑ x, ν x * t x) : μ = ν := by
  have all : ∀ t ∈ Submodule.span ℝ L, ∑ x, (μ - ν) x * t x = 0 := by
    intro t ht
    induction ht using Submodule.span_induction with
    | mem t h => have := alike t h; simp only [Pi.sub_apply, sub_mul, sum_sub_distrib]; linarith
    | zero => simp
    | add u v _ _ hu hv => simp only [Pi.add_apply, mul_add, sum_add_distrib, hu, hv, add_zero]
    | smul c u _ hu => have : ∑ x, (μ - ν) x * (c • u) x = c * ∑ x, (μ - ν) x * u x := by
                         rw [mul_sum]; exact sum_congr rfl fun x _ => by simp only [Pi.smul_apply, smul_eq_mul]; ring
                       rw [this, hu, mul_zero]
  have z := all _ (Submodule.sub_mem _ hμ hν)
  have := (sum_eq_zero_iff_of_nonneg fun x _ => mul_self_nonneg ((μ - ν) x)).1 z
  funext x; have h := mul_self_eq_zero.1 (this x (mem_univ x)); simpa [sub_eq_zero] using h
/-- Hence no quantum chances from checkable starts. `qy qn my mn`: halves of an even mixture of bodies started as yes, no along q and along m; `f g`: chance of yes for a question m, k.
If the two mixtures are alike and m is sure after a start along m, the changes obey the triangle rule; ¼, ¼, ¾ doesn't. -/
theorem no_quantum_starts {L : Set (Ω → ℝ)} {qy qn my mn f g : Ω → ℝ}
    (hqy : qy ∈ Submodule.span ℝ L) (hqn : qn ∈ Submodule.span ℝ L) (hmy : my ∈ Submodule.span ℝ L) (hmn : mn ∈ Submodule.span ℝ L)
    (alike : ∀ t ∈ L, ∑ x, (qy + qn) x * t x = ∑ x, (my + mn) x * t x)
    (pos : ∀ x, 0 ≤ qy x ∧ 0 ≤ qn x ∧ 0 ≤ my x ∧ 0 ≤ mn x) (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (hg : ∀ x, 0 ≤ g x ∧ g x ≤ 1)
    (sure : ∑ x, (my x * (1 - f x) + mn x * f x) = 0) :
    ∑ x, (qy x * (1 - g x) + qn x * g x) ≤ ∑ x, (qy x * (1 - f x) + qn x * f x) + ∑ x, (my x * (1 - g x) + mn x * g x) := by
  have same := starts_enough (Submodule.add_mem _ hqy hqn) (Submodule.add_mem _ hmy hmn) alike
  have r := (sum_eq_zero_iff_of_nonneg fun x _ => add_nonneg (mul_nonneg (pos x).2.2.1 (by linarith [(hf x).2])) (mul_nonneg (pos x).2.2.2 (hf x).1)).1 sure
  rw [← sum_add_distrib]; refine sum_le_sum fun x _ => ?_
  obtain ⟨a, b, c, d⟩ := pos x; obtain ⟨f0, f1⟩ := hf x; obtain ⟨g0, g1⟩ := hg x
  have e : qy x + qn x = my x + mn x := congrFun same x
  have rx := r x (mem_univ x)
  have u : my x * (1 - f x) = 0 := by nlinarith [mul_nonneg c (by linarith : 0 ≤ 1 - f x), mul_nonneg d f0]
  have v : mn x * f x = 0 := by nlinarith [mul_nonneg c (by linarith : 0 ≤ 1 - f x), mul_nonneg d f0]
  have hq1 : qy x * g x ≤ qy x := by nlinarith
  have hq2 : qn x * g x ≤ qn x := by nlinarith
  have k1 := mul_nonneg a g0; have k2 := mul_nonneg b g0
  have k3 := mul_nonneg c g0; have k4 := mul_nonneg d g0
  have k5 := mul_nonneg a f0; have k6 := mul_nonneg b f0
  rcases mul_eq_zero.1 u with h | h
  · rcases mul_eq_zero.1 v with h' | h'
    · rw [h, h'] at e; have q1 : qy x = 0 := by linarith
      have q2 : qn x = 0 := by linarith
      simp [h, h', q1, q2]
    · rw [h, h', mul_zero, zero_mul]; rw [h] at e; nlinarith
  · have f' : f x = 1 := by linarith
    rw [f', mul_one] at v; rw [f', v]; rw [v] at e; nlinarith [mul_nonneg b (by linarith : 0 ≤ 1 - g x)]
#print axioms starts_enough
#print axioms no_quantum_starts
end CX
