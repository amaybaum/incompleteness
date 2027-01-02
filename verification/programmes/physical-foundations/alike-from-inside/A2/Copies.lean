import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.BigOperators
/-! MANY INDEPENDENT COPIES.  X: contents of one copy. μ, ν: two spreads. F l: chance that a plan on all copies says "yes" when the copies
have the contents l. The plan may be joint and may decide as it goes. -/
open Finset
variable {X : Type} [Fintype X]
/-- chance of yes with n independent copies -/
def Av (μ : X → ℝ) : Nat → (List X → ℝ) → ℝ
  | 0, F => F []
  | n + 1, F => ∑ x, μ x * Av μ n fun l => F (x :: l)
theorem Av_sum (μ : X → ℝ) (c : X → ℝ) : ∀ k (G : X → List X → ℝ), Av μ k (fun l => ∑ x, c x * G x l) = ∑ x, c x * Av μ k (G x) := by
  intro k; induction k with
  | zero => intro G; rfl
  | succ k ih =>
    intro G; simp only [Av]; simp_rw [ih fun x l => G x (_ :: l), mul_sum]; rw [sum_comm]
    exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => by ring
theorem Av_last (μ : X → ℝ) : ∀ k (G : List X → ℝ), Av μ (k + 1) G = ∑ x, μ x * Av μ k fun l => G (l ++ [x]) := by
  intro k; induction k with
  | zero => intro G; rfl
  | succ k ih =>
    intro G; rw [Av]; simp_rw [ih fun l => G (_ :: l)]; simp only [Av, mul_sum]; rw [sum_comm]
    exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => by simp only [List.cons_append]; ring
/-- What one copy meets: its chance of yes as a function of its contents x, while the k copies before it (spread μ) and the m copies
after it (spread ν) serve as helpers. -/
def slice (μ ν : X → ℝ) (F : List X → ℝ) (k m : Nat) (x : X) : ℝ := Av μ k fun l => Av ν m fun r => F (l ++ x :: r)
/-- **n copies show at most n times what one copy shows beside independent helpers.** In particular 0 stays 0.
η bounds the difference for every test that a copy meets here. -/
theorem copies (μ ν : X → ℝ) (η : ℝ) (n : Nat) (F : List X → ℝ)
    (one : ∀ k m, k + 1 + m = n → |∑ x, μ x * slice μ ν F k m x - ∑ x, ν x * slice μ ν F k m x| ≤ η) :
    |Av μ n F - Av ν n F| ≤ n * η := by
  have step : ∀ k m, k + m = n → |Av μ k (fun l => Av ν m fun r => F (l ++ r)) - Av ν n F| ≤ k * η := by
    intro k; induction k with
    | zero => intro m h; have : m = n := by omega
              subst this; simp [Av]
    | succ k ih =>
      intro m h; have a := ih (m + 1) (by omega); have b := one k m (by omega)
      have c : Av μ (k + 1) (fun l => Av ν m fun r => F (l ++ r)) = ∑ x, μ x * slice μ ν F k m x := by
        rw [Av_last]; simp only [slice, List.append_assoc, List.singleton_append]
      have d : Av μ k (fun l => Av ν (m + 1) fun r => F (l ++ r)) = ∑ x, ν x * slice μ ν F k m x := by
        simp only [Av, slice]; rw [Av_sum]
      rw [d] at a; rw [c]; push_cast
      have := abs_sub_le (∑ x, μ x * slice μ ν F k m x) (∑ x, ν x * slice μ ν F k m x) (Av ν n F); linarith
  simpa [Av] using step n 0 (by omega)
/-- **Copies that share one hidden content**: all n carry the same x, drawn once. Then no plan shows more than η, a bound for EVERY function
of the contents, that is, for the hidden distance of the spreads. It is no bound by what one copy lets inhabitants count: copies can show the whole distance. -/
theorem common_source (μ ν : X → ℝ) (η : ℝ) (one : ∀ h : X → ℝ, (∀ x, 0 ≤ h x ∧ h x ≤ 1) → |∑ x, μ x * h x - ∑ x, ν x * h x| ≤ η)
    (n : Nat) (F : List X → ℝ) (hF : ∀ l, 0 ≤ F l ∧ F l ≤ 1) :
    |∑ x, μ x * F (List.replicate n x) - ∑ x, ν x * F (List.replicate n x)| ≤ η := one _ fun _ => hF _
#print axioms copies
#print axioms common_source
