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
* B1, a law of the native class `P_cub` (plan section 2) on the simple-cubic torus of side 9:
  `b1_table` (the readouts computed from the update), `b1_law`, `b1_ns` (NS-obs), `b1_corr`
  (correlators `(1, 1, 1, -1)`), `b1_witness` (`S = 4 > 2√2`), `b1_not_rob` (ROB fails),
  `b1_signature` (admixture `ε` signals by `ε`), `b1_no_vec` and `b1_not_q2` (its correlators
  admit no unit vectors and fail Q2's hypothesis); `updT_translate` (translation invariance).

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
  have hx := cert_pairing_nonneg d hd l
    (Matrix.vecCons u₀ (Matrix.vecCons u₁ (Matrix.vecCons v₀ (Matrix.vecCons v₁ Matrix.vecEmpty))))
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

/-- The planar vector `(a, b)`. -/
def vec2 (a b : ℝ) : EuclideanSpace ℝ (Fin 2) :=
  WithLp.toLp 2 (Matrix.vecCons a (Matrix.vecCons b Matrix.vecEmpty))

/-- G4: the quantum box `E = (3/5, 3/5, 4/5, -4/5)` has explicit planar unit vectors. -/
theorem g4_vectors : ∃ u₀ u₁ v₀ v₁ : EuclideanSpace ℝ (Fin 2), ‖u₀‖ = 1 ∧ ‖u₁‖ = 1 ∧ ‖v₀‖ = 1 ∧
    ‖v₁‖ = 1 ∧ ⟪u₀, v₀⟫_ℝ = 3 / 5 ∧ ⟪u₀, v₁⟫_ℝ = 3 / 5 ∧ ⟪u₁, v₀⟫_ℝ = 4 / 5 ∧
    ⟪u₁, v₁⟫_ℝ = -4 / 5 := by
  refine ⟨vec2 1 0, vec2 0 1, vec2 (3 / 5) (4 / 5), vec2 (3 / 5) (-4 / 5), ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_⟩ <;> simp [vec2, EuclideanSpace.norm_eq, PiLp.inner_apply, Fin.sum_univ_two] <;> norm_num

/-- G4 through Q1: its CHSH value `14/5` is within `2√2`, from the explicit vectors. -/
theorem g4_q1 : |(3 / 5 : ℝ) + 3 / 5 + 4 / 5 - (-4 / 5)| ≤ 2 * Real.sqrt 2 := by
  obtain ⟨u₀, u₁, v₀, v₁, h0, h1, h2, h3, e00, e01, e10, e11⟩ := g4_vectors
  have := vec_chsh_le u₀ u₁ v₀ v₁ h0 h1 h2 h3
  rwa [e00, e01, e10, e11] at this

/-- G4 meets Q2's hypothesis (with equality). -/
theorem g4_q2 : ((3 / 5 : ℝ) + 3 / 5) ^ 2 + (4 / 5 - (-4 / 5)) ^ 2 ≤ 4 := by norm_num

/-- The certificate of G5 and G6: `Z = z₁z₁ᵀ + z₂z₂ᵀ`, `z₁ = (0, 1, -1, 1)`, `z₂ = (-2, 0, 1, 1)`. -/
def v4 (a b c d : ℝ) : Fin 4 → ℝ :=
  Matrix.vecCons a (Matrix.vecCons b (Matrix.vecCons c (Matrix.vecCons d Matrix.vecEmpty)))

def dG : Fin 2 → ℝ := Matrix.vecCons 1 (Matrix.vecCons 1 Matrix.vecEmpty)

def lG : Fin 2 → Fin 4 → ℝ :=
  Matrix.vecCons (v4 0 1 (-1) 1) (Matrix.vecCons (v4 (-2) 0 1 1) Matrix.vecEmpty)

theorem dG_nonneg : ∀ k, 0 ≤ dG k := by intro k; fin_cases k <;> simp [dG]

theorem lG_z01 : certZ dG lG 0 1 = 0 := by simp [certZ, dG, lG, v4, Fin.sum_univ_two]

theorem lG_z23 : certZ dG lG 2 3 = 0 := by simp [certZ, dG, lG, v4, Fin.sum_univ_two]

/-- G5: `E = (1, 1, 1, 1/5)`, `S = 14/5 ≤ 2√2`, has no unit-vector realization (pairing `-3/5`). -/
theorem g5_no_vec {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] :
    ¬ ∃ u₀ u₁ v₀ v₁ : V, ‖u₀‖ = 1 ∧ ‖u₁‖ = 1 ∧ ‖v₀‖ = 1 ∧ ‖v₁‖ = 1 ∧
      ⟪u₀, v₀⟫_ℝ = 1 ∧ ⟪u₀, v₁⟫_ℝ = 1 ∧ ⟪u₁, v₀⟫_ℝ = 1 ∧ ⟪u₁, v₁⟫_ℝ = 1 / 5 :=
  dual_cert_no_vec dG dG_nonneg lG 1 1 1 (1 / 5) lG_z01 lG_z23
    (by simp [certZ, dG, lG, v4, Fin.sum_univ_two]; norm_num)

/-- G6: the PR box `E = (1, 1, 1, -1)` has no unit-vector realization (pairing `-3`). -/
theorem g6_no_vec {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] :
    ¬ ∃ u₀ u₁ v₀ v₁ : V, ‖u₀‖ = 1 ∧ ‖u₁‖ = 1 ∧ ‖v₀‖ = 1 ∧ ‖v₁‖ = 1 ∧
      ⟪u₀, v₀⟫_ℝ = 1 ∧ ⟪u₀, v₁⟫_ℝ = 1 ∧ ⟪u₁, v₀⟫_ℝ = 1 ∧ ⟪u₁, v₁⟫_ℝ = -1 :=
  dual_cert_no_vec dG dG_nonneg lG 1 1 1 (-1) lG_z01 lG_z23
    (by simp [certZ, dG, lG, v4, Fin.sum_univ_two]; norm_num)

/-- G6 fails Q2's hypothesis. -/
theorem g6_not_q2 : ¬ ((1 : ℝ) + 1) ^ 2 + (1 - (-1)) ^ 2 ≤ 4 := by norm_num

/-! ## B1: a native law in `P_cub` with NS-obs and |S| = 4

Search candidate of `comp/s2search-q3.out` (first line): `Q = Z_3`, `h = [0, 0, 2]`, wing `A` at the
origin, wing `B` at `(1, 1, 0)` (graph distance `r = 2`), readout `d = 2` steps after the kicks
(`T = 3`; CONE fails), one free site `P = (-1, 0, 0)` (pair uniform), herald the `t = 0` pair of
`P` with herald set `{(1, 0), (1, 2)}`, kicks `k_A = 1`, `k_B = 2`. The dynamics is the update
itself on the periodic simple-cubic torus of side `L = 2(1 + d) + r + 1 = 9`. -/

section B1

abbrev Q3 := ZMod 3
abbrev Site := ZMod 9 × ZMod 9 × ZMod 9
abbrev St := Site → Q3 × Q3

/-- Sum of the six simple-cubic neighbours' `c`-components. -/
def nbSum (x : St) (i : Site) : Q3 :=
  (x (i + (1, 0, 0))).2 + (x (i - (1, 0, 0))).2 + (x (i + (0, 1, 0))).2 +
    (x (i - (0, 1, 0))).2 + (x (i + (0, 0, 1))).2 + (x (i - (0, 0, 1))).2

/-- Ledger form (xiii): `(p, c) ↦ (c, h(∑_{j ~ i} c_j) - p)`, the same `h` at every site. -/
def updT (h : Q3 → Q3) (x : St) : St := fun i => ((x i).2, h (nbSum x i) - (x i).1)

/-- (xi), translation clause: the update commutes with every translation of the torus. -/
theorem updT_translate (h : Q3 → Q3) (t : Site) (x : St) :
    updT h (fun i => x (i + t)) = fun i => updT h x (i + t) := by
  funext i
  simp only [updT, nbSum, add_right_comm _ _ t, sub_add_eq_add_sub]

/-- Kick: add `k` to the `c`-component of site `s`. -/
def kickC (s : Site) (k : Q3) (x : St) : St :=
  fun i => if i = s then ((x i).1, (x i).2 + k) else x i

def siteA : Site := (0, 0, 0)
def siteB : Site := (1, 1, 0)
def siteP : Site := (8, 0, 0)

def hB1 : Q3 → Q3 := fun s => if s = 2 then 2 else 0

/-- One step, the kicks of the settings at `t = 1`, then `d = 2` steps. -/
def runB1 (a b : Fin 2) (x : St) : St :=
  updT hB1 (updT hB1 (kickC siteB (if b = 1 then 2 else 0)
    (kickC siteA (if a = 1 then 1 else 0) (updT hB1 x))))

/-- The arranged set: `P` carries `v`, every other site `(0, 0)`. -/
def x0 (v : Q3 × Q3) : St := fun i => if i = siteP then v else 0

/-- The two herald-selected states (herald set `{(1, 0), (1, 2)}`), each of weight `1/2`. -/
def hv (ω : Fin 2) : Q3 × Q3 := if ω = 0 then (1, 0) else (1, 2)

def yA (ω : Fin 2) (a b : Fin 2) : Q3 × Q3 := runB1 a b (x0 (hv ω)) siteA
def yB (ω : Fin 2) (a b : Fin 2) : Q3 × Q3 := runB1 a b (x0 (hv ω)) siteB

noncomputable def μB1 : Fin 2 → ℝ := fun _ => 1 / 2

/-- The reduced readout law, computed from the update by the kernel. -/
theorem b1_table :
    yA 0 0 0 = (2, 0) ∧ yA 0 0 1 = (2, 0) ∧ yA 0 1 0 = (2, 2) ∧ yA 0 1 1 = (2, 2) ∧
    yA 1 0 0 = (2, 1) ∧ yA 1 0 1 = (2, 1) ∧ yA 1 1 0 = (2, 0) ∧ yA 1 1 1 = (2, 0) ∧
    yB 0 0 0 = (0, 0) ∧ yB 0 0 1 = (0, 1) ∧ yB 0 1 0 = (0, 0) ∧ yB 0 1 1 = (0, 0) ∧
    yB 1 0 0 = (0, 2) ∧ yB 1 0 1 = (0, 0) ∧ yB 1 1 0 = (0, 2) ∧ yB 1 1 1 = (0, 1) := by
  decide +kernel

theorem b1_law : PostQM1060.IsLaw μB1 :=
  ⟨fun _ => by norm_num [μB1], by norm_num [μB1]⟩

/-- NS-obs at the herald-selected law. -/
theorem b1_ns : PostQM1060.NSobs μB1 yA yB := by
  obtain ⟨a00, a01, a02, a03, a10, a11, a12, a13, b00, b01, b02, b03, b10, b11, b12, b13⟩ :=
    b1_table
  refine ⟨fun a y => ?_, fun b y => ?_⟩
  · fin_cases a <;>
      simp [PostQM1060.margA, Fin.sum_univ_two, μB1, a00, a01, a02, a03, a10, a11, a12, a13]
  · fin_cases b
    · simp [PostQM1060.margB, Fin.sum_univ_two, μB1, b00, b02, b10, b12]
    · simp [PostQM1060.margB, Fin.sum_univ_two, μB1, b01, b03, b11, b13]
      ring

/-- Outcome functions into `{+1, -1}` (setting-dependent), as found by the search. -/
noncomputable def qA (a : Fin 2) (y : Q3 × Q3) : ℝ :=
  if a = 0 then (if y = (2, 1) then -1 else 1) else (if y = (2, 0) then -1 else 1)

noncomputable def qB (b : Fin 2) (y : Q3 × Q3) : ℝ :=
  if b = 0 then (if y = (0, 2) then -1 else 1) else (if y = (0, 0) then -1 else 1)

theorem qA_bound : ∀ a y, |qA a y| ≤ 1 := by
  intro a y; unfold qA; split_ifs <;> norm_num

theorem qB_bound : ∀ b y, |qB b y| ≤ 1 := by
  intro b y; unfold qB; split_ifs <;> norm_num

noncomputable def corrB1 (a b : Fin 2) : ℝ := ∑ ω, μB1 ω * (qA a (yA ω a b) * qB b (yB ω a b))

/-- The correlators are `(1, 1, 1, -1)` (the readouts evaluated from the update by `decide`). -/
theorem b1_corr : corrB1 0 0 = 1 ∧ corrB1 0 1 = 1 ∧ corrB1 1 0 = 1 ∧ corrB1 1 1 = -1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp +decide [corrB1, Fin.sum_univ_two, μB1, qA, qB]
    norm_num
  · simp +decide [corrB1, Fin.sum_univ_two, μB1, qA, qB]
    norm_num
  · simp +decide [corrB1, Fin.sum_univ_two, μB1, qA, qB]
    norm_num
  · simp +decide [corrB1, Fin.sum_univ_two, μB1, qA, qB]
    norm_num

/-- B1. A native law with NS-obs and `S = 4`; `4 > 2` and `4² > 8`, so `S > 2√2`. -/
theorem b1_witness : PostQM1060.IsLaw μB1 ∧ PostQM1060.NSobs μB1 yA yB ∧
    corrB1 0 0 + corrB1 0 1 + corrB1 1 0 - corrB1 1 1 = 4 ∧ (4 : ℝ) > 2 ∧ (4 : ℝ) ^ 2 > 8 ∧
    2 * Real.sqrt 2 < 4 := by
  obtain ⟨h1, h2, h3, h4⟩ := b1_corr
  refine ⟨b1_law, b1_ns, by rw [h1, h2, h3, h4]; norm_num, by norm_num, by norm_num, ?_⟩
  linarith [NLReach1060.three_gt_tsirelson]

/-- ROB fails at this law (T1: ROB would give |S| ≤ 2). -/
theorem b1_not_rob : ¬ PostQM1060.ROB μB1 yA yB := by
  intro hR
  have := PostQM1060.rob_chsh_le_two μB1 yA yB b1_law hR μB1 b1_law qA qB qA_bound qB_bound
  obtain ⟨h1, h2, h3, h4⟩ := b1_corr
  simp only [corrB1] at h1 h2 h3 h4
  rw [h1, h2, h3, h4] at this
  norm_num at this

/-- Signature: admixing the point mass of the first herald-selected state with weight `ε` makes
`B`'s readout value `(0, 1)` at local setting `1` change with `A`'s setting by exactly `ε`. -/
theorem b1_signature (ε : ℝ) :
    PostQM1060.margB (PostQM1060.mix ε μB1 0) yB 0 1 (0, 1) -
      PostQM1060.margB (PostQM1060.mix ε μB1 0) yB 1 1 (0, 1) = ε := by
  obtain ⟨-, -, -, -, -, -, -, -, -, b01, -, b03, -, -, -, -⟩ := b1_table
  rw [(PostQM1060.admixture_sig ε μB1 0 yA yB b1_ns).2 1 (0, 1), b01, b03]
  simp

/-- N1 (i), (ii) at this law: its correlators admit no unit vectors (D1 certificate of G6) and
fail Q2's hypothesis. -/
theorem b1_no_vec {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] :
    ¬ ∃ u₀ u₁ v₀ v₁ : V, ‖u₀‖ = 1 ∧ ‖u₁‖ = 1 ∧ ‖v₀‖ = 1 ∧ ‖v₁‖ = 1 ∧
      ⟪u₀, v₀⟫_ℝ = corrB1 0 0 ∧ ⟪u₀, v₁⟫_ℝ = corrB1 0 1 ∧ ⟪u₁, v₀⟫_ℝ = corrB1 1 0 ∧
      ⟪u₁, v₁⟫_ℝ = corrB1 1 1 := by
  obtain ⟨h1, h2, h3, h4⟩ := b1_corr
  rw [h1, h2, h3, h4]
  exact g6_no_vec

theorem b1_not_q2 : ¬ (corrB1 0 0 + corrB1 0 1) ^ 2 + (corrB1 1 0 - corrB1 1 1) ^ 2 ≤ 4 := by
  obtain ⟨h1, h2, h3, h4⟩ := b1_corr
  rw [h1, h2, h3, h4]
  norm_num

end B1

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
#print axioms PostQMS21060.updT_translate
#print axioms PostQMS21060.b1_table
#print axioms PostQMS21060.b1_law
#print axioms PostQMS21060.b1_ns
#print axioms PostQMS21060.b1_corr
#print axioms PostQMS21060.b1_witness
#print axioms PostQMS21060.b1_not_rob
#print axioms PostQMS21060.b1_signature
#print axioms PostQMS21060.b1_no_vec
#print axioms PostQMS21060.b1_not_q2
