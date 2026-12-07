import PostQM

/-!
# OI-POSTQM-1060, stage 2: kernel statements

Kernel part of the unit plan `PLAN.md` in the parent directory (section 4). Imports stage 1's
`PostQM` (and through it NLREACH's `NLReach` and NPREP's `NPrep`).

* Q1 `vec_chsh_le`: unit vectors with `E a b = ⟪u a, v b⟫` give `|S| ≤ 2√2`.
* Q2 `uffink_chsh_le`: `(E₀₀ + E₀₁)² + (E₁₀ - E₁₁)² ≤ 4` gives `|S| ≤ 2√2`.
* D1 `dual_cert_no_vec`: a positive semidefinite `Z = ∑ₖ dₖ lₖ lₖᵀ` (`dₖ ≥ 0`, the exact LDL form)
  with zero entries at the two free Gram positions and negative pairing with the fixed entries
  rules out unit vectors realizing `E`. One direction only (certificate ⇒ no unit vectors).
* Named instances: G4 `g4_vectors`, `g4_q1`, `g4_q2` (the quantum box); G5 `g5_no_vec`
  (the departure box); G6 `g6_no_vec`, `g6_not_q2` (the PR box).

No premise of the framework is added or changed.
-/

namespace PostQMS21060

open Finset
open scoped InnerProductSpace

set_option autoImplicit false

theorem sum_le_two_sqrt_two {a b : ℝ} (_ha : 0 ≤ a) (_hb : 0 ≤ b) (h : a ^ 2 + b ^ 2 ≤ 4) :
    a + b ≤ 2 * Real.sqrt 2 := by
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs0 : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
  by_contra hc
  have hc' := not_le.mp hc
  nlinarith [sq_nonneg (a - b), mul_lt_mul'' hc' hc' (by positivity) (by positivity)]

section Vec

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Q1. Unit vectors `u₀, u₁, v₀, v₁` in a real inner-product space with `E a b = ⟪u a, v b⟫` give
`|E₀₀ + E₀₁ + E₁₀ - E₁₁| ≤ 2√2` (Cauchy–Schwarz and the parallelogram law). -/
theorem vec_chsh_le (u₀ u₁ v₀ v₁ : V) (hu₀ : ‖u₀‖ = 1) (hu₁ : ‖u₁‖ = 1) (hv₀ : ‖v₀‖ = 1)
    (hv₁ : ‖v₁‖ = 1) :
    |⟪u₀, v₀⟫_ℝ + ⟪u₀, v₁⟫_ℝ + ⟪u₁, v₀⟫_ℝ - ⟪u₁, v₁⟫_ℝ| ≤ 2 * Real.sqrt 2 := by
  have e : ⟪u₀, v₀⟫_ℝ + ⟪u₀, v₁⟫_ℝ + ⟪u₁, v₀⟫_ℝ - ⟪u₁, v₁⟫_ℝ =
      ⟪u₀, v₀ + v₁⟫_ℝ + ⟪u₁, v₀ - v₁⟫_ℝ := by
    rw [inner_add_right, inner_sub_right]; ring
  rw [e]
  have h1 : |⟪u₀, v₀ + v₁⟫_ℝ| ≤ ‖v₀ + v₁‖ := by
    have := abs_real_inner_le_norm u₀ (v₀ + v₁); rwa [hu₀, one_mul] at this
  have h2 : |⟪u₁, v₀ - v₁⟫_ℝ| ≤ ‖v₀ - v₁‖ := by
    have := abs_real_inner_le_norm u₁ (v₀ - v₁); rwa [hu₁, one_mul] at this
  have hp := parallelogram_law_with_norm ℝ v₀ v₁
  rw [hv₀, hv₁] at hp
  have hs := sum_le_two_sqrt_two (norm_nonneg (v₀ + v₁)) (norm_nonneg (v₀ - v₁)) (by nlinarith [hp])
  calc _ ≤ |⟪u₀, v₀ + v₁⟫_ℝ| + |⟪u₁, v₀ - v₁⟫_ℝ| := abs_add_le _ _
    _ ≤ _ := by linarith

end Vec

/-- Q2. The Uffink-form inequality gives `|S| ≤ 2√2`. -/
theorem uffink_chsh_le (E₀₀ E₀₁ E₁₀ E₁₁ : ℝ) (h : (E₀₀ + E₀₁) ^ 2 + (E₁₀ - E₁₁) ^ 2 ≤ 4) :
    |E₀₀ + E₀₁ + E₁₀ - E₁₁| ≤ 2 * Real.sqrt 2 := by
  have hs := sum_le_two_sqrt_two (abs_nonneg (E₀₀ + E₀₁)) (abs_nonneg (E₁₀ - E₁₁))
    (by rw [sq_abs, sq_abs]; exact h)
  calc |E₀₀ + E₀₁ + E₁₀ - E₁₁| = |(E₀₀ + E₀₁) + (E₁₀ - E₁₁)| := by congr 1; ring
    _ ≤ |E₀₀ + E₀₁| + |E₁₀ - E₁₁| := abs_add_le _ _
    _ ≤ _ := hs

