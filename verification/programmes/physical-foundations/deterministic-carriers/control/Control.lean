import Mathlib

/-!
The mandatory negative control: uniform marginals and correlations 1, 1, 1, 1/2.

`no_quantum_model`: in any real inner product space, four vectors of norm at most one with
⟪u0,v0⟫ = ⟪u0,v1⟫ = ⟪u1,v0⟫ = 1 have ⟪u1,v1⟫ = 1. In a quantum model the vectors A_x ψ and
B_y ψ of commuting ±1-valued observables are of this kind, in the real space underlying the
Hilbert space. `near_control` is the version with errors.
`control_is_table`: the table is a law without signals and its CHSH value is 5/2.
-/

open scoped InnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

theorem tied (u v : V) (hu : ‖u‖ ≤ 1) (hv : ‖v‖ ≤ 1) (h : ⟪u, v⟫_ℝ = 1) : u = v := by
  have h1 : ‖u - v‖ ^ 2 = ‖u‖ ^ 2 - 2 * ⟪u, v⟫_ℝ + ‖v‖ ^ 2 := norm_sub_sq_real u v
  have h2 : ‖u - v‖ ^ 2 ≤ 0 := by nlinarith [norm_nonneg u, norm_nonneg v]
  have h3 : ‖u - v‖ = 0 := by nlinarith [norm_nonneg (u - v), sq_nonneg ‖u - v‖]
  exact sub_eq_zero.mp (norm_eq_zero.mp h3)

theorem unit_of_tied (u v : V) (hu : ‖u‖ ≤ 1) (hv : ‖v‖ ≤ 1) (h : ⟪u, v⟫_ℝ = 1) :
    ⟪v, v⟫_ℝ = 1 := by
  have := tied u v hu hv h
  subst this; exact h

theorem fourth_is_one (u0 u1 v0 v1 : V) (h0 : ‖u0‖ ≤ 1) (h1 : ‖u1‖ ≤ 1) (k0 : ‖v0‖ ≤ 1)
    (k1 : ‖v1‖ ≤ 1) (a : ⟪u0, v0⟫_ℝ = 1) (b : ⟪u0, v1⟫_ℝ = 1) (c : ⟪u1, v0⟫_ℝ = 1) :
    ⟪u1, v1⟫_ℝ = 1 := by
  have e1 := tied _ _ h0 k0 a
  have e2 := tied _ _ h0 k1 b
  have e3 := tied _ _ h1 k0 c
  rw [e3, ← e2, e1, ← e1]
  rw [e1]; exact unit_of_tied u0 v0 h0 k0 a

theorem no_quantum_model (u0 u1 v0 v1 : V) (h0 : ‖u0‖ ≤ 1) (h1 : ‖u1‖ ≤ 1) (k0 : ‖v0‖ ≤ 1)
    (k1 : ‖v1‖ ≤ 1) :
    ¬ (⟪u0, v0⟫_ℝ = 1 ∧ ⟪u0, v1⟫_ℝ = 1 ∧ ⟪u1, v0⟫_ℝ = 1 ∧ ⟪u1, v1⟫_ℝ = 1 / 2) := by
  rintro ⟨a, b, c, d⟩
  have := fourth_is_one u0 u1 v0 v1 h0 h1 k0 k1 a b c
  norm_num [this] at d

/-- With errors: if three correlations are at least 1 - e, the fourth pair of vectors is close. -/
theorem near_control (u0 u1 v0 v1 : V) (e : ℝ) (h0 : ‖u0‖ ≤ 1) (h1 : ‖u1‖ ≤ 1) (k0 : ‖v0‖ ≤ 1)
    (k1 : ‖v1‖ ≤ 1) (a : 1 - e ≤ ⟪u0, v0⟫_ℝ) (b : 1 - e ≤ ⟪u0, v1⟫_ℝ) (c : 1 - e ≤ ⟪u1, v0⟫_ℝ) :
    ‖u1 - v1‖ ^ 2 ≤ 18 * e := by
  have sq (u v : V) (hu : ‖u‖ ≤ 1) (hv : ‖v‖ ≤ 1) (h : 1 - e ≤ ⟪u, v⟫_ℝ) :
      ‖u - v‖ ^ 2 ≤ 2 * e := by
    rw [norm_sub_sq_real]; nlinarith [norm_nonneg u, norm_nonneg v]
  have p := sq _ _ h1 k0 c
  have q := sq _ _ h0 k0 a
  have r := sq _ _ h0 k1 b
  have t : ‖u1 - v1‖ ≤ ‖u1 - v0‖ + ‖u0 - v0‖ + ‖u0 - v1‖ := by
    have : u1 - v1 = (u1 - v0) - (u0 - v0) + (u0 - v1) := by abel
    rw [this]
    exact (norm_add_le _ _).trans (by gcongr; exact norm_sub_le _ _)
  nlinarith [norm_nonneg (u1 - v1), norm_nonneg (u1 - v0), norm_nonneg (u0 - v0),
    norm_nonneg (u0 - v1), sq_nonneg (‖u1 - v0‖ - ‖u0 - v0‖), sq_nonneg (‖u1 - v0‖ - ‖u0 - v1‖),
    sq_nonneg (‖u0 - v0‖ - ‖u0 - v1‖)]

def E (x y : Bool) : ℚ := if x && y then 1 / 2 else 1
def sg (a : Bool) : ℚ := if a then -1 else 1
def P (a b x y : Bool) : ℚ := (1 + sg a * sg b * E x y) / 4

theorem control_is_table :
    (∀ a b x y, 0 ≤ P a b x y) ∧
    (∀ a x y, P a false x y + P a true x y = 1 / 2) ∧
    (∀ b x y, P false b x y + P true b x y = 1 / 2) ∧
    E false false + E false true + E true false - E true true = 5 / 2 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro a b x y; cases a <;> cases b <;> cases x <;> cases y <;> norm_num [P, sg, E]
  · intro a x y; cases a <;> cases x <;> cases y <;> norm_num [P, sg, E]
  · intro b x y; cases b <;> cases x <;> cases y <;> norm_num [P, sg, E]
  · norm_num [E]

#print axioms no_quantum_model
#print axioms near_control
#print axioms control_is_table
