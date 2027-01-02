import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
/- n pairs, any dependence between them. x : A's settings on the n pairs, all 2^n equally often.
w : law of the hidden starts o. s x o i = agreement sign of half i. c i j = mean of s_i s_j, which B can read
for any two halves; silence: it doesn't depend on x. Then the sum over i of the agreement differences obeys
(sum)² ≤ n, in units where 2^n·(total weight 1) is the number of runs. With S_i - 2 ≤ 2·(half the difference)
the mean of the S_i is at most 2 + 2/√n. No independence is assumed. -/
open Finset
namespace NP
variable {n : ℕ} {Ω : Type} [Fintype Ω]
def σ (x : Fin n → Bool) (i : Fin n) : ℝ := if x i then -1 else 1
lemma σ_sq (x : Fin n → Bool) (i : Fin n) : σ x i * σ x i = 1 := by unfold σ; split <;> norm_num
def flip (i : Fin n) (x : Fin n → Bool) : Fin n → Bool := Function.update x i (!x i)
lemma flip_inv (i : Fin n) : Function.Involutive (flip i) := by
  intro x; simp [flip]
lemma cross (i j : Fin n) (h : i ≠ j) : ∑ x : Fin n → Bool, σ x i * σ x j = 0 := by
  have e := Equiv.sum_comp ((flip_inv i).toPerm _) (fun x : Fin n → Bool => σ x i * σ x j)
  have p : ∀ x : Fin n → Bool, σ ((flip_inv i).toPerm _ x) i * σ ((flip_inv i).toPerm _ x) j = -(σ x i * σ x j) := by
    intro x
    have a : σ ((flip_inv i).toPerm _ x) i = - σ x i := by
      simp only [Function.Involutive.coe_toPerm, σ, flip, Function.update_self]; cases x i <;> simp
    have b : σ ((flip_inv i).toPerm _ x) j = σ x j := by
      simp only [Function.Involutive.coe_toPerm, σ, flip, Function.update_of_ne (Ne.symm h)]
    rw [a, b]; ring
  rw [Finset.sum_congr rfl (fun x _ => p x), Finset.sum_neg_distrib] at e
  linarith
theorem many_pairs (w : Ω → ℝ) (w0 : ∀ o, 0 ≤ w o) (w1 : ∑ o, w o = 1)
    (s : (Fin n → Bool) → Ω → Fin n → ℝ) (ss : ∀ x o i, s x o i * s x o i = 1)
    (c : Fin n → Fin n → ℝ) (silent : ∀ x i j, i ≠ j → ∑ o, w o * (s x o i * s x o j) = c i j) :
    ((∑ x, ∑ o, w o * ∑ i, σ x i * s x o i) / 2 ^ n) ^ 2 ≤ n := by
  set T : (Fin n → Bool) → Ω → ℝ := fun x o => ∑ i, σ x i * s x o i with hT
  have card : (∑ _x : Fin n → Bool, (1:ℝ)) = 2 ^ n := by simp
  have pos : (0:ℝ) < 2 ^ n := by positivity
  have sq : ∑ x, ∑ o, w o * (T x o) ^ 2 = 2 ^ n * n := by
    have e1 : ∀ x o, w o * (T x o) ^ 2 = ∑ i, ∑ j, (σ x i * σ x j) * (w o * (s x o i * s x o j)) := by
      intro x o
      rw [pow_two, hT]; simp only
      rw [Finset.sum_mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    have e2 : ∀ x, ∑ o, w o * (T x o) ^ 2 = ∑ i, ∑ j, (σ x i * σ x j) * (∑ o, w o * (s x o i * s x o j)) := by
      intro x
      simp_rw [e1]
      rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun j _ => by rw [Finset.mul_sum]
    have e3 : ∀ x i j, (σ x i * σ x j) * (∑ o, w o * (s x o i * s x o j))
        = if i = j then 1 else (σ x i * σ x j) * c i j := by
      intro x i j
      split
      · next h => subst h; rw [σ_sq]; simp [ss, w1]
      · next h => rw [silent x i j h]
    simp_rw [e2, e3]
    rw [Finset.sum_comm]
    have e4 : ∀ i : Fin n, ∑ x : Fin n → Bool, ∑ j, (if i = j then (1:ℝ) else σ x i * σ x j * c i j) = 2 ^ n := by
      intro i
      rw [Finset.sum_comm, Finset.sum_eq_single i]
      · simp
      · intro j _ hj
        rw [Finset.sum_congr rfl (fun x _ => if_neg (Ne.symm hj)), ← Finset.sum_mul, cross i j (Ne.symm hj), zero_mul]
      · intro h; exact absurd (Finset.mem_univ i) h
    rw [Finset.sum_congr rfl (fun i _ => e4 i)]; simp [mul_comm]
  set M := (∑ x, ∑ o, w o * T x o) / 2 ^ n with hM
  have m1 : ∑ x, ∑ o, w o * T x o = 2 ^ n * M := by rw [hM, mul_div_cancel₀ _ (ne_of_gt pos)]
  have nn : 0 ≤ ∑ x, ∑ o, w o * (T x o - M) ^ 2 :=
    Finset.sum_nonneg fun x _ => Finset.sum_nonneg fun o _ => mul_nonneg (w0 o) (sq_nonneg _)
  have ex : ∑ x, ∑ o, w o * (T x o - M) ^ 2
      = ∑ x, ∑ o, w o * (T x o) ^ 2 - 2 * M * (∑ x, ∑ o, w o * T x o) + M ^ 2 * 2 ^ n := by
    have : ∀ x, ∑ o, w o * (T x o - M) ^ 2
        = ∑ o, w o * (T x o) ^ 2 - 2 * M * (∑ o, w o * T x o) + M ^ 2 * 1 := by
      intro x
      rw [← w1, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun o _ => by ring
    simp_rw [this]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, card]
  rw [ex, sq, m1] at nn
  have : 0 ≤ 2 ^ n * ((n:ℝ) - M ^ 2) := by linarith [nn, mul_comm ((2:ℝ)^n) (M^2)]
  have := nonneg_of_mul_nonneg_right this pos
  linarith
end NP
#print axioms NP.many_pairs