section Cert

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The certificate matrix `Z i j = ∑ₖ dₖ lₖ(i) lₖ(j)`, indexed `(u₀, u₁, v₀, v₁) = (0, 1, 2, 3)`. -/
def certZ {m : ℕ} (d : Fin m → ℝ) (l : Fin m → Fin 4 → ℝ) (i j : Fin 4) : ℝ :=
  ∑ k, d k * (l k i * l k j)

theorem certZ_symm {m : ℕ} (d : Fin m → ℝ) (l : Fin m → Fin 4 → ℝ) (i j : Fin 4) :
    certZ d l i j = certZ d l j i :=
  Finset.sum_congr rfl fun _ _ => by ring

theorem cert_pairing_nonneg {m : ℕ} (d : Fin m → ℝ) (hd : ∀ k, 0 ≤ d k) (l : Fin m → Fin 4 → ℝ)
    (x : Fin 4 → V) : 0 ≤ ∑ i, ∑ j, certZ d l i j * ⟪x i, x j⟫_ℝ := by
  have key : ∀ k, ⟪∑ i, l k i • x i, ∑ j, l k j • x j⟫_ℝ =
      ∑ i, ∑ j, l k i * l k j * ⟪x i, x j⟫_ℝ := by
    intro k
    simp only [sum_inner, inner_sum, real_inner_smul_left, real_inner_smul_right]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by
      rw [real_inner_comm (x i) (x j)]; ring
  calc (0 : ℝ) ≤ ∑ k, d k * ⟪∑ i, l k i • x i, ∑ j, l k j • x j⟫_ℝ :=
        Finset.sum_nonneg fun k _ => mul_nonneg (hd k) real_inner_self_nonneg
    _ = ∑ i, ∑ j, certZ d l i j * ⟪x i, x j⟫_ℝ := by
        simp only [key, certZ, Finset.mul_sum, Finset.sum_mul]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => by ring

/-- D1. A dual certificate rules out a unit-vector realization of `(E₀₀, E₀₁, E₁₀, E₁₁)`. -/
theorem dual_cert_no_vec {m : ℕ} (d : Fin m → ℝ) (hd : ∀ k, 0 ≤ d k) (l : Fin m → Fin 4 → ℝ)
    (E₀₀ E₀₁ E₁₀ E₁₁ : ℝ) (hz01 : certZ d l 0 1 = 0) (hz23 : certZ d l 2 3 = 0)
    (hneg : certZ d l 0 0 + certZ d l 1 1 + certZ d l 2 2 + certZ d l 3 3 +
      2 * (certZ d l 0 2 * E₀₀ + certZ d l 0 3 * E₀₁ + certZ d l 1 2 * E₁₀ +
        certZ d l 1 3 * E₁₁) < 0) :
    ¬ ∃ u₀ u₁ v₀ v₁ : V, ‖u₀‖ = 1 ∧ ‖u₁‖ = 1 ∧ ‖v₀‖ = 1 ∧ ‖v₁‖ = 1 ∧
      ⟪u₀, v₀⟫_ℝ = E₀₀ ∧ ⟪u₀, v₁⟫_ℝ = E₀₁ ∧ ⟪u₁, v₀⟫_ℝ = E₁₀ ∧ ⟪u₁, v₁⟫_ℝ = E₁₁ := by
  rintro ⟨u₀, u₁, v₀, v₁, h0, h1, h2, h3, e00, e01, e10, e11⟩
  have hx := cert_pairing_nonneg d hd l ![u₀, u₁, v₀, v₁]
  simp only [Fin.sum_univ_four, Matrix.cons_val] at hx
  have n0 : ⟪u₀, u₀⟫_ℝ = 1 := by rw [real_inner_self_eq_norm_sq, h0]; norm_num
  have n1 : ⟪u₁, u₁⟫_ℝ = 1 := by rw [real_inner_self_eq_norm_sq, h1]; norm_num
  have n2 : ⟪v₀, v₀⟫_ℝ = 1 := by rw [real_inner_self_eq_norm_sq, h2]; norm_num
  have n3 : ⟪v₁, v₁⟫_ℝ = 1 := by rw [real_inner_self_eq_norm_sq, h3]; norm_num
  rw [certZ_symm d l 1 0, certZ_symm d l 2 0, certZ_symm d l 3 0, certZ_symm d l 2 1,
    certZ_symm d l 3 1, certZ_symm d l 3 2, hz01, hz23, real_inner_comm u₀ v₀,
    real_inner_comm u₀ v₁, real_inner_comm u₁ v₀, real_inner_comm u₁ v₁, e00, e01, e10, e11, n0, n1,
    n2, n3] at hx
  nlinarith [hx]

end Cert

/-! ## Named instances (controls G4, G5, G6) -/

