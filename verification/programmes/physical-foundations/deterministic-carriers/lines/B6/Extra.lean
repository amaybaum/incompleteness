import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
namespace Extra
/-- A start in which nothing distinguishes the two signs stays so for ever: a neutral source cannot make a charge. -/
theorem neutral_stays {X : Type*} (F g : X → X) (sym : ∀ x, F (g x) = g (F x)) (x : X) (h : g x = x) (n : ℕ) :
    g (F^[n] x) = F^[n] x := by
  induction n generalizing x with
  | zero => exact h
  | succ n ih => exact ih (F x) (by rw [← sym, h])

/-- **Reading that empties is preparing.** `R`: reversal of time. If in `n` ticks the start `s` runs to `t`,
    then the reversed end runs to the reversed start in `n` ticks. -/
theorem read_is_prepare {X : Type*} (F R : X → X) (rev : ∀ x, F (R (F x)) = R x)
    (n : ℕ) (s : X) : F^[n] (R (F^[n] s)) = R s := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply F n s, ih (F s), rev]

/-- If every shift of the hidden digits by itself is a symmetry up to a shift, the law is additive in them. -/
theorem shift_symmetric_is_additive {X : Type*} [AddCommGroup X] (F : X → X) (e : X → X)
    (h : ∀ x d, F (x + d) = F x + e d) (x d : X) : F (x + d) = F x + (F d - F 0) := by
  have := h 0 d; rw [zero_add] at this; rw [h x d, this]; abel

/-- Marks with `d` equally likely values, symmetry = all permutations of the values: at most `d` questions
    can have answers that always differ, in quantum theory as in ordinary chance. -/
theorem at_most_d {V ι : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [Fintype ι] (psi : V) (v : ι → V) (d : ℝ)
    (hd : 0 < d) (hp : ‖psi‖ = 1) (h1 : ∀ i, inner ℝ (v i) psi = (1 / d : ℝ)) (h2 : ∀ i, inner ℝ (v i) (v i) = (1 / d : ℝ))
    (h0 : ∀ i j, i ≠ j → inner ℝ (v i) (v j) = (0:ℝ)) : (Fintype.card ι : ℝ) ≤ d := by
  classical
  set k : ℝ := (Fintype.card ι : ℝ) with hk0
  have a : inner ℝ (∑ i, v i) psi = (k * (1/d) : ℝ) := by
    rw [sum_inner]; simp [h1, k]
  have b : inner ℝ (∑ i, v i) (∑ i, v i) = (k * (1/d) : ℝ) := by
    rw [sum_inner]
    have : ∀ i, inner ℝ (v i) (∑ j, v j) = (1/d : ℝ) := by
      intro i; rw [inner_sum, Finset.sum_eq_single i (fun j _ h => h0 i j (Ne.symm h)) (by simp), h2]
    simp [this, k]
  have c := real_inner_mul_inner_self_le (∑ i, v i) psi
  rw [a, b, real_inner_self_eq_norm_sq, hp] at c
  have k0 : 0 ≤ k := by positivity
  by_contra hk; rw [not_le] at hk
  have : k * (1/d) * (k * (1/d)) ≤ k * (1/d) := by linarith
  have q : 1 < k * (1/d) := by rw [mul_one_div, lt_div_iff₀ hd]; linarith
  nlinarith
end Extra
#print axioms Extra.neutral_stays
#print axioms Extra.read_is_prepare
#print axioms Extra.shift_symmetric_is_additive
#print axioms Extra.at_most_d
