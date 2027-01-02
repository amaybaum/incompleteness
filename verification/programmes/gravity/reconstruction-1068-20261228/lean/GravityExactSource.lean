import Mathlib

/-!
# An exact local stress for free waves on the net (C10/PROOFS.md, Q1 and Q3)

Rule on `ℤ^d`: `x_{t+1} + x_{t-1} = a ∑ (2d neighbours of x_t) + b x_t + e_t`; `e = 0` is the free
rule, `e` = rounding errors gives the rounded one.  Labels of staggered places: `P t i n` sits at
the middle of the edge from `n` to `n+e_i`, at time `t+1/2`; `T t i j n` sits at
`n + e_i/2 + e_j/2`, which for `i = j` is the corner `n + e_i` (`T_diag`).  So `F n - F (n - e_i)`
is the difference between the two neighbouring half-places.
-/

namespace GravityExactSource

variable {d : ℕ} {R : Type*} [CommRing R]

/-- Unit step along axis `i`. -/
def e (i : Fin d) : Fin d → ℤ := Pi.single i 1

/-- `a ∑ (neighbours) + b (centre)`. -/
def A (a b : R) (f : (Fin d → ℤ) → R) (n : Fin d → ℤ) : R :=
  a * ∑ i, (f (n + e i) + f (n - e i)) + b * f n

/-- `x` follows the rule with additional terms `r`. -/
def Follows (a b : R) (x r : ℤ → (Fin d → ℤ) → R) : Prop :=
  ∀ t n, x (t + 1) n + x (t - 1) n = A a b (x t) n + r t n

/-- Density. -/
def rho (x : ℤ → (Fin d → ℤ) → R) (t : ℤ) (n : Fin d → ℤ) : R :=
  x t n ^ 2 - x (t + 1) n * x (t - 1) n

/-- Flow through the edge from `n` to `n + e_i`, at time `t + 1/2`. -/
def P (a : R) (x : ℤ → (Fin d → ℤ) → R) (t : ℤ) (i : Fin d) (n : Fin d → ℤ) : R :=
  a * (x (t + 1) n * x t (n + e i) - x (t + 1) (n + e i) * x t n)

/-- Stress, at the place `n + e_i/2 + e_j/2`. -/
def T (a : R) (x : ℤ → (Fin d → ℤ) → R) (t : ℤ) (i j : Fin d) (n : Fin d → ℤ) : R :=
  a ^ 2 * (x t (n + e i) * x t (n + e j) - x t n * x t (n + e i + e j))

/-- `T` is symmetric, place by place. -/
theorem T_symm (a : R) (x : ℤ → (Fin d → ℤ) → R) (t : ℤ) (i j : Fin d) (n : Fin d → ℤ) :
    T a x t i j n = T a x t j i n := by
  simp only [T, add_right_comm n (e i) (e j)]; ring

/-- The diagonal stress at the corner `n`. -/
theorem T_diag (a : R) (x : ℤ → (Fin d → ℤ) → R) (t : ℤ) (i : Fin d) (n : Fin d → ℤ) :
    T a x t i i (n - e i) = a ^ 2 * (x t n ^ 2 - x t (n + e i) * x t (n - e i)) := by
  simp only [T, sub_add_cancel]; ring

/-- **First law with its exact defect** (Q3): in every cell and at every tick,
`ρ_{t+1} - ρ_t = ∑_i D_i P_i + (x_{t+1} r_t - x_t r_{t+1})`. -/
theorem first_law {a b : R} {x r : ℤ → (Fin d → ℤ) → R} (h : Follows a b x r) (t : ℤ)
    (n : Fin d → ℤ) :
    rho x (t + 1) n - rho x t n = ∑ i, (P a x t i n - P a x t i (n - e i))
      + (x (t + 1) n * r t n - x t n * r (t + 1) n) := by
  have h1 := h t n
  have h2 := h (t + 1) n
  rw [add_sub_cancel_right] at h2
  have hP : ∑ i, (P a x t i n - P a x t i (n - e i))
      = x (t + 1) n * (a * ∑ i, (x t (n + e i) + x t (n - e i)))
        - x t n * (a * ∑ i, (x (t + 1) (n + e i) + x (t + 1) (n - e i))) := by
    simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [P, sub_add_cancel]; ring
  rw [hP]
  simp only [rho, A, add_sub_cancel_right] at *
  linear_combination x (t + 1) n * h1 - x t n * h2

/-- **Second law with its exact defect**: on every edge,
`P_i(t+1/2) - P_i(t-1/2) = ∑_j D_j T_ij(t) + a (x_t(n+e_i) r_t(n) - x_t(n) r_t(n+e_i))`. -/
theorem second_law {a b : R} {x r : ℤ → (Fin d → ℤ) → R} (h : Follows a b x r) (t : ℤ) (i : Fin d)
    (n : Fin d → ℤ) :
    P a x t i n - P a x (t - 1) i n = ∑ j, (T a x t i j n - T a x t i j (n - e j))
      + a * (x t (n + e i) * r t n - x t n * r t (n + e i)) := by
  have h1 := h t n
  have h2 := h t (n + e i)
  have hT : ∑ j, (T a x t i j n - T a x t i j (n - e j))
      = a * (x t (n + e i) * (a * ∑ j, (x t (n + e j) + x t (n - e j)))
        - x t n * (a * ∑ j, (x t (n + e i + e j) + x t (n + e i - e j)))) := by
    simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [T, sub_add_eq_add_sub n (e j) (e i), sub_add_cancel]; ring
  rw [hT]
  simp only [P, A, sub_add_cancel] at *
  linear_combination a * x t (n + e i) * h1 - a * x t n * h2

