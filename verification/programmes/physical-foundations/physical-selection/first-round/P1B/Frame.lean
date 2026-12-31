import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-!
Deterministic states are the columns of `P` (coordinates by states, entries ±1 in the application).
`frame`: they form a balanced frame, `P Pᵀ = N`. `T` is a change with inverse `R`.
Only assumed about the composite: after `T`, and after `R`, every coordinate of a
deterministic state is still a mean of a ±1 quantity, so lies in [-1,1].
Conclusion: `T` is orthogonal and every image is again a ±1 state. -/

open Matrix Finset

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι]

theorem sq_sum_frame (P : Matrix ι κ ℝ) (N : ℝ) (frame : P * Pᵀ = N • (1 : Matrix ι ι ℝ))
    (T : Matrix ι ι ℝ) :
    ∑ i, ∑ k, ((T * P) i k) ^ 2 = N * ∑ i, ∑ j, (T i j) ^ 2 := by
  have h1 : ∑ i, ∑ k, ((T * P) i k) ^ 2 = trace ((T * P) * (T * P)ᵀ) := by
    unfold trace
    refine sum_congr rfl fun i _ => ?_
    rw [Matrix.diag_apply, Matrix.mul_apply]
    exact sum_congr rfl fun k _ => by rw [transpose_apply, sq]
  have h2 : ∑ i, ∑ j, (T i j) ^ 2 = trace (T * Tᵀ) := by
    unfold trace
    refine sum_congr rfl fun i _ => ?_
    rw [Matrix.diag_apply, Matrix.mul_apply]
    exact sum_congr rfl fun k _ => by rw [transpose_apply, sq]
  rw [h1, h2, transpose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc P, frame]
  simp [Matrix.trace_smul]

theorem budget (P : Matrix ι κ ℝ) (N : ℝ) (hN : 0 < N) (hcard : (Fintype.card κ : ℝ) = N)
    (frame : P * Pᵀ = N • (1 : Matrix ι ι ℝ)) (T : Matrix ι ι ℝ)
    (hT : ∀ i k, ((T * P) i k) ^ 2 ≤ 1) :
    ∑ i, ∑ j, (T i j) ^ 2 ≤ Fintype.card ι := by
  have h := sq_sum_frame P N frame T
  have hb : ∑ i, ∑ k, ((T * P) i k) ^ 2 ≤ ∑ _i : ι, ∑ _k : κ, (1 : ℝ) :=
    sum_le_sum fun i _ => sum_le_sum fun k _ => hT i k
  simp only [sum_const, card_univ, nsmul_eq_mul, mul_one, hcard] at hb
  rw [h] at hb
  nlinarith [hb]

theorem orthogonal_of_budget (T R : Matrix ι ι ℝ) (h : T * R = 1)
    (a : ∑ i, ∑ j, (T i j) ^ 2 ≤ Fintype.card ι)
    (b : ∑ i, ∑ j, (R i j) ^ 2 ≤ Fintype.card ι) : R = Tᵀ := by
  have cross : ∑ i, ∑ j, T i j * R j i = Fintype.card ι := by
    have : trace (T * R) = Fintype.card ι := by rw [h, trace_one]
    simpa [trace, mul_apply] using this
  have b' : ∑ i, ∑ j, (R j i) ^ 2 ≤ (Fintype.card ι : ℝ) := by rw [sum_comm]; exact b
  have e : ∑ i, ∑ j, (T i j - R j i) ^ 2 =
      ∑ i, ∑ j, (T i j) ^ 2 + ∑ i, ∑ j, (R j i) ^ 2 - 2 * ∑ i, ∑ j, T i j * R j i := by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  have z : ∑ i, ∑ j, (T i j - R j i) ^ 2 = 0 :=
    le_antisymm (by rw [e, cross]; linarith)
      (sum_nonneg fun i _ => sum_nonneg fun j _ => sq_nonneg _)
  ext j i
  have hi := (sum_eq_zero_iff_of_nonneg
    (fun i _ => sum_nonneg fun j _ => sq_nonneg (T i j - R j i))).1 z i (mem_univ i)
  have hj := (sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg (T i j - R j i))).1 hi j (mem_univ j)
  have := pow_eq_zero_iff (two_ne_zero) |>.1 hj
  simp only [transpose_apply]; linarith

/-- A change that can be undone, both ways keeping coordinates of deterministic
states in [-1,1], is orthogonal and sends deterministic states to deterministic ones. -/
theorem no_spreading (P : Matrix ι κ ℝ) (N : ℝ) (hN : 0 < N) (hcard : (Fintype.card κ : ℝ) = N)
    (frame : P * Pᵀ = N • (1 : Matrix ι ι ℝ)) (T R : Matrix ι ι ℝ) (h : T * R = 1)
    (hT : ∀ i k, ((T * P) i k) ^ 2 ≤ 1) (hR : ∀ i k, ((R * P) i k) ^ 2 ≤ 1) :
    R = Tᵀ ∧ ∀ i k, (T * P) i k = 1 ∨ (T * P) i k = -1 := by
  have o := orthogonal_of_budget T R h (budget P N hN hcard frame T hT)
    (budget P N hN hcard frame R hR)
  refine ⟨o, ?_⟩
  have hs : ∑ i, ∑ j, (T i j) ^ 2 = (Fintype.card ι : ℝ) := by
    have : trace (T * Tᵀ) = (Fintype.card ι : ℝ) := by rw [← o, h, trace_one]
    simpa [trace, mul_apply, sq] using this
  have tot := sq_sum_frame P N frame T
  rw [hs] at tot
  have z : ∑ i, ∑ k, (1 - ((T * P) i k) ^ 2) = 0 := by
    simp only [sum_sub_distrib, tot, sum_const, card_univ, nsmul_eq_mul, mul_one, hcard]
    ring
  intro i k
  have hi := (sum_eq_zero_iff_of_nonneg
    (fun i _ => sum_nonneg fun k _ => sub_nonneg.2 (hT i k))).1 z i (mem_univ i)
  have hk := (sum_eq_zero_iff_of_nonneg (fun k _ => sub_nonneg.2 (hT i k))).1 hi k (mem_univ k)
  exact pm hk
where
  pm {x : ℝ} (hk : 1 - x ^ 2 = 0) : x = 1 ∨ x = -1 := by
    have : (x - 1) * (x + 1) = 0 := by ring_nf; linarith
    rcases mul_eq_zero.1 this with h | h
    · left; linarith
    · right; linarith

#print axioms no_spreading
