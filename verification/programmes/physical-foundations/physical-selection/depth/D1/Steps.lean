import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
A classical carrier with `d` classes that joint questions can tell apart. An undoable law permutes them.
p: a start (chances of the classes). One step changes no chance of any event by more than δ. -/

open Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- path along the ring: from a down to a place with chance 0, no place used twice -/
theorem drop (σ : Equiv.Perm ι) (p : ι → ℝ) (a : ι) (n : ℕ)
    (z : p ((σ ^ n) a) = 0) : p a ≤ ∑ i, max (p i - p (σ i)) 0 := by
  classical
  -- first n with p = 0
  obtain ⟨n, z, first⟩ : ∃ n, p ((σ ^ n) a) = 0 ∧ ∀ k < n, p ((σ ^ k) a) ≠ 0 :=
    have h : ∃ n, p ((σ ^ n) a) = 0 := ⟨n, z⟩
    ⟨Nat.find h, Nat.find_spec h, fun k hk => Nat.find_min h hk⟩
  have inj : Set.InjOn (fun k => (σ ^ k) a) (range n : Finset ℕ) := by
    have : ∀ i j, i < j → j < n → (σ ^ i) a ≠ (σ ^ j) a := by
      intro i j hij hj h
      have e : (σ ^ (n - (j - i))) a = (σ ^ n) a := by
        have h1 : n - (j - i) = (n - j) + i := by omega
        have h2 : n = (n - j) + j := by omega
        rw [h1, pow_add, Equiv.Perm.mul_apply, h, ← Equiv.Perm.mul_apply, ← pow_add, ← h2]
      exact first (n - (j - i)) (by omega) (by rw [e]; exact z)
    intro i hi j hj h
    simp only [coe_range, Set.mem_Iio] at hi hj
    rcases lt_trichotomy i j with l | l | l
    · exact absurd h (this i j l hj)
    · exact l
    · exact absurd h.symm (this j i l hi)
  have tele : ∑ k ∈ range n, (p ((σ ^ k) a) - p ((σ ^ (k + 1)) a)) = p a := by
    rw [sum_range_sub' (fun k => p ((σ ^ k) a)) n]; simp [z]
  calc p a = ∑ k ∈ range n, (p ((σ ^ k) a) - p ((σ ^ (k + 1)) a)) := tele.symm
    _ ≤ ∑ k ∈ range n, max (p ((σ ^ k) a) - p (σ ((σ ^ k) a))) 0 := by
        refine sum_le_sum fun k _ => ?_
        rw [pow_succ', Equiv.Perm.mul_apply]; exact le_max_left _ _
    _ = ∑ i ∈ (range n).image (fun k => (σ ^ k) a), max (p i - p (σ i)) 0 := by
        rw [sum_image (fun x hx y hy h => inj hx hy h)]
    _ ≤ ∑ i, max (p i - p (σ i)) 0 :=
        sum_le_sum_of_subset_of_nonneg (subset_univ _) fun _ _ _ => le_max_right _ _

/-- step × number of classes ≥ 2, if after n steps the start is told apart with certainty from the old one -/
theorem step_times_number (σ : Equiv.Perm ι) (p : ι → ℝ) (δ : ℝ) (n : ℕ)
    (p1 : ∑ i, p i = 1) (apart : ∀ i, p i = 0 ∨ p ((σ ^ n) i) = 0)
    (step : ∑ i, max (p i - p (σ i)) 0 ≤ δ) : 2 ≤ δ * Fintype.card ι := by
  classical
  have all : ∀ i, p i ≤ δ := by
    intro i
    rcases apart i with h | h
    · rw [h]; exact (sum_nonneg fun _ _ => le_max_right _ _).trans step
    · exact (drop σ p i n h).trans step
  -- p i + p (σ^n i) ≤ δ, sum over i
  have two : ∀ i, p i + p ((σ ^ n) i) ≤ δ := by
    intro i
    rcases apart i with h | h
    · rw [h, zero_add]; exact all _
    · rw [h, add_zero]; exact all _
  have s : ∑ i, (p i + p ((σ ^ n) i)) ≤ ∑ _i : ι, δ := sum_le_sum fun i _ => two i
  rw [sum_add_distrib, Equiv.sum_comp (σ ^ n) p, p1, sum_const, card_univ, nsmul_eq_mul] at s
  linarith

/-- No gradual law at all with finitely many classes: laws φ t, t real, with φ (s+t) = φ s φ t are trivial. -/
theorem no_flow (φ : ℝ → Equiv.Perm ι) (add : ∀ s t, φ (s + t) = φ s * φ t) (t : ℝ) : φ t = 1 := by
  have zero : φ 0 = 1 := by have := add 0 0; simpa using this
  have mul : ∀ (n : ℕ) (s : ℝ), φ (n * s) = φ s ^ n := by
    intro n s
    induction n with
    | zero => simp [zero]
    | succ n ih => rw [Nat.cast_succ, add_mul, one_mul, add, ih, pow_succ]
  have c : (0 : ℝ) < Fintype.card (Equiv.Perm ι) := by exact_mod_cast Fintype.card_pos
  have h := mul (Fintype.card (Equiv.Perm ι)) (t / Fintype.card (Equiv.Perm ι))
  rw [mul_div_cancel₀ t c.ne'] at h
  rw [h, pow_card_eq_one]

#print axioms step_times_number
#print axioms no_flow
