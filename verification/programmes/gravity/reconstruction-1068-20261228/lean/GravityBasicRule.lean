import Mathlib

/-!
# OI's basic rule (factor 1, contents in `ZMod q`): exact local stress and exact constraints

Basic rule: `x_{t+1}(n) = ∑ (2d neighbours of x_t) - x_{t-1}(n)`, no rounding.  Contents in any
commutative ring `R`, in particular `ZMod q`.  Cells: any commutative group `G` with unit steps `u i`:
the net `ℤ^d` or a torus with any sides.
-/

open Finset

namespace GravityBasicRule

variable {d : ℕ} {G : Type*} [AddCommGroup G] {R : Type*} [CommRing R]

/-- Sum over the `2d` neighbours. -/
def S (u : Fin d → G) (f : G → R) (n : G) : R := ∑ i, (f (n + u i) + f (n - u i))

/-- `x` follows the basic rule at all ticks. -/
def Basic (u : Fin d → G) (x : ℤ → G → R) : Prop :=
  ∀ t n, x (t + 1) n = S u (x t) n - x (t - 1) n

/-- Density. -/
def rho (x : ℤ → G → R) (t : ℤ) (n : G) : R := x t n ^ 2 - x (t + 1) n * x (t - 1) n

/-- Flow through the edge from `n` to `n + u i`, at time `t + 1/2`. -/
def P (u : Fin d → G) (x : ℤ → G → R) (t : ℤ) (i : Fin d) (n : G) : R :=
  x (t + 1) n * x t (n + u i) - x (t + 1) (n + u i) * x t n

/-- Stress, at the place `n + u_i/2 + u_j/2`. -/
def T (u : Fin d → G) (x : ℤ → G → R) (t : ℤ) (i j : Fin d) (n : G) : R :=
  x t (n + u i) * x t (n + u j) - x t n * x t (n + u i + u j)

/-! ### Part 1 -/

theorem T_symm (u : Fin d → G) (x : ℤ → G → R) (t : ℤ) (i j : Fin d) (n : G) :
    T u x t i j n = T u x t j i n := by
  simp only [T, add_right_comm n (u i) (u j)]; ring

variable {u : Fin d → G} {x : ℤ → G → R}