/-- G4: the quantum box `E = (3/5, 3/5, 4/5, -4/5)` has explicit planar unit vectors. -/
theorem g4_vectors : ∃ u₀ u₁ v₀ v₁ : EuclideanSpace ℝ (Fin 2), ‖u₀‖ = 1 ∧ ‖u₁‖ = 1 ∧ ‖v₀‖ = 1 ∧
    ‖v₁‖ = 1 ∧ ⟪u₀, v₀⟫_ℝ = 3 / 5 ∧ ⟪u₀, v₁⟫_ℝ = 3 / 5 ∧ ⟪u₁, v₀⟫_ℝ = 4 / 5 ∧
    ⟪u₁, v₁⟫_ℝ = -4 / 5 := by
  refine ⟨!₂[1, 0], !₂[0, 1], !₂[3 / 5, 4 / 5], !₂[3 / 5, -4 / 5], ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [EuclideanSpace.norm_eq, PiLp.inner_apply, Fin.sum_univ_two] <;> norm_num

/-- G4 through Q1: its CHSH value `14/5` is within `2√2`, from the explicit vectors. -/
theorem g4_q1 : |(3 / 5 : ℝ) + 3 / 5 + 4 / 5 - (-4 / 5)| ≤ 2 * Real.sqrt 2 := by
  obtain ⟨u₀, u₁, v₀, v₁, h0, h1, h2, h3, e00, e01, e10, e11⟩ := g4_vectors
  have := vec_chsh_le u₀ u₁ v₀ v₁ h0 h1 h2 h3
  rwa [e00, e01, e10, e11] at this

/-- G4 meets Q2's hypothesis (with equality). -/
theorem g4_q2 : ((3 / 5 : ℝ) + 3 / 5) ^ 2 + (4 / 5 - (-4 / 5)) ^ 2 ≤ 4 := by norm_num

/-- The certificate of G5 and G6: `Z = z₁z₁ᵀ + z₂z₂ᵀ`, `z₁ = (0, 1, -1, 1)`, `z₂ = (-2, 0, 1, 1)`. -/
def dG : Fin 2 → ℝ := ![1, 1]

def lG : Fin 2 → Fin 4 → ℝ := ![![0, 1, -1, 1], ![-2, 0, 1, 1]]

theorem dG_nonneg : ∀ k, 0 ≤ dG k := by intro k; fin_cases k <;> simp [dG]

theorem lG_z01 : certZ dG lG 0 1 = 0 := by simp [certZ, dG, lG, Fin.sum_univ_two]

theorem lG_z23 : certZ dG lG 2 3 = 0 := by simp [certZ, dG, lG, Fin.sum_univ_two]

/-- G5: `E = (1, 1, 1, 1/5)`, `S = 14/5 ≤ 2√2`, has no unit-vector realization (pairing `-3/5`). -/
theorem g5_no_vec {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] :
    ¬ ∃ u₀ u₁ v₀ v₁ : V, ‖u₀‖ = 1 ∧ ‖u₁‖ = 1 ∧ ‖v₀‖ = 1 ∧ ‖v₁‖ = 1 ∧
      ⟪u₀, v₀⟫_ℝ = 1 ∧ ⟪u₀, v₁⟫_ℝ = 1 ∧ ⟪u₁, v₀⟫_ℝ = 1 ∧ ⟪u₁, v₁⟫_ℝ = 1 / 5 :=
  dual_cert_no_vec dG dG_nonneg lG 1 1 1 (1 / 5) lG_z01 lG_z23
    (by simp [certZ, dG, lG, Fin.sum_univ_two]; norm_num)

/-- G6: the PR box `E = (1, 1, 1, -1)` has no unit-vector realization (pairing `-3`). -/
theorem g6_no_vec {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] :
    ¬ ∃ u₀ u₁ v₀ v₁ : V, ‖u₀‖ = 1 ∧ ‖u₁‖ = 1 ∧ ‖v₀‖ = 1 ∧ ‖v₁‖ = 1 ∧
      ⟪u₀, v₀⟫_ℝ = 1 ∧ ⟪u₀, v₁⟫_ℝ = 1 ∧ ⟪u₁, v₀⟫_ℝ = 1 ∧ ⟪u₁, v₁⟫_ℝ = -1 :=
  dual_cert_no_vec dG dG_nonneg lG 1 1 1 (-1) lG_z01 lG_z23
    (by simp [certZ, dG, lG, Fin.sum_univ_two]; norm_num)

/-- G6 fails Q2's hypothesis. -/
theorem g6_not_q2 : ¬ ((1 : ℝ) + 1) ^ 2 + (1 - (-1)) ^ 2 ≤ 4 := by norm_num

end PostQMS21060

#print axioms PostQMS21060.vec_chsh_le
#print axioms PostQMS21060.uffink_chsh_le
#print axioms PostQMS21060.dual_cert_no_vec
#print axioms PostQMS21060.g4_vectors
#print axioms PostQMS21060.g4_q1
#print axioms PostQMS21060.g4_q2
#print axioms PostQMS21060.g5_no_vec
#print axioms PostQMS21060.g6_no_vec
#print axioms PostQMS21060.g6_not_q2