/-- **Q1: exact local source for the free rule**, any `d`, `a`, `b`, any commutative ring, every
solution: `ρ' - ρ = ∑ D_i P_i` in every cell, `P_i' - P_i = ∑ D_j T_ij` on every edge, `T` symmetric.
Not stated: that `ρ ≥ 0` (it can be negative in places), or that `ρ`, `P` are the only such choice. -/
theorem exact_source {a b : R} {x : ℤ → (Fin d → ℤ) → R} (h : Follows a b x 0) :
    (∀ t n, rho x (t + 1) n - rho x t n = ∑ i, (P a x t i n - P a x t i (n - e i))) ∧
    (∀ t i n, P a x t i n - P a x (t - 1) i n = ∑ j, (T a x t i j n - T a x t i j (n - e j))) ∧
    ∀ t i j n, T a x t i j n = T a x t j i n :=
  ⟨fun t n => by simpa using first_law h t n, fun t i n => by simpa using second_law h t i n,
    T_symm a x⟩

/-- One tick on pairs `(x_{t-1}, x_t)`, with its inverse. -/
def tick (a b : R) : Equiv.Perm (((Fin d → ℤ) → R) × ((Fin d → ℤ) → R)) where
  toFun s := (s.2, fun n => A a b s.2 n - s.1 n)
  invFun s := (fun n => A a b s.1 n - s.2 n, s.1)
  left_inv s := by simp
  right_inv s := by simp

/-- **Not empty**: any two states `u`, `v` at ticks 0 and 1 belong to a solution for all ticks. -/
theorem exists_solution (a b : R) (u v : (Fin d → ℤ) → R) :
    ∃ x : ℤ → (Fin d → ℤ) → R, x 0 = u ∧ x 1 = v ∧ Follows a b x 0 := by
  refine ⟨fun t => ((tick a b ^ t) (u, v)).1, by simp, by simp [tick], fun t n => ?_⟩
  set s := (tick a b ^ (t - 1)) (u, v) with hs
  have h1 : (tick a b ^ t) (u, v) = tick a b s := by
    rw [hs, ← Equiv.Perm.mul_apply, ← zpow_one_add]; congr 2; ring
  have h2 : (tick a b ^ (t + 1)) (u, v) = tick a b (tick a b s) := by
    rw [← h1, ← Equiv.Perm.mul_apply, ← zpow_one_add]; congr 2; ring
  change ((tick a b ^ (t + 1)) (u, v)).1 n + ((tick a b ^ (t - 1)) (u, v)).1 n
    = A a b ((tick a b ^ t) (u, v)).1 n + 0
  rw [h2, h1, ← hs, add_zero]
  exact sub_add_cancel _ _

/-- **OI's unrounded rule**, `x_{t+1} = (1/3) ∑ (six neighbours) - x_{t-1}` in three dimensions:
every solution has the exact local source of `exact_source`, and every start gives a solution. -/
theorem OI_unrounded :
    (∀ x : ℤ → (Fin 3 → ℤ) → ℚ,
      (∀ t n, x (t + 1) n = 1 / 3 * ∑ i, (x t (n + e i) + x t (n - e i)) - x (t - 1) n) →
      (∀ t n, rho x (t + 1) n - rho x t n
        = ∑ i, (P (1 / 3) x t i n - P (1 / 3) x t i (n - e i))) ∧
      ∀ t i n, P (1 / 3) x t i n - P (1 / 3) x (t - 1) i n
        = ∑ j, (T (1 / 3) x t i j n - T (1 / 3) x t i j (n - e j))) ∧
    ∀ u v : (Fin 3 → ℤ) → ℚ, ∃ x : ℤ → (Fin 3 → ℤ) → ℚ, x 0 = u ∧ x 1 = v ∧
      ∀ t n, x (t + 1) n = 1 / 3 * ∑ i, (x t (n + e i) + x t (n - e i)) - x (t - 1) n := by
  constructor
  · intro x hx
    have h : Follows (1 / 3) 0 x 0 := fun t n => by rw [hx]; simp [A]
    exact ⟨(exact_source h).1, (exact_source h).2.1⟩
  · intro u v
    obtain ⟨x, h0, h1, h⟩ := exists_solution (1 / 3 : ℚ) 0 u v
    refine ⟨x, h0, h1, fun t n => ?_⟩
    have := h t n
    simp only [A, zero_mul, add_zero, Pi.zero_apply] at this
    linear_combination this

end GravityExactSource

#print axioms GravityExactSource.T_symm
#print axioms GravityExactSource.T_diag
#print axioms GravityExactSource.first_law
#print axioms GravityExactSource.second_law
#print axioms GravityExactSource.exact_source
#print axioms GravityExactSource.exists_solution
#print axioms GravityExactSource.OI_unrounded