/-- `ρ' - ρ = ∑ D_i P_i` in every cell. -/
theorem first_law (h : Basic u x) (t : ℤ) (n : G) :
    rho x (t + 1) n - rho x t n = ∑ i, (P u x t i n - P u x t i (n - u i)) := by
  have h1 := h t n
  have h2 := h (t + 1) n
  rw [add_sub_cancel_right] at h2
  have hP : ∑ i, (P u x t i n - P u x t i (n - u i))
      = x (t + 1) n * S u (x t) n - x t n * S u (x (t + 1)) n := by
    simp only [S, mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun i _ => ?_
    simp only [P, sub_add_cancel]; ring
  rw [hP]
  simp only [rho, add_sub_cancel_right]
  linear_combination x (t + 1) n * h1 - x t n * h2

/-- `P_i' - P_i = ∑ D_j T_ij` on every edge. -/
theorem second_law (h : Basic u x) (t : ℤ) (i : Fin d) (n : G) :
    P u x t i n - P u x (t - 1) i n = ∑ j, (T u x t i j n - T u x t i j (n - u j)) := by
  have h1 := h t n
  have h2 := h t (n + u i)
  have hT : ∑ j, (T u x t i j n - T u x t i j (n - u j))
      = x t (n + u i) * S u (x t) n - x t n * S u (x t) (n + u i) := by
    simp only [S, mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun j _ => ?_
    simp only [T, sub_add_eq_add_sub n (u j) (u i), sub_add_cancel]; ring
  rw [hT]
  simp only [P, sub_add_cancel]
  linear_combination x t (n + u i) * h1 - x t n * h2

/-- One tick on pairs `(x_{t-1}, x_t)`, with its inverse. -/
def tick (u : Fin d → G) : Equiv.Perm ((G → R) × (G → R)) where
  toFun s := (s.2, fun n => S u s.2 n - s.1 n)
  invFun s := (fun n => S u s.1 n - s.2 n, s.1)
  left_inv s := by simp
  right_inv s := by simp

/-- Any two states at ticks 0 and 1 belong to a solution for all ticks, past and future. -/
theorem exists_solution (u : Fin d → G) (a b : G → R) :
    ∃ x : ℤ → G → R, x 0 = a ∧ x 1 = b ∧ Basic u x := by
  refine ⟨fun t => ((tick u ^ t) (a, b)).1, by simp, by simp [tick], fun t n => ?_⟩
  set s := (tick u ^ (t - 1)) (a, b) with hs
  have h1 : (tick u ^ t) (a, b) = tick u s := by
    rw [hs, ← Equiv.Perm.mul_apply, ← zpow_one_add]; congr 2; ring
  have h2 : (tick u ^ (t + 1)) (a, b) = tick u (tick u s) := by
    rw [← h1, ← Equiv.Perm.mul_apply, ← zpow_one_add]; congr 2; ring
  change ((tick u ^ (t + 1)) (a, b)).1 n = S u ((tick u ^ t) (a, b)).1 n
    - ((tick u ^ (t - 1)) (a, b)).1 n
  rw [h2, h1, ← hs]; rfl

/-- **OI's basic rule**: `ℤ³`, contents in `ZMod 65536`, factor 1.  Every solution has the exact
local density, flow and symmetric stress above, and every start gives a solution. -/
theorem OI_basic_rule :
    (∀ x : ℤ → (Fin 3 → ℤ) → ZMod 65536,
      (∀ t n, x (t + 1) n
        = ∑ i, (x t (n + Pi.single i 1) + x t (n - Pi.single i 1)) - x (t - 1) n) →
      let u : Fin 3 → (Fin 3 → ℤ) := fun i => Pi.single i 1
      (∀ t n, rho x (t + 1) n - rho x t n = ∑ i, (P u x t i n - P u x t i (n - u i))) ∧
      (∀ t i n, P u x t i n - P u x (t - 1) i n = ∑ j, (T u x t i j n - T u x t i j (n - u j))) ∧
      ∀ t i j n, T u x t i j n = T u x t j i n) ∧
    ∀ a b : (Fin 3 → ℤ) → ZMod 65536, ∃ x : ℤ → (Fin 3 → ℤ) → ZMod 65536, x 0 = a ∧ x 1 = b ∧
      ∀ t n, x (t + 1) n
        = ∑ i, (x t (n + Pi.single i 1) + x t (n - Pi.single i 1)) - x (t - 1) n :=
  ⟨fun x hx => ⟨first_law hx, second_law hx, T_symm _ x⟩, fun a b => exists_solution _ a b⟩

/-! ### Part 3: finite tori -/

/-- The density in terms of two successive states. -/
theorem rho_eq (h : Basic u x) (t : ℤ) (n : G) :
    rho x t n = x t n ^ 2 + x (t - 1) n ^ 2 - x (t - 1) n * S u (x t) n := by
  rw [rho, h t n]; ring

/-- On finite nets the total of `ρ` (a value in `R`, for example in `ZMod q`) is the same at all
ticks. -/
theorem total_rho_kept [Fintype G] (h : Basic u x) (t : ℤ) :
    ∑ n, rho x (t + 1) n = ∑ n, rho x t n ∧
      ∑ n, rho x t n = ∑ n, (x t n ^ 2 + x (t - 1) n ^ 2 - x (t - 1) n * S u (x t) n) := by
  refine ⟨?_, sum_congr rfl fun n _ => rho_eq h t n⟩
  rw [← sub_eq_zero, ← sum_sub_distrib, sum_congr rfl fun n _ => first_law h t n, sum_comm]
  refine sum_eq_zero fun i _ => ?_
  rw [sum_sub_distrib, sub_eq_zero]
  exact (Equiv.sum_comp (Equiv.subRight (u i)) (P u x t i)).symm

/-! ### Part 2: the tensor rule with this source

As in `GravityTensorRule.lean`, all staggered places lie in one net counted in *half cells*, with
half steps `w i`; `D_i f(N) = f(N + w i) - f(N - w i)`.  One tick with source:
`h' = h + 2p - δ tr p`, `p' = p - inc(f(h')) + T(x')`, `f` any function. -/

/-- The sign of the permutation `(i,j,k)`, or 0. -/
def eps (i j k : Fin 3) : ℤ :=
  (![![![0, 0, 0], ![0, 0, 1], ![0, -1, 0]],
    ![![0, 0, -1], ![0, 0, 0], ![1, 0, 0]],
    ![![0, 1, 0], ![-1, 0, 0], ![0, 0, 0]]] : Fin 3 → Fin 3 → Fin 3 → ℤ) i j k

/-- Tensors with entries in `M`. -/
abbrev Tensor (M : Type*) := Fin 3 → Fin 3 → M

section general
variable {M : Type*} [AddCommGroup M] (D : Fin 3 → M →+ M)

/-- Trace. -/
def tr (h : Tensor M) : M := ∑ i, h i i

/-- `inc(f)_ij = ε_ikl ε_jmn D_k D_m f_ln`. -/
def inc (f : Tensor M) : Tensor M := fun i j =>
  ∑ k, ∑ l, ∑ m, ∑ n, (eps i k l * eps j m n) • D k (D m (f l n))

/-- The three divergences `∑_i D_i p_ij`. -/
def div (p : Tensor M) (j : Fin 3) : M := ∑ i, D i (p i j)

/-- `s(h) = ∑_ij D_i D_j h_ij - ∑_k D_k D_k tr h`. -/
def scal (h : Tensor M) : M := ∑ i, ∑ j, D i (D j (h i j)) - ∑ k, D k (D k (tr h))

/-- `h + 2p - δ tr p`. -/
def push (h p : Tensor M) : Tensor M := fun i j => h i j + 2 • p i j - if i = j then tr p else 0

variable {D}

theorem div_inc (hD : ∀ i j x, D i (D j x) = D j (D i x)) (f : Tensor M) (j : Fin 3) :
    div D (inc D f) j = 0 := by
  have c10 := hD 1 0
  have c20 := hD 2 0
  have c21 := hD 2 1
  fin_cases j <;>
    simp [div, inc, Fin.sum_univ_three, eps, c10, c20, c21] <;> abel

theorem scal_push (hD : ∀ i j x, D i (D j x) = D j (D i x)) (h p : Tensor M) :
    scal D (push h p) = scal D h + 2 • ∑ j, D j (div D p j) := by
  have c10 := hD 1 0
  have c20 := hD 2 0
  have c21 := hD 2 1
  simp only [push, scal, div, tr, Fin.sum_univ_three, map_add, map_sub, map_nsmul,
    c10, c20, c21, if_true, Fin.isValue, show (0 : Fin 3) ≠ 1 by decide,
    show (0 : Fin 3) ≠ 2 by decide, show (1 : Fin 3) ≠ 0 by decide, show (1 : Fin 3) ≠ 2 by decide,
    show (2 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 1 by decide, if_false, map_zero]
  abel

end general

/-- Difference between the two neighbouring half places. -/
def Dc (w : Fin d → G) (i : Fin d) : (G → R) →+ (G → R) where
  toFun f n := f (n + w i) - f (n - w i)
  map_zero' := by funext n; simp
  map_add' f g := by funext n; simp only [Pi.add_apply]; abel

lemma Dc_comm (w : Fin d → G) (i j : Fin d) (f : G → R) :
    Dc w i (Dc w j f) = Dc w j (Dc w i f) := by
  funext n
  change (f _ - f _) - (f _ - f _) = (f _ - f _) - (f _ - f _)
  rw [add_right_comm n, sub_right_comm n, sub_add_eq_add_sub n, sub_add_eq_add_sub n]
  abel

/-- The flow at its own place, the middle of an edge. -/
def Pc (w : Fin d → G) (x : ℤ → G → R) (t : ℤ) (i : Fin d) (n : G) : R :=
  x (t + 1) (n - w i) * x t (n + w i) - x (t + 1) (n + w i) * x t (n - w i)

/-- The stress at its own place: a corner for `i = j`, the middle of a square otherwise. -/
def Tc (w : Fin d → G) (x : ℤ → G → R) (t : ℤ) (i j : Fin d) (n : G) : R :=
  x t (n + w i - w j) * x t (n - w i + w j) - x t (n - w i - w j) * x t (n + w i + w j)

/-- These are the flow and stress of part 1, read at the middle places. -/
theorem same_as_part_one (w : Fin d → G) (x : ℤ → G → R) (t : ℤ) (i j : Fin d) (n : G) :
    Pc w x t i (n + w i) = P (fun i => w i + w i) x t i n ∧
      Tc w x t i j (n + w i + w j) = T (fun i => w i + w i) x t i j n := by
  have e1 : n + w i + w j + w i - w j = n + (w i + w i) := by abel
  have e2 : n + w i + w j - w i + w j = n + (w j + w j) := by abel
  have e3 : n + w i + w j - w i - w j = n := by abel
  have e4 : n + w i + w j + w i + w j = n + (w i + w i) + (w j + w j) := by abel
  constructor
  · simp only [Pc, P, add_sub_cancel_right, add_assoc]
  · simp only [Tc, T, e1, e2, e3, e4]

variable {w : Fin d → G}

theorem first_law_c (h : Basic (fun i => w i + w i) x) (t : ℤ) :
    rho x (t + 1) - rho x t = ∑ i, Dc w i (Pc w x t i) := by
  funext n
  rw [Finset.sum_apply]
  refine (first_law h t n).trans (sum_congr rfl fun i _ => ?_)
  rw [← (same_as_part_one w x t i i n).1, ← (same_as_part_one w x t i i _).1]
  change _ = Pc w x t i (n + w i) - Pc w x t i (n - w i)
  rw [show n - (w i + w i) + w i = n - w i by abel]

theorem second_law_c (h : Basic (fun i => w i + w i) x) (t : ℤ) (j : Fin d) :
    Pc w x (t + 1) j - Pc w x t j = ∑ i, Dc w i (Tc w x (t + 1) i j) := by
  funext n
  rw [Finset.sum_apply]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + w j := ⟨n - w j, by abel⟩
  have := second_law h (t + 1) j m
  rw [add_sub_cancel_right] at this
  change Pc w x (t + 1) j (m + w j) - Pc w x t j (m + w j) = _
  rw [(same_as_part_one w x _ j j m).1, (same_as_part_one w x _ j j m).1, this]
  refine sum_congr rfl fun i _ => ?_
  rw [T_symm, T_symm _ _ _ j i, ← (same_as_part_one w x _ i j m).2, ← (same_as_part_one w x _ i j _).2]
  change _ = Tc w x (t + 1) i j (m + w j + w i) - Tc w x (t + 1) i j (m + w j - w i)
  rw [show m - (w i + w i) + w i + w j = m + w j - w i by abel, add_right_comm m (w j) (w i)]

/-- **The tensor rule with the stress of the basic rule as source.**  Any commutative ring, any
function `f`, any start `h 0`, `p 0`, any solution `x` of the basic rule.
(1) The three defects `∑_i D_i p_ij - P_j` never change.
(2) `s(h) - 2ρ` changes only by `2 ∑_j D_j` of those defects.
(3) So if the four linear constraints `∑_i D_i p_ij = P_j`, `s(h) = 2ρ` hold at the start, they
hold exactly at every later tick.
Not stated: that every `x` has such a start, that `h` acts back on `x`, or that `f` gives waves. -/
theorem constraints_with_source {w : Fin 3 → G} {x : ℤ → G → R}
    (hx : Basic (fun i => w i + w i) x) (f : Tensor (G → R) → Tensor (G → R))
    (h p : ℕ → Tensor (G → R)) (hh : ∀ t, h (t + 1) = push (h t) (p t))
    (hp : ∀ t i j, p (t + 1) i j
      = p t i j - inc (Dc w) (f (h (t + 1))) i j + Tc w x ((t : ℤ) + 1) i j) :
    (∀ (t : ℕ) j, div (Dc w) (p (t + 1)) j - Pc w x ((t : ℤ) + 1) j
      = div (Dc w) (p t) j - Pc w x t j) ∧
    (∀ t : ℕ, scal (Dc w) (h (t + 1)) - 2 • rho x ((t : ℤ) + 1)
      = scal (Dc w) (h t) - 2 • rho x t
        + 2 • ∑ j, Dc w j (div (Dc w) (p t) j - Pc w x t j)) ∧
    ((∀ j, div (Dc w) (p 0) j = Pc w x 0 j) → scal (Dc w) (h 0) = 2 • rho x 0 →
      ∀ t : ℕ, (∀ j, div (Dc w) (p t) j = Pc w x t j) ∧ scal (Dc w) (h t) = 2 • rho x t) := by
  have A : ∀ (t : ℕ) j, div (Dc w) (p (t + 1)) j - Pc w x ((t : ℤ) + 1) j
      = div (Dc w) (p t) j - Pc w x t j := fun t j => by
    have a := div_inc (Dc_comm w) (f (h (t + 1))) j
    have b := second_law_c hx t j
    simp only [div] at a ⊢
    simp only [hp, map_add, map_sub, sum_add_distrib, sum_sub_distrib, a, ← b]
    abel
  have B : ∀ t : ℕ, scal (Dc w) (h (t + 1)) - 2 • rho x ((t : ℤ) + 1)
      = scal (Dc w) (h t) - 2 • rho x t
        + 2 • ∑ j, Dc w j (div (Dc w) (p t) j - Pc w x t j) := fun t => by
    have b := first_law_c hx t
    rw [hh, scal_push (Dc_comm w)]
    simp only [map_sub, sum_sub_distrib, ← b, smul_sub]
    abel
  refine ⟨A, B, fun h0 s0 t => ?_⟩
  induction t with
  | zero => exact ⟨h0, s0⟩
  | succ t ih =>
    have a := A t
    have b := B t
    simp only [ih.1, ih.2, sub_self, map_zero, sum_const_zero, smul_zero, add_zero] at a b
    exact ⟨fun j => by push_cast; exact sub_eq_zero.1 (a j), by push_cast; exact sub_eq_zero.1 b⟩

/-- Unit vectors of `ℤ^d`. -/
def un (i : Fin d) : Fin d → ℤ := Pi.single i 1

/-- A state on cells, put on the corners of the half-cell net, zero elsewhere. -/
def emb (f : (Fin d → ℤ) → R) (N : Fin d → ℤ) : R :=
  if ∀ k, 2 ∣ N k then f (fun k => N k / 2) else 0

/-- A solution on the cells `ℤ^d` is a solution on the half-cell net, as part 2 needs. -/
theorem emb_basic {x : ℤ → (Fin d → ℤ) → R} (h : Basic (fun i => un i) x) :
    Basic (fun i => un i + un i) fun t => emb (x t) := by
  intro t N
  have d1 : ∀ i : Fin d, (∀ k, 2 ∣ (N + (un i + un i)) k) ↔ ∀ k, 2 ∣ N k := fun i =>
    forall_congr' fun k => by simp only [Pi.add_apply]; omega
  have d2 : ∀ i : Fin d, (∀ k, 2 ∣ (N - (un i + un i)) k) ↔ ∀ k, 2 ∣ N k := fun i =>
    forall_congr' fun k => by simp only [Pi.add_apply, Pi.sub_apply]; omega
  have q1 : ∀ i : Fin d, (fun k => (N + (un i + un i)) k / 2) = (fun k => N k / 2) + un i :=
    fun i => funext fun k => by simp only [Pi.add_apply]; omega
  have q2 : ∀ i : Fin d, (fun k => (N - (un i + un i)) k / 2) = (fun k => N k / 2) - un i :=
    fun i => funext fun k => by simp only [Pi.add_apply, Pi.sub_apply]; omega
  simp only [S, emb, d1, d2, q1, q2]
  by_cases hN : ∀ k, 2 ∣ N k
  · simp only [if_pos hN]; exact h t _
  · simp only [if_neg hN]; simp

end GravityBasicRule

#print axioms GravityBasicRule.first_law
#print axioms GravityBasicRule.second_law
#print axioms GravityBasicRule.T_symm
#print axioms GravityBasicRule.exists_solution
#print axioms GravityBasicRule.OI_basic_rule
#print axioms GravityBasicRule.rho_eq
#print axioms GravityBasicRule.total_rho_kept
#print axioms GravityBasicRule.same_as_part_one
#print axioms GravityBasicRule.constraints_with_source
#print axioms GravityBasicRule.emb_basic
