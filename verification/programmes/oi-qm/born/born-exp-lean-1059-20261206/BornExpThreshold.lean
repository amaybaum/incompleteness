/-
Finite-input exponent threshold for linear readouts (#1059).

Setting: a linear map acting on phase-free encoded counting laws `mu ^ (1 / p)`, with
`N * mu` integral, and the power readout `sum_x |(A psi)_x| ^ p`. Every theorem here is a
conditional mathematical statement within this finite model. Its hypotheses H0 (power
readout), H1 (a linear map acts) and H2 (phase-free encoding) fix the form of the
admissibility hypothesis `h`, and H3 (normalization on the counting inputs) is `h` itself.
None of them, nor P6 (some acting map is non-monomial), is adopted as a physical premise.
Excluding linear maps with overlapping column supports (non-monomial maps, for square maps
with nonzero columns) at an exponent is not a derivation of the Born rule or of `p = 2`.

Contents.
* T1, known mathematics (a finite-input form of the even-exponent argument of Aaronson,
  quant-ph/0401062, section 2): `disjoint_of_admissible_face`, `disjointCols_of_admissible`.
  At `p = 2r`, `r >= 2`, `N >= 2r`, admissible columns have disjoint supports.
* T2 (i): `exists_nondisjoint_admissible_N2`, `exists_nondisjoint_admissible_N3`, a real
  non-disjoint witness family at `N = 2, 3` for every `r >= 2`.
* T2 (ii): `disjoint_of_admissible_face_p6_N4`, `disjoint_of_admissible_face_p6_N5`. At
  `p = 6` disjointness is forced already at `N = 4`, so the bound `N >= 2r` of T1 is not sharp
  at `r = 3`.
* T3 (i): `disjoint_of_admissible_points`. Any `2r + 1` pairwise non-proportional real points
  on `s^(2r) + t^(2r) = 1` force disjoint supports, `r >= 2`.
* T3 (ii), well-chosen points: `fewer_points_force_r3`. At `r = 3` five points of the `N = 4`
  grid, fewer than `2r + 1`, force disjoint supports.
* A1: `disjoint_of_admissible_five_points_p6`. At `p = 6` any five pairwise non-proportional
  real points on `s^6 + t^6 = 1` force disjoint supports. The proof combines `faceP3_cs` with
  Newton's inequality for the second derivative of the face polynomial, which has only real
  roots, and Rolle's theorem (`newton_bottom_strict`). `exists_nonforcing_four_points_p6`: the
  four points of the `N = 3` grid do not force.
* B: `disjoint_of_admissible_face_p8_N6`, `disjoint_of_admissible_face_p8_N7`. At `p = 8` the
  face condition forces disjoint supports at `N = 6, 7`, by the same route with the row bound
  `5 p₃² ≤ 8 p₂ p₄` (`faceP4_cs`). `disjoint_of_admissible_face_p8_N4`,
  `disjoint_of_admissible_face_p8_N5`: the cells `N = 4, 5`, by a linear functional on two
  reciprocal pairs of grid roots that is nonnegative on every row (`pairV_nonneg`).
* Controls: `face_norm_left`, `face_norm_right` (K-face), `identity_admissible`,
  `permPhase_face_admissible` (K-mono), `hadamard_face_admissible`, `hadamard_columns_overlap` (K-quad, `p = 2`),
  `stochastic_admissible_p1`, `half_admissible_p1_N4` (K-lin, `p = 1`), `not_forced_p4_N3`
  (K-thresh).
-/
import Mathlib
import OIBridge.C5Discovery

open Polynomial

namespace OIBorn.ExpThreshold

/-- The quadratic `c0 + c1 X + c2 X²`. -/
noncomputable def quad (c0 c1 c2 : ℝ) : ℝ[X] := C c0 + C c1 * X + C c2 * X ^ 2

lemma quad_coeff0 (c0 c1 c2 : ℝ) : (quad c0 c1 c2).coeff 0 = c0 := by
  simp [quad, coeff_X_pow]
lemma quad_coeff1 (c0 c1 c2 : ℝ) : (quad c0 c1 c2).coeff 1 = c1 := by
  simp [quad, coeff_X_pow, coeff_C]
lemma quad_coeff2 (c0 c1 c2 : ℝ) : (quad c0 c1 c2).coeff 2 = c2 := by
  simp [quad, coeff_X_pow]

lemma coeff_mul_zero' (p q : ℝ[X]) : (p * q).coeff 0 = p.coeff 0 * q.coeff 0 := by
  simp [coeff_mul]
lemma coeff_mul_one' (p q : ℝ[X]) :
    (p * q).coeff 1 = p.coeff 0 * q.coeff 1 + p.coeff 1 * q.coeff 0 := by
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => p.coeff i * q.coeff j)]
  simp [Finset.sum_range_succ]
lemma coeff_mul_two' (p q : ℝ[X]) :
    (p * q).coeff 2 = p.coeff 0 * q.coeff 2 + p.coeff 1 * q.coeff 1 + p.coeff 2 * q.coeff 0 := by
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => p.coeff i * q.coeff j)]
  simp [Finset.sum_range_succ]

lemma quad_pow_coeffs (c0 c1 c2 : ℝ) (n : ℕ) :
    ((quad c0 c1 c2) ^ n).coeff 0 = c0 ^ n ∧
    ((quad c0 c1 c2) ^ (n + 1)).coeff 1 = (n + 1) * c0 ^ n * c1 ∧
    2 * ((quad c0 c1 c2) ^ (n + 2)).coeff 2
      = 2 * (n + 2) * c0 ^ (n + 1) * c2 + (n + 2) * (n + 1) * c0 ^ n * c1 ^ 2 := by
  induction n with
  | zero =>
    refine ⟨by simp, by simp [quad_coeff1], ?_⟩
    rw [pow_two, coeff_mul_two', quad_coeff0, quad_coeff1, quad_coeff2]; ring
  | succ n ih =>
    obtain ⟨h0, h1, h2⟩ := ih
    have e0 : ((quad c0 c1 c2) ^ (n + 1)).coeff 0 = c0 ^ (n + 1) := by
      rw [pow_succ, coeff_mul_zero', h0, quad_coeff0, pow_succ]
    have e1 : ((quad c0 c1 c2) ^ (n + 2)).coeff 1 = (n + 2) * c0 ^ (n + 1) * c1 := by
      rw [pow_succ (quad c0 c1 c2) (n + 1), coeff_mul_one', e0, h1, quad_coeff0, quad_coeff1]
      ring
    refine ⟨e0, ?_, ?_⟩
    · push_cast; rw [e1]; ring
    · rw [pow_succ (quad c0 c1 c2) (n + 2), coeff_mul_two', e1, quad_coeff0, quad_coeff1,
        quad_coeff2]
      have e2 : ((quad c0 c1 c2) ^ (n + 2)).coeff 0 = c0 ^ (n + 2) := by
        rw [pow_succ, coeff_mul_zero', e0, quad_coeff0]; ring
      rw [e2]; push_cast
      linear_combination c0 * h2

noncomputable def encW (r N k : ℕ) : ℝ := ((k : ℝ) / N) ^ ((1 : ℝ) / (2 * r))

lemma encW_nonneg (r N k : ℕ) : 0 ≤ encW r N k := by
  unfold encW; positivity

lemma encW_pow (r N k : ℕ) (hr : r ≠ 0) : encW r N k ^ (2 * r) = (k : ℝ) / N := by
  unfold encW
  have h : (1 : ℝ) / (2 * r) = (((2 * r : ℕ) : ℝ))⁻¹ := by push_cast; ring
  rw [h, Real.rpow_inv_natCast_pow (by positivity) (by omega)]

lemma encW_pos (r N k : ℕ) (hr : r ≠ 0) (hk : 0 < k) (hN : 0 < N) : 0 < encW r N k := by
  rcases (encW_nonneg r N k).lt_or_eq with h | h
  · exact h
  · have := encW_pow r N k hr
    rw [← h, zero_pow (by omega)] at this
    have : (0 : ℝ) < (k : ℝ) / N := by positivity
    linarith

lemma encW_zero (r N : ℕ) (hr : r ≠ 0) : encW r N 0 = 0 := by
  unfold encW
  rw [Nat.cast_zero, zero_div, Real.zero_rpow]
  have : (0 : ℝ) < 2 * r := by have : (1 : ℝ) ≤ r := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hr
                               linarith
  positivity

lemma encW_self (r N : ℕ) (hN : N ≠ 0) : encW r N N = 1 := by
  unfold encW
  rw [div_self (by exact_mod_cast hN), Real.one_rpow]

/-- K-face: the `k = N` input is the normalization of the first column. -/
lemma face_norm_left {m : ℕ} (r N : ℕ) (hr : r ≠ 0) (hN : N ≠ 0) (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ N →
      ∑ i, ‖((encW r N k : ℝ) : ℂ) * a i + ((encW r N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) :
    ∑ i, ‖a i‖ ^ (2 * r) = 1 := by
  have h1 := h N le_rfl
  rw [Nat.sub_self, encW_self r N hN, encW_zero r N hr] at h1
  simpa using h1

/-- K-face: the `k = 0` input is the normalization of the second column. -/
lemma face_norm_right {m : ℕ} (r N : ℕ) (hr : r ≠ 0) (hN : N ≠ 0) (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ N →
      ∑ i, ‖((encW r N k : ℝ) : ℂ) * a i + ((encW r N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) :
    ∑ i, ‖b i‖ ^ (2 * r) = 1 := by
  have h1 := h 0 (Nat.zero_le _)
  rw [Nat.sub_zero, encW_self r N hN, encW_zero r N hr] at h1
  simpa using h1


lemma norm_sq_comb (s t : ℝ) (a b : ℂ) :
    ‖(s : ℂ) * a + (t : ℂ) * b‖ ^ 2
      = s ^ 2 * ‖a‖ ^ 2 + 2 * s * t * (a * (starRingEnd ℂ) b).re + t ^ 2 * ‖b‖ ^ 2 := by
  rw [Complex.sq_norm, Complex.normSq_add, Complex.sq_norm, Complex.sq_norm,
    Complex.normSq_mul, Complex.normSq_mul, Complex.normSq_ofReal, Complex.normSq_ofReal]
  simp only [map_mul, Complex.conj_ofReal]
  have : ((s : ℂ) * a * ((t : ℂ) * (starRingEnd ℂ) b)).re
      = s * t * (a * (starRingEnd ℂ) b).re := by
    rw [show (s : ℂ) * a * ((t : ℂ) * (starRingEnd ℂ) b)
        = ((s * t : ℝ) : ℂ) * (a * (starRingEnd ℂ) b) by push_cast; ring, Complex.re_ofReal_mul]
  rw [this]; ring

lemma natDegree_quad_le (c0 c1 c2 : ℝ) : (quad c0 c1 c2).natDegree ≤ 2 := by
  unfold quad; compute_degree!

lemma quad_eval (c0 c1 c2 x : ℝ) : (quad c0 c1 c2).eval x = c0 + c1 * x + c2 * x ^ 2 := by
  simp [quad]

/-- T1, face form. -/
theorem disjoint_of_admissible_face {m : ℕ} (r N : ℕ) (hr : 2 ≤ r) (hN : 2 * r ≤ N)
    (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ N →
      ∑ i, ‖((encW r N k : ℝ) : ℂ) * a i + ((encW r N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  have hr0 : r ≠ 0 := by omega
  have hNpos : 0 < N := by omega
  have hNR : (0 : ℝ) < N := by exact_mod_cast hNpos
  set α : Fin m → ℝ := fun i => ‖a i‖ ^ 2
  set β : Fin m → ℝ := fun i => (a i * (starRingEnd ℂ) (b i)).re
  set γ : Fin m → ℝ := fun i => ‖b i‖ ^ 2
  set P : ℝ[X] := (∑ i, (quad (γ i) (2 * β i) (α i)) ^ r) - X ^ (2 * r) - 1 with hP
  -- the k = N input: column normalization of a
  have hNorm : ∑ i, α i ^ r = 1 := by
    simpa [α, pow_mul] using face_norm_left r N hr0 hNpos.ne' a b h
  -- degree bound
  have hdeg : P.natDegree ≤ 2 * r - 1 := by
    rw [natDegree_le_iff_coeff_eq_zero]
    intro M hM
    have hq : ∀ i, ((quad (γ i) (2 * β i) (α i)) ^ r).natDegree ≤ 2 * r := fun i =>
      (natDegree_pow_le).trans (by
        have := natDegree_quad_le (γ i) (2 * β i) (α i); nlinarith)
    rcases (show M = 2 * r ∨ 2 * r < M by omega) with hM' | hM'
    · subst hM'
      have hc : ∀ i, ((quad (γ i) (2 * β i) (α i)) ^ r).coeff (2 * r) = α i ^ r := by
        intro i
        rw [show 2 * r = r * 2 by ring, coeff_pow_of_natDegree_le (natDegree_quad_le _ _ _),
          quad_coeff2]
      simp only [hP, coeff_sub, finsetSum_coeff, hc, coeff_X_pow, if_true, coeff_one]
      rw [hNorm]; simp; omega
    · have hc : ∀ i, ((quad (γ i) (2 * β i) (α i)) ^ r).coeff M = 0 := fun i =>
        coeff_eq_zero_of_natDegree_lt ((hq i).trans_lt hM')
      simp only [hP, coeff_sub, finsetSum_coeff, hc, coeff_X_pow, coeff_one]
      rw [if_neg (by omega), if_neg (by omega)]; simp
  -- roots
  let x : Fin N → ℝ := fun k => encW r N k / encW r N (N - k)
  have htpos : ∀ k : Fin N, 0 < encW r N (N - k) := fun k =>
    encW_pos r N _ hr0 (by omega) hNpos
  have hxpow : ∀ k : Fin N, x k ^ (2 * r) = (k : ℝ) / ((N - k : ℕ) : ℝ) := by
    intro k
    simp only [x, div_pow, encW_pow r N _ hr0]
    have : (0 : ℝ) < ((N - k : ℕ) : ℝ) := by exact_mod_cast (show 0 < N - k by omega)
    field_simp
  have hinj : Function.Injective x := by
    intro j k hjk
    have h1 := hxpow j
    rw [hjk, hxpow k] at h1
    have hj : (0 : ℝ) < ((N - j : ℕ) : ℝ) := by exact_mod_cast (show 0 < N - (j : ℕ) by omega)
    have hk : (0 : ℝ) < ((N - k : ℕ) : ℝ) := by exact_mod_cast (show 0 < N - (k : ℕ) by omega)
    rw [div_eq_div_iff hk.ne' hj.ne'] at h1
    rw [Nat.cast_sub (by omega : (j : ℕ) ≤ N), Nat.cast_sub (by omega : (k : ℕ) ≤ N)] at h1
    have : ((k : ℕ) : ℝ) = (j : ℕ) := by nlinarith
    exact Fin.ext (by exact_mod_cast this.symm)
  have hroot : ∀ k : Fin N, P.eval (x k) = 0 := by
    intro k
    have hk := h k (by omega)
    set s := encW r N k
    set t := encW r N (N - k)
    have ht : 0 < t := htpos k
    have hsx : s = x k * t := by
      show s = s / t * t
      field_simp
    have hterm : ∀ i, ‖(s : ℂ) * a i + (t : ℂ) * b i‖ ^ (2 * r)
        = t ^ (2 * r) * (γ i + 2 * β i * x k + α i * x k ^ 2) ^ r := by
      intro i
      rw [pow_mul, norm_sq_comb, hsx]
      rw [show t ^ (2 * r) * (γ i + 2 * β i * x k + α i * x k ^ 2) ^ r
          = (t ^ 2 * (γ i + 2 * β i * x k + α i * x k ^ 2)) ^ r by rw [mul_pow, pow_mul]]
      congr 1; simp only [α, β, γ]; ring
    simp only [hterm] at hk
    rw [← Finset.mul_sum] at hk
    have hs2 : s ^ (2 * r) + t ^ (2 * r) = 1 := by
      simp only [s, t, encW_pow r N _ hr0]
      rw [Nat.cast_sub (by omega : (k : ℕ) ≤ N)]; field_simp; ring
    have hxs : x k ^ (2 * r) * t ^ (2 * r) = s ^ (2 * r) := by rw [hsx, mul_pow]
    have htp : 0 < t ^ (2 * r) := by positivity
    simp only [hP, eval_sub, eval_finsetSum, eval_pow, quad_eval, eval_X, eval_one]
    have : t ^ (2 * r) * ((∑ i, (γ i + 2 * β i * x k + α i * x k ^ 2) ^ r)
        - x k ^ (2 * r) - 1) = 0 := by nlinarith
    rcases mul_eq_zero.1 this with h0 | h0
    · exact absurd h0 htp.ne'
    · exact h0
  have hP0 : P = 0 := eq_zero_of_natDegree_lt_card_of_eval_eq_zero P hinj hroot
    (by simp; omega)
  -- the t² coefficient
  obtain ⟨n, rfl⟩ : ∃ n, r = n + 2 := ⟨r - 2, by omega⟩
  have hc2 : ∀ i, 2 * ((quad (γ i) (2 * β i) (α i)) ^ (n + 2)).coeff 2
      = 2 * (n + 2) * γ i ^ (n + 1) * α i + (n + 2) * (n + 1) * γ i ^ n * (2 * β i) ^ 2 :=
    fun i => (quad_pow_coeffs _ _ _ n).2.2
  have hsum : ∑ i, 2 * ((quad (γ i) (2 * β i) (α i)) ^ (n + 2)).coeff 2 = 0 := by
    have := congrArg (fun p : ℝ[X] => 2 * p.coeff 2) hP0
    simp only [hP, coeff_sub, finsetSum_coeff, coeff_X_pow, coeff_one, coeff_zero] at this
    rw [← Finset.mul_sum]; simpa using this
  have hnn : ∀ i ∈ (Finset.univ : Finset (Fin m)),
      0 ≤ 2 * ((quad (γ i) (2 * β i) (α i)) ^ (n + 2)).coeff 2 := by
    intro i _; rw [hc2]
    have : 0 ≤ γ i := by positivity
    have : 0 ≤ α i := by positivity
    positivity
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 hsum
  intro i
  have hi := hz i (Finset.mem_univ _)
  rw [hc2] at hi
  have hg : 0 ≤ γ i := by positivity
  have ha : 0 ≤ α i := by positivity
  have h1 : 0 ≤ 2 * (n + 2 : ℝ) * γ i ^ (n + 1) * α i := by positivity
  have h2 : 0 ≤ (n + 2 : ℝ) * (n + 1) * γ i ^ n * (2 * β i) ^ 2 := by positivity
  have h3 : γ i ^ (n + 1) * α i = 0 := by
    have : 2 * (n + 2 : ℝ) * γ i ^ (n + 1) * α i = 0 := by linarith
    have hpos : (0 : ℝ) < 2 * (n + 2) := by positivity
    nlinarith [mul_pos hpos hpos]
  rcases mul_eq_zero.1 h3 with h4 | h4
  · right; have := pow_eq_zero_iff (n := n + 1) (by omega) |>.1 h4
    simpa [γ] using this
  · left; simpa [α] using h4

/-- T1, matrix form. -/
theorem disjointCols_of_admissible {m n : ℕ} (r N : ℕ) (hr : 2 ≤ r) (hN : 2 * r ≤ N)
    (A : Matrix (Fin m) (Fin n) ℂ)
    (h : ∀ μ : Fin n → ℕ, ∑ j, μ j = N →
      ∑ i, ‖∑ j, A i j * (((μ j : ℝ) / N) ^ ((1 : ℝ) / (2 * r)) : ℝ)‖ ^ (2 * r) = 1) :
    ∀ i j j', j ≠ j' → A i j = 0 ∨ A i j' = 0 := by
  intro i j j' hjj'
  have hr0 : (1 : ℝ) / (2 * r) ≠ 0 := by
    have : (2 : ℝ) ≤ r := by exact_mod_cast hr
    have : (0 : ℝ) < 2 * r := by linarith
    positivity
  refine disjoint_of_admissible_face r N hr hN (fun i => A i j) (fun i => A i j') ?_ i
  intro k hk
  let μ : Fin n → ℕ := fun l => if l = j then k else if l = j' then N - k else 0
  have hμ : ∑ l, μ l = N := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j),
      ← Finset.add_sum_erase _ _ (Finset.mem_erase.2 ⟨hjj'.symm, Finset.mem_univ j'⟩)]
    rw [Finset.sum_eq_zero (fun l hl => by
      simp only [Finset.mem_erase] at hl
      simp only [μ, if_neg hl.1, if_neg hl.2.1])]
    simp [μ, hjj'.symm]; omega
  have := h μ hμ
  convert this using 2 with i' _
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j),
    ← Finset.add_sum_erase _ _ (Finset.mem_erase.2 ⟨hjj'.symm, Finset.mem_univ j'⟩)]
  rw [Finset.sum_eq_zero (fun l hl => by
    simp only [Finset.mem_erase] at hl
    simp only [μ, if_neg hl.1, if_neg hl.2.1, Nat.cast_zero, zero_div, Real.zero_rpow hr0,
      Complex.ofReal_zero, mul_zero])]
  simp only [μ, if_pos rfl, if_neg hjj'.symm, ite_true, add_zero, encW]
  ring

/-! ### T2 (i): the closed-form witness family `A_r`. -/

/-- First column `(x, y)` of `A_r`, with `x ^ (2r) = Y`, `y ^ (2r) = 1 - Y`. -/
noncomputable def wa (r : ℕ) (Y : ℝ) : Fin 2 → ℂ :=
  ![((Y ^ ((1 : ℝ) / (2 * r)) : ℝ) : ℂ), (((1 - Y) ^ ((1 : ℝ) / (2 * r)) : ℝ) : ℂ)]

/-- Second column `(x, -y)` of `A_r`. -/
noncomputable def wb (r : ℕ) (Y : ℝ) : Fin 2 → ℂ :=
  ![((Y ^ ((1 : ℝ) / (2 * r)) : ℝ) : ℂ), -(((1 - Y) ^ ((1 : ℝ) / (2 * r)) : ℝ) : ℂ)]

lemma root_pow (r : ℕ) (hr : r ≠ 0) {Y : ℝ} (hX : 0 ≤ Y) :
    (Y ^ ((1 : ℝ) / (2 * r))) ^ (2 * r) = Y := by
  have h : (1 : ℝ) / (2 * r) = (((2 * r : ℕ) : ℝ))⁻¹ := by push_cast; ring
  rw [h, Real.rpow_inv_natCast_pow hX (by omega)]

lemma norm_real_evenpow (r : ℕ) (u : ℝ) : ‖(u : ℂ)‖ ^ (2 * r) = u ^ (2 * r) := by
  rw [Complex.norm_real, Real.norm_eq_abs, pow_abs,
    abs_of_nonneg (Even.pow_nonneg (even_two_mul r) u)]

/-- The readout of `A_r` on the face input `(s, t)`. -/
lemma witness_readout (r : ℕ) (hr : r ≠ 0) {Y : ℝ} (hX0 : 0 ≤ Y) (hX1 : Y ≤ 1) (s t : ℝ) :
    ∑ i, ‖(s : ℂ) * wa r Y i + (t : ℂ) * wb r Y i‖ ^ (2 * r)
      = (s + t) ^ (2 * r) * Y + (s - t) ^ (2 * r) * (1 - Y) := by
  rw [Fin.sum_univ_two]
  simp only [wa, wb, Matrix.cons_val_zero, Matrix.cons_val_one]
  have e1 : (s : ℂ) * ((Y ^ ((1 : ℝ) / (2 * r)) : ℝ) : ℂ) + (t : ℂ) * ((Y ^ ((1 : ℝ) / (2 * r)) : ℝ) : ℂ)
      = (((s + t) * Y ^ ((1 : ℝ) / (2 * r)) : ℝ) : ℂ) := by push_cast; ring
  have e2 : (s : ℂ) * (((1 - Y) ^ ((1 : ℝ) / (2 * r)) : ℝ) : ℂ)
        + (t : ℂ) * -(((1 - Y) ^ ((1 : ℝ) / (2 * r)) : ℝ) : ℂ)
      = (((s - t) * (1 - Y) ^ ((1 : ℝ) / (2 * r)) : ℝ) : ℂ) := by push_cast; ring
  rw [e1, e2, norm_real_evenpow, norm_real_evenpow, mul_pow, mul_pow,
    root_pow r hr hX0, root_pow r hr (by linarith)]

lemma wa_wb_nondisjoint (r : ℕ) {Y : ℝ} (hX : 0 < Y) :
    ∃ i, wa r Y i ≠ 0 ∧ wb r Y i ≠ 0 := by
  refine ⟨0, ?_, ?_⟩ <;>
  · simp only [wa, wb, Matrix.cons_val_zero, ne_eq, Complex.ofReal_eq_zero]
    exact (Real.rpow_pos_of_pos hX _).ne'

/-- T2 (i), N = 2: a non-disjoint `(2r, 2)`-admissible pair, every `r ≥ 2`. -/
theorem exists_nondisjoint_admissible_N2 (r : ℕ) (hr : 2 ≤ r) :
    ∃ a b : Fin 2 → ℂ, (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧
      ∀ k : ℕ, k ≤ 2 →
        ∑ i, ‖((encW r 2 k : ℝ) : ℂ) * a i + ((encW r 2 (2 - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1 := by
  have hr0 : r ≠ 0 := by omega
  have hp : (2 : ℝ) ≤ 2 ^ (2 * r) := by
    have : (2 : ℝ) ^ 1 ≤ 2 ^ (2 * r) := pow_le_pow_right₀ (by norm_num) (by omega)
    simpa using this
  set Y : ℝ := 2 / 2 ^ (2 * r)
  have hX0 : 0 < Y := by positivity
  have hX1 : Y ≤ 1 := by rw [div_le_one (by positivity)]; exact hp
  refine ⟨wa r Y, wb r Y, wa_wb_nondisjoint r hX0, ?_⟩
  intro k hk
  rw [witness_readout r hr0 hX0.le hX1]
  interval_cases k
  · rw [Nat.sub_zero, encW_zero r 2 hr0, encW_self r 2 (by norm_num), zero_add, zero_sub,
      Even.neg_pow (even_two_mul r), one_pow]; ring
  · have hs : encW r 2 1 ^ (2 * r) = 1 / 2 := by rw [encW_pow r 2 1 hr0]; norm_num
    rw [show 2 - 1 = 1 by rfl, sub_self, zero_pow (by omega), zero_mul, add_zero,
      show encW r 2 1 + encW r 2 1 = 2 * encW r 2 1 by ring, mul_pow, hs]
    simp only [Y]; field_simp
  · rw [Nat.sub_self, encW_zero r 2 hr0, encW_self r 2 (by norm_num), add_zero, sub_zero,
      one_pow]; ring

/-- T2 (i), N = 3: a non-disjoint `(2r, 3)`-admissible pair, every `r ≥ 2`. -/
theorem exists_nondisjoint_admissible_N3 (r : ℕ) (hr : 2 ≤ r) :
    ∃ a b : Fin 2 → ℂ, (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧
      ∀ k : ℕ, k ≤ 3 →
        ∑ i, ‖((encW r 3 k : ℝ) : ℂ) * a i + ((encW r 3 (3 - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1 := by
  have hr0 : r ≠ 0 := by omega
  set s := encW r 3 1
  set t := encW r 3 2
  have hs0 : 0 < s := encW_pos r 3 1 hr0 (by norm_num) (by norm_num)
  have ht0 : 0 < t := encW_pos r 3 2 hr0 (by norm_num) (by norm_num)
  have hs2 : s ^ (2 * r) = 1 / 3 := by rw [encW_pow r 3 1 hr0]; norm_num
  have ht2 : t ^ (2 * r) = 2 / 3 := by rw [encW_pow r 3 2 hr0]; norm_num
  have hn : 2 * r ≠ 0 := by omega
  have hs1 : s < 1 := by
    by_contra hc; push Not at hc
    have := one_le_pow₀ (n := 2 * r) hc; rw [hs2] at this; norm_num at this
  have ht1 : t < 1 := by
    by_contra hc; push Not at hc
    have := one_le_pow₀ (n := 2 * r) hc; rw [ht2] at this; norm_num at this
  -- (s - t)^(2r) < 1 and (s + t)^(2r) ≥ 1
  have hd : (s - t) ^ (2 * r) < 1 := by
    rw [pow_mul]
    apply pow_lt_one₀ (by positivity) _ (by omega)
    nlinarith
  have hsum : 1 ≤ (s + t) ^ (2 * r) := by
    have := pow_add_pow_le hs0.le ht0.le hn
    rw [hs2, ht2] at this; linarith
  have hD : 0 < (s + t) ^ (2 * r) - (s - t) ^ (2 * r) := by linarith
  set Y : ℝ := (1 - (s - t) ^ (2 * r)) / ((s + t) ^ (2 * r) - (s - t) ^ (2 * r))
  have hX0 : 0 < Y := div_pos (by linarith) hD
  have hX1 : Y ≤ 1 := by rw [div_le_one hD]; linarith
  have key : (s + t) ^ (2 * r) * Y + (s - t) ^ (2 * r) * (1 - Y) = 1 := by
    simp only [Y]; field_simp; ring
  refine ⟨wa r Y, wb r Y, wa_wb_nondisjoint r hX0, ?_⟩
  intro k hk
  rw [witness_readout r hr0 hX0.le hX1]
  have z : (1 : ℝ) / (2 * r) ≠ 0 := by positivity
  interval_cases k
  · rw [Nat.sub_zero, encW_zero r 3 hr0, encW_self r 3 (by norm_num), zero_add, zero_sub,
      Even.neg_pow (even_two_mul r), one_pow]; ring
  · exact key
  · show (t + s) ^ (2 * r) * Y + (t - s) ^ (2 * r) * (1 - Y) = 1
    rw [add_comm t s, show t - s = -(s - t) by ring, Even.neg_pow (even_two_mul r)]
    exact key
  · rw [Nat.sub_self, encW_zero r 3 hr0, encW_self r 3 (by norm_num), add_zero, sub_zero,
      one_pow]; ring


/-! ### Shared face machinery -/

noncomputable def faceP {m : ℕ} (r : ℕ) (a b : Fin m → ℂ) : ℝ[X] :=
  (∑ i, (quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)) ^ r)
    - X ^ (2 * r) - 1

noncomputable def faceX (r N k : ℕ) : ℝ := encW r N k / encW r N (N - k)

section face
variable {m : ℕ} (r N : ℕ) (a b : Fin m → ℂ)

lemma faceP_natDegree (hr : r ≠ 0) (hN : 0 < N)
    (h : ∀ k : ℕ, k ≤ N →
      ∑ i, ‖((encW r N k : ℝ) : ℂ) * a i + ((encW r N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) :
    (faceP r a b).natDegree ≤ 2 * r - 1 := by
  have hNorm : ∑ i, (‖a i‖ ^ 2) ^ r = 1 := by
    simpa [pow_mul] using face_norm_left r N hr hN.ne' a b h
  rw [natDegree_le_iff_coeff_eq_zero]
  intro M hM
  have hq : ∀ i, ((quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)) ^ r).natDegree
      ≤ 2 * r := fun i => (natDegree_pow_le).trans (by
        have := natDegree_quad_le (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)
        nlinarith)
  rcases (show M = 2 * r ∨ 2 * r < M by omega) with hM' | hM'
  · subst hM'
    have hc : ∀ i, ((quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)) ^ r).coeff
        (2 * r) = (‖a i‖ ^ 2) ^ r := by
      intro i
      rw [show 2 * r = r * 2 by ring, coeff_pow_of_natDegree_le (natDegree_quad_le _ _ _),
        quad_coeff2]
    simp only [faceP, coeff_sub, finsetSum_coeff, hc, coeff_X_pow, if_true, coeff_one]
    rw [hNorm]; simp; omega
  · have hc : ∀ i, ((quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)) ^ r).coeff
        M = 0 := fun i => coeff_eq_zero_of_natDegree_lt ((hq i).trans_lt hM')
    simp only [faceP, coeff_sub, finsetSum_coeff, hc, coeff_X_pow, coeff_one]
    rw [if_neg (by omega), if_neg (by omega)]; simp

lemma faceP_root (hr : r ≠ 0) (hN : 0 < N)
    (h : ∀ k : ℕ, k ≤ N →
      ∑ i, ‖((encW r N k : ℝ) : ℂ) * a i + ((encW r N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1)
    (k : ℕ) (hkN : k < N) : (faceP r a b).eval (faceX r N k) = 0 := by
  have hk := h k hkN.le
  set s := encW r N k
  set t := encW r N (N - k)
  have ht : 0 < t := encW_pos r N _ hr (by omega) hN
  set x := faceX r N k
  have hsx : s = x * t := by
    show s = s / t * t
    field_simp
  have hterm : ∀ i, ‖(s : ℂ) * a i + (t : ℂ) * b i‖ ^ (2 * r)
      = t ^ (2 * r) * (‖b i‖ ^ 2 + 2 * (a i * (starRingEnd ℂ) (b i)).re * x + ‖a i‖ ^ 2 * x ^ 2) ^ r := by
    intro i
    rw [pow_mul, norm_sq_comb, hsx]
    rw [show t ^ (2 * r) * (‖b i‖ ^ 2 + 2 * (a i * (starRingEnd ℂ) (b i)).re * x + ‖a i‖ ^ 2 * x ^ 2) ^ r
        = (t ^ 2 * (‖b i‖ ^ 2 + 2 * (a i * (starRingEnd ℂ) (b i)).re * x + ‖a i‖ ^ 2 * x ^ 2)) ^ r
        by rw [mul_pow, pow_mul]]
    congr 1; ring
  simp only [hterm] at hk
  rw [← Finset.mul_sum] at hk
  have hs2 : s ^ (2 * r) + t ^ (2 * r) = 1 := by
    simp only [s, t, encW_pow r N _ hr]
    rw [Nat.cast_sub hkN.le]; field_simp; ring
  have hxs : x ^ (2 * r) * t ^ (2 * r) = s ^ (2 * r) := by rw [hsx, mul_pow]
  have htp : 0 < t ^ (2 * r) := by positivity
  simp only [faceP, eval_sub, eval_finsetSum, eval_pow, quad_eval, eval_X, eval_one]
  have : t ^ (2 * r) * ((∑ i, (‖b i‖ ^ 2 + 2 * (a i * (starRingEnd ℂ) (b i)).re * x
      + ‖a i‖ ^ 2 * x ^ 2) ^ r) - x ^ (2 * r) - 1) = 0 := by nlinarith
  rcases mul_eq_zero.1 this with h0 | h0
  · exact absurd h0 htp.ne'
  · exact h0

lemma faceX_pow (hr : r ≠ 0) (k : ℕ) (hk : k < N) :
    faceX r N k ^ (2 * r) = (k : ℝ) / ((N - k : ℕ) : ℝ) := by
  unfold faceX
  rw [div_pow, encW_pow r N _ hr, encW_pow r N _ hr]
  have : (0 : ℝ) < ((N - k : ℕ) : ℝ) := by exact_mod_cast (show 0 < N - k by omega)
  have hN : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  field_simp

lemma faceX_inj (hr : r ≠ 0) (j k : ℕ) (hj : j < N) (hk : k < N)
    (hjk : faceX r N j = faceX r N k) : j = k := by
  have h1 := faceX_pow r N hr j hj
  rw [hjk, faceX_pow r N hr k hk] at h1
  have hj' : (0 : ℝ) < ((N - j : ℕ) : ℝ) := by exact_mod_cast (show 0 < N - j by omega)
  have hk' : (0 : ℝ) < ((N - k : ℕ) : ℝ) := by exact_mod_cast (show 0 < N - k by omega)
  rw [div_eq_div_iff hk'.ne' hj'.ne', Nat.cast_sub hj.le, Nat.cast_sub hk.le] at h1
  have hN : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have : (k : ℝ) = j := by nlinarith
  exact_mod_cast this.symm

lemma faceX_zero (hr : r ≠ 0) : faceX r N 0 = 0 := by
  simp [faceX, encW_zero r N hr]

lemma faceX_pos (hr : r ≠ 0) (k : ℕ) (hk0 : 0 < k) (hk : k < N) : 0 < faceX r N k :=
  div_pos (encW_pos r N k hr hk0 (by omega)) (encW_pos r N _ hr (by omega) (by omega))

lemma faceX_mul_symm (hr : r ≠ 0) (k : ℕ) (hk0 : 0 < k) (hk : k < N) :
    faceX r N k * faceX r N (N - k) = 1 := by
  unfold faceX
  rw [Nat.sub_sub_self hk.le]
  have h1 := encW_pos r N k hr hk0 (by omega)
  have h2 := encW_pos r N (N - k) hr (by omega) (by omega)
  field_simp

end face

/-! ### The cube rows (p = 6) -/

lemma quad_cube (c0 c1 c2 : ℝ) : quad c0 c1 c2 ^ 3
    = C (c0 ^ 3) + C (3 * c0 ^ 2 * c1) * X + C (3 * c0 ^ 2 * c2 + 3 * c0 * c1 ^ 2) * X ^ 2
      + C (c1 ^ 3 + 6 * c0 * c1 * c2) * X ^ 3 + C (3 * c0 * c2 ^ 2 + 3 * c1 ^ 2 * c2) * X ^ 4
      + C (3 * c1 * c2 ^ 2) * X ^ 5 + C (c2 ^ 3) * X ^ 6 := by
  unfold quad
  simp only [C_add, C_mul, C_pow, map_ofNat]
  ring

lemma faceP3_coeff {m : ℕ} (a b : Fin m → ℂ) (j : ℕ) (hj2 : 2 ≤ j) (hj4 : j ≤ 4) :
    (faceP 3 a b).coeff j = ∑ i, ((quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re)
      (‖a i‖ ^ 2)) ^ 3).coeff j := by
  simp only [faceP, coeff_sub, finsetSum_coeff, coeff_X_pow, coeff_one]
  rw [if_neg (by omega), if_neg (by omega)]; simp

lemma cube_coeff2 (c0 c1 c2 : ℝ) : (quad c0 c1 c2 ^ 3).coeff 2 = 3 * c0 ^ 2 * c2 + 3 * c0 * c1 ^ 2 := by
  rw [quad_cube]
  simp only [coeff_add, coeff_C_mul_X_pow, coeff_C, coeff_C_mul_X]; norm_num
lemma cube_coeff3 (c0 c1 c2 : ℝ) : (quad c0 c1 c2 ^ 3).coeff 3 = c1 ^ 3 + 6 * c0 * c1 * c2 := by
  rw [quad_cube]
  simp only [coeff_add, coeff_C_mul_X_pow, coeff_C, coeff_C_mul_X]; norm_num
lemma cube_coeff4 (c0 c1 c2 : ℝ) : (quad c0 c1 c2 ^ 3).coeff 4 = 3 * c0 * c2 ^ 2 + 3 * c1 ^ 2 * c2 := by
  rw [quad_cube]
  simp only [coeff_add, coeff_C_mul_X_pow, coeff_C, coeff_C_mul_X]; norm_num

/-- Per-row Cauchy–Schwarz: for `β² ≤ αγ`, the quadratic `16 X t² − 18 Y t + 9 Z` built from the
middle coefficients of `(γ + 2βx + αx²)³` is nonnegative. -/
lemma row_quadratic_nonneg (α β γ t : ℝ) (hα : 0 ≤ α) (hγ : 0 ≤ γ) (hβ : β ^ 2 ≤ α * γ) :
    0 ≤ 16 * (3 * γ * α ^ 2 + 3 * (2 * β) ^ 2 * α) * t ^ 2
      - 18 * ((2 * β) ^ 3 + 6 * γ * (2 * β) * α) * t
      + 9 * (3 * γ ^ 2 * α + 3 * γ * (2 * β) ^ 2) := by
  set Xr := 3 * γ * α ^ 2 + 3 * (2 * β) ^ 2 * α
  set Yr := (2 * β) ^ 3 + 6 * γ * (2 * β) * α
  set Zr := 3 * γ ^ 2 * α + 3 * γ * (2 * β) ^ 2
  have hXZ : 16 * Xr * Zr - 9 * Yr ^ 2 = 144 * (α * γ - β ^ 2) * (α ^ 2 * γ ^ 2 + 4 * β ^ 4) := by
    simp only [Xr, Yr, Zr]; ring
  have hXZ0 : 0 ≤ 16 * Xr * Zr - 9 * Yr ^ 2 := by
    rw [hXZ]; have : 0 ≤ α * γ - β ^ 2 := by linarith
    positivity
  have hZ : 0 ≤ Zr := by simp only [Zr]; positivity
  have hX : 0 ≤ Xr := by simp only [Xr]; positivity
  rcases hX.lt_or_eq with hXp | hX0
  · have key : 16 * Xr * (16 * Xr * t ^ 2 - 18 * Yr * t + 9 * Zr)
        = (16 * Xr * t - 9 * Yr) ^ 2 + 9 * (16 * Xr * Zr - 9 * Yr ^ 2) := by ring
    have : 0 ≤ 16 * Xr * (16 * Xr * t ^ 2 - 18 * Yr * t + 9 * Zr) := by rw [key]; positivity
    have h16 : 0 < 16 * Xr := by linarith
    nlinarith [this, h16]
  · have hY : Yr = 0 := by
      have : 9 * Yr ^ 2 ≤ 0 := by nlinarith
      nlinarith [sq_nonneg Yr]
    rw [hY, ← hX0]; linarith

lemma re_sq_le {a b : ℂ} : ((a * (starRingEnd ℂ) b).re) ^ 2 ≤ ‖a‖ ^ 2 * ‖b‖ ^ 2 := by
  have h := Complex.abs_re_le_norm (a * (starRingEnd ℂ) b)
  rw [norm_mul, Complex.norm_conj] at h
  have h0 : 0 ≤ ‖a‖ * ‖b‖ := by positivity
  calc ((a * (starRingEnd ℂ) b).re) ^ 2 = |(a * (starRingEnd ℂ) b).re| ^ 2 := (sq_abs _).symm
    _ ≤ (‖a‖ * ‖b‖) ^ 2 := pow_le_pow_left₀ (abs_nonneg _) h 2
    _ = ‖a‖ ^ 2 * ‖b‖ ^ 2 := by ring

/-- Summed form: `9 p₃² ≤ 16 p₄ p₂` for the middle coefficients of `faceP 3`, with `p₄, p₂ ≥ 0`. -/
lemma faceP3_cs {m : ℕ} (a b : Fin m → ℂ) :
    9 * ((faceP 3 a b).coeff 3) ^ 2 ≤ 16 * (faceP 3 a b).coeff 4 * (faceP 3 a b).coeff 2 ∧
    0 ≤ (faceP 3 a b).coeff 4 ∧ 0 ≤ (faceP 3 a b).coeff 2 := by
  rw [faceP3_coeff a b 2 le_rfl (by norm_num), faceP3_coeff a b 3 (by norm_num) (by norm_num),
    faceP3_coeff a b 4 (by norm_num) le_rfl]
  simp only [cube_coeff2, cube_coeff3, cube_coeff4]
  set α : Fin m → ℝ := fun i => ‖a i‖ ^ 2
  set β : Fin m → ℝ := fun i => (a i * (starRingEnd ℂ) (b i)).re
  set γ : Fin m → ℝ := fun i => ‖b i‖ ^ 2
  have hrow : ∀ i t, 0 ≤ 16 * (3 * γ i * α i ^ 2 + 3 * (2 * β i) ^ 2 * α i) * t ^ 2
      - 18 * ((2 * β i) ^ 3 + 6 * γ i * (2 * β i) * α i) * t
      + 9 * (3 * γ i ^ 2 * α i + 3 * γ i * (2 * β i) ^ 2) := fun i t =>
    row_quadratic_nonneg _ _ _ t (by positivity) (by positivity) re_sq_le
  set A := ∑ i, (3 * γ i * α i ^ 2 + 3 * (2 * β i) ^ 2 * α i)
  set B := ∑ i, ((2 * β i) ^ 3 + 6 * γ i * (2 * β i) * α i)
  set Cc := ∑ i, (3 * γ i ^ 2 * α i + 3 * γ i * (2 * β i) ^ 2)
  have hsum : ∀ t, 0 ≤ (16 * A) * (t * t) + (-18 * B) * t + 9 * Cc := by
    intro t
    simp only [A, B, Cc, Finset.mul_sum, Finset.sum_mul]
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_nonneg (fun i _ => ?_)
    have := hrow i t
    ring_nf at this ⊢; linarith
  have hd := discrim_le_zero hsum
  unfold discrim at hd
  have hA : 0 ≤ A := Finset.sum_nonneg (fun i _ => by positivity)
  have hC : 0 ≤ Cc := Finset.sum_nonneg (fun i _ => by positivity)
  refine ⟨?_, ?_, ?_⟩
  · show 9 * (∑ i, ((2 * β i) ^ 3 + 6 * γ i * (2 * β i) * α i)) ^ 2
      ≤ 16 * (∑ i, (3 * γ i * (α i) ^ 2 + 3 * (2 * β i) ^ 2 * α i))
        * ∑ i, (3 * γ i ^ 2 * α i + 3 * γ i * (2 * β i) ^ 2)
    nlinarith
  · exact hA
  · exact hC

/-- From `coeff 4 = 0` of `faceP 3`, every row is disjoint. -/
lemma disjoint_of_coeff4 {m : ℕ} (a b : Fin m → ℂ) (h4 : (faceP 3 a b).coeff 4 = 0) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  rw [faceP3_coeff a b 4 (by norm_num) le_rfl] at h4
  simp only [cube_coeff4] at h4
  have hnn : ∀ i ∈ (Finset.univ : Finset (Fin m)),
      0 ≤ 3 * ‖b i‖ ^ 2 * (‖a i‖ ^ 2) ^ 2
        + 3 * (2 * (a i * (starRingEnd ℂ) (b i)).re) ^ 2 * ‖a i‖ ^ 2 := fun i _ => by positivity
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 h4
  intro i
  have hi := hz i (Finset.mem_univ _)
  have h1 : 0 ≤ 3 * ‖b i‖ ^ 2 * (‖a i‖ ^ 2) ^ 2 := by positivity
  have h2 : 0 ≤ 3 * (2 * (a i * (starRingEnd ℂ) (b i)).re) ^ 2 * ‖a i‖ ^ 2 := by positivity
  have h3 : ‖b i‖ ^ 2 * (‖a i‖ ^ 2) ^ 2 = 0 := by linarith
  rcases mul_eq_zero.1 h3 with h | h
  · right; simpa using h
  · left; simpa using h

lemma two_le_of_mul_eq_one {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (hxy : x * y = 1) : 2 ≤ x + y := by
  nlinarith [sq_nonneg (x - y)]

/-- T2 (ii), cell p = 6, N = 5: FORCED. -/
theorem disjoint_of_admissible_face_p6_N5 {m : ℕ} (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ 5 →
      ∑ i, ‖((encW 3 5 k : ℝ) : ℂ) * a i + ((encW 3 5 (5 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  set P := faceP 3 a b
  have hdeg : P.natDegree ≤ 5 := faceP_natDegree 3 5 a b (by norm_num) (by norm_num) h
  have hroot : ∀ k, k < 5 → P.eval (faceX 3 5 k) = 0 :=
    faceP_root 3 5 a b (by norm_num) (by norm_num) h
  set x1 := faceX 3 5 1
  set x2 := faceX 3 5 2
  set x3 := faceX 3 5 3
  set x4 := faceX 3 5 4
  have h14 : x1 * x4 = 1 := faceX_mul_symm 3 5 (by norm_num) 1 (by norm_num) (by norm_num)
  have h23 : x2 * x3 = 1 := faceX_mul_symm 3 5 (by norm_num) 2 (by norm_num) (by norm_num)
  have p1 : 0 < x1 := faceX_pos 3 5 (by norm_num) 1 (by norm_num) (by norm_num)
  have p2 : 0 < x2 := faceX_pos 3 5 (by norm_num) 2 (by norm_num) (by norm_num)
  have p3 : 0 < x3 := faceX_pos 3 5 (by norm_num) 3 (by norm_num) (by norm_num)
  have p4 : 0 < x4 := faceX_pos 3 5 (by norm_num) 4 (by norm_num) (by norm_num)
  set u := x1 + x4
  set v := x2 + x3
  have hu : 2 ≤ u := two_le_of_mul_eq_one p1 p4 h14
  have hv : 2 ≤ v := two_le_of_mul_eq_one p2 p3 h23
  set E : ℝ[X] := X ^ 5 - C (u + v) * X ^ 4 + C (2 + u * v) * X ^ 3 - C (u + v) * X ^ 2 + X
  have hEe : ∀ y, E.eval y = y * (y ^ 2 - u * y + 1) * (y ^ 2 - v * y + 1) := by
    intro y; simp only [E, eval_add, eval_sub, eval_pow, eval_X, eval_mul, eval_C]; ring
  have hEroot : ∀ k, k < 5 → E.eval (faceX 3 5 k) = 0 := by
    intro k hk
    rw [hEe]
    interval_cases k
    · rw [faceX_zero 3 5 (by norm_num)]; ring
    · show x1 * (x1 ^ 2 - u * x1 + 1) * _ = 0
      have : x1 ^ 2 - u * x1 + 1 = 0 := by simp only [u]; nlinarith
      rw [this]; ring
    · show x2 * _ * (x2 ^ 2 - v * x2 + 1) = 0
      have : x2 ^ 2 - v * x2 + 1 = 0 := by simp only [v]; nlinarith
      rw [this]; ring
    · show x3 * _ * (x3 ^ 2 - v * x3 + 1) = 0
      have : x3 ^ 2 - v * x3 + 1 = 0 := by simp only [v]; nlinarith
      rw [this]; ring
    · show x4 * (x4 ^ 2 - u * x4 + 1) * _ = 0
      have : x4 ^ 2 - u * x4 + 1 = 0 := by simp only [u]; nlinarith
      rw [this]; ring
  have hEdeg : E.natDegree ≤ 5 := by simp only [E]; compute_degree!
  have hE5 : E.coeff 5 = 1 := by
    simp only [E, coeff_add, coeff_sub, coeff_X_pow, coeff_C_mul_X_pow, coeff_X]; norm_num
  have hE4 : E.coeff 4 = -(u + v) := by
    simp only [E, coeff_add, coeff_sub, coeff_X_pow, coeff_C_mul_X_pow, coeff_X]; norm_num
  have hE3 : E.coeff 3 = 2 + u * v := by
    simp only [E, coeff_add, coeff_sub, coeff_X_pow, coeff_C_mul_X_pow, coeff_X]; norm_num
  have hE2 : E.coeff 2 = -(u + v) := by
    simp only [E, coeff_add, coeff_sub, coeff_X_pow, coeff_C_mul_X_pow, coeff_X]; norm_num
  set Q := P - C (P.coeff 5) * E
  have hQdeg : Q.natDegree ≤ 4 := by
    rw [natDegree_le_iff_coeff_eq_zero]
    intro M hM
    simp only [Q, coeff_sub, coeff_C_mul]
    rcases (show M = 5 ∨ 5 < M by omega) with rfl | hM'
    · rw [hE5]; ring
    · rw [coeff_eq_zero_of_natDegree_lt (hdeg.trans_lt hM'),
        coeff_eq_zero_of_natDegree_lt (hEdeg.trans_lt hM')]; ring
  have hQ0 : Q = 0 := by
    apply eq_zero_of_natDegree_lt_card_of_eval_eq_zero Q (f := fun k : Fin 5 => faceX 3 5 k)
    · intro j k hjk
      exact Fin.ext (faceX_inj 3 5 (by norm_num) j k j.2 k.2 hjk)
    · intro k
      simp only [Q, eval_sub, eval_mul, eval_C, hroot k k.2, hEroot k k.2]; ring
    · simp; omega
  have hc : ∀ j, P.coeff j = P.coeff 5 * E.coeff j := by
    intro j
    have := congrArg (fun q : ℝ[X] => q.coeff j) hQ0
    simp only [Q, coeff_sub, coeff_C_mul, coeff_zero] at this
    linarith
  obtain ⟨hcs, h4nn, _⟩ := faceP3_cs a b
  rw [hc 3, hc 4, hc 2, hE3, hE4, hE2] at hcs
  rw [hc 4, hE4] at h4nn
  have hkey : 4 * (u + v) < 3 * (2 + u * v) := by nlinarith
  have h5 : P.coeff 5 = 0 := by
    by_contra hne
    have hp : 0 < (P.coeff 5) ^ 2 := by positivity
    have : (3 * (2 + u * v)) ^ 2 ≤ (4 * (u + v)) ^ 2 := by nlinarith
    nlinarith [sq_nonneg (u + v)]
  apply disjoint_of_coeff4 a b
  show P.coeff 4 = 0
  rw [hc 4, h5]; ring

/-- T2 (ii), cell p = 6, N = 4: FORCED. -/
theorem disjoint_of_admissible_face_p6_N4 {m : ℕ} (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ 4 →
      ∑ i, ‖((encW 3 4 k : ℝ) : ℂ) * a i + ((encW 3 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  set P := faceP 3 a b
  have hdeg : P.natDegree ≤ 5 := faceP_natDegree 3 4 a b (by norm_num) (by norm_num) h
  have hroot : ∀ k, k < 4 → P.eval (faceX 3 4 k) = 0 :=
    faceP_root 3 4 a b (by norm_num) (by norm_num) h
  set x1 := faceX 3 4 1
  set x2 := faceX 3 4 2
  set x3 := faceX 3 4 3
  have h13 : x1 * x3 = 1 := faceX_mul_symm 3 4 (by norm_num) 1 (by norm_num) (by norm_num)
  have h22 : x2 * x2 = 1 := faceX_mul_symm 3 4 (by norm_num) 2 (by norm_num) (by norm_num)
  have p1 : 0 < x1 := faceX_pos 3 4 (by norm_num) 1 (by norm_num) (by norm_num)
  have p2 : 0 < x2 := faceX_pos 3 4 (by norm_num) 2 (by norm_num) (by norm_num)
  have p3 : 0 < x3 := faceX_pos 3 4 (by norm_num) 3 (by norm_num) (by norm_num)
  have hx2 : x2 = 1 := by nlinarith
  set w := x1 + x3
  have hw : 2 ≤ w := two_le_of_mul_eq_one p1 p3 h13
  set e := 1 + w
  set F : ℝ[X] := X ^ 4 - C e * X ^ 3 + C e * X ^ 2 - X
  have hFe : ∀ y, F.eval y = y * (y - 1) * (y ^ 2 - w * y + 1) := by
    intro y; simp only [F, e, eval_add, eval_sub, eval_pow, eval_X, eval_mul, eval_C]; ring
  have hFroot : ∀ k, k < 4 → F.eval (faceX 3 4 k) = 0 := by
    intro k hk
    rw [hFe]
    interval_cases k
    · rw [faceX_zero 3 4 (by norm_num)]; ring
    · show x1 * (x1 - 1) * (x1 ^ 2 - w * x1 + 1) = 0
      have : x1 ^ 2 - w * x1 + 1 = 0 := by simp only [w]; nlinarith
      rw [this]; ring
    · show x2 * (x2 - 1) * _ = 0
      rw [hx2]; ring
    · show x3 * (x3 - 1) * (x3 ^ 2 - w * x3 + 1) = 0
      have : x3 ^ 2 - w * x3 + 1 = 0 := by simp only [w]; nlinarith
      rw [this]; ring
  set c1 := P.coeff 5
  set c0 := P.coeff 4 + e * c1
  set G : ℝ[X] := (C c0 + C c1 * X) * F
  have hG : G = C c1 * X ^ 5 + C (c0 - c1 * e) * X ^ 4 + C (c1 * e - c0 * e) * X ^ 3
      + C (c0 * e - c1) * X ^ 2 + C (-c0) * X := by
    simp only [G, F, C_sub, C_mul, C_neg]; ring
  have hGc : ∀ j, G.coeff j = (if j = 5 then c1 else 0) + (if j = 4 then c0 - c1 * e else 0)
      + (if j = 3 then c1 * e - c0 * e else 0) + (if j = 2 then c0 * e - c1 else 0)
      + (if j = 1 then -c0 else 0) := by
    intro j; rw [hG]
    simp only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X]
  have hGdeg : G.natDegree ≤ 5 := by rw [hG]; compute_degree!
  set Q := P - G
  have hQdeg : Q.natDegree ≤ 3 := by
    rw [natDegree_le_iff_coeff_eq_zero]
    intro M hM
    simp only [Q, coeff_sub]
    rcases (show M = 4 ∨ M = 5 ∨ 5 < M by omega) with rfl | rfl | hM'
    · rw [hGc]; norm_num; simp only [c0]; ring
    · rw [hGc]; norm_num; simp only [c1]; ring
    · rw [coeff_eq_zero_of_natDegree_lt (hdeg.trans_lt hM'),
        coeff_eq_zero_of_natDegree_lt (hGdeg.trans_lt hM')]; ring
  have hQ0 : Q = 0 := by
    apply eq_zero_of_natDegree_lt_card_of_eval_eq_zero Q (f := fun k : Fin 4 => faceX 3 4 k)
    · intro j k hjk
      exact Fin.ext (faceX_inj 3 4 (by norm_num) j k j.2 k.2 hjk)
    · intro k
      simp only [Q, G, eval_sub, eval_mul, hroot k k.2, hFroot k k.2]; ring
    · simp; omega
  have hc : ∀ j, P.coeff j = G.coeff j := by
    intro j
    have := congrArg (fun q : ℝ[X] => q.coeff j) hQ0
    simp only [Q, coeff_sub, coeff_zero] at this
    linarith
  obtain ⟨hcs, h4nn, h2nn⟩ := faceP3_cs a b
  rw [hc 3, hc 4, hc 2, hGc, hGc, hGc] at hcs
  rw [hc 4, hGc] at h4nn
  rw [hc 2, hGc] at h2nn
  norm_num at hcs h4nn h2nn
  have he : 3 ≤ e := by simp only [e]; linarith
  -- the quadratic form is positive definite for e ≥ 3
  have hsplit : 9 * (c1 * e - c0 * e) ^ 2 - 16 * (c0 - c1 * e) * (c0 * e - c1)
      = 4 * (e - 1) ^ 2 * (c0 + c1) ^ 2 + (5 * e ^ 2 - 8 * e - 4) * (c0 - c1) ^ 2 := by ring
  have hpos : 0 < 5 * e ^ 2 - 8 * e - 4 := by nlinarith
  have hA : (c0 + c1) ^ 2 = 0 ∧ (c0 - c1) ^ 2 = 0 := by
    have h1 : 0 ≤ 4 * (e - 1) ^ 2 * (c0 + c1) ^ 2 := by positivity
    have h2 : 0 ≤ (5 * e ^ 2 - 8 * e - 4) * (c0 - c1) ^ 2 := by positivity
    have he1 : 0 < 4 * (e - 1) ^ 2 := by nlinarith
    constructor
    · nlinarith
    · nlinarith
  have h0 : c0 = 0 ∧ c1 = 0 := by
    obtain ⟨ha, hb⟩ := hA
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 ha
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 hb
    constructor <;> linarith
  apply disjoint_of_coeff4 a b
  show P.coeff 4 = 0
  rw [hc 4, hGc]; norm_num; rw [h0.1, h0.2]; ring

/-! ### T3 (i): the point-set form -/

/-- `faceP` has degree at most `2r`, and at most `2r - 1` once the first column is
normalized. -/
lemma faceP_natDegree_le {m : ℕ} (r : ℕ) (a b : Fin m → ℂ) (hnorm : ∑ i, ‖a i‖ ^ (2 * r) = 1) :
    (faceP r a b).natDegree ≤ 2 * r - 1 := by
  have hNorm : ∑ i, (‖a i‖ ^ 2) ^ r = 1 := by simpa [pow_mul] using hnorm
  rw [natDegree_le_iff_coeff_eq_zero]
  intro M hM
  have hq : ∀ i, ((quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)) ^ r).natDegree
      ≤ 2 * r := fun i => (natDegree_pow_le).trans (by
        have := natDegree_quad_le (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)
        nlinarith)
  rcases (show M = 2 * r ∨ 2 * r < M by omega) with hM' | hM'
  · subst hM'
    have hc : ∀ i, ((quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)) ^ r).coeff
        (2 * r) = (‖a i‖ ^ 2) ^ r := by
      intro i
      rw [show 2 * r = r * 2 by ring, coeff_pow_of_natDegree_le (natDegree_quad_le _ _ _),
        quad_coeff2]
    simp only [faceP, coeff_sub, finsetSum_coeff, hc, coeff_X_pow, if_true, coeff_one]
    rw [hNorm]; simp; omega
  · have hc : ∀ i, ((quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)) ^ r).coeff
        M = 0 := fun i => coeff_eq_zero_of_natDegree_lt ((hq i).trans_lt hM')
    simp only [faceP, coeff_sub, finsetSum_coeff, hc, coeff_X_pow, coeff_one]
    rw [if_neg (by omega), if_neg (by omega)]; simp

lemma faceP_natDegree_le' {m : ℕ} (r : ℕ) (a b : Fin m → ℂ) :
    (faceP r a b).natDegree ≤ 2 * r := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro M hM
  have hq : ∀ i, ((quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)) ^ r).natDegree
      ≤ 2 * r := fun i => (natDegree_pow_le).trans (by
        have := natDegree_quad_le (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)
        nlinarith)
  have hc : ∀ i, ((quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re) (‖a i‖ ^ 2)) ^ r).coeff
      M = 0 := fun i => coeff_eq_zero_of_natDegree_lt ((hq i).trans_lt (by exact_mod_cast hM))
  simp only [faceP, coeff_sub, finsetSum_coeff, hc, coeff_X_pow, coeff_one]
  have hM' : (2 * r : ℕ) < M := by exact_mod_cast hM
  rw [if_neg (by omega), if_neg (by omega)]; simp

/-- A point `(s, t)` with `t ≠ 0` on the curve `s^(2r) + t^(2r) = 1` at which the readout is
normalized gives the root `s / t` of `faceP`. -/
lemma faceP_eval_point {m : ℕ} (r : ℕ) (a b : Fin m → ℂ) (s t : ℝ) (ht : t ≠ 0)
    (hon : s ^ (2 * r) + t ^ (2 * r) = 1)
    (hk : ∑ i, ‖(s : ℂ) * a i + (t : ℂ) * b i‖ ^ (2 * r) = 1) :
    (faceP r a b).eval (s / t) = 0 := by
  set x := s / t
  have hsx : s = x * t := by simp only [x]; field_simp
  have hterm : ∀ i, ‖(s : ℂ) * a i + (t : ℂ) * b i‖ ^ (2 * r)
      = t ^ (2 * r) * (‖b i‖ ^ 2 + 2 * (a i * (starRingEnd ℂ) (b i)).re * x + ‖a i‖ ^ 2 * x ^ 2) ^ r := by
    intro i
    rw [pow_mul, norm_sq_comb, hsx]
    rw [show t ^ (2 * r) * (‖b i‖ ^ 2 + 2 * (a i * (starRingEnd ℂ) (b i)).re * x + ‖a i‖ ^ 2 * x ^ 2) ^ r
        = (t ^ 2 * (‖b i‖ ^ 2 + 2 * (a i * (starRingEnd ℂ) (b i)).re * x + ‖a i‖ ^ 2 * x ^ 2)) ^ r
        by rw [mul_pow, pow_mul]]
    congr 1; ring
  simp only [hterm] at hk
  rw [← Finset.mul_sum] at hk
  have hxs : x ^ (2 * r) * t ^ (2 * r) = s ^ (2 * r) := by rw [hsx, mul_pow]
  have htp : 0 < t ^ (2 * r) := by
    rw [pow_mul]; exact pow_pos (by positivity) _
  simp only [faceP, eval_sub, eval_finsetSum, eval_pow, quad_eval, eval_X, eval_one]
  have : t ^ (2 * r) * ((∑ i, (‖b i‖ ^ 2 + 2 * (a i * (starRingEnd ℂ) (b i)).re * x
      + ‖a i‖ ^ 2 * x ^ 2) ^ r) - x ^ (2 * r) - 1) = 0 := by nlinarith
  rcases mul_eq_zero.1 this with h0 | h0
  · exact absurd h0 htp.ne'
  · exact h0

/-- `faceP r a b = 0` with `r ≥ 2` forces disjoint supports, by the `x²` coefficient. -/
lemma disjoint_of_faceP_eq_zero {m : ℕ} (r : ℕ) (hr : 2 ≤ r) (a b : Fin m → ℂ)
    (hP0 : faceP r a b = 0) : ∀ i, a i = 0 ∨ b i = 0 := by
  set α : Fin m → ℝ := fun i => ‖a i‖ ^ 2
  set β : Fin m → ℝ := fun i => (a i * (starRingEnd ℂ) (b i)).re
  set γ : Fin m → ℝ := fun i => ‖b i‖ ^ 2
  set P : ℝ[X] := (∑ i, (quad (γ i) (2 * β i) (α i)) ^ r) - X ^ (2 * r) - 1 with hP
  replace hP0 : P = 0 := hP0
  clear_value P
  obtain ⟨n, rfl⟩ : ∃ n, r = n + 2 := ⟨r - 2, by omega⟩
  have hc2 : ∀ i, 2 * ((quad (γ i) (2 * β i) (α i)) ^ (n + 2)).coeff 2
      = 2 * (n + 2) * γ i ^ (n + 1) * α i + (n + 2) * (n + 1) * γ i ^ n * (2 * β i) ^ 2 :=
    fun i => (quad_pow_coeffs _ _ _ n).2.2
  have hsum : ∑ i, 2 * ((quad (γ i) (2 * β i) (α i)) ^ (n + 2)).coeff 2 = 0 := by
    have := congrArg (fun p : ℝ[X] => 2 * p.coeff 2) hP0
    rw [hP] at this
    simp only [coeff_sub, finsetSum_coeff, coeff_X_pow, coeff_one, coeff_zero] at this
    rw [← Finset.mul_sum]; simpa using this
  have hnn : ∀ i ∈ (Finset.univ : Finset (Fin m)),
      0 ≤ 2 * ((quad (γ i) (2 * β i) (α i)) ^ (n + 2)).coeff 2 := by
    intro i _; rw [hc2]
    have : 0 ≤ γ i := by positivity
    have : 0 ≤ α i := by positivity
    positivity
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 hsum
  intro i
  have hi := hz i (Finset.mem_univ _)
  rw [hc2] at hi
  have hg : 0 ≤ γ i := by positivity
  have ha : 0 ≤ α i := by positivity
  have h1 : 0 ≤ 2 * (n + 2 : ℝ) * γ i ^ (n + 1) * α i := by positivity
  have h2 : 0 ≤ (n + 2 : ℝ) * (n + 1) * γ i ^ n * (2 * β i) ^ 2 := by positivity
  have h3 : γ i ^ (n + 1) * α i = 0 := by
    have : 2 * (n + 2 : ℝ) * γ i ^ (n + 1) * α i = 0 := by linarith
    have hpos : (0 : ℝ) < 2 * (n + 2) := by positivity
    nlinarith [mul_pos hpos hpos]
  rcases mul_eq_zero.1 h3 with h4 | h4
  · right; have := pow_eq_zero_iff (n := n + 1) (by omega) |>.1 h4
    simpa [γ] using this
  · left; simpa [α] using h4

/-- T3 (i), point-set form: any `2r + 1` pairwise non-proportional real points on the curve
`s^(2r) + t^(2r) = 1` at which the readout is normalized force disjoint supports, `r ≥ 2`. -/
theorem disjoint_of_admissible_points {m : ℕ} (r : ℕ) (hr : 2 ≤ r) (a b : Fin m → ℂ)
    (pt : Fin (2 * r + 1) → ℝ × ℝ)
    (hon : ∀ j, (pt j).1 ^ (2 * r) + (pt j).2 ^ (2 * r) = 1)
    (hnp : ∀ j k, j ≠ k → (pt j).1 * (pt k).2 ≠ (pt k).1 * (pt j).2)
    (h : ∀ j, ∑ i, ‖(((pt j).1 : ℝ) : ℂ) * a i + (((pt j).2 : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  apply disjoint_of_faceP_eq_zero r hr a b
  have hinj : ∀ j k, (pt j).2 ≠ 0 → (pt k).2 ≠ 0 → (pt j).1 / (pt j).2 = (pt k).1 / (pt k).2 →
      j = k := by
    intro j k hj hk hjk
    by_contra hne
    apply hnp j k hne
    rw [div_eq_div_iff hj hk] at hjk; exact hjk
  by_cases h0 : ∃ j0, (pt j0).2 = 0
  · obtain ⟨j0, hj0⟩ := h0
    have hs0 : (pt j0).1 ^ (2 * r) = 1 := by
      have := hon j0; rw [hj0, zero_pow (show 2 * r ≠ 0 by omega), add_zero] at this; exact this
    have hnorm : ∑ i, ‖a i‖ ^ (2 * r) = 1 := by
      have := h j0
      simp only [hj0, Complex.ofReal_zero, zero_mul, add_zero, norm_mul, mul_pow,
        Complex.norm_real, Real.norm_eq_abs, pow_abs, hs0, abs_one, one_mul] at this
      exact this
    have htne : ∀ j : {j // j ≠ j0}, (pt j.1).2 ≠ 0 := by
      intro j hj
      apply hnp j.1 j0 j.2
      rw [hj, hj0]; ring
    let x : {j // j ≠ j0} → ℝ := fun j => (pt j.1).1 / (pt j.1).2
    exact eq_zero_of_natDegree_lt_card_of_eval_eq_zero (faceP r a b) (f := x)
      (fun j k hjk => Subtype.ext (hinj j.1 k.1 (htne j) (htne k) hjk))
      (fun j => faceP_eval_point r a b _ _ (htne j) (hon j.1) (h j.1))
      (by
        have hc : Fintype.card {j // j ≠ j0} = 2 * r := by
          rw [Fintype.card_subtype_compl, Fintype.card_fin, Fintype.card_unique]; omega
        rw [hc]; have := faceP_natDegree_le r a b hnorm; omega)
  · push Not at h0
    let x : Fin (2 * r + 1) → ℝ := fun j => (pt j).1 / (pt j).2
    exact eq_zero_of_natDegree_lt_card_of_eval_eq_zero (faceP r a b) (f := x)
      (fun j k hjk => hinj j k (h0 j) (h0 k) hjk)
      (fun j => faceP_eval_point r a b _ _ (h0 j) (hon j) (h j))
      (by rw [Fintype.card_fin]; have := faceP_natDegree_le' r a b; omega)

/-- T3 (ii), well-chosen points: at `r = 3` the five points of the `N = 4` grid, fewer than
`2r + 1 = 7`, force disjoint supports; this is `disjoint_of_admissible_face_p6_N4` read as a
point-set statement. -/
theorem fewer_points_force_r3 :
    ∃ pt : Fin 5 → ℝ × ℝ,
      (∀ j, (pt j).1 ^ (2 * 3) + (pt j).2 ^ (2 * 3) = 1) ∧
      (∀ j k, j ≠ k → (pt j).1 * (pt k).2 ≠ (pt k).1 * (pt j).2) ∧
      ∀ {m : ℕ} (a b : Fin m → ℂ),
        (∀ j, ∑ i, ‖(((pt j).1 : ℝ) : ℂ) * a i + (((pt j).2 : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1) →
        ∀ i, a i = 0 ∨ b i = 0 := by
  refine ⟨fun j => (encW 3 4 j, encW 3 4 (4 - j)), ?_, ?_, ?_⟩
  · intro j
    simp only [encW_pow 3 4 _ (by norm_num)]
    rw [Nat.cast_sub (by omega : (j : ℕ) ≤ 4)]; field_simp; ring
  · intro j k hjk heq
    apply hjk
    have hj := j.2; have hk := k.2
    have hp := congrArg (fun z : ℝ => z ^ (2 * 3)) heq
    simp only [mul_pow, encW_pow 3 4 _ (by norm_num)] at hp
    rw [Nat.cast_sub (by omega : (j : ℕ) ≤ 4), Nat.cast_sub (by omega : (k : ℕ) ≤ 4)] at hp
    have : ((j : ℕ) : ℝ) = (k : ℕ) := by field_simp at hp; linear_combination hp / 4
    exact Fin.ext (by exact_mod_cast this)
  · intro m a b h
    apply disjoint_of_admissible_face_p6_N4 a b
    intro k hk
    exact h ⟨k, by omega⟩

/-! ### A1: five arbitrary points at p = 6 -/

/-- The `x²` coefficient of the face polynomial at `p = 6` vanishes only for disjoint pairs. -/
lemma disjoint_of_coeff2 {m : ℕ} (a b : Fin m → ℂ) (h2 : (faceP 3 a b).coeff 2 = 0) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  rw [faceP3_coeff a b 2 le_rfl (by norm_num)] at h2
  simp only [cube_coeff2] at h2
  have hnn : ∀ i ∈ (Finset.univ : Finset (Fin m)),
      0 ≤ 3 * (‖b i‖ ^ 2) ^ 2 * ‖a i‖ ^ 2
        + 3 * ‖b i‖ ^ 2 * (2 * (a i * (starRingEnd ℂ) (b i)).re) ^ 2 := fun i _ => by positivity
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 h2
  intro i
  have hi := hz i (Finset.mem_univ _)
  have h1 : 0 ≤ 3 * (‖b i‖ ^ 2) ^ 2 * ‖a i‖ ^ 2 := by positivity
  have h2' : 0 ≤ 3 * ‖b i‖ ^ 2 * (2 * (a i * (starRingEnd ℂ) (b i)).re) ^ 2 := by positivity
  have h3 : (‖b i‖ ^ 2) ^ 2 * ‖a i‖ ^ 2 = 0 := by linarith
  rcases mul_eq_zero.1 h3 with h | h
  · right; simpa using h
  · left; simpa using h

/-- A real polynomial whose roots fill its degree keeps that property under differentiation
(Rolle). -/
lemma card_roots_derivative_eq (p : ℝ[X]) (h : Multiset.card p.roots = p.natDegree) :
    Multiset.card (derivative p).roots = (derivative p).natDegree := by
  have h1 := card_roots_le_derivative p
  have h2 := card_roots' (derivative p)
  rw [natDegree_derivative] at h2 ⊢
  omega

/-- A nonzero real polynomial with a set `S` of distinct roots and degree at most `|S| + 1`
has all its roots real. -/
lemma card_roots_eq_of_roots (p : ℝ[X]) (hp : p ≠ 0) (S : Finset ℝ)
    (hS : ∀ x ∈ S, p.eval x = 0) (hdeg : p.natDegree ≤ S.card + 1) :
    Multiset.card p.roots = p.natDegree := by
  have hle : S.val ≤ p.roots := by
    rw [Multiset.le_iff_subset S.nodup]
    intro x hx
    exact (mem_roots hp).2 (hS x hx)
  obtain ⟨L, hL⟩ := (Multiset.prod_X_sub_C_dvd_iff_le_roots hp S.val).2 hle
  have hL0 : L ≠ 0 := by rintro rfl; simp at hL; exact hp hL
  have hR0 : (S.val.map fun a => X - C a).prod ≠ 0 := by
    intro h; rw [h, zero_mul] at hL; exact hp hL
  have hdegR : (S.val.map fun a => X - C a).prod.natDegree = S.card :=
    natDegree_multiset_prod_X_sub_C_eq_card _
  have hdegP : p.natDegree = S.card + L.natDegree := by
    rw [hL, natDegree_mul hR0 hL0, hdegR]
  have hroots : p.roots = S.val + L.roots := by
    rw [hL, roots_mul (by rw [← hL]; exact hp), roots_multiset_prod_X_sub_C]
  have hLc : Multiset.card L.roots = L.natDegree := by
    have hL1 : L.natDegree ≤ 1 := by omega
    rcases Nat.lt_or_ge L.natDegree 1 with h | h
    · have := card_roots' L; omega
    · have hd : L.natDegree = 1 := by omega
      have hc1 : L.coeff 1 ≠ 0 := by
        have := leadingCoeff_ne_zero.2 hL0; rwa [leadingCoeff, hd] at this
      have hform : L = C (L.coeff 1) * X + C (L.coeff 0) :=
        eq_X_add_C_of_natDegree_le_one (by omega)
      have hev : ∀ z, L.eval z = L.coeff 1 * z + L.coeff 0 := fun z => by
        conv_lhs => rw [hform]
        simp only [eval_add, eval_mul, eval_C, eval_X]
      have hroot : -(L.coeff 0) / L.coeff 1 ∈ L.roots := by
        rw [mem_roots hL0, IsRoot.def, hev]
        field_simp; ring
      have h1 : 1 ≤ Multiset.card L.roots :=
        Multiset.card_pos_iff_exists_mem.2 ⟨_, hroot⟩
      have := card_roots' L; omega
  rw [hroots, Multiset.card_add, hLc, hdegP]; simp

/-- Coefficient invariants of `∏ (X - r)`: with `w = r⁻¹`, `c₁ = -c₀ Σ w` and
`c₁² - 2 c₀ c₂ = c₀² Σ w²`. -/
lemma prod_coeff_invariants (s : Multiset ℝ) (h0 : ∀ r ∈ s, r ≠ 0) :
    ((s.map fun r => X - C r).prod).coeff 1
        = -((s.map fun r => X - C r).prod).coeff 0 * (s.map fun r => r⁻¹).sum ∧
      ((s.map fun r => X - C r).prod).coeff 1 ^ 2
          - 2 * ((s.map fun r => X - C r).prod).coeff 0 * ((s.map fun r => X - C r).prod).coeff 2
        = ((s.map fun r => X - C r).prod).coeff 0 ^ 2 * (s.map fun r => (r⁻¹) ^ 2).sum ∧
      ((s.map fun r => X - C r).prod).coeff 0 ≠ 0 := by
  induction s using Multiset.induction_on with
  | empty => simp [coeff_one]
  | cons r s ih =>
    have hr : r ≠ 0 := h0 r (Multiset.mem_cons_self r s)
    obtain ⟨i1, i2, i3⟩ := ih (fun x hx => h0 x (Multiset.mem_cons_of_mem hx))
    set F := (s.map fun r => X - C r).prod
    have e0 : (X - C r : ℝ[X]).coeff 0 = -r := by simp
    have e1 : (X - C r : ℝ[X]).coeff 1 = 1 := by simp [coeff_X]
    have e2 : (X - C r : ℝ[X]).coeff 2 = 0 := by simp [coeff_X]
    simp only [Multiset.map_cons, Multiset.prod_cons, Multiset.sum_cons]
    rw [coeff_mul_zero', coeff_mul_one', coeff_mul_two', e0, e1, e2]
    have hr1 : r * r⁻¹ = 1 := mul_inv_cancel₀ hr
    have hr2 : r ^ 2 * (r⁻¹) ^ 2 = 1 := by rw [← mul_pow, hr1, one_pow]
    refine ⟨?_, ?_, ?_⟩
    · linear_combination (-r) * i1 - F.coeff 0 * hr1
    · linear_combination r ^ 2 * i2 - F.coeff 0 ^ 2 * hr2
    · exact mul_ne_zero (neg_ne_zero.2 hr) i3

/-- The sum of squares identity `k (k Σ w² - (Σ w)²) = Σ (k w - Σ w)²`. -/
lemma card_mul_sum_sq_sub (s : Multiset ℝ) :
    (Multiset.card s : ℝ) * ((Multiset.card s : ℝ) * (s.map fun w => w ^ 2).sum - s.sum ^ 2)
      = (s.map fun w => ((Multiset.card s : ℝ) * w - s.sum) ^ 2).sum := by
  have : (s.map fun w => ((Multiset.card s : ℝ) * w - s.sum) ^ 2)
      = s.map fun w => (Multiset.card s : ℝ) ^ 2 * w ^ 2 - 2 * ((Multiset.card s : ℝ) * s.sum) * w
          + s.sum ^ 2 := by
    apply Multiset.map_congr rfl; intro w _; ring
  rw [this, Multiset.sum_map_add, Multiset.sum_map_sub, Multiset.sum_map_mul_left,
    Multiset.sum_map_mul_left, Multiset.map_id', Multiset.map_const', Multiset.sum_replicate,
    nsmul_eq_mul]
  ring

/-- Newton's inequality at the bottom coefficients of a real-rooted polynomial of degree at
most four with nonzero constant term, strict when two roots differ. -/
lemma newton_bottom_strict (Q : ℝ[X]) (hQ : Multiset.card Q.roots = Q.natDegree)
    (hdeg : Q.natDegree ≤ 4) (h0 : Q.coeff 0 ≠ 0) {x y : ℝ} (hx : x ∈ Q.roots)
    (hy : y ∈ Q.roots) (hxy : x ≠ y) :
    8 * Q.coeff 0 * Q.coeff 2 < 3 * Q.coeff 1 ^ 2 := by
  have hQ0 : Q ≠ 0 := by rintro rfl; simp at h0
  set s := Q.roots
  have hs0 : ∀ r ∈ s, r ≠ 0 := by
    intro r hr hr0; rw [hr0] at hr
    have := (mem_roots hQ0).1 hr
    rw [IsRoot.def, ← coeff_zero_eq_eval_zero] at this; exact h0 this
  obtain ⟨i1, i2, i3⟩ := prod_coeff_invariants s hs0
  set F := (s.map fun r => X - C r).prod
  have hQF : Q = C Q.leadingCoeff * F := (C_leadingCoeff_mul_prod_multiset_X_sub_C hQ).symm
  set c := Q.leadingCoeff
  have hc : c ≠ 0 := leadingCoeff_ne_zero.2 hQ0
  have q0 : Q.coeff 0 = c * F.coeff 0 := by rw [hQF, coeff_C_mul]
  have q1 : Q.coeff 1 = c * F.coeff 1 := by rw [hQF, coeff_C_mul]
  have q2 : Q.coeff 2 = c * F.coeff 2 := by rw [hQF, coeff_C_mul]
  set w := s.map fun r => r⁻¹
  set k : ℝ := ((Multiset.card w : ℕ) : ℝ)
  have hk : k = Multiset.card s := by simp [k, w]
  have hk4 : k ≤ 4 := by rw [hk, hQ]; exact_mod_cast hdeg
  have hS2 : (s.map fun r => (r⁻¹) ^ 2).sum = (w.map fun v => v ^ 2).sum := by
    simp [w, Multiset.map_map]
  have hid : k * (k * (w.map fun v => v ^ 2).sum - w.sum ^ 2)
      = (w.map fun v => (k * v - w.sum) ^ 2).sum := card_mul_sum_sq_sub w
  have hkpos : 0 < k := by
    rw [hk]; exact_mod_cast Multiset.card_pos_iff_exists_mem.2 ⟨x, hx⟩
  have hnn : ∀ u ∈ w.map (fun v => (k * v - w.sum) ^ 2), 0 ≤ u := by
    intro u hu; obtain ⟨v', _, rfl⟩ := Multiset.mem_map.1 hu; positivity
  have hxw : (k * x⁻¹ - w.sum) ^ 2 ≤ (w.map fun v => (k * v - w.sum) ^ 2).sum :=
    Multiset.single_le_sum hnn _ (Multiset.mem_map_of_mem _ (Multiset.mem_map_of_mem _ hx))
  have hyw : (k * y⁻¹ - w.sum) ^ 2 ≤ (w.map fun v => (k * v - w.sum) ^ 2).sum :=
    Multiset.single_le_sum hnn _ (Multiset.mem_map_of_mem _ (Multiset.mem_map_of_mem _ hy))
  have hinv : x⁻¹ ≠ y⁻¹ := fun e => hxy (inv_injective e)
  have hpos : 0 < (w.map fun v => (k * v - w.sum) ^ 2).sum := by
    by_contra hle
    push Not at hle
    have a1 : k * x⁻¹ - w.sum = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1
      (le_antisymm (hxw.trans hle) (by positivity))
    have a2 : k * y⁻¹ - w.sum = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1
      (le_antisymm (hyw.trans hle) (by positivity))
    have : k * (x⁻¹ - y⁻¹) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h hkpos.ne'
    · exact hinv (by linarith)
  have hspread : 0 < k * (w.map fun v => v ^ 2).sum - w.sum ^ 2 := by
    rw [← hid] at hpos
    by_contra hneg; push Not at hneg
    nlinarith
  have hS2nn : 0 ≤ (w.map fun v => v ^ 2).sum :=
    Multiset.sum_nonneg (fun u hu => by obtain ⟨v, _, rfl⟩ := Multiset.mem_map.1 hu; positivity)
  have h4 : 0 < 4 * (w.map fun v => v ^ 2).sum - w.sum ^ 2 := by nlinarith
  have hF0 : 0 < F.coeff 0 ^ 2 := by positivity
  have key : 3 * F.coeff 1 ^ 2 - 8 * F.coeff 0 * F.coeff 2
      = F.coeff 0 ^ 2 * (4 * (w.map fun v => v ^ 2).sum - w.sum ^ 2) := by
    have hw : (s.map fun r => r⁻¹).sum = w.sum := rfl
    rw [← hS2]
    have : F.coeff 0 * F.coeff 2 = (F.coeff 1 ^ 2 - F.coeff 0 ^ 2 * (s.map fun r => (r⁻¹) ^ 2).sum) / 2 := by
      linarith
    rw [mul_assoc 8, this, i1, hw]; ring
  have hFpos : 0 < 3 * F.coeff 1 ^ 2 - 8 * F.coeff 0 * F.coeff 2 := by
    rw [key]; exact mul_pos hF0 h4
  rw [q0, q1, q2]
  have hc2 : 0 < c ^ 2 := by positivity
  nlinarith [mul_pos hc2 hFpos]

/-- A1: at `p = 6`, any five pairwise non-proportional real points on `s^6 + t^6 = 1` at
which the readout is normalized force disjoint supports. -/
theorem disjoint_of_admissible_five_points_p6 {m : ℕ} (a b : Fin m → ℂ)
    (pt : Fin 5 → ℝ × ℝ)
    (hon : ∀ j, (pt j).1 ^ (2 * 3) + (pt j).2 ^ (2 * 3) = 1)
    (hnp : ∀ j k, j ≠ k → (pt j).1 * (pt k).2 ≠ (pt k).1 * (pt j).2)
    (h : ∀ j, ∑ i, ‖(((pt j).1 : ℝ) : ℂ) * a i + (((pt j).2 : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  set P := faceP 3 a b with hPdef
  have hinj : ∀ j k, (pt j).2 ≠ 0 → (pt k).2 ≠ 0 → (pt j).1 / (pt j).2 = (pt k).1 / (pt k).2 →
      j = k := by
    intro j k hj hk hjk
    by_contra hne
    apply hnp j k hne
    rw [div_eq_div_iff hj hk] at hjk; exact hjk
  -- a finset of distinct real roots of `P`, with degree at most its size plus one
  obtain ⟨S, hSroot, hScard, hdeg⟩ : ∃ S : Finset ℝ, (∀ x ∈ S, P.eval x = 0) ∧ 4 ≤ S.card ∧
      P.natDegree ≤ S.card + 1 := by
    by_cases h0 : ∃ j0, (pt j0).2 = 0
    · obtain ⟨j0, hj0⟩ := h0
      have hs0 : (pt j0).1 ^ (2 * 3) = 1 := by
        have := hon j0; rw [hj0, zero_pow (by norm_num), add_zero] at this; exact this
      have hnorm : ∑ i, ‖a i‖ ^ (2 * 3) = 1 := by
        have := h j0
        simp only [hj0, Complex.ofReal_zero, zero_mul, add_zero, norm_mul, mul_pow,
          Complex.norm_real, Real.norm_eq_abs, pow_abs, hs0, abs_one, one_mul] at this
        exact this
      have htne : ∀ j, j ≠ j0 → (pt j).2 ≠ 0 := by
        intro j hj hz
        apply hnp j j0 hj
        rw [hz, hj0]; ring
      let x : Fin 5 → ℝ := fun j => (pt j).1 / (pt j).2
      refine ⟨(Finset.univ.erase j0).image x, ?_, ?_, ?_⟩
      · intro y hy
        obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hy
        have hj' := (Finset.mem_erase.1 hj).1
        exact faceP_eval_point 3 a b _ _ (htne j hj') (hon j) (h j)
      · rw [Finset.card_image_of_injOn]
        · simp
        · intro j hj k hk hjk
          exact hinj j k (htne j (Finset.mem_erase.1 hj).1) (htne k (Finset.mem_erase.1 hk).1) hjk
      · have := faceP_natDegree_le 3 a b hnorm
        rw [Finset.card_image_of_injOn]
        · simp; omega
        · intro j hj k hk hjk
          exact hinj j k (htne j (Finset.mem_erase.1 hj).1) (htne k (Finset.mem_erase.1 hk).1) hjk
    · push Not at h0
      let x : Fin 5 → ℝ := fun j => (pt j).1 / (pt j).2
      have hxinj : Set.InjOn x (Finset.univ : Finset (Fin 5)) :=
        fun j _ k _ hjk => hinj j k (h0 j) (h0 k) hjk
      refine ⟨Finset.univ.image x, ?_, ?_, ?_⟩
      · intro y hy
        obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hy
        exact faceP_eval_point 3 a b _ _ (h0 j) (hon j) (h j)
      · rw [Finset.card_image_of_injOn hxinj]; simp
      · have := faceP_natDegree_le' 3 a b
        rw [Finset.card_image_of_injOn hxinj]; simp; omega
  obtain ⟨hcs, hp4, hp2⟩ := faceP3_cs a b
  rcases eq_or_lt_of_le hp2 with h2 | h2
  · exact disjoint_of_coeff2 a b h2.symm
  rcases eq_or_lt_of_le hp4 with h4 | h4
  · exact disjoint_of_coeff4 a b h4.symm
  exfalso
  have hP0 : P ≠ 0 := by
    intro hz
    have : (faceP 3 a b).coeff 2 = 0 := by rw [← hPdef, hz, coeff_zero]
    rw [this] at h2; exact lt_irrefl _ h2
  have hPr := card_roots_eq_of_roots P hP0 S hSroot hdeg
  set Q := derivative (derivative P)
  have hQr : Multiset.card Q.roots = Q.natDegree :=
    card_roots_derivative_eq _ (card_roots_derivative_eq _ hPr)
  have hPdeg : P.natDegree ≤ 6 := faceP_natDegree_le' 3 a b
  have hQdeg : Q.natDegree ≤ 4 := by
    simp only [Q, natDegree_derivative]; omega
  have hq0 : Q.coeff 0 = 2 * P.coeff 2 := by
    simp only [Q, coeff_derivative]; norm_num; ring
  have hq1 : Q.coeff 1 = 6 * P.coeff 3 := by
    simp only [Q, coeff_derivative]; norm_num; ring
  have hq2 : Q.coeff 2 = 12 * P.coeff 4 := by
    simp only [Q, coeff_derivative]; norm_num; ring
  have hQ0 : Q.coeff 0 ≠ 0 := by rw [hq0]; positivity
  -- two distinct roots of `Q`, by Rolle
  have hdist : 2 ≤ Q.roots.toFinset.card := by
    show 2 ≤ (derivative (derivative P)).roots.toFinset.card
    have r1 := card_roots_toFinset_le_derivative P
    have r2 := card_roots_toFinset_le_derivative (derivative P)
    have hsub : S ⊆ P.roots.toFinset := by
      intro y hy; rw [Multiset.mem_toFinset, mem_roots hP0]; exact hSroot y hy
    have := Finset.card_le_card hsub
    omega
  obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.1 hdist
  have hlt := newton_bottom_strict Q hQr hQdeg hQ0 (Multiset.mem_toFinset.1 hx)
    (Multiset.mem_toFinset.1 hy) hxy
  rw [hq0, hq1, hq2] at hlt
  nlinarith [hcs]

/-- The four points of the `N = 3` grid lie on `s^6 + t^6 = 1`, are pairwise non-proportional,
and carry a non-disjoint admissible pair: some four-point set does not force at `p = 6`. -/
theorem exists_nonforcing_four_points_p6 :
    ∃ pt : Fin 4 → ℝ × ℝ,
      (∀ j, (pt j).1 ^ (2 * 3) + (pt j).2 ^ (2 * 3) = 1) ∧
      (∀ j k, j ≠ k → (pt j).1 * (pt k).2 ≠ (pt k).1 * (pt j).2) ∧
      ∃ (m : ℕ) (a b : Fin m → ℂ), (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧
        ∀ j, ∑ i, ‖(((pt j).1 : ℝ) : ℂ) * a i + (((pt j).2 : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1 := by
  refine ⟨fun j => (encW 3 3 j, encW 3 3 (3 - j)), ?_, ?_, ?_⟩
  · intro j
    simp only [encW_pow 3 3 _ (by norm_num)]
    rw [Nat.cast_sub (by omega : (j : ℕ) ≤ 3)]; field_simp; ring
  · intro j k hjk heq
    apply hjk
    have hj := j.2; have hk := k.2
    have hp := congrArg (fun z : ℝ => z ^ (2 * 3)) heq
    simp only [mul_pow, encW_pow 3 3 _ (by norm_num)] at hp
    rw [Nat.cast_sub (by omega : (j : ℕ) ≤ 3), Nat.cast_sub (by omega : (k : ℕ) ≤ 3)] at hp
    have : ((j : ℕ) : ℝ) = (k : ℕ) := by field_simp at hp; linear_combination hp / 3
    exact Fin.ext (by exact_mod_cast this)
  · obtain ⟨a, b, hnd, h⟩ := exists_nondisjoint_admissible_N3 3 (by norm_num)
    exact ⟨2, a, b, hnd, fun j => h j (by omega)⟩

/-! ### B: the cells at p = 8 -/

lemma quad_quart (c0 c1 c2 : ℝ) : quad c0 c1 c2 ^ 4
    = C (c0 ^ 4) + C (4 * c0 ^ 3 * c1) * X + C (4 * c0 ^ 3 * c2 + 6 * c0 ^ 2 * c1 ^ 2) * X ^ 2
      + C (4 * c0 * c1 ^ 3 + 12 * c0 ^ 2 * c1 * c2) * X ^ 3
      + C (c1 ^ 4 + 12 * c0 * c1 ^ 2 * c2 + 6 * c0 ^ 2 * c2 ^ 2) * X ^ 4
      + C (4 * c1 ^ 3 * c2 + 12 * c0 * c1 * c2 ^ 2) * X ^ 5
      + C (4 * c0 * c2 ^ 3 + 6 * c1 ^ 2 * c2 ^ 2) * X ^ 6 + C (4 * c1 * c2 ^ 3) * X ^ 7
      + C (c2 ^ 4) * X ^ 8 := by
  unfold quad
  simp only [C_add, C_mul, C_pow, map_ofNat]
  ring

lemma faceP4_coeff {m : ℕ} (a b : Fin m → ℂ) (j : ℕ) (hj2 : 2 ≤ j) (hj4 : j ≤ 4) :
    (faceP 4 a b).coeff j = ∑ i, ((quad (‖b i‖ ^ 2) (2 * (a i * (starRingEnd ℂ) (b i)).re)
      (‖a i‖ ^ 2)) ^ 4).coeff j := by
  simp only [faceP, coeff_sub, finsetSum_coeff, coeff_X_pow, coeff_one]
  rw [if_neg (by omega), if_neg (by omega)]; simp

lemma quart_coeff2 (c0 c1 c2 : ℝ) :
    (quad c0 c1 c2 ^ 4).coeff 2 = 4 * c0 ^ 3 * c2 + 6 * c0 ^ 2 * c1 ^ 2 := by
  rw [quad_quart]
  simp only [coeff_add, coeff_C_mul_X_pow, coeff_C, coeff_C_mul_X]; norm_num
lemma quart_coeff3 (c0 c1 c2 : ℝ) :
    (quad c0 c1 c2 ^ 4).coeff 3 = 4 * c0 * c1 ^ 3 + 12 * c0 ^ 2 * c1 * c2 := by
  rw [quad_quart]
  simp only [coeff_add, coeff_C_mul_X_pow, coeff_C, coeff_C_mul_X]; norm_num
lemma quart_coeff4 (c0 c1 c2 : ℝ) :
    (quad c0 c1 c2 ^ 4).coeff 4 = c1 ^ 4 + 12 * c0 * c1 ^ 2 * c2 + 6 * c0 ^ 2 * c2 ^ 2 := by
  rw [quad_quart]
  simp only [coeff_add, coeff_C_mul_X_pow, coeff_C, coeff_C_mul_X]; norm_num

/-- Per row at `p = 8`, for `c₁² ≤ 4 c₀ c₂`:
`8 a₂ a₄ − 5 a₃² = c₀² (4 c₀ c₂ − c₁²)(32 c₁⁴ + 48 c₀² c₂²) ≥ 0`, so the quadratic
`8 a₄ t² − 10 a₃ t + 5 a₂` is nonnegative. -/
lemma row_quadratic_nonneg_r4 (α β γ t : ℝ) (hα : 0 ≤ α) (hγ : 0 ≤ γ) (hβ : β ^ 2 ≤ α * γ) :
    0 ≤ 8 * ((2 * β) ^ 4 + 12 * γ * (2 * β) ^ 2 * α + 6 * γ ^ 2 * α ^ 2) * t ^ 2
      - 10 * (4 * γ * (2 * β) ^ 3 + 12 * γ ^ 2 * (2 * β) * α) * t
      + 5 * (4 * γ ^ 3 * α + 6 * γ ^ 2 * (2 * β) ^ 2) := by
  set Xr := (2 * β) ^ 4 + 12 * γ * (2 * β) ^ 2 * α + 6 * γ ^ 2 * α ^ 2
  set Yr := 4 * γ * (2 * β) ^ 3 + 12 * γ ^ 2 * (2 * β) * α
  set Zr := 4 * γ ^ 3 * α + 6 * γ ^ 2 * (2 * β) ^ 2
  have hXZ : 8 * Xr * Zr - 5 * Yr ^ 2
      = γ ^ 2 * (4 * (α * γ - β ^ 2)) * (32 * (2 * β) ^ 4 + 48 * γ ^ 2 * α ^ 2) := by
    simp only [Xr, Yr, Zr]; ring
  have hXZ0 : 0 ≤ 8 * Xr * Zr - 5 * Yr ^ 2 := by
    rw [hXZ]; have : 0 ≤ α * γ - β ^ 2 := by linarith
    positivity
  have hZ : 0 ≤ Zr := by simp only [Zr]; positivity
  have hX : 0 ≤ Xr := by simp only [Xr]; positivity
  rcases hX.lt_or_eq with hXp | hX0
  · have key : 8 * Xr * (8 * Xr * t ^ 2 - 10 * Yr * t + 5 * Zr)
        = (8 * Xr * t - 5 * Yr) ^ 2 + 5 * (8 * Xr * Zr - 5 * Yr ^ 2) := by ring
    have : 0 ≤ 8 * Xr * (8 * Xr * t ^ 2 - 10 * Yr * t + 5 * Zr) := by rw [key]; positivity
    have h8 : 0 < 8 * Xr := by linarith
    nlinarith [this, h8]
  · have hY : Yr = 0 := by
      have : 5 * Yr ^ 2 ≤ 0 := by nlinarith
      nlinarith [sq_nonneg Yr]
    rw [hY, ← hX0]; linarith

/-- Summed form at `p = 8`: `5 p₃² ≤ 8 p₄ p₂`, with `p₄, p₂ ≥ 0`. -/
lemma faceP4_cs {m : ℕ} (a b : Fin m → ℂ) :
    5 * ((faceP 4 a b).coeff 3) ^ 2 ≤ 8 * (faceP 4 a b).coeff 4 * (faceP 4 a b).coeff 2 ∧
    0 ≤ (faceP 4 a b).coeff 4 ∧ 0 ≤ (faceP 4 a b).coeff 2 := by
  rw [faceP4_coeff a b 2 le_rfl (by norm_num), faceP4_coeff a b 3 (by norm_num) (by norm_num),
    faceP4_coeff a b 4 (by norm_num) le_rfl]
  simp only [quart_coeff2, quart_coeff3, quart_coeff4]
  set α : Fin m → ℝ := fun i => ‖a i‖ ^ 2
  set β : Fin m → ℝ := fun i => (a i * (starRingEnd ℂ) (b i)).re
  set γ : Fin m → ℝ := fun i => ‖b i‖ ^ 2
  have hrow : ∀ i t, 0 ≤ 8 * ((2 * β i) ^ 4 + 12 * γ i * (2 * β i) ^ 2 * α i
        + 6 * γ i ^ 2 * α i ^ 2) * t ^ 2
      - 10 * (4 * γ i * (2 * β i) ^ 3 + 12 * γ i ^ 2 * (2 * β i) * α i) * t
      + 5 * (4 * γ i ^ 3 * α i + 6 * γ i ^ 2 * (2 * β i) ^ 2) := fun i t =>
    row_quadratic_nonneg_r4 _ _ _ t (by positivity) (by positivity) re_sq_le
  set A := ∑ i, ((2 * β i) ^ 4 + 12 * γ i * (2 * β i) ^ 2 * α i + 6 * γ i ^ 2 * α i ^ 2)
  set B := ∑ i, (4 * γ i * (2 * β i) ^ 3 + 12 * γ i ^ 2 * (2 * β i) * α i)
  set Cc := ∑ i, (4 * γ i ^ 3 * α i + 6 * γ i ^ 2 * (2 * β i) ^ 2)
  have hsum : ∀ t, 0 ≤ (8 * A) * (t * t) + (-10 * B) * t + 5 * Cc := by
    intro t
    simp only [A, B, Cc, Finset.mul_sum, Finset.sum_mul]
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_nonneg (fun i _ => ?_)
    have := hrow i t
    ring_nf at this ⊢; linarith
  have hd := discrim_le_zero hsum
  unfold discrim at hd
  have hA : 0 ≤ A := Finset.sum_nonneg (fun i _ => by positivity)
  have hC : 0 ≤ Cc := Finset.sum_nonneg (fun i _ => by positivity)
  refine ⟨?_, ?_, ?_⟩
  · show 5 * (∑ i, (4 * γ i * (2 * β i) ^ 3 + 12 * γ i ^ 2 * (2 * β i) * α i)) ^ 2
      ≤ 8 * (∑ i, ((2 * β i) ^ 4 + 12 * γ i * (2 * β i) ^ 2 * α i + 6 * γ i ^ 2 * α i ^ 2))
        * ∑ i, (4 * γ i ^ 3 * α i + 6 * γ i ^ 2 * (2 * β i) ^ 2)
    nlinarith
  · exact hA
  · exact hC

/-- From `coeff 2 = 0` of `faceP 4`, every row is disjoint. -/
lemma disjoint_of_coeff2_r4 {m : ℕ} (a b : Fin m → ℂ) (h2 : (faceP 4 a b).coeff 2 = 0) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  rw [faceP4_coeff a b 2 le_rfl (by norm_num)] at h2
  simp only [quart_coeff2] at h2
  have hnn : ∀ i ∈ (Finset.univ : Finset (Fin m)),
      0 ≤ 4 * (‖b i‖ ^ 2) ^ 3 * ‖a i‖ ^ 2
        + 6 * (‖b i‖ ^ 2) ^ 2 * (2 * (a i * (starRingEnd ℂ) (b i)).re) ^ 2 :=
    fun i _ => by positivity
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 h2
  intro i
  have hi := hz i (Finset.mem_univ _)
  have h1 : 0 ≤ 4 * (‖b i‖ ^ 2) ^ 3 * ‖a i‖ ^ 2 := by positivity
  have h2' : 0 ≤ 6 * (‖b i‖ ^ 2) ^ 2 * (2 * (a i * (starRingEnd ℂ) (b i)).re) ^ 2 := by
    positivity
  have h3 : (‖b i‖ ^ 2) ^ 3 * ‖a i‖ ^ 2 = 0 := by linarith
  rcases mul_eq_zero.1 h3 with h | h
  · right; simpa using h
  · left; simpa using h

/-- Newton's inequality at the bottom coefficients of a real-rooted polynomial of degree at
most `n` with nonzero constant term, strict when two roots differ. -/
lemma newton_bottom_strict_le (n : ℕ) (Q : ℝ[X]) (hQ : Multiset.card Q.roots = Q.natDegree)
    (hdeg : Q.natDegree ≤ n) (h0 : Q.coeff 0 ≠ 0) {x y : ℝ} (hx : x ∈ Q.roots)
    (hy : y ∈ Q.roots) (hxy : x ≠ y) :
    2 * (n : ℝ) * Q.coeff 0 * Q.coeff 2 < ((n : ℝ) - 1) * Q.coeff 1 ^ 2 := by
  have hQ0 : Q ≠ 0 := by rintro rfl; simp at h0
  set s := Q.roots
  have hs0 : ∀ r ∈ s, r ≠ 0 := by
    intro r hr hr0; rw [hr0] at hr
    have := (mem_roots hQ0).1 hr
    rw [IsRoot.def, ← coeff_zero_eq_eval_zero] at this; exact h0 this
  obtain ⟨i1, i2, i3⟩ := prod_coeff_invariants s hs0
  set F := (s.map fun r => X - C r).prod
  have hQF : Q = C Q.leadingCoeff * F := (C_leadingCoeff_mul_prod_multiset_X_sub_C hQ).symm
  set c := Q.leadingCoeff
  have hc : c ≠ 0 := leadingCoeff_ne_zero.2 hQ0
  have q0 : Q.coeff 0 = c * F.coeff 0 := by rw [hQF, coeff_C_mul]
  have q1 : Q.coeff 1 = c * F.coeff 1 := by rw [hQF, coeff_C_mul]
  have q2 : Q.coeff 2 = c * F.coeff 2 := by rw [hQF, coeff_C_mul]
  set w := s.map fun r => r⁻¹
  set k : ℝ := ((Multiset.card w : ℕ) : ℝ)
  have hk : k = Multiset.card s := by simp [k, w]
  have hkn : k ≤ n := by rw [hk, hQ]; exact_mod_cast hdeg
  have hS2 : (s.map fun r => (r⁻¹) ^ 2).sum = (w.map fun v => v ^ 2).sum := by
    simp [w, Multiset.map_map]
  have hid : k * (k * (w.map fun v => v ^ 2).sum - w.sum ^ 2)
      = (w.map fun v => (k * v - w.sum) ^ 2).sum := card_mul_sum_sq_sub w
  have hkpos : 0 < k := by
    rw [hk]; exact_mod_cast Multiset.card_pos_iff_exists_mem.2 ⟨x, hx⟩
  have hnn : ∀ u ∈ w.map (fun v => (k * v - w.sum) ^ 2), 0 ≤ u := by
    intro u hu; obtain ⟨v', _, rfl⟩ := Multiset.mem_map.1 hu; positivity
  have hxw : (k * x⁻¹ - w.sum) ^ 2 ≤ (w.map fun v => (k * v - w.sum) ^ 2).sum :=
    Multiset.single_le_sum hnn _ (Multiset.mem_map_of_mem _ (Multiset.mem_map_of_mem _ hx))
  have hyw : (k * y⁻¹ - w.sum) ^ 2 ≤ (w.map fun v => (k * v - w.sum) ^ 2).sum :=
    Multiset.single_le_sum hnn _ (Multiset.mem_map_of_mem _ (Multiset.mem_map_of_mem _ hy))
  have hinv : x⁻¹ ≠ y⁻¹ := fun e => hxy (inv_injective e)
  have hpos : 0 < (w.map fun v => (k * v - w.sum) ^ 2).sum := by
    by_contra hle
    push Not at hle
    have a1 : k * x⁻¹ - w.sum = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1
      (le_antisymm (hxw.trans hle) (by positivity))
    have a2 : k * y⁻¹ - w.sum = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1
      (le_antisymm (hyw.trans hle) (by positivity))
    have : k * (x⁻¹ - y⁻¹) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h hkpos.ne'
    · exact hinv (by linarith)
  have hspread : 0 < k * (w.map fun v => v ^ 2).sum - w.sum ^ 2 := by
    rw [← hid] at hpos
    by_contra hneg; push Not at hneg
    nlinarith
  have hS2nn : 0 ≤ (w.map fun v => v ^ 2).sum :=
    Multiset.sum_nonneg (fun u hu => by obtain ⟨v, _, rfl⟩ := Multiset.mem_map.1 hu; positivity)
  have hn : 0 < (n : ℝ) * (w.map fun v => v ^ 2).sum - w.sum ^ 2 := by nlinarith
  have hF0 : 0 < F.coeff 0 ^ 2 := by positivity
  have key : ((n : ℝ) - 1) * F.coeff 1 ^ 2 - 2 * n * F.coeff 0 * F.coeff 2
      = F.coeff 0 ^ 2 * ((n : ℝ) * (w.map fun v => v ^ 2).sum - w.sum ^ 2) := by
    have hw : (s.map fun r => r⁻¹).sum = w.sum := rfl
    rw [← hS2]
    have : F.coeff 0 * F.coeff 2
        = (F.coeff 1 ^ 2 - F.coeff 0 ^ 2 * (s.map fun r => (r⁻¹) ^ 2).sum) / 2 := by
      linarith
    rw [mul_assoc (2 * (n : ℝ)), this, i1, hw]; ring
  have hFpos : 0 < ((n : ℝ) - 1) * F.coeff 1 ^ 2 - 2 * n * F.coeff 0 * F.coeff 2 := by
    rw [key]; exact mul_pos hF0 hn
  rw [q0, q1, q2]
  have hc2 : 0 < c ^ 2 := by positivity
  nlinarith [mul_pos hc2 hFpos]

/-- At `p = 8`, the face condition on a grid of size `N ≥ 6` forces disjoint supports. -/
lemma disjoint_of_admissible_face_p8_of_six_le {m : ℕ} (N : ℕ) (hN : 6 ≤ N) (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ N →
      ∑ i, ‖((encW 4 N k : ℝ) : ℂ) * a i + ((encW 4 N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  set P := faceP 4 a b with hPdef
  obtain ⟨hcs, _, hp2⟩ := faceP4_cs a b
  rcases eq_or_lt_of_le hp2 with h2 | h2
  · exact disjoint_of_coeff2_r4 a b h2.symm
  exfalso
  have hP0 : P ≠ 0 := by
    intro hz
    have : (faceP 4 a b).coeff 2 = 0 := by rw [← hPdef, hz, coeff_zero]
    rw [this] at h2; exact lt_irrefl _ h2
  have hNpos : 0 < N := by omega
  set S : Finset ℝ := (Finset.range N).image (faceX 4 N) with hSdef
  have hinj : Set.InjOn (faceX 4 N) (Finset.range N : Finset ℕ) := by
    intro j hj k hk hjk
    exact faceX_inj 4 N (by norm_num) j k (Finset.mem_range.1 hj) (Finset.mem_range.1 hk) hjk
  have hScard : S.card = N := by rw [hSdef, Finset.card_image_of_injOn hinj, Finset.card_range]
  have hSroot : ∀ x ∈ S, P.eval x = 0 := by
    intro x hx
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.1 hx
    exact faceP_root 4 N a b (by norm_num) hNpos h k (Finset.mem_range.1 hk)
  have hPdeg : P.natDegree ≤ 7 := faceP_natDegree 4 N a b (by norm_num) hNpos h
  have hPr := card_roots_eq_of_roots P hP0 S hSroot (by omega)
  set Q := derivative (derivative P)
  have hQr : Multiset.card Q.roots = Q.natDegree :=
    card_roots_derivative_eq _ (card_roots_derivative_eq _ hPr)
  have hQdeg : Q.natDegree ≤ 6 := by
    simp only [Q, natDegree_derivative]; omega
  have hq0 : Q.coeff 0 = 2 * P.coeff 2 := by
    simp only [Q, coeff_derivative]; norm_num; ring
  have hq1 : Q.coeff 1 = 6 * P.coeff 3 := by
    simp only [Q, coeff_derivative]; norm_num; ring
  have hq2 : Q.coeff 2 = 12 * P.coeff 4 := by
    simp only [Q, coeff_derivative]; norm_num; ring
  have hQ0 : Q.coeff 0 ≠ 0 := by rw [hq0]; positivity
  have hdist : 2 ≤ Q.roots.toFinset.card := by
    show 2 ≤ (derivative (derivative P)).roots.toFinset.card
    have r1 := card_roots_toFinset_le_derivative P
    have r2 := card_roots_toFinset_le_derivative (derivative P)
    have hsub : S ⊆ P.roots.toFinset := by
      intro y hy; rw [Multiset.mem_toFinset, mem_roots hP0]; exact hSroot y hy
    have := Finset.card_le_card hsub
    omega
  obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.1 hdist
  have hlt := newton_bottom_strict_le 6 Q hQr hQdeg hQ0 (Multiset.mem_toFinset.1 hx)
    (Multiset.mem_toFinset.1 hy) hxy
  rw [hq0, hq1, hq2] at hlt
  norm_num at hlt
  nlinarith [hcs]

/-- B, cell `N = 6` at `p = 8`. -/
theorem disjoint_of_admissible_face_p8_N6 {m : ℕ} (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ 6 →
      ∑ i, ‖((encW 4 6 k : ℝ) : ℂ) * a i + ((encW 4 6 (6 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) :
    ∀ i, a i = 0 ∨ b i = 0 :=
  disjoint_of_admissible_face_p8_of_six_le 6 le_rfl a b h

/-- B, cell `N = 7` at `p = 8`. -/
theorem disjoint_of_admissible_face_p8_N7 {m : ℕ} (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ 7 →
      ∑ i, ‖((encW 4 7 k : ℝ) : ℂ) * a i + ((encW 4 7 (7 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) :
    ∀ i, a i = 0 ∨ b i = 0 :=
  disjoint_of_admissible_face_p8_of_six_le 7 (by norm_num) a b h

/-! ### B: reciprocal pairs at p = 8 (cells N = 4, 5) -/

/-- The pair functional in the shifted variables `e = u − 2`, `f = v − 2`, with the row
written through `w = |c₁|/2`, `d = √(c₀c₂) − w` and `z = c₀ + c₂ − 2√(c₀c₂)`, at the
worst sign of `c₁`. -/
noncomputable def pairT (e f w d z : ℝ) : ℝ :=
  (4 * (w + d) ^ 2 + 24 * w ^ 2) * ((2 * (w + d) + z) ^ 2 - 2 * (w + d) ^ 2)
      * ((2 + e) ^ 2 * (2 + f) ^ 2 + (2 + e) * (2 + f) - 2 * (2 + e) ^ 2 - 2 * (2 + f) ^ 2 + 6)
    - 8 * w * (2 * (w + d) + z) * (4 * w ^ 2 + 3 * (w + d) ^ 2)
      * ((2 + e) * (2 + f) * ((2 + e) + (2 + f)))
    + (16 * w ^ 4 + 48 * (w + d) ^ 2 * w ^ 2 + 6 * (w + d) ^ 4)
      * (2 * ((2 + e) ^ 2 + (2 + e) * (2 + f) + (2 + f) ^ 2 - 3))

/-- Part 1 of the nonnegative remainder of `pairT_sq`. -/
noncomputable def pairR1 (_E F W D Z : ℝ) : ℝ :=
  40*D^4*Z^4
    + 160*D^6*Z^2
    + 80*W^2*D^2*Z^4
    + 96*W^2*D^4*Z^2
    + 280*W^4*Z^4
    + 672*W^4*D^2*Z^2
    + 160*W^4*D^4
    + 224*W^6*Z^2
    + 112*W^6*D^2
    + 40*F^2*D^4*Z^4
    + 160*F^2*D^6*Z^2
    + 152*F^2*D^8
    + 80*F^2*W^2*D^2*Z^4
    + 192*F^2*W^2*D^4*Z^2

/-- Part 2 of the nonnegative remainder of `pairT_sq`. -/
noncomputable def pairR2 (_E F W D Z : ℝ) : ℝ :=
  32*F^2*W^2*D^6
    + 280*F^2*W^4*Z^4
    + 864*F^2*W^4*D^2*Z^2
    + 240*F^2*W^4*D^4
    + 448*F^2*W^6*Z^2
    + 224*F^2*W^6*D^2
    + 56*F^2*W^8
    + 8*F^4*D^4*Z^4
    + 32*F^4*D^6*Z^2
    + 28*F^4*D^8
    + 16*F^4*W^2*D^2*Z^4
    + 48*F^4*W^2*D^4*Z^2
    + 16*F^4*W^2*D^6
    + 56*F^4*W^4*Z^4

/-- Part 3 of the nonnegative remainder of `pairT_sq`. -/
noncomputable def pairR3 (E F W D Z : ℝ) : ℝ :=
  192*F^4*W^4*D^2*Z^2
    + 72*F^4*W^4*D^4
    + 112*F^4*W^6*Z^2
    + 80*F^4*W^6*D^2
    + 28*F^4*W^8
    + 40*E^2*D^4*Z^4
    + 160*E^2*D^6*Z^2
    + 152*E^2*D^8
    + 80*E^2*W^2*D^2*Z^4
    + 192*E^2*W^2*D^4*Z^2
    + 32*E^2*W^2*D^6
    + 280*E^2*W^4*Z^4
    + 864*E^2*W^4*D^2*Z^2
    + 240*E^2*W^4*D^4

/-- Part 4 of the nonnegative remainder of `pairT_sq`. -/
noncomputable def pairR4 (E F W D Z : ℝ) : ℝ :=
  448*E^2*W^6*Z^2
    + 224*E^2*W^6*D^2
    + 56*E^2*W^8
    + 68*E^2*F^2*D^4*Z^4
    + 272*E^2*F^2*D^6*Z^2
    + 148*E^2*F^2*D^8
    + 136*E^2*F^2*W^2*D^2*Z^4
    + 624*E^2*F^2*W^2*D^4*Z^2
    + 208*E^2*F^2*W^2*D^6
    + 476*E^2*F^2*W^4*Z^4
    + 2064*E^2*F^2*W^4*D^2*Z^2
    + 648*E^2*F^2*W^4*D^4
    + 1456*E^2*F^2*W^6*Z^2
    + 752*E^2*F^2*W^6*D^2

/-- Part 5 of the nonnegative remainder of `pairT_sq`. -/
noncomputable def pairR5 (E F W D Z : ℝ) : ℝ :=
  196*E^2*F^2*W^8
    + 16*E^2*F^4*D^4*Z^4
    + 64*E^2*F^4*D^6*Z^2
    + 32*E^2*F^4*D^8
    + 32*E^2*F^4*W^2*D^2*Z^4
    + 168*E^2*F^4*W^2*D^4*Z^2
    + 80*E^2*F^4*W^2*D^6
    + 112*E^2*F^4*W^4*Z^4
    + 528*E^2*F^4*W^4*D^2*Z^2
    + 240*E^2*F^4*W^4*D^4
    + 392*E^2*F^4*W^6*Z^2
    + 304*E^2*F^4*W^6*D^2
    + 112*E^2*F^4*W^8
    + 8*E^4*D^4*Z^4

/-- Part 6 of the nonnegative remainder of `pairT_sq`. -/
noncomputable def pairR6 (E F W D Z : ℝ) : ℝ :=
  32*E^4*D^6*Z^2
    + 28*E^4*D^8
    + 16*E^4*W^2*D^2*Z^4
    + 48*E^4*W^2*D^4*Z^2
    + 16*E^4*W^2*D^6
    + 56*E^4*W^4*Z^4
    + 192*E^4*W^4*D^2*Z^2
    + 72*E^4*W^4*D^4
    + 112*E^4*W^6*Z^2
    + 80*E^4*W^6*D^2
    + 28*E^4*W^8
    + 16*E^4*F^2*D^4*Z^4
    + 64*E^4*F^2*D^6*Z^2
    + 32*E^4*F^2*D^8

/-- Part 7 of the nonnegative remainder of `pairT_sq`. -/
noncomputable def pairR7 (E F W D Z : ℝ) : ℝ :=
  32*E^4*F^2*W^2*D^2*Z^4
    + 168*E^4*F^2*W^2*D^4*Z^2
    + 80*E^4*F^2*W^2*D^6
    + 112*E^4*F^2*W^4*Z^4
    + 528*E^4*F^2*W^4*D^2*Z^2
    + 240*E^4*F^2*W^4*D^4
    + 392*E^4*F^2*W^6*Z^2
    + 304*E^4*F^2*W^6*D^2
    + 112*E^4*F^2*W^8
    + 4*E^4*F^4*D^4*Z^4
    + 16*E^4*F^4*D^6*Z^2
    + 8*E^4*F^4*D^8
    + 8*E^4*F^4*W^2*D^2*Z^4
    + 48*E^4*F^4*W^2*D^4*Z^2

/-- Part 8 of the nonnegative remainder of `pairT_sq`. -/
noncomputable def pairR8 (E F W D Z : ℝ) : ℝ :=
  32*E^4*F^4*W^2*D^6
    + 28*E^4*F^4*W^4*Z^4
    + 144*E^4*F^4*W^4*D^2*Z^2
    + 96*E^4*F^4*W^4*D^4
    + 112*E^4*F^4*W^6*Z^2
    + 128*E^4*F^4*W^6*D^2
    + 56*E^4*F^4*W^8

/-- `pairT` at squared arguments: a remainder with nonnegative coefficients. -/
lemma pairT_sq (E F W D Z : ℝ) :
    pairT (E ^ 2) (F ^ 2) (W ^ 2) (D ^ 2) (Z ^ 2)
      = 28 * (W ^ 2) ^ 4 + 180 * (D ^ 2) ^ 4 + 8 * D ^ 4 * (W ^ 2 - D ^ 2) ^ 2
        + (pairR1 E F W D Z + pairR2 E F W D Z + pairR3 E F W D Z + pairR4 E F W D Z + pairR5 E F W D Z + pairR6 E F W D Z + pairR7 E F W D Z + pairR8 E F W D Z) := by
  unfold pairT pairR1 pairR2 pairR3 pairR4 pairR5 pairR6 pairR7 pairR8; ring

/-- `pairT ≥ 28 w⁴ + 180 d⁴` for nonnegative arguments. -/
lemma pairT_ge (e f w d z : ℝ) (he : 0 ≤ e) (hf : 0 ≤ f) (hw : 0 ≤ w) (hd : 0 ≤ d)
    (hz : 0 ≤ z) : 28 * w ^ 4 + 180 * d ^ 4 ≤ pairT e f w d z := by
  obtain ⟨E, rfl⟩ : ∃ E, e = E ^ 2 := ⟨√e, (Real.sq_sqrt he).symm⟩
  obtain ⟨F, rfl⟩ : ∃ F, f = F ^ 2 := ⟨√f, (Real.sq_sqrt hf).symm⟩
  obtain ⟨W, rfl⟩ : ∃ W, w = W ^ 2 := ⟨√w, (Real.sq_sqrt hw).symm⟩
  obtain ⟨D, rfl⟩ : ∃ D, d = D ^ 2 := ⟨√d, (Real.sq_sqrt hd).symm⟩
  obtain ⟨Z, rfl⟩ : ∃ Z, z = Z ^ 2 := ⟨√z, (Real.sq_sqrt hz).symm⟩
  rw [pairT_sq]
  have h1 : 0 ≤ 8 * D ^ 4 * (W ^ 2 - D ^ 2) ^ 2 := by positivity
  have r1 : 0 ≤ pairR1 E F W D Z := by unfold pairR1; positivity
  have r2 : 0 ≤ pairR2 E F W D Z := by unfold pairR2; positivity
  have r3 : 0 ≤ pairR3 E F W D Z := by unfold pairR3; positivity
  have r4 : 0 ≤ pairR4 E F W D Z := by unfold pairR4; positivity
  have r5 : 0 ≤ pairR5 E F W D Z := by unfold pairR5; positivity
  have r6 : 0 ≤ pairR6 E F W D Z := by unfold pairR6; positivity
  have r7 : 0 ≤ pairR7 E F W D Z := by unfold pairR7; positivity
  have r8 : 0 ≤ pairR8 E F W D Z := by unfold pairR8; positivity
  linarith

/-- The pair functional of one row `c₀ + c₁ X + c₂ X²` at `p = 8`, for two reciprocal pairs of
roots with `u = x + x⁻¹` and `v = y + y⁻¹`: the weights of `a₂ + a₆`, `a₃ + a₅` and `a₄`. -/
noncomputable def pairV (c0 c1 c2 u v : ℝ) : ℝ :=
  (4 * c0 ^ 3 * c2 + 6 * c0 ^ 2 * c1 ^ 2 + (4 * c0 * c2 ^ 3 + 6 * c1 ^ 2 * c2 ^ 2))
      * (u ^ 2 * v ^ 2 + u * v - 2 * u ^ 2 - 2 * v ^ 2 + 6)
    + (4 * c0 * c1 ^ 3 + 12 * c0 ^ 2 * c1 * c2 + (4 * c1 ^ 3 * c2 + 12 * c0 * c1 * c2 ^ 2))
      * (u * v * (u + v))
    + (c1 ^ 4 + 12 * c0 * c1 ^ 2 * c2 + 6 * c0 ^ 2 * c2 ^ 2) * (2 * (u ^ 2 + u * v + v ^ 2 - 3))

/-- For a positive-semidefinite row and `u, v ≥ 2`, the pair functional is nonnegative, and
positive when `c₀ c₂ > 0`. -/
lemma pairV_nonneg (c0 c1 c2 u v : ℝ) (h0 : 0 ≤ c0) (h2 : 0 ≤ c2) (h1 : c1 ^ 2 ≤ 4 * c0 * c2)
    (hu : 2 ≤ u) (hv : 2 ≤ v) :
    0 ≤ pairV c0 c1 c2 u v ∧ (0 < c0 * c2 → 0 < pairV c0 c1 c2 u v) := by
  set p := √(c0 * c2) with hpdef
  have hp0 : 0 ≤ p := Real.sqrt_nonneg _
  have hp2 : p ^ 2 = c0 * c2 := Real.sq_sqrt (by positivity)
  set w := |c1| / 2 with hwdef
  have hw0 : 0 ≤ w := by positivity
  have hw2 : c1 ^ 2 = (2 * w) ^ 2 := by rw [hwdef]; rw [show 2 * (|c1| / 2) = |c1| by ring, sq_abs]
  have hwp : w ≤ p := by nlinarith
  have hS : c0 + c2 = 2 * p + (c0 + c2 - 2 * p) := by ring
  have hz : 0 ≤ c0 + c2 - 2 * p := by nlinarith [sq_nonneg (c0 - c2)]
  have hc1 : 0 ≤ c1 + 2 * w := by
    rw [hwdef]; have := neg_abs_le c1; linarith
  have key : pairV c0 c1 c2 u v = pairT (u - 2) (v - 2) w (p - w) (c0 + c2 - 2 * p)
      + (c1 + 2 * w) * (c0 + c2) * (4 * c1 ^ 2 + 12 * (c0 * c2)) * (u * v * (u + v)) := by
    have eA : 4 * c0 ^ 3 * c2 + 6 * c0 ^ 2 * c1 ^ 2 + (4 * c0 * c2 ^ 3 + 6 * c1 ^ 2 * c2 ^ 2)
        = (4 * (c0 * c2) + 6 * c1 ^ 2) * ((c0 + c2) ^ 2 - 2 * (c0 * c2)) := by ring
    have eB : 4 * c0 * c1 ^ 3 + 12 * c0 ^ 2 * c1 * c2 + (4 * c1 ^ 3 * c2 + 12 * c0 * c1 * c2 ^ 2)
        = c1 * (c0 + c2) * (4 * c1 ^ 2 + 12 * (c0 * c2)) := by ring
    have eC : c1 ^ 4 + 12 * c0 * c1 ^ 2 * c2 + 6 * c0 ^ 2 * c2 ^ 2
        = (c1 ^ 2) ^ 2 + 12 * (c0 * c2) * c1 ^ 2 + 6 * (c0 * c2) ^ 2 := by ring
    unfold pairV pairT
    rw [eA, eB, eC, ← hp2, hw2]
    rw [hS]; ring
  have hT := pairT_ge (u - 2) (v - 2) w (p - w) (c0 + c2 - 2 * p) (by linarith) (by linarith)
    hw0 (by linarith) hz
  have hextra : 0 ≤ (c1 + 2 * w) * (c0 + c2) * (4 * c1 ^ 2 + 12 * (c0 * c2)) * (u * v * (u + v)) := by
    have : 0 ≤ u * v * (u + v) := by positivity
    have : 0 ≤ c0 + c2 := by positivity
    have : 0 ≤ 4 * c1 ^ 2 + 12 * (c0 * c2) := by positivity
    positivity
  have h4 : 0 ≤ 28 * w ^ 4 + 180 * (p - w) ^ 4 := by positivity
  refine ⟨by rw [key]; linarith, fun hpos => ?_⟩
  have hp : 0 < p := Real.sqrt_pos.2 hpos
  have hstrict : 0 < 28 * w ^ 4 + 180 * (p - w) ^ 4 := by
    rcases hw0.lt_or_eq with hw | hw
    · have : 0 < w ^ 4 := by positivity
      have : 0 ≤ (p - w) ^ 4 := by positivity
      linarith
    · rw [← hw, sub_zero]; positivity
  rw [key]; linarith

/-- The row form `W(x) = q(x)⁴ + q̃(x)⁴ − (1 + x⁸)(c₀⁴ + c₂⁴)`, `q̃` the reversed quadratic. -/
noncomputable def pairW (c0 c1 c2 x : ℝ) : ℝ :=
  (c0 + c1 * x + c2 * x ^ 2) ^ 4 + (c2 + c1 * x + c0 * x ^ 2) ^ 4 - (1 + x ^ 8) * (c0 ^ 4 + c2 ^ 4)

/-- The cross combination of two points eliminates the coefficients `a₁ + a₇`:
`W(x)(y + y⁷) − W(y)(x + x⁷) = x⁴ y⁴ (v − u) · pairV`. -/
lemma pairW_cross (c0 c1 c2 x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    pairW c0 c1 c2 x * (y + y ^ 7) - pairW c0 c1 c2 y * (x + x ^ 7)
      = x ^ 4 * y ^ 4 * ((y + y⁻¹) - (x + x⁻¹)) * pairV c0 c1 c2 (x + x⁻¹) (y + y⁻¹) := by
  unfold pairW pairV
  field_simp
  ring


/-- `x + x⁻¹` decreases on `(0, 1]`. -/
lemma add_inv_lt_of_lt {x y : ℝ} (hy : 0 < y) (hyx : y < x) (hx1 : x ≤ 1) :
    x + x⁻¹ < y + y⁻¹ := by
  have hx : 0 < x := hy.trans hyx
  have hxy : x * y < 1 := by nlinarith
  have key : (y + y⁻¹) - (x + x⁻¹) = (x - y) * (1 - x * y) / (x * y) := by
    field_simp; ring
  have : 0 < (x - y) * (1 - x * y) / (x * y) := by
    apply div_pos _ (mul_pos hx hy); apply mul_pos <;> linarith
  linarith

lemma two_le_add_inv {x : ℝ} (hx : 0 < x) : 2 ≤ x + x⁻¹ := by
  have key : x + x⁻¹ - 2 = (x - 1) ^ 2 / x := by field_simp; ring
  have : 0 ≤ (x - 1) ^ 2 / x := by positivity
  linarith

/-- At `p = 8`, two reciprocal pairs of grid roots force disjoint supports: if the grid points
`x_l < x_k ≤ 1` are both roots of the face polynomial with their reciprocals, the pair
functional `pairV` vanishes on every row. -/
lemma disjoint_of_admissible_face_p8_of_pairs {m : ℕ} (N : ℕ) (hN : 0 < N) (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ N →
      ∑ i, ‖((encW 4 N k : ℝ) : ℂ) * a i + ((encW 4 N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1)
    (k l : ℕ) (hk0 : 0 < k) (hkN : k < N) (hl0 : 0 < l) (hlN : l < N)
    (hlk : faceX 4 N l < faceX 4 N k) (hk1 : faceX 4 N k ≤ 1) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  set c0 : Fin m → ℝ := fun i => ‖b i‖ ^ 2
  set c1 : Fin m → ℝ := fun i => 2 * (a i * (starRingEnd ℂ) (b i)).re
  set c2 : Fin m → ℝ := fun i => ‖a i‖ ^ 2
  have hA : ∑ i, c2 i ^ 4 = 1 := by
    simpa [c2, ← pow_mul] using face_norm_left 4 N (by norm_num) hN.ne' a b h
  have hB : ∑ i, c0 i ^ 4 = 1 := by
    simpa [c0, ← pow_mul] using face_norm_right 4 N (by norm_num) hN.ne' a b h
  have heval : ∀ z : ℝ, (faceP 4 a b).eval z
      = ∑ i, (c0 i + c1 i * z + c2 i * z ^ 2) ^ 4 - z ^ 8 - 1 := by
    intro z
    simp only [faceP, eval_sub, eval_finsetSum, eval_pow, quad_eval, eval_X, eval_one]
    rfl
  -- each grid point with its reciprocal gives `∑ W = 0`
  have hsumW : ∀ j, 0 < j → j < N → ∑ i, pairW (c0 i) (c1 i) (c2 i) (faceX 4 N j) = 0 := by
    intro j hj0 hjN
    set z := faceX 4 N j
    have hz : 0 < z := faceX_pos 4 N (by norm_num) j hj0 hjN
    have hr1 := faceP_root 4 N a b (by norm_num) hN h j hjN
    have hr2 := faceP_root 4 N a b (by norm_num) hN h (N - j) (by omega)
    have hinv : faceX 4 N (N - j) = z⁻¹ := by
      have := faceX_mul_symm 4 N (by norm_num) j hj0 hjN
      exact eq_inv_of_mul_eq_one_right this
    rw [heval] at hr1
    rw [hinv, heval] at hr2
    have hrev : ∀ i, z ^ 8 * (c0 i + c1 i * z⁻¹ + c2 i * z⁻¹ ^ 2) ^ 4
        = (c2 i + c1 i * z + c0 i * z ^ 2) ^ 4 := by
      intro i; field_simp; ring
    have h2' : ∑ i, (c2 i + c1 i * z + c0 i * z ^ 2) ^ 4 - 1 - z ^ 8 = 0 := by
      have : z ^ 8 * (∑ i, (c0 i + c1 i * z⁻¹ + c2 i * z⁻¹ ^ 2) ^ 4 - z⁻¹ ^ 8 - 1) = 0 := by
        rw [hr2, mul_zero]
      rw [mul_sub, mul_sub, Finset.mul_sum] at this
      simp only [hrev] at this
      have hz8 : z ^ 8 * z⁻¹ ^ 8 = 1 := by rw [← mul_pow, mul_inv_cancel₀ hz.ne', one_pow]
      linarith
    unfold pairW
    rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_add_distrib,
      hA, hB]
    linarith
  set x := faceX 4 N k
  set y := faceX 4 N l
  have hy : 0 < y := faceX_pos 4 N (by norm_num) l hl0 hlN
  have hx : 0 < x := hy.trans hlk
  have huv : x + x⁻¹ < y + y⁻¹ := add_inv_lt_of_lt hy hlk hk1
  have hu2 : 2 ≤ x + x⁻¹ := two_le_add_inv hx
  have hv2 : 2 ≤ y + y⁻¹ := two_le_add_inv hy
  have hfac : 0 < x ^ 4 * y ^ 4 * ((y + y⁻¹) - (x + x⁻¹)) := by
    have : 0 < (y + y⁻¹) - (x + x⁻¹) := by linarith
    positivity
  have hrow : ∀ i, 0 ≤ c0 i ∧ 0 ≤ c2 i ∧ c1 i ^ 2 ≤ 4 * c0 i * c2 i := by
    intro i
    refine ⟨by positivity, by positivity, ?_⟩
    have := re_sq_le (a := a i) (b := b i)
    simp only [c0, c1, c2]; nlinarith
  have hcross : ∑ i, (pairW (c0 i) (c1 i) (c2 i) x * (y + y ^ 7)
      - pairW (c0 i) (c1 i) (c2 i) y * (x + x ^ 7)) = 0 := by
    rw [Finset.sum_sub_distrib, ← Finset.sum_mul, ← Finset.sum_mul, hsumW k hk0 hkN,
      hsumW l hl0 hlN]; ring
  simp only [pairW_cross _ _ _ _ _ hx.ne' hy.ne'] at hcross
  have hnn : ∀ i ∈ (Finset.univ : Finset (Fin m)), 0 ≤ x ^ 4 * y ^ 4 * ((y + y⁻¹) - (x + x⁻¹))
      * pairV (c0 i) (c1 i) (c2 i) (x + x⁻¹) (y + y⁻¹) := by
    intro i _
    obtain ⟨h0, h2, h1⟩ := hrow i
    exact mul_nonneg hfac.le (pairV_nonneg _ _ _ _ _ h0 h2 h1 hu2 hv2).1
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 hcross
  intro i
  obtain ⟨h0, h2, h1⟩ := hrow i
  have hi := hz i (Finset.mem_univ _)
  have hV : pairV (c0 i) (c1 i) (c2 i) (x + x⁻¹) (y + y⁻¹) = 0 := by
    rcases mul_eq_zero.1 hi with h' | h'
    · exact absurd h' hfac.ne'
    · exact h'
  have hprod : c0 i * c2 i = 0 := by
    by_contra hne
    have hpos : 0 < c0 i * c2 i := lt_of_le_of_ne (mul_nonneg h0 h2) (Ne.symm hne)
    have := (pairV_nonneg _ _ _ _ _ h0 h2 h1 hu2 hv2).2 hpos
    rw [hV] at this; exact lt_irrefl _ this
  rcases mul_eq_zero.1 hprod with h' | h'
  · right; simpa [c0] using h'
  · left; simpa [c2] using h'

lemma lt_of_pow_eight_lt {x y : ℝ} (h : x ^ 8 < y ^ 8) (hy : 0 ≤ y) : x < y := by
  by_contra hle
  push Not at hle
  have := pow_le_pow_left₀ hy hle 8
  linarith

lemma le_of_pow_eight_le {x y : ℝ} (h : x ^ 8 ≤ y ^ 8) (hy : 0 ≤ y) : x ≤ y := by
  by_contra hlt
  push Not at hlt
  have := pow_lt_pow_left₀ hlt hy (by norm_num : (8 : ℕ) ≠ 0)
  linarith

/-- B, cell `N = 4` at `p = 8`. -/
theorem disjoint_of_admissible_face_p8_N4 {m : ℕ} (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ 4 →
      ∑ i, ‖((encW 4 4 k : ℝ) : ℂ) * a i + ((encW 4 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  have p1 := faceX_pow 4 4 (by norm_num) 1 (by norm_num)
  have p2 := faceX_pow 4 4 (by norm_num) 2 (by norm_num)
  norm_num at p1 p2
  have h2 : 0 ≤ faceX 4 4 2 := (faceX_pos 4 4 (by norm_num) 2 (by norm_num) (by norm_num)).le
  exact disjoint_of_admissible_face_p8_of_pairs 4 (by norm_num) a b h 2 1 (by norm_num)
    (by norm_num) (by norm_num) (by norm_num) (lt_of_pow_eight_lt (by rw [p1, p2]; norm_num) h2)
    (le_of_pow_eight_le (by rw [p2]; norm_num) zero_le_one)

/-- B, cell `N = 5` at `p = 8`. -/
theorem disjoint_of_admissible_face_p8_N5 {m : ℕ} (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ 5 →
      ∑ i, ‖((encW 4 5 k : ℝ) : ℂ) * a i + ((encW 4 5 (5 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) :
    ∀ i, a i = 0 ∨ b i = 0 := by
  have p1 := faceX_pow 4 5 (by norm_num) 1 (by norm_num)
  have p2 := faceX_pow 4 5 (by norm_num) 2 (by norm_num)
  norm_num at p1 p2
  have h2 : 0 ≤ faceX 4 5 2 := (faceX_pos 4 5 (by norm_num) 2 (by norm_num) (by norm_num)).le
  exact disjoint_of_admissible_face_p8_of_pairs 5 (by norm_num) a b h 2 1 (by norm_num)
    (by norm_num) (by norm_num) (by norm_num) (lt_of_pow_eight_lt (by rw [p1, p2]; norm_num) h2)
    (le_of_pow_eight_le (by rw [p2]; norm_num) zero_le_one)

/-! ### Controls -/

/-- K-mono: the identity is admissible in the matrix form of T1, at every `r ≥ 1`
and every `N ≥ 1`, so T1's hypothesis is satisfiable. -/
theorem identity_admissible {n : ℕ} (r N : ℕ) (hr : r ≠ 0) (hN : N ≠ 0) :
    ∀ μ : Fin n → ℕ, ∑ j, μ j = N →
      ∑ i, ‖∑ j, (1 : Matrix (Fin n) (Fin n) ℂ) i j
        * (((μ j : ℝ) / N) ^ ((1 : ℝ) / (2 * r)) : ℝ)‖ ^ (2 * r) = 1 := by
  intro μ hμ
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN
  have e : ∀ i, ‖∑ j, (1 : Matrix (Fin n) (Fin n) ℂ) i j
        * (((μ j : ℝ) / N) ^ ((1 : ℝ) / (2 * r)) : ℝ)‖ ^ (2 * r) = (μ i : ℝ) / N := by
    intro i
    rw [Finset.sum_eq_single i (fun j _ hj => by simp [Matrix.one_apply_ne' hj])
      (by simp), Matrix.one_apply_eq, one_mul, norm_real_evenpow]
    exact root_pow r hr (by positivity)
  rw [Finset.sum_congr rfl (fun i _ => e i), ← Finset.sum_div, ← Nat.cast_sum, hμ, div_self hNR]

/-- K-mono: a permutation with a phase, columns `(0, 1)` and `(i, 0)`, is admissible
on every face, at every `r ≥ 1` and `N ≥ 1`. -/
theorem permPhase_face_admissible (r N : ℕ) (hr : r ≠ 0) (hN : N ≠ 0) (k : ℕ) (hk : k ≤ N) :
    ∑ i : Fin 2, ‖((encW r N k : ℝ) : ℂ) * ![0, 1] i
      + ((encW r N (N - k) : ℝ) : ℂ) * ![Complex.I, 0] i‖ ^ (2 * r) = 1 := by
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN
  rw [Fin.sum_univ_two]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, mul_zero, zero_add,
    add_zero, mul_one, norm_mul, Complex.norm_I, norm_real_evenpow]
  rw [encW_pow r N _ hr, encW_pow r N _ hr, Nat.cast_sub hk, ← add_div, sub_add_cancel,
    div_self hNR]

/-- K-quad and T4: at `p = 2` the non-monomial `hadamard` is admissible on every face,
for every `N ≥ 1`; T1 fails at `r = 1`. -/
theorem hadamard_face_admissible (N : ℕ) (hN : 1 ≤ N) (k : ℕ) (hk : k ≤ N) :
    ∑ i : Fin 2, ‖((encW 1 N k : ℝ) : ℂ) * OIBridge.C5Discovery.hadamard i 0
      + ((encW 1 N (N - k) : ℝ) : ℂ) * OIBridge.C5Discovery.hadamard i 1‖ ^ 2 = 1 := by
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  set s := encW 1 N k
  set t := encW 1 N (N - k)
  have hs : s ^ 2 = k / N := by simpa using encW_pow 1 N k one_ne_zero
  have ht : t ^ 2 = ((N - k : ℕ) : ℝ) / N := by simpa using encW_pow 1 N (N - k) one_ne_zero
  have hst : s ^ 2 + t ^ 2 = 1 := by
    rw [hs, ht, Nat.cast_sub hk, ← add_div, add_sub_cancel, div_self hNR]
  have hh : ((Real.sqrt 2)⁻¹ : ℝ) ^ 2 = 1 / 2 := by
    rw [inv_pow, Real.sq_sqrt (by norm_num)]; norm_num
  rw [Fin.sum_univ_two]
  simp only [OIBridge.C5Discovery.hadamard_apply, OIBridge.C5Discovery.hc]
  simp only [Fin.isValue, zero_ne_one, false_and, if_false, true_and, if_true, and_false]
  have e1 : (s : ℂ) * (((Real.sqrt 2)⁻¹ : ℝ) : ℂ) + (t : ℂ) * (((Real.sqrt 2)⁻¹ : ℝ) : ℂ)
      = (((s + t) * (Real.sqrt 2)⁻¹ : ℝ) : ℂ) := by push_cast; ring
  have e2 : (s : ℂ) * (((Real.sqrt 2)⁻¹ : ℝ) : ℂ) + (t : ℂ) * -(((Real.sqrt 2)⁻¹ : ℝ) : ℂ)
      = (((s - t) * (Real.sqrt 2)⁻¹ : ℝ) : ℂ) := by push_cast; ring
  rw [e1, e2, Complex.norm_real, Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs,
    sq_abs, sq_abs, mul_pow, mul_pow, hh]
  nlinarith [hst]

/-- K-quad: the two columns of `hadamard` overlap, so it is not disjoint-column. -/
theorem hadamard_columns_overlap :
    ∃ i, OIBridge.C5Discovery.hadamard i 0 ≠ 0 ∧ OIBridge.C5Discovery.hadamard i 1 ≠ 0 :=
  ⟨0, by simp [OIBridge.C5Discovery.hadamard_apply, OIBridge.C5Discovery.hc_ne_zero],
    by simp [OIBridge.C5Discovery.hadamard_apply, OIBridge.C5Discovery.hc_ne_zero]⟩

/-- K-lin and T4: at `p = 1` every column-stochastic real matrix keeps the readout
normalized on every counting input, at every `N ≥ 1`. -/
theorem stochastic_admissible_p1 {m n : ℕ} (N : ℕ) (hN : N ≠ 0) (A : Matrix (Fin m) (Fin n) ℝ)
    (hA0 : ∀ i j, 0 ≤ A i j) (hA1 : ∀ j, ∑ i, A i j = 1) :
    ∀ μ : Fin n → ℕ, ∑ j, μ j = N → ∑ i, |∑ j, A i j * ((μ j : ℝ) / N)| = 1 := by
  intro μ hμ
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN
  rw [Finset.sum_congr rfl (fun i _ => abs_of_nonneg (Finset.sum_nonneg
    (fun j _ => mul_nonneg (hA0 i j) (by positivity))))]
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul, hA1, one_mul]
  rw [← Finset.sum_div, div_eq_one_iff_eq hNR]; exact_mod_cast hμ

/-- The non-monomial column-stochastic matrix with every entry `1/2`. -/
noncomputable def halfMat : Matrix (Fin 2) (Fin 2) ℝ := fun _ _ => 1 / 2

/-- K-lin: `halfMat` is not monomial and is `(1, 4)`-admissible. -/
theorem half_admissible_p1_N4 :
    (∃ i, halfMat i 0 ≠ 0 ∧ halfMat i 1 ≠ 0) ∧
    ∀ μ : Fin 2 → ℕ, ∑ j, μ j = 4 → ∑ i, |∑ j, halfMat i j * ((μ j : ℝ) / 4)| = 1 := by
  refine ⟨⟨0, by norm_num [halfMat], by norm_num [halfMat]⟩, ?_⟩
  have := stochastic_admissible_p1 (m := 2) 4 (by norm_num) halfMat
    (fun _ _ => by norm_num [halfMat]) (fun _ => by norm_num [halfMat, Fin.sum_univ_two])
  exact_mod_cast this

/-- K-thresh: at `p = 4` the bound `2r ≤ N` of T1 cannot be weakened to `N = 2r - 1`. -/
theorem not_forced_p4_N3 :
    ¬ ∀ a b : Fin 2 → ℂ, (∀ k : ℕ, k ≤ 3 →
        ∑ i, ‖((encW 2 3 k : ℝ) : ℂ) * a i + ((encW 2 3 (3 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 2) = 1) →
      ∀ i, a i = 0 ∨ b i = 0 := by
  intro hall
  obtain ⟨a, b, ⟨i, ha, hb⟩, h⟩ := exists_nondisjoint_admissible_N3 2 le_rfl
  rcases hall a b h i with h' | h'
  · exact ha h'
  · exact hb h'

end OIBorn.ExpThreshold

#print axioms OIBorn.ExpThreshold.face_norm_left
#print axioms OIBorn.ExpThreshold.face_norm_right
#print axioms OIBorn.ExpThreshold.disjoint_of_admissible_face
#print axioms OIBorn.ExpThreshold.disjointCols_of_admissible
#print axioms OIBorn.ExpThreshold.exists_nondisjoint_admissible_N2
#print axioms OIBorn.ExpThreshold.exists_nondisjoint_admissible_N3
#print axioms OIBorn.ExpThreshold.disjoint_of_admissible_face_p6_N4
#print axioms OIBorn.ExpThreshold.disjoint_of_admissible_face_p6_N5
#print axioms OIBorn.ExpThreshold.identity_admissible
#print axioms OIBorn.ExpThreshold.permPhase_face_admissible
#print axioms OIBorn.ExpThreshold.hadamard_face_admissible
#print axioms OIBorn.ExpThreshold.stochastic_admissible_p1
#print axioms OIBorn.ExpThreshold.half_admissible_p1_N4
#print axioms OIBorn.ExpThreshold.not_forced_p4_N3
#print axioms OIBorn.ExpThreshold.disjoint_of_admissible_points
#print axioms OIBorn.ExpThreshold.fewer_points_force_r3
#print axioms OIBorn.ExpThreshold.hadamard_columns_overlap
#print axioms OIBorn.ExpThreshold.disjoint_of_admissible_five_points_p6
#print axioms OIBorn.ExpThreshold.exists_nonforcing_four_points_p6
#print axioms OIBorn.ExpThreshold.disjoint_of_admissible_face_p8_N6
#print axioms OIBorn.ExpThreshold.disjoint_of_admissible_face_p8_N7
#print axioms OIBorn.ExpThreshold.disjoint_of_admissible_face_p8_N4
#print axioms OIBorn.ExpThreshold.disjoint_of_admissible_face_p8_N5

/-! ## General exponent `p = 2r`: row form and controls (GENEXP-PLAN.md)

The registered targets of GENEXP-PLAN §3 (`pairWr_cross_pos`, `disjoint_of_admissible_face_of_pairs`,
`disjoint_of_admissible_face_N4`, `_N5`, `disjoint_of_admissible_face_four_le` and their
refutation forms) are not stated here: none is proved, and an unproved target carries no
placeholder proof. This section holds the row form and the controls, which hold whether or not
any target is proved. -/

namespace OIBorn.ExpThreshold

/-- Row form at exponent 2r; at r = 4 it is `pairW`. -/
noncomputable def pairWr (r : ℕ) (c0 c1 c2 x : ℝ) : ℝ :=
  (c0 + c1 * x + c2 * x ^ 2) ^ r + (c2 + c1 * x + c0 * x ^ 2) ^ r
    - (1 + x ^ (2 * r)) * (c0 ^ r + c2 ^ r)

/-- C-fid: at `r = 4` the general row form is `pairW`. -/
lemma pairWr_four (c0 c1 c2 x : ℝ) : pairWr 4 c0 c1 c2 x = pairW c0 c1 c2 x := by
  unfold pairWr pairW
  norm_num

/-- CC-row1: at `r = 1` the cross combination vanishes identically, so the strict clause of
`pairWr_cross_pos` fails there (for example at the row `(1, 0, 1)`). -/
lemma pairWr_cross_r1 : ∀ c0 c1 c2 x y : ℝ,
    pairWr 1 c0 c1 c2 x * (y + y ^ (2 * 1 - 1)) - pairWr 1 c0 c1 c2 y * (x + x ^ (2 * 1 - 1))
      = 0 := by
  intro c0 c1 c2 x y
  norm_num [pairWr]
  ring

/-! C-fid: the G4 statement at `r = 2, 3, 4` against the reviewed cells. Each side is written
out; the proof is numeral normalization, and invokes neither side's theorem. -/

example :
    (∀ {m : ℕ}, 2 ≤ 2 → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 4 →
        ∑ i, ‖((encW 2 4 k : ℝ) : ℂ) * a i + ((encW 2 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 2) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) ↔
    (∀ {m : ℕ}, 2 ≤ 2 → 2 * 2 ≤ 4 → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 4 →
        ∑ i, ‖((encW 2 4 k : ℝ) : ℂ) * a i + ((encW 2 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 2) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) := by
  norm_num

example :
    (∀ {m : ℕ}, 2 ≤ 2 → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 5 →
        ∑ i, ‖((encW 2 5 k : ℝ) : ℂ) * a i + ((encW 2 5 (5 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 2) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) ↔
    (∀ {m : ℕ}, 2 ≤ 2 → 2 * 2 ≤ 5 → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 5 →
        ∑ i, ‖((encW 2 5 k : ℝ) : ℂ) * a i + ((encW 2 5 (5 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 2) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) := by
  norm_num

example :
    (∀ {m : ℕ}, 2 ≤ 3 → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 4 →
        ∑ i, ‖((encW 3 4 k : ℝ) : ℂ) * a i + ((encW 3 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) ↔
    (∀ {m : ℕ} (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 4 →
        ∑ i, ‖((encW 3 4 k : ℝ) : ℂ) * a i + ((encW 3 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) := by
  norm_num

example :
    (∀ {m : ℕ}, 2 ≤ 3 → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 5 →
        ∑ i, ‖((encW 3 5 k : ℝ) : ℂ) * a i + ((encW 3 5 (5 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) ↔
    (∀ {m : ℕ} (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 5 →
        ∑ i, ‖((encW 3 5 k : ℝ) : ℂ) * a i + ((encW 3 5 (5 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) := by
  norm_num

example :
    (∀ {m : ℕ}, 2 ≤ 4 → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 4 →
        ∑ i, ‖((encW 4 4 k : ℝ) : ℂ) * a i + ((encW 4 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) ↔
    (∀ {m : ℕ} (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 4 →
        ∑ i, ‖((encW 4 4 k : ℝ) : ℂ) * a i + ((encW 4 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) := by
  norm_num

example :
    (∀ {m : ℕ}, 2 ≤ 4 → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 5 →
        ∑ i, ‖((encW 4 5 k : ℝ) : ℂ) * a i + ((encW 4 5 (5 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) ↔
    (∀ {m : ℕ} (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 5 →
        ∑ i, ‖((encW 4 5 k : ℝ) : ℂ) * a i + ((encW 4 5 (5 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) := by
  norm_num

/-! C-fid: the GT statement at `N = 4` against the G4 statement, for every `r`. -/

example (r : ℕ) :
    (∀ {m : ℕ}, 2 ≤ r → 4 ≤ 4 → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 4 →
        ∑ i, ‖((encW r 4 k : ℝ) : ℂ) * a i + ((encW r 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) ↔
    (∀ {m : ℕ}, 2 ≤ r → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ 4 →
        ∑ i, ‖((encW r 4 k : ℝ) : ℂ) * a i + ((encW r 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) := by
  norm_num

/-! C-fid: the GT statement at `r = 4` against `disjoint_of_admissible_face_p8_of_six_le`, for
every `N ≥ 6`. -/

example (N : ℕ) (hN6 : 6 ≤ N) :
    (∀ {m : ℕ}, 2 ≤ 4 → 4 ≤ N → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ N →
        ∑ i, ‖((encW 4 N k : ℝ) : ℂ) * a i + ((encW 4 N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) ↔
    (∀ {m : ℕ}, 6 ≤ N → ∀ (a b : Fin m → ℂ),
      (∀ k : ℕ, k ≤ N →
        ∑ i, ‖((encW 4 N k : ℝ) : ℂ) * a i + ((encW 4 N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) →
      ∀ i, a i = 0 ∨ b i = 0) := by
  have h4 : 4 ≤ N := by omega
  simp only [h4, hN6, Nat.reduceLeDiff, forall_const]

/-- CC-quad: the G4 statement at `r = 1` is false: at `p = 2` the `N = 4` face is normalized by
the overlapping pair of `hadamard` columns, so `2 ≤ r` cannot be dropped from G4, G5 or GT. -/
example : ¬ (∀ (m : ℕ) (a b : Fin m → ℂ),
    (∀ k : ℕ, k ≤ 4 →
      ∑ i, ‖((encW 1 4 k : ℝ) : ℂ) * a i + ((encW 1 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 1) = 1) →
    ∀ i, a i = 0 ∨ b i = 0) := by
  intro H
  have hd := H 2 (fun i => OIBridge.C5Discovery.hadamard i 0)
    (fun i => OIBridge.C5Discovery.hadamard i 1)
    (fun k hk => by simpa using hadamard_face_admissible 4 (by norm_num) k hk)
  obtain ⟨i, h0, h1⟩ := hadamard_columns_overlap
  rcases hd i with h | h
  · exact h0 h
  · exact h1 h

end OIBorn.ExpThreshold

#print axioms OIBorn.ExpThreshold.pairWr
#print axioms OIBorn.ExpThreshold.pairWr_four
#print axioms OIBorn.ExpThreshold.pairWr_cross_r1

/-! ## Lemma L (AMENDMENT-1): definitions, controls and the reduction of L to L-coef

`f_r(C) = 2^r (C − 1)^r − 2 T_r(C)` and, with `n = r − 1`,
`L_r = n f_r′ (C² − 1) U_{n−1} T_n + n² f_r − (f_r″ (C² − 1) + f_r′ C) T_n²`. The statements here
are polynomial identities and inequalities; none of them assumes or concludes anything about
amplitudes, linear maps or normalization. `lemL_pos_of_comp_coeff_nonneg` reduces Lemma L
(`L_r(C) > 0` for `C ≥ 1`) to the coefficient pattern L-coef; neither is proved here. -/

namespace OIBorn.ExpThreshold

section LemmaL

open Polynomial.Chebyshev

/-- `f_r(C) = 2^r (C − 1)^r − 2 T_r(C)`. -/
noncomputable def lemF (r : ℕ) : ℝ[X] :=
  (2 : ℝ[X]) ^ r * (X - 1) ^ r - 2 * T ℝ (r : ℤ)

/-- The construction `L` applied to a polynomial `f`; here `n = r − 1`, so `U_{n−1} = U_{r−2}`
and `T_n = T_{r−1}`. -/
noncomputable def lemLOf (r : ℕ) (f : ℝ[X]) : ℝ[X] :=
  ((r - 1 : ℕ) : ℝ[X]) * derivative f * (X ^ 2 - 1) * U ℝ ((r : ℤ) - 2) * T ℝ ((r : ℤ) - 1)
    + ((r - 1 : ℕ) : ℝ[X]) ^ 2 * f
    - (derivative (derivative f) * (X ^ 2 - 1) + derivative f * X) * T ℝ ((r : ℤ) - 1) ^ 2

/-- `L_r`. -/
noncomputable def lemL (r : ℕ) : ℝ[X] := lemLOf r (lemF r)

lemma lemL_eq (r : ℕ) : lemL r = lemLOf r (lemF r) := rfl

lemma lemF_eval_one (r : ℕ) (hr : 1 ≤ r) : (lemF r).eval 1 = -2 := by
  unfold lemF
  simp [T_eval_one, zero_pow (by omega : r ≠ 0)]

lemma lemF_derivative_eval_one (r : ℕ) (hr : 2 ≤ r) :
    (derivative (lemF r)).eval 1 = -2 * (r : ℝ) ^ 2 := by
  unfold lemF
  have h2 : derivative ((2 : ℝ[X]) ^ r) = 0 := by
    rw [show (2 : ℝ[X]) ^ r = Polynomial.C (2 ^ r) by rw [Polynomial.C_pow]; rfl]
    exact derivative_C
  have hT := derivative_T_eval_one (R := ℝ) (r : ℤ)
  simp only [derivative_sub, derivative_mul, h2, zero_mul, zero_add, derivative_pow,
    eval_sub, eval_mul, eval_pow, eval_C, eval_X, eval_one, sub_self,
    zero_pow (by omega : r - 1 ≠ 0), mul_zero, zero_mul, derivative_ofNat] at *
  simp [hT]

/-- C-L1: `L_r(1) = 4r − 2` for every `r ≥ 2`. -/
lemma lemL_eval_one (r : ℕ) (hr : 2 ≤ r) : (lemL r).eval 1 = 4 * r - 2 := by
  have hf := lemF_eval_one r (by omega)
  have hd := lemF_derivative_eval_one r hr
  have hT : (T ℝ ((r : ℤ) - 1)).eval 1 = 1 := T_eval_one (R := ℝ) _
  unfold lemL lemLOf
  simp only [eval_add, eval_sub, eval_mul, eval_pow, eval_X, eval_one, eval_natCast, hf, hd, hT]
  have : ((r - 1 : ℕ) : ℝ) = r - 1 := by rw [Nat.cast_sub (by omega)]; simp
  rw [this]; ring

/-- C-L2: `L_2 = 6`. -/
lemma lemL_two : lemL 2 = Polynomial.C 6 := by
  unfold lemL lemLOf lemF
  have h1 : ((2 : ℕ) : ℤ) - 1 = 1 := by norm_num
  have h0 : ((2 : ℕ) : ℤ) - 2 = 0 := by norm_num
  have h2 : ((2 : ℕ) : ℤ) = 2 := by norm_num
  rw [h1, h0, h2, T_two, T_one, U_zero]
  simp only [derivative_sub, derivative_mul, derivative_pow, derivative_X, derivative_one,
    derivative_ofNat]
  norm_num
  rw [show (Polynomial.C (2 : ℝ)) = 2 from map_ofNat Polynomial.C 2,
    show (Polynomial.C (6 : ℝ)) = 6 from map_ofNat Polynomial.C 6]
  ring

lemma chebT_three : T ℝ 3 = 4 * X ^ 3 - 3 * X := by
  rw [show (3 : ℤ) = 1 + 2 by norm_num, T_add_two, show (1 : ℤ) + 1 = 2 by norm_num, T_two,
    T_one]
  ring

lemma lemL_three_poly :
    lemL 3 = 120 * (X - 1) ^ 5 + 600 * (X - 1) ^ 4 + 960 * (X - 1) ^ 3 + 480 * (X - 1) ^ 2
      + 90 * (X - 1) + 10 := by
  unfold lemL lemLOf lemF
  have h1 : ((3 : ℕ) : ℤ) - 1 = 2 := by norm_num
  have h0 : ((3 : ℕ) : ℤ) - 2 = 1 := by norm_num
  have h3 : ((3 : ℕ) : ℤ) = 3 := by norm_num
  rw [h1, h0, h3, chebT_three, T_two, U_one]
  simp only [derivative_sub, derivative_mul, derivative_pow, derivative_X, derivative_one,
    derivative_ofNat, derivative_add]
  norm_num
  rw [show (Polynomial.C (2 : ℝ)) = 2 from map_ofNat Polynomial.C 2,
    show (Polynomial.C (3 : ℝ)) = 3 from map_ofNat Polynomial.C 3]
  ring

/-- C-L3: the coefficients of `t ↦ L_3(1 + t)`, as stated in advance. -/
lemma lemL_three_comp :
    (lemL 3).comp (X + 1) = Polynomial.C 120 * X ^ 5 + Polynomial.C 600 * X ^ 4
      + Polynomial.C 960 * X ^ 3 + Polynomial.C 480 * X ^ 2 + Polynomial.C 90 * X
      + Polynomial.C 10 := by
  rw [lemL_three_poly]
  simp only [add_comp, mul_comp, pow_comp, sub_comp, X_comp, ofNat_comp, one_comp]
  simp only [map_ofNat]
  ring

/-- CC-dom: `L_3(−1) = −170`, so the domain `C ≥ 1` cannot be dropped from Lemma L. -/
lemma lemL_three_eval_neg_one : (lemL 3).eval (-1) = -170 := by
  rw [lemL_three_poly]; norm_num

lemma lemLOf_neg (r : ℕ) (f : ℝ[X]) : lemLOf r (-f) = -lemLOf r f := by
  unfold lemLOf; simp only [derivative_neg]; ring

/-- CC-sign at `r = 2`: with `−f_2` in place of `f_2` the value at `C = 1` is negative. -/
example : (lemLOf 2 (-lemF 2)).eval 1 = -(4 * 2 - 2) := by
  rw [lemLOf_neg, eval_neg, ← lemL_eq, lemL_eval_one 2 le_rfl]; norm_num

/-- CC-sign at `r = 3`. -/
example : (lemLOf 3 (-lemF 3)).eval 1 = -(4 * 3 - 2) := by
  rw [lemLOf_neg, eval_neg, ← lemL_eq, lemL_eval_one 3 (by norm_num)]; norm_num

/-- L-coef implies L: if every coefficient of `t ↦ L_r(1 + t)` is nonnegative, then
`L_r(C) ≥ L_r(1) = 4r − 2 > 0` for `C ≥ 1`. -/
theorem lemL_pos_of_comp_coeff_nonneg (r : ℕ) (hr : 2 ≤ r)
    (hco : ∀ j, 0 ≤ ((lemL r).comp (X + 1)).coeff j) (c : ℝ) (hc : 1 ≤ c) :
    0 < (lemL r).eval c := by
  set q := (lemL r).comp (X + 1)
  have h1 : 0 < (lemL r).eval 1 := by
    rw [lemL_eval_one r hr]
    have : (2 : ℝ) ≤ r := by exact_mod_cast hr
    linarith
  have hq : (lemL r).eval c = q.eval (c - 1) := by simp [q, eval_comp]
  have hq1 : q.coeff 0 = (lemL r).eval 1 := by
    rw [coeff_zero_eq_eval_zero]; simp [q, eval_comp]
  rw [hq, eval_eq_sum_range]
  have ht : 0 ≤ c - 1 := by linarith
  calc 0 < q.coeff 0 * (c - 1) ^ 0 := by rw [hq1]; simpa using h1
    _ ≤ ∑ i ∈ Finset.range (q.natDegree + 1), q.coeff i * (c - 1) ^ i := by
      apply Finset.single_le_sum (f := fun i => q.coeff i * (c - 1) ^ i)
        (fun i _ => mul_nonneg (hco i) (pow_nonneg ht i)) (by simp)

end LemmaL

end OIBorn.ExpThreshold

#print axioms OIBorn.ExpThreshold.lemF
#print axioms OIBorn.ExpThreshold.lemLOf
#print axioms OIBorn.ExpThreshold.lemL
#print axioms OIBorn.ExpThreshold.lemL_eq
#print axioms OIBorn.ExpThreshold.lemF_eval_one
#print axioms OIBorn.ExpThreshold.lemF_derivative_eval_one
#print axioms OIBorn.ExpThreshold.lemL_eval_one
#print axioms OIBorn.ExpThreshold.lemL_two
#print axioms OIBorn.ExpThreshold.chebT_three
#print axioms OIBorn.ExpThreshold.lemL_three_poly
#print axioms OIBorn.ExpThreshold.lemL_three_comp
#print axioms OIBorn.ExpThreshold.lemL_three_eval_neg_one
#print axioms OIBorn.ExpThreshold.lemLOf_neg
#print axioms OIBorn.ExpThreshold.lemL_pos_of_comp_coeff_nonneg

/-! ## Lemma L in the kernel (AMENDMENT-1, session 3)

The paper proof of RESULT §14.B, formalized.
* Step 1, the closed form `2 L_r = 2 D_P − (2(X − 1))^n · 2Q`: `lemL_closed`, from Mathlib's
  Chebyshev product formula `T_mul_T`, the Chebyshev differential equation and the product
  formula `sq_sub_one_mul_U_mul_U`.
* Step 2, the coefficients: `coeff_T_comp` identifies the coefficient of `t^i` in `T_k(1 + t)`
  with `pd (k²) i = ∏_{l<i} (k² − l²)/((2l + 1)(l + 1))`; `lemL_coeff` collects them.
* Step 3, the convexity bound: `pd_conv`. Step 4: `pd_step4`. Step 5: the certificate
  `lemM_nonneg`, which reduces to nonnegative coefficients in `a, b`, the step `lemK_step` and
  the downward induction `lemK`. Step 6: the vanishing `pd_nat_eq_zero`.
* L-coef: `lemL_comp_coeff_nonneg`. Lemma L: `lemL_pos`, through `lemL_pos_of_comp_coeff_nonneg`.

These are statements about `ℝ[X]` and `ℝ` alone. -/

namespace OIBorn.ExpThreshold

section LemmaLKernel

open Polynomial.Chebyshev


lemma derivative_two_pow (r : ℕ) : derivative ((2 : ℝ[X]) ^ r) = 0 := by
  rw [show (2 : ℝ[X]) ^ r = Polynomial.C (2 ^ r) by rw [Polynomial.C_pow]; rfl]
  exact derivative_C

lemma derivative_X_sub_one_pow (k : ℕ) :
    derivative ((X - 1 : ℝ[X]) ^ (k + 1)) = ((k : ℝ[X]) + 1) * (X - 1) ^ k := by
  rw [derivative_pow]; simp

lemma lemF_derivative (m : ℕ) :
    derivative (lemF (m + 2)) = 2 ^ (m + 2) * ((m : ℝ[X]) + 2) * (X - 1) ^ (m + 1)
      - 2 * ((m : ℝ[X]) + 2) * U ℝ ((m : ℤ) + 1) := by
  unfold lemF
  rw [derivative_sub, derivative_mul, derivative_two_pow, derivative_mul,
    show m + 2 = (m + 1) + 1 by ring, derivative_X_sub_one_pow, T_derivative_eq_U]
  simp only [derivative_ofNat, zero_mul, zero_add]
  push_cast
  rw [show (m : ℤ) + 1 + 1 - 1 = m + 1 by ring]
  ring

lemma lemF_ode (m : ℕ) :
    derivative (derivative (lemF (m + 2))) * (X ^ 2 - 1) + derivative (lemF (m + 2)) * X
      = 2 ^ (m + 2) * ((m : ℝ[X]) + 2) * (X - 1) ^ (m + 1) * (((m : ℝ[X]) + 1) * (X + 1) + X)
        - 2 * ((m : ℝ[X]) + 2) ^ 2 * T ℝ ((m : ℤ) + 2) := by
  have hode := one_sub_X_sq_mul_derivative_derivative_T_eq_poly_in_T (R := ℝ) ((m : ℤ) + 2)
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp_apply, id] at hode
  have hA1 : derivative ((2 : ℝ[X]) ^ (m + 2) * (X - 1) ^ (m + 2))
      = 2 ^ (m + 2) * (((m : ℝ[X]) + 1) + 1) * (X - 1) ^ (m + 1) := by
    rw [derivative_mul, derivative_two_pow, show m + 2 = (m + 1) + 1 by ring,
      derivative_X_sub_one_pow]
    push_cast; ring
  have hA2 : derivative (2 ^ (m + 2) * (((m : ℝ[X]) + 1) + 1) * (X - 1) ^ (m + 1))
      = 2 ^ (m + 2) * (((m : ℝ[X]) + 1) + 1) * (((m : ℝ[X]) + 1) * (X - 1) ^ m) := by
    rw [derivative_mul, derivative_X_sub_one_pow]
    simp only [derivative_mul, derivative_two_pow, derivative_add, derivative_natCast,
      derivative_one, zero_mul, zero_add, mul_zero, add_zero]
  have hT2 : ∀ p : ℝ[X], derivative (2 * p) = 2 * derivative p := by
    intro p; rw [derivative_mul]; simp
  have hF : lemF (m + 2) = (2 : ℝ[X]) ^ (m + 2) * (X - 1) ^ (m + 2) - 2 * T ℝ ((m : ℤ) + 2) := by
    unfold lemF; push_cast; ring
  rw [hF, derivative_sub, hA1, hT2, derivative_sub, hA2, hT2]
  push_cast at hode ⊢
  linear_combination (2 : ℝ[X]) * hode



lemma two_X_mul_T (k : ℤ) : 2 * X * T ℝ k = T ℝ (k + 1) + T ℝ (k - 1) := by
  have := T_mul_T (R := ℝ) k 1
  rw [T_one] at this; linear_combination this

lemma UU_base0 (a : ℤ) : 2 * (X ^ 2 - 1) * U ℝ a = T ℝ (a + 2) - T ℝ a := by
  have h1 := one_sub_X_sq_mul_U_eq_pol_in_T (R := ℝ) a
  have h2 := two_X_mul_T (a + 1)
  rw [show a + 1 + 1 = a + 2 by ring, show a + 1 - 1 = a by ring] at h2
  linear_combination (-2) * h1 - h2

lemma UU_base1 (a : ℤ) : 2 * (X ^ 2 - 1) * U ℝ a * (2 * X) = T ℝ (a + 3) - T ℝ (a - 1) := by
  have h0 := UU_base0 a
  have h3 := two_X_mul_T (a + 2)
  have h4 := two_X_mul_T a
  rw [show a + 2 + 1 = a + 3 by ring, show a + 2 - 1 = a + 1 by ring] at h3
  linear_combination (2 * X) * h0 + h3 - h4

lemma sq_sub_one_mul_U_mul_U_aux (a : ℤ) (b : ℕ) :
    2 * (X ^ 2 - 1) * U ℝ a * U ℝ b = T ℝ (a + b + 2) - T ℝ (a - b) ∧
    2 * (X ^ 2 - 1) * U ℝ a * U ℝ ((b : ℤ) + 1) = T ℝ (a + (b + 1) + 2) - T ℝ (a - (b + 1)) := by
  induction b with
  | zero =>
    refine ⟨?_, ?_⟩
    · have := UU_base0 a
      simp only [Nat.cast_zero, U_zero, mul_one, add_zero, sub_zero]; exact this
    · have := UU_base1 a
      simp only [Nat.cast_zero, zero_add, U_one]
      rw [show a + 1 + 2 = a + 3 by ring]; exact this
  | succ b ih =>
    obtain ⟨ih1, ih2⟩ := ih
    refine ⟨by push_cast; exact ih2, ?_⟩
    have hU := U_add_two (R := ℝ) (b : ℤ)
    have hA := T_add_two (R := ℝ) (a + (b + 1) + 1)
    have hB := T_add_two (R := ℝ) (a - (b + 2))
    push_cast
    rw [show (b : ℤ) + 1 + 1 = b + 2 by ring, hU]
    rw [show a + (b + 2) + 2 = a + (b + 1) + 1 + 2 by ring, hA,
      show a + (b + 1) + 1 + 1 = a + (b + 1) + 2 by ring]
    rw [show a - (b + 2) + 2 = a - b by ring, show a - (b + 2) + 1 = a - (b + 1) by ring] at hB
    have ih1' : 2 * (X ^ 2 - 1) * U ℝ a * U ℝ b = T ℝ (a + (b + 1) + 1) - T ℝ (a - b) := by
      rw [show a + (b + 1) + 1 = a + b + 2 by ring]; exact ih1
    linear_combination (2 * X) * ih2 - ih1' + hB

lemma sq_sub_one_mul_U_mul_U (a : ℤ) (b : ℕ) :
    2 * (X ^ 2 - 1) * U ℝ a * U ℝ b = T ℝ (a + b + 2) - T ℝ (a - b) :=
  (sq_sub_one_mul_U_mul_U_aux a b).1



/-- The `T`-part of the closed form, doubled: `2 D_P` with `n = m + 1`. -/
noncomputable def lemDP (m : ℕ) : ℝ[X] :=
  ((m : ℝ[X]) + 2) * T ℝ (3 * (m : ℤ) + 4)
    + 2 * (1 + 2 * ((m : ℝ[X]) + 1) - ((m : ℝ[X]) + 1) ^ 2) * T ℝ ((m : ℤ) + 2)
    + (2 * ((m : ℝ[X]) + 1) + 1) * ((m : ℝ[X]) + 2) * T ℝ (m : ℤ)

/-- The cofactor of `(2(X − 1))^n` in the closed form, doubled: `2 Q` with `n = m + 1`. -/
noncomputable def lemQ (m : ℕ) : ℝ[X] :=
  ((m : ℝ[X]) + 2) * T ℝ (2 * (m : ℤ) + 3)
    + 2 * ((m : ℝ[X]) + 1) * ((m : ℝ[X]) + 2) * T ℝ (2 * (m : ℤ) + 2)
    + (2 * ((m : ℝ[X]) + 1) + 1) * ((m : ℝ[X]) + 2) * T ℝ (2 * (m : ℤ) + 1)
    + 2 * (1 + 2 * ((m : ℝ[X]) + 1) - ((m : ℝ[X]) + 1) ^ 2) * T ℝ 1
    + 2 * (3 * ((m : ℝ[X]) + 1) ^ 2 + ((m : ℝ[X]) + 1)) * T ℝ 0

/-- Closed form (paper Step 1): `2 L_r = 2 D_P − (2(X − 1))^n · 2Q`, with `r = m + 2`,
`n = m + 1`. -/
lemma lemL_closed (m : ℕ) :
    2 * lemL (m + 2) = lemDP m - 2 ^ (m + 1) * (X - 1) ^ (m + 1) * lemQ m := by
  have hc1 : ((m + 2 - 1 : ℕ) : ℝ[X]) = (m : ℝ[X]) + 1 := by
    rw [show m + 2 - 1 = m + 1 by omega]; push_cast; ring
  have hi2 : ((m + 2 : ℕ) : ℤ) - 2 = (m : ℤ) := by push_cast; ring
  have hi1 : ((m + 2 : ℕ) : ℤ) - 1 = (m : ℤ) + 1 := by push_cast; ring
  unfold lemL lemLOf
  rw [hc1, hi2, hi1, lemF_ode, lemF_derivative]
  have hF : lemF (m + 2) = 2 ^ (m + 2) * (X - 1) ^ (m + 2) - 2 * T ℝ ((m : ℤ) + 2) := by
    unfold lemF; push_cast; ring
  rw [hF]
  unfold lemDP lemQ
  -- product identities, `n = m + 1`
  have I1 := T_mul_T (R := ℝ) ((m : ℤ) + 1) ((m : ℤ) + 1)
  rw [show (m : ℤ) + 1 + ((m : ℤ) + 1) = 2 * m + 2 by ring, show (m : ℤ) + 1 - ((m : ℤ) + 1) = 0 by ring,
    T_zero] at I1
  have I2 := T_mul_T (R := ℝ) (2 * (m : ℤ) + 3) ((m : ℤ) + 1)
  rw [show 2 * (m : ℤ) + 3 + ((m : ℤ) + 1) = 3 * m + 4 by ring,
    show 2 * (m : ℤ) + 3 - ((m : ℤ) + 1) = m + 2 by ring] at I2
  have I3 := T_mul_T (R := ℝ) (2 * (m : ℤ) + 2) ((m : ℤ) + 2)
  rw [show 2 * (m : ℤ) + 2 + ((m : ℤ) + 2) = 3 * m + 4 by ring,
    show 2 * (m : ℤ) + 2 - ((m : ℤ) + 2) = m by ring] at I3
  have I4 := two_X_mul_T ((m : ℤ) + 1)
  rw [show (m : ℤ) + 1 + 1 = m + 2 by ring, show (m : ℤ) + 1 - 1 = m by ring] at I4
  have I5 := sq_sub_one_mul_U_mul_U ((m : ℤ) + 1) m
  rw [show (m : ℤ) + 1 + m + 2 = 2 * m + 3 by ring, show (m : ℤ) + 1 - m = 1 by ring, T_one] at I5
  have I6 := UU_base0 (m : ℤ)
  have I7 := T_mul_T (R := ℝ) ((m : ℤ) + 2) ((m : ℤ) + 1)
  rw [show (m : ℤ) + 2 + ((m : ℤ) + 1) = 2 * m + 3 by ring,
    show (m : ℤ) + 2 - ((m : ℤ) + 1) = 1 by ring, T_one] at I7
  have I8 := T_mul_T (R := ℝ) (m : ℤ) ((m : ℤ) + 1)
  rw [show (m : ℤ) + ((m : ℤ) + 1) = 2 * m + 1 by ring,
    show (m : ℤ) - ((m : ℤ) + 1) = -1 by ring, T_neg_one] at I8
  have I9 := two_X_mul_T (2 * (m : ℤ) + 2)
  rw [show 2 * (m : ℤ) + 2 + 1 = 2 * m + 3 by ring, show 2 * (m : ℤ) + 2 - 1 = 2 * m + 1 by ring] at I9
  rw [T_one, T_zero]
  have hW : ∀ N W : ℝ[X], N = (m : ℝ[X]) + 1 → W = 2 ^ (m + 1) * (X - 1) ^ (m + 1) →
      2 * (N * (2 ^ (m + 2) * ((m : ℝ[X]) + 2) * (X - 1) ^ (m + 1)
        - 2 * ((m : ℝ[X]) + 2) * U ℝ ((m : ℤ) + 1)) * (X ^ 2 - 1) * U ℝ (m : ℤ) * T ℝ ((m : ℤ) + 1)
        + N ^ 2 * (2 ^ (m + 2) * (X - 1) ^ (m + 2) - 2 * T ℝ ((m : ℤ) + 2))
        - (2 ^ (m + 2) * ((m : ℝ[X]) + 2) * (X - 1) ^ (m + 1) * (((m : ℝ[X]) + 1) * (X + 1) + X)
          - 2 * ((m : ℝ[X]) + 2) ^ 2 * T ℝ ((m : ℤ) + 2)) * T ℝ ((m : ℤ) + 1) ^ 2)
      = ((m : ℝ[X]) + 2) * T ℝ (3 * (m : ℤ) + 4)
        + 2 * (1 + 2 * N - N ^ 2) * T ℝ ((m : ℤ) + 2)
        + (2 * N + 1) * ((m : ℝ[X]) + 2) * T ℝ (m : ℤ)
        - W * (((m : ℝ[X]) + 2) * T ℝ (2 * (m : ℤ) + 3)
          + 2 * N * ((m : ℝ[X]) + 2) * T ℝ (2 * (m : ℤ) + 2)
          + (2 * N + 1) * ((m : ℝ[X]) + 2) * T ℝ (2 * (m : ℤ) + 1)
          + 2 * (1 + 2 * N - N ^ 2) * X + 2 * (3 * N ^ 2 + N) * 1) := by
    intro N W hN hW
    subst hN hW
    linear_combination
      (2 * ((m : ℝ[X]) + 2) ^ 2 * T ℝ ((m : ℤ) + 2) - 2 * ((m : ℝ[X]) + 2)
        * (2 ^ (m + 1) * (X - 1) ^ (m + 1)) * (((m : ℝ[X]) + 2) * X + ((m : ℝ[X]) + 1))) * I1
      - ((m : ℝ[X]) + 1) * ((m : ℝ[X]) + 2) * I2 + ((m : ℝ[X]) + 2) ^ 2 * I3
      + ((m : ℝ[X]) + 1) * ((m : ℝ[X]) + 2) * I4
      - 2 * ((m : ℝ[X]) + 1) * ((m : ℝ[X]) + 2) * T ℝ ((m : ℤ) + 1) * I5
      + 2 * ((m : ℝ[X]) + 1) * ((m : ℝ[X]) + 2) * (2 ^ (m + 1) * (X - 1) ^ (m + 1))
        * T ℝ ((m : ℤ) + 1) * I6
      + ((m : ℝ[X]) + 1) * ((m : ℝ[X]) + 2) * (2 ^ (m + 1) * (X - 1) ^ (m + 1)) * I7
      - ((m : ℝ[X]) + 1) * ((m : ℝ[X]) + 2) * (2 ^ (m + 1) * (X - 1) ^ (m + 1)) * I8
      - ((m : ℝ[X]) + 2) ^ 2 * (2 ^ (m + 1) * (X - 1) ^ (m + 1)) * I9
  exact hW _ _ rfl rfl




/-- `pd x i = ∏_{l<i} (x − l²)/((2l+1)(l+1))`; with `x = k²` it is the coefficient of `t^i`
in `T_k(1 + t)`. -/
noncomputable def pd (x : ℝ) (i : ℕ) : ℝ :=
  ∏ l ∈ Finset.range i, ((x - (l : ℝ) ^ 2) / ((2 * l + 1) * (l + 1)))

lemma pd_zero (x : ℝ) : pd x 0 = 1 := by simp [pd]

/-- Recurrence of `pd` in `i`. -/
lemma pd_succ (x : ℝ) (i : ℕ) :
    pd x (i + 1) = pd x i * ((x - (i : ℝ) ^ 2) / ((2 * i + 1) * (i + 1))) := by
  unfold pd; rw [Finset.prod_range_succ]

lemma pd_succ' (x : ℝ) (i : ℕ) :
    (2 * i + 1) * (i + 1) * pd x (i + 1) = (x - (i : ℝ) ^ 2) * pd x i := by
  rw [pd_succ]; field_simp

lemma pd_nat_eq_zero (k i : ℕ) (h : k < i) : pd ((k : ℝ) ^ 2) i = 0 := by
  unfold pd
  apply Finset.prod_eq_zero (Finset.mem_range.mpr h)
  simp

lemma coeff_T_comp (k : ℕ) (i : ℕ) :
    ((T ℝ (k : ℤ)).comp (X + 1)).coeff i = pd ((k : ℝ) ^ 2) i := by
  have h1 : (T ℝ (k : ℤ)).comp (X + 1) = taylor 1 (T ℝ (k : ℤ)) := by
    rw [taylor_apply]; simp
  rw [h1, taylor_coeff]
  have h2 := iterate_derivative_T_eval_one_eq_div (𝔽 := ℝ) (k : ℤ) i
  have h3 : (i.factorial : ℝ) * (hasseDeriv i (T ℝ (k : ℤ))).eval 1
      = (derivative^[i] (T ℝ (k : ℤ))).eval 1 := by
    rw [← factorial_smul_hasseDeriv]
    simp [nsmul_eq_mul]
  have hf : (i.factorial : ℝ) ≠ 0 := by positivity
  have h4 : (hasseDeriv i (T ℝ (k : ℤ))).eval 1
      = (derivative^[i] (T ℝ (k : ℤ))).eval 1 / (i.factorial : ℝ) := by
    rw [eq_div_iff hf, mul_comm]; exact h3
  rw [h4, h2]
  unfold pd
  rw [Finset.prod_div_distrib, Finset.prod_mul_distrib]
  have hfac : (i.factorial : ℝ) = ∏ l ∈ Finset.range i, ((l : ℝ) + 1) := by
    rw [← Finset.prod_range_add_one_eq_factorial]; push_cast; rfl
  rw [hfac]
  push_cast
  rw [div_div]

lemma pd_one (x : ℝ) : pd x 1 = x := by
  rw [pd_succ, pd_zero]; simp

lemma pd_self (k : ℕ) : pd ((k : ℝ) ^ 2) k = 2 ^ (k - 1) := by
  rw [← coeff_T_comp]
  have hX : (X + 1 : ℝ[X]) = X + Polynomial.C 1 := by simp
  rw [hX]
  have hdeg : ((T ℝ (k : ℤ)).comp (X + Polynomial.C 1)).natDegree = k := by
    rw [natDegree_comp, natDegree_T, natDegree_X_add_C]; simp
  have hlc := leadingCoeff_comp (p := T ℝ (k : ℤ)) (q := X + Polynomial.C 1)
    (by rw [natDegree_X_add_C]; norm_num)
  rw [leadingCoeff, hdeg] at hlc
  rw [hlc, leadingCoeff_T, leadingCoeff_X_add_C]
  simp

lemma pd_self_pred (k : ℕ) (hk : 1 ≤ k) :
    pd ((k : ℝ) ^ 2) (k - 1) = k * 2 ^ (k - 1) := by
  have h := pd_succ' ((k : ℝ) ^ 2) (k - 1)
  rw [Nat.sub_add_cancel hk, pd_self k] at h
  have hc : ((k - 1 : ℕ) : ℝ) = k - 1 := by rw [Nat.cast_sub hk]; simp
  rw [hc] at h
  have h2 : (2 * ((k : ℝ) - 1) + 1) ≠ 0 := by
    have : (1 : ℝ) ≤ k := by exact_mod_cast hk
    linarith
  have h3 : ((k : ℝ) ^ 2 - ((k : ℝ) - 1) ^ 2) = 2 * ((k : ℝ) - 1) + 1 := by ring
  rw [h3] at h
  have := mul_left_cancel₀ h2
    (show (2 * ((k : ℝ) - 1) + 1) * (k * 2 ^ (k - 1)) = (2 * ((k : ℝ) - 1) + 1) *
      pd ((k : ℝ) ^ 2) (k - 1) by linear_combination h)
  linear_combination -this

lemma pd_nonneg (x : ℝ) (i : ℕ) (h : ∀ l < i, (l : ℝ) ^ 2 ≤ x) : 0 ≤ pd x i := by
  unfold pd
  apply Finset.prod_nonneg
  intro l hl
  have := h l (Finset.mem_range.mp hl)
  apply div_nonneg (by linarith); positivity

/-- Cross relation between `T_k` and `T_{k+1}` coefficients. -/
lemma pd_cross (k : ℝ) (j : ℕ) (hj : 1 ≤ j) :
    k * (k + 1 - j) * pd ((k + 1) ^ 2) j = (k + 1) * (k + j) * pd (k ^ 2) j := by
  induction j, hj using Nat.le_induction with
  | base => rw [pd_one, pd_one]; push_cast; ring
  | succ j hj ih =>
    have e1 := pd_succ' ((k + 1) ^ 2) j
    have e2 := pd_succ' (k ^ 2) j
    have hd : (2 * (j : ℝ) + 1) * (j + 1) ≠ 0 := by positivity
    apply mul_left_cancel₀ hd
    push_cast
    linear_combination (k * (k - j)) * e1 - ((k + 1) * (k + j + 1)) * e2
      + ((k - j) * (k + 1 + j)) * ih

/-- Step 4 bound: `pd ((3n+1)²) n ≥ 2^(n+1) (n+1)²`. -/
lemma pd_step4 (n : ℕ) (hn : 1 ≤ n) :
    2 ^ (n + 1) * ((n : ℝ) + 1) ^ 2 ≤ pd ((3 * (n : ℝ) + 1) ^ 2) n := by
  have key : ∀ i, 1 ≤ i → i ≤ n →
      (3 * (n : ℝ) + 1) ^ 2 * 2 ^ (i - 1) ≤ pd ((3 * (n : ℝ) + 1) ^ 2) i := by
    intro i hi
    induction i, hi using Nat.le_induction with
    | base => intro _; rw [pd_one]; simp
    | succ i hi ih =>
      intro hin
      have ih' := ih (by omega)
      rw [pd_succ]
      have hiR : (i : ℝ) + 1 ≤ n := by exact_mod_cast hin
      have hi1 : (1 : ℝ) ≤ i := by exact_mod_cast hi
      have hfac : 2 ≤ ((3 * (n : ℝ) + 1) ^ 2 - (i : ℝ) ^ 2) / ((2 * i + 1) * (i + 1)) := by
        rw [le_div_iff₀ (by positivity)]; nlinarith
      have hp : (0 : ℝ) ≤ (3 * (n : ℝ) + 1) ^ 2 * 2 ^ (i - 1) := by positivity
      calc (3 * (n : ℝ) + 1) ^ 2 * 2 ^ (i + 1 - 1)
          = (3 * (n : ℝ) + 1) ^ 2 * 2 ^ (i - 1) * 2 := by
            rw [show i + 1 - 1 = (i - 1) + 1 by omega, pow_succ]; ring
        _ ≤ pd ((3 * (n : ℝ) + 1) ^ 2) i * (((3 * (n : ℝ) + 1) ^ 2 - (i : ℝ) ^ 2) /
              ((2 * i + 1) * (i + 1))) := mul_le_mul ih' hfac (by norm_num) (le_trans hp ih')
  have h := key n hn le_rfl
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have h2 : (2 : ℝ) ^ (n + 1) = 4 * 2 ^ (n - 1) := by
    rw [show n + 1 = (n - 1) + 2 by omega, pow_add]; ring
  rw [h2]
  have hp : (0 : ℝ) < 2 ^ (n - 1) := by positivity
  have hsq : 4 * ((n : ℝ) + 1) ^ 2 ≤ (3 * (n : ℝ) + 1) ^ 2 := by nlinarith
  calc 4 * 2 ^ (n - 1) * ((n : ℝ) + 1) ^ 2 = 4 * ((n : ℝ) + 1) ^ 2 * 2 ^ (n - 1) := by ring
    _ ≤ (3 * (n : ℝ) + 1) ^ 2 * 2 ^ (n - 1) := mul_le_mul_of_nonneg_right hsq hp.le
    _ ≤ _ := h


/-- Three-point convexity of `x ↦ pd x i` to the right of its roots, with monotonicity and
nonnegativity there. -/
lemma pd_conv (i : ℕ) (x1 x2 x3 : ℝ) (hroot : ∀ l < i, (l : ℝ) ^ 2 ≤ x1) (h12 : x1 ≤ x2)
    (h23 : x2 ≤ x3) :
    (x3 - x1) * pd x2 i ≤ (x2 - x1) * pd x3 i + (x3 - x2) * pd x1 i ∧
      0 ≤ pd x1 i ∧ pd x1 i ≤ pd x2 i ∧ pd x2 i ≤ pd x3 i := by
  induction i with
  | zero => simp only [pd_zero]; refine ⟨by linarith, by norm_num, le_rfl, le_rfl⟩
  | succ i ih =>
    obtain ⟨C, h0, hm12, hm23⟩ := ih (fun l hl => hroot l (by omega))
    have hi : (i : ℝ) ^ 2 ≤ x1 := hroot i (by omega)
    set d : ℝ := (2 * i + 1) * (i + 1) with hd
    have hdpos : 0 < d := by positivity
    set u1 := (x1 - (i : ℝ) ^ 2) / d
    set u2 := (x2 - (i : ℝ) ^ 2) / d
    set u3 := (x3 - (i : ℝ) ^ 2) / d
    have hu1 : 0 ≤ u1 := div_nonneg (by linarith) hdpos.le
    have hu12 : u1 ≤ u2 := div_le_div_of_nonneg_right (by linarith) hdpos.le
    have hu23 : u2 ≤ u3 := div_le_div_of_nonneg_right (by linarith) hdpos.le
    rw [pd_succ, pd_succ, pd_succ]
    set p1 := pd x1 i
    set p2 := pd x2 i
    set p3 := pd x3 i
    set α := x2 - x1
    set β := x3 - x2
    have hα : 0 ≤ α := by simp only [α]; linarith
    have hβ : 0 ≤ β := by simp only [β]; linarith
    have hx31 : x3 - x1 = α + β := by simp only [α, β]; ring
    rw [hx31] at C ⊢
    have h2 : (α + β) * u2 = α * u3 + β * u1 := by
      simp only [u1, u2, u3, α, β]; field_simp; ring
    have hk1 : (α + β) * p2 * u2 ≤ (α * p3 + β * p1) * u2 :=
      mul_le_mul_of_nonneg_right C (le_trans hu1 hu12)
    have hk2 : (α * p3 + β * p1) * ((α + β) * u2) ≤ (α + β) * (α * (p3 * u3) + β * (p1 * u1)) := by
      rw [h2]
      have : 0 ≤ α * β * ((p3 - p1) * (u3 - u1)) :=
        mul_nonneg (mul_nonneg hα hβ) (mul_nonneg (by linarith) (by linarith))
      nlinarith
    refine ⟨?_, mul_nonneg h0 hu1, mul_le_mul hm12 hu12 hu1 (le_trans h0 hm12),
      mul_le_mul hm23 hu23 (le_trans hu1 hu12) (le_trans h0 (le_trans hm12 hm23))⟩
    rcases (add_nonneg hα hβ).lt_or_eq with hpos | hzero
    · have : (α + β) * ((α + β) * (p2 * u2)) ≤ (α + β) * (α * (p3 * u3) + β * (p1 * u1)) := by
        nlinarith
      exact le_of_mul_le_mul_left this hpos
    · have ha0 : α = 0 := by linarith
      have hb0 : β = 0 := by linarith
      rw [ha0, hb0]; simp



lemma comp_C_mul_T (a : ℝ) (k : ℕ) (i : ℕ) :
    ((Polynomial.C a * T ℝ (k : ℤ)).comp (X + 1)).coeff i = a * pd ((k : ℝ) ^ 2) i := by
  rw [mul_comp, C_comp, coeff_C_mul, coeff_T_comp]

/-- Coefficients of `t ↦ 2 L_r(1 + t)`, `r = m + 2`, `n = m + 1`. -/
lemma lemL_coeff (m i : ℕ) :
    2 * ((lemL (m + 2)).comp (X + 1)).coeff i =
      ((m : ℝ) + 2) * pd (((3 * m + 4 : ℕ) : ℝ) ^ 2) i
      + 2 * (2 - (m : ℝ) ^ 2) * pd (((m + 2 : ℕ) : ℝ) ^ 2) i
      + (2 * (m : ℝ) + 3) * ((m : ℝ) + 2) * pd (((m : ℕ) : ℝ) ^ 2) i
      - (if m + 1 ≤ i then 2 ^ (m + 1) *
          (((m : ℝ) + 2) * pd (((2 * m + 3 : ℕ) : ℝ) ^ 2) (i - (m + 1))
          + 2 * ((m : ℝ) + 1) * ((m : ℝ) + 2) * pd (((2 * m + 2 : ℕ) : ℝ) ^ 2) (i - (m + 1))
          + (2 * (m : ℝ) + 3) * ((m : ℝ) + 2) * pd (((2 * m + 1 : ℕ) : ℝ) ^ 2) (i - (m + 1))
          + 2 * (2 - (m : ℝ) ^ 2) * pd (((1 : ℕ) : ℝ) ^ 2) (i - (m + 1))
          + 2 * (3 * ((m : ℝ) + 1) ^ 2 + ((m : ℝ) + 1)) * pd (((0 : ℕ) : ℝ) ^ 2) (i - (m + 1)))
        else 0) := by
  have h2 : 2 * ((lemL (m + 2)).comp (X + 1)).coeff i = ((2 * lemL (m + 2)).comp (X + 1)).coeff i := by
    rw [mul_comp, ofNat_comp]; simp
  rw [h2, lemL_closed]
  have hDP : lemDP m = Polynomial.C ((m : ℝ) + 2) * T ℝ ((3 * m + 4 : ℕ) : ℤ)
      + Polynomial.C (2 * (2 - (m : ℝ) ^ 2)) * T ℝ ((m + 2 : ℕ) : ℤ)
      + Polynomial.C ((2 * (m : ℝ) + 3) * ((m : ℝ) + 2)) * T ℝ ((m : ℕ) : ℤ) := by
    unfold lemDP; simp only [map_add, map_mul, map_sub, map_pow, map_natCast, map_ofNat]
    push_cast; ring
  have hQ : lemQ m = Polynomial.C ((m : ℝ) + 2) * T ℝ ((2 * m + 3 : ℕ) : ℤ)
      + Polynomial.C (2 * ((m : ℝ) + 1) * ((m : ℝ) + 2)) * T ℝ ((2 * m + 2 : ℕ) : ℤ)
      + Polynomial.C ((2 * (m : ℝ) + 3) * ((m : ℝ) + 2)) * T ℝ ((2 * m + 1 : ℕ) : ℤ)
      + Polynomial.C (2 * (2 - (m : ℝ) ^ 2)) * T ℝ ((1 : ℕ) : ℤ)
      + Polynomial.C (2 * (3 * ((m : ℝ) + 1) ^ 2 + ((m : ℝ) + 1))) * T ℝ ((0 : ℕ) : ℤ) := by
    unfold lemQ; simp only [map_add, map_mul, map_sub, map_pow, map_natCast, map_ofNat, map_one]
    push_cast; ring
  have hW : ((2 : ℝ[X]) ^ (m + 1) * (X - 1) ^ (m + 1) * lemQ m).comp (X + 1)
      = Polynomial.C (2 ^ (m + 1)) * (X ^ (m + 1) * (lemQ m).comp (X + 1)) := by
    rw [mul_comp, mul_comp, pow_comp, pow_comp, sub_comp, X_comp, one_comp]
    simp only [map_pow, map_ofNat, ofNat_comp]; ring
  rw [sub_comp, coeff_sub, hW, coeff_C_mul, coeff_X_pow_mul', hDP, hQ]
  simp only [add_comp, coeff_add, comp_C_mul_T]
  split_ifs <;> ring



/-- `B(j)` of the paper proof (Step 5). -/
def lemB (n j : ℝ) : ℝ :=
  (2 * n + 1) * (2 * n + j) * (2 * n + j - 1) + 4 * n ^ 2 * (2 * n + j - 1) * (2 * n + 1 - j)
    + (4 * n ^ 2 - 1) * (2 * n + 1 - j) * (2 * n - j)

/-- The monotonicity certificate: with `j = 1 + a` and `2n = j + 1 + b`, `a, b ≥ 0`, the
polynomial `M/2` has nonnegative coefficients in `a, b`. -/
lemma lemM_nonneg (n j : ℝ) (a b : ℕ) (hj : j = a + 1) (hn : 2 * n = a + b + 2) :
    0 ≤ (2 * n + j - 1) * (2 * n + 2 * j + 1) * (n + j + 1) * lemB n (j + 1)
      - (2 * j + 1) * (j + 1) * (4 * n + j + 1) * lemB n j := by
  have hn' : n = ((a : ℝ) + b + 2) / 2 := by linarith
  subst hj hn'
  simp only [lemB]
  ring_nf
  positivity

lemma lemK_step (n j X Y X' Y' P : ℝ) (hj1 : 1 ≤ j) (hj2 : j + 1 ≤ 2 * n) (hY : 0 ≤ Y)
    (hP : 0 < P)
    (hYr : (2 * j + 1) * (j + 1) * Y' = ((2 * n) ^ 2 - j ^ 2) * Y)
    (hXr : (2 * (n + j) + 1) * (n + j + 1) * X' = ((3 * n + 1) ^ 2 - (n + j) ^ 2) * X)
    (hM : 0 ≤ (2 * n + j - 1) * (2 * n + 2 * j + 1) * (n + j + 1) * lemB n (j + 1)
      - (2 * j + 1) * (j + 1) * (4 * n + j + 1) * lemB n j)
    (h : P * lemB n (j + 1) * Y' ≤ 2 * n * (2 * n + 1 - (j + 1)) * (2 * n + (j + 1) - 1) * X') :
    P * lemB n j * Y ≤ 2 * n * (2 * n + 1 - j) * (2 * n + j - 1) * X := by
  have hn : 1 ≤ n := by linarith
  have c1 : 0 < (2 * j + 1) * (j + 1) := by positivity
  have c2 : 0 < (2 * (n + j) + 1) * (n + j + 1) := by positivity
  -- multiply `h` by `c1 * c2` and substitute the recurrences
  have h1 := mul_le_mul_of_nonneg_left h (mul_pos c1 c2).le
  have hL : (2 * j + 1) * (j + 1) * ((2 * (n + j) + 1) * (n + j + 1)) *
      (P * lemB n (j + 1) * Y') =
      (2 * (n + j) + 1) * (n + j + 1) * P * lemB n (j + 1) * (((2 * n) ^ 2 - j ^ 2) * Y) := by
    rw [← hYr]; ring
  have hR : (2 * j + 1) * (j + 1) * ((2 * (n + j) + 1) * (n + j + 1)) *
      (2 * n * (2 * n + 1 - (j + 1)) * (2 * n + (j + 1) - 1) * X') =
      (2 * j + 1) * (j + 1) * (2 * n * (2 * n + 1 - (j + 1)) * (2 * n + (j + 1) - 1)) *
        (((3 * n + 1) ^ 2 - (n + j) ^ 2) * X) := by
    rw [← hXr]; ring
  rw [hL, hR] at h1
  -- cancel `(2n − j)(2n + j) > 0`
  have he : 0 < (2 * n - j) * (2 * n + j) := by
    apply mul_pos <;> linarith
  have E : (2 * (n + j) + 1) * (n + j + 1) * P * lemB n (j + 1) * Y ≤
      2 * n * (2 * j + 1) * (j + 1) * (2 * n + 1 - j) * (4 * n + 1 + j) * X := by
    have h2 : (2 * n - j) * (2 * n + j) * ((2 * (n + j) + 1) * (n + j + 1) * P * lemB n (j + 1) * Y)
        ≤ (2 * n - j) * (2 * n + j) *
          (2 * n * (2 * j + 1) * (j + 1) * (2 * n + 1 - j) * (4 * n + 1 + j) * X) := by
      have e1 : (2 * n - j) * (2 * n + j) * ((2 * (n + j) + 1) * (n + j + 1) * P * lemB n (j + 1) * Y)
          = (2 * (n + j) + 1) * (n + j + 1) * P * lemB n (j + 1) * (((2 * n) ^ 2 - j ^ 2) * Y) := by
        ring
      have e2 : (2 * n - j) * (2 * n + j) *
          (2 * n * (2 * j + 1) * (j + 1) * (2 * n + 1 - j) * (4 * n + 1 + j) * X)
          = (2 * j + 1) * (j + 1) * (2 * n * (2 * n + 1 - (j + 1)) * (2 * n + (j + 1) - 1)) *
            (((3 * n + 1) ^ 2 - (n + j) ^ 2) * X) := by ring
      rw [e1, e2]; exact h1
    exact le_of_mul_le_mul_left h2 he
  -- the certificate
  have hMY : 0 ≤ P * Y * ((2 * n + j - 1) * (2 * n + 2 * j + 1) * (n + j + 1) * lemB n (j + 1)
      - (2 * j + 1) * (j + 1) * (4 * n + j + 1) * lemB n j) :=
    mul_nonneg (mul_nonneg hP.le hY) hM
  have c3 : 0 < (2 * j + 1) * (j + 1) * (4 * n + j + 1) := by positivity
  have hfin : (2 * j + 1) * (j + 1) * (4 * n + j + 1) * (P * lemB n j * Y) ≤
      (2 * j + 1) * (j + 1) * (4 * n + j + 1) * (2 * n * (2 * n + 1 - j) * (2 * n + j - 1) * X) := by
    have hjj : 0 ≤ 2 * n + j - 1 := by linarith
    have E' := mul_le_mul_of_nonneg_left E hjj
    nlinarith
  exact le_of_mul_le_mul_left hfin c3



/-- Step 5 bound, by downward induction from `j = 2n` (`n = m + 1`). -/
lemma lemK (m : ℕ) : ∀ d : ℕ, d ≤ 2 * m + 1 →
    2 ^ (m + 1) * lemB ((m : ℝ) + 1) ((2 * m + 2 - d : ℕ) : ℝ) *
        pd ((2 * (m : ℝ) + 2) ^ 2) (2 * m + 2 - d) ≤
      2 * ((m : ℝ) + 1) * (2 * ((m : ℝ) + 1) + 1 - ((2 * m + 2 - d : ℕ) : ℝ)) *
        (2 * ((m : ℝ) + 1) + ((2 * m + 2 - d : ℕ) : ℝ) - 1) *
        pd ((3 * (m : ℝ) + 4) ^ 2) (m + 1 + (2 * m + 2 - d)) := by
  intro d
  induction d with
  | zero =>
    intro _
    simp only [Nat.sub_zero]
    have hY : pd ((2 * (m : ℝ) + 2) ^ 2) (2 * m + 2) = 2 ^ (2 * m + 1) := by
      have := pd_self (2 * m + 2); push_cast at this; rw [this]
    have hX : pd ((3 * (m : ℝ) + 4) ^ 2) (m + 1 + (2 * m + 2)) = (3 * (m : ℝ) + 4) * 2 ^ (3 * m + 3) := by
      have := pd_self_pred (3 * m + 4) (by omega)
      rw [show 3 * m + 4 - 1 = m + 1 + (2 * m + 2) by omega] at this
      push_cast at this; rw [this, show m + 1 + (2 * m + 2) = 3 * m + 3 by ring]
    rw [hY, hX]
    unfold lemB
    push_cast
    apply le_of_eq
    ring
  | succ d ih =>
    intro hd
    have ih' := ih (by omega)
    set j : ℕ := 2 * m + 2 - (d + 1) with hjdef
    have hjd : 2 * m + 2 - d = j + 1 := by omega
    rw [hjd] at ih'
    have hj1 : 1 ≤ j := by omega
    have hj2 : j + 1 ≤ 2 * m + 2 := by omega
    have hYr := pd_succ' ((2 * (m : ℝ) + 2) ^ 2) j
    have hXr := pd_succ' ((3 * (m : ℝ) + 4) ^ 2) (m + 1 + j)
    rw [show m + 1 + j + 1 = m + 1 + (j + 1) by ring] at hXr
    have hYnn : 0 ≤ pd ((2 * (m : ℝ) + 2) ^ 2) j := by
      apply pd_nonneg; intro l hl
      have : (l : ℝ) ≤ 2 * m + 2 := by exact_mod_cast (by omega : l ≤ 2 * m + 2)
      have : (0 : ℝ) ≤ l := by positivity
      nlinarith
    have hM := lemM_nonneg ((m : ℝ) + 1) (j : ℝ) (j - 1) (2 * m + 1 - j)
      (by rw [Nat.cast_sub hj1]; push_cast; ring)
      (by rw [Nat.cast_sub (by omega : j ≤ 2 * m + 1), Nat.cast_sub hj1]; push_cast; ring)
    push_cast at ih' hXr ⊢
    exact lemK_step ((m : ℝ) + 1) (j : ℝ) _ _ _ _ _ (by exact_mod_cast hj1)
      (by have : ((j : ℝ)) + 1 ≤ 2 * m + 2 := by exact_mod_cast hj2
          linarith) hYnn (by positivity)
      (by linear_combination hYr) (by linear_combination hXr) hM ih'


lemma pd_natsq_eq_zero (k i : ℕ) (h : k < i) (x : ℝ) (hx : x = (k : ℝ)) : pd (x ^ 2) i = 0 := by
  subst hx; exact pd_nat_eq_zero k i h

/-- L-coef: every coefficient of `t ↦ L_r(1 + t)` is nonnegative, for every `r ≥ 2`. -/
theorem lemL_comp_coeff_nonneg (r : ℕ) (hr : 2 ≤ r) (j : ℕ) :
    0 ≤ ((lemL r).comp (X + 1)).coeff j := by
  obtain ⟨m, rfl⟩ : ∃ m, r = m + 2 := ⟨r - 2, by omega⟩
  suffices h : 0 ≤ 2 * ((lemL (m + 2)).comp (X + 1)).coeff j by linarith
  rw [lemL_coeff]
  push_cast
  have hm0 : (0 : ℝ) ≤ m := by positivity
  rcases Nat.lt_or_ge j (m + 1) with hj | hj
  · -- Step 3: `j ≤ n − 1`
    rw [if_neg (by omega)]
    obtain ⟨C, h0, h12, h23⟩ := pd_conv j ((m : ℝ) ^ 2) (((m : ℝ) + 2) ^ 2) ((3 * (m : ℝ) + 4) ^ 2)
      (by intro l hl
          have : (l : ℝ) ≤ m := by exact_mod_cast (by omega : l ≤ m)
          have : (0 : ℝ) ≤ l := by positivity
          nlinarith) (by nlinarith) (by nlinarith)
    set p1 := pd ((m : ℝ) ^ 2) j
    set p2 := pd (((m : ℝ) + 2) ^ 2) j
    set p3 := pd ((3 * (m : ℝ) + 4) ^ 2) j
    have C' : 2 * ((m : ℝ) + 2) * p2 ≤ p3 + (2 * m + 3) * p1 := by
      have e : 4 * ((m : ℝ) + 1) * (2 * ((m : ℝ) + 2) * p2) ≤ 4 * ((m : ℝ) + 1) * (p3 + (2 * m + 3) * p1) := by
        nlinarith
      exact le_of_mul_le_mul_left e (by positivity)
    have hp3 : 0 ≤ p3 := le_trans h0 (le_trans h12 h23)
    have hp2 : 0 ≤ p2 := le_trans h0 h12
    rcases le_total ((m : ℝ) ^ 2) 2 with hs | hs
    · have : 0 ≤ 2 * (2 - (m : ℝ) ^ 2) * p2 := mul_nonneg (by linarith) hp2
      nlinarith
    · have key : ((m : ℝ) + 2) * (((m : ℝ) + 2) * p3 + 2 * (2 - (m : ℝ) ^ 2) * p2
          + (2 * (m : ℝ) + 3) * ((m : ℝ) + 2) * p1)
          ≥ (((m : ℝ) + 2) ^ 2 - ((m : ℝ) ^ 2 - 2)) * (p3 + (2 * m + 3) * p1) := by
        nlinarith [mul_le_mul_of_nonneg_left C' (by linarith : (0 : ℝ) ≤ (m : ℝ) ^ 2 - 2)]
      have hpos : 0 ≤ (((m : ℝ) + 2) ^ 2 - ((m : ℝ) ^ 2 - 2)) * (p3 + (2 * m + 3) * p1) :=
        mul_nonneg (by nlinarith) (by positivity)
      have : 0 ≤ ((m : ℝ) + 2) * (((m : ℝ) + 2) * p3 + 2 * (2 - (m : ℝ) ^ 2) * p2
          + (2 * (m : ℝ) + 3) * ((m : ℝ) + 2) * p1) := le_trans hpos key
      rw [sub_zero]
      exact (mul_nonneg_iff_of_pos_left (by positivity : (0 : ℝ) < (m : ℝ) + 2)).mp this
  · obtain ⟨k, rfl⟩ : ∃ k, j = m + 1 + k := ⟨j - (m + 1), by omega⟩
    rw [if_pos (by omega), show m + 1 + k - (m + 1) = k by omega]
    have hp1 : pd ((m : ℝ) ^ 2) (m + 1 + k) = 0 := pd_natsq_eq_zero m _ (by omega) _ rfl
    rw [hp1]
    rcases Nat.eq_zero_or_pos k with hk | hk
    · -- Step 4: `j = n`
      subst hk
      simp only [add_zero, pd_zero, mul_one, mul_zero]
      have h4 := pd_step4 (m + 1) (by omega)
      push_cast at h4
      rw [show 3 * ((m : ℝ) + 1) + 1 = 3 * m + 4 by ring, pow_succ] at h4
      have h5 := pd_self_pred (m + 2) (by omega)
      rw [show m + 2 - 1 = m + 1 by omega] at h5
      push_cast at h5
      rw [h5]
      have h6 := mul_le_mul_of_nonneg_left h4 (by positivity : (0 : ℝ) ≤ (m : ℝ) + 2)
      nlinarith
    · have hq0 : pd ((0 : ℝ) ^ 2) k = 0 := pd_natsq_eq_zero 0 k hk _ (by simp)
      rw [hq0, mul_zero, add_zero]
      -- the `T_{n+1}` and `T_1` terms cancel
      have hcancel : 2 * (2 - (m : ℝ) ^ 2) * pd (((m : ℝ) + 2) ^ 2) (m + 1 + k)
          - 2 ^ (m + 1) * (2 * (2 - (m : ℝ) ^ 2) * pd ((1 : ℝ) ^ 2) k) = 0 := by
        rcases Nat.lt_or_ge k 2 with hk2 | hk2
        · have hk1 : k = 1 := by omega
          subst hk1
          have := pd_self (m + 2)
          push_cast at this
          rw [show m + 1 + 1 = m + 2 by ring, this, one_pow, pd_one]
          ring
        · rw [pd_natsq_eq_zero (m + 2) _ (by omega) _ (by push_cast; ring),
            pd_natsq_eq_zero 1 _ (by omega) _ (by simp)]
          ring
      rcases Nat.lt_or_ge k (2 * m + 3) with hk3 | hk3
      · -- Step 5: `1 ≤ j ≤ 2n`
        have K := lemK m (2 * m + 2 - k) (by omega)
        rw [show 2 * m + 2 - (2 * m + 2 - k) = k by omega] at K
        have c1 := pd_cross (2 * (m : ℝ) + 2) k hk
        rw [show 2 * (m : ℝ) + 2 + 1 = 2 * m + 3 by ring] at c1
        have c2 := pd_cross (2 * (m : ℝ) + 1) k hk
        rw [show 2 * (m : ℝ) + 1 + 1 = 2 * m + 2 by ring] at c2
        set Xv := pd ((3 * (m : ℝ) + 4) ^ 2) (m + 1 + k)
        set Y := pd ((2 * (m : ℝ) + 2) ^ 2) k
        set cp := pd ((2 * (m : ℝ) + 3) ^ 2) k
        set cm := pd ((2 * (m : ℝ) + 1) ^ 2) k
        have hkR : (k : ℝ) ≤ 2 * m + 2 := by exact_mod_cast (by omega : k ≤ 2 * m + 2)
        have hk1R : (1 : ℝ) ≤ k := by exact_mod_cast hk
        set D : ℝ := 2 * ((m : ℝ) + 1) * (2 * ((m : ℝ) + 1) + 1 - k) * (2 * ((m : ℝ) + 1) + k - 1)
        have hD : 0 < D := by
          simp only [D]
          apply mul_pos; apply mul_pos <;> linarith
          linarith
        have key : D * (((m : ℝ) + 2) * Xv - 2 ^ (m + 1) * (((m : ℝ) + 2) * cp
            + 2 * ((m : ℝ) + 1) * ((m : ℝ) + 2) * Y + (2 * (m : ℝ) + 3) * ((m : ℝ) + 2) * cm))
            = ((m : ℝ) + 2) * (D * Xv - 2 ^ (m + 1) * lemB ((m : ℝ) + 1) k * Y) := by
          simp only [D, lemB]
          linear_combination (-(2 : ℝ) ^ (m + 1) * ((m : ℝ) + 2) * (2 * m + 1 + k)) * c1
            + ((2 : ℝ) ^ (m + 1) * (2 * m + 3) * ((m : ℝ) + 2) * (2 * m + 3 - k)) * c2
        have hK : 0 ≤ D * Xv - 2 ^ (m + 1) * lemB ((m : ℝ) + 1) k * Y := by
          simp only [D]; linarith
        have h7 : 0 ≤ D * (((m : ℝ) + 2) * Xv - 2 ^ (m + 1) * (((m : ℝ) + 2) * cp
            + 2 * ((m : ℝ) + 1) * ((m : ℝ) + 2) * Y + (2 * (m : ℝ) + 3) * ((m : ℝ) + 2) * cm)) := by
          rw [key]; positivity
        have h8 := (mul_nonneg_iff_of_pos_left hD).mp h7
        linarith [h8, hcancel]
      · -- Steps 5 (`j = 2n + 1`) and 6: the remaining coefficients vanish
        have hY0 : pd ((2 * (m : ℝ) + 2) ^ 2) k = 0 :=
          pd_natsq_eq_zero (2 * m + 2) k (by omega) _ (by push_cast; ring)
        have hm0' : pd ((2 * (m : ℝ) + 1) ^ 2) k = 0 :=
          pd_natsq_eq_zero (2 * m + 1) k (by omega) _ (by push_cast; ring)
        rw [hY0, hm0']
        rcases Nat.lt_or_ge k (2 * m + 4) with hk4 | hk4
        · have hk5 : k = 2 * m + 3 := by omega
          subst hk5
          have hX := pd_self (3 * m + 4)
          push_cast at hX
          rw [show m + 1 + (2 * m + 3) = 3 * m + 4 by ring, hX] at *
          have hP := pd_self (2 * m + 3)
          push_cast at hP
          rw [hP]
          have e : (2 : ℝ) ^ (3 * m + 3) = 2 ^ (m + 1) * 2 ^ (2 * m + 2) := by
            rw [← pow_add]; congr 1; ring
          nlinarith [hcancel, e]
        · rw [pd_natsq_eq_zero (3 * m + 4) (m + 1 + k) (by omega) (3 * (m : ℝ) + 4) (by push_cast; ring),
            pd_natsq_eq_zero (2 * m + 3) k (by omega) (2 * (m : ℝ) + 3) (by push_cast; ring)]
          linarith [hcancel]

/-- Lemma L: `L_r(C) > 0` for every `r ≥ 2` and every real `C ≥ 1`. -/
theorem lemL_pos (r : ℕ) (hr : 2 ≤ r) (c : ℝ) (hc : 1 ≤ c) : 0 < (lemL r).eval c :=
  lemL_pos_of_comp_coeff_nonneg r hr (lemL_comp_coeff_nonneg r hr) c hc

end LemmaLKernel

end OIBorn.ExpThreshold

#print axioms OIBorn.ExpThreshold.derivative_two_pow
#print axioms OIBorn.ExpThreshold.derivative_X_sub_one_pow
#print axioms OIBorn.ExpThreshold.lemF_derivative
#print axioms OIBorn.ExpThreshold.lemF_ode
#print axioms OIBorn.ExpThreshold.two_X_mul_T
#print axioms OIBorn.ExpThreshold.UU_base0
#print axioms OIBorn.ExpThreshold.UU_base1
#print axioms OIBorn.ExpThreshold.sq_sub_one_mul_U_mul_U_aux
#print axioms OIBorn.ExpThreshold.sq_sub_one_mul_U_mul_U
#print axioms OIBorn.ExpThreshold.lemDP
#print axioms OIBorn.ExpThreshold.lemQ
#print axioms OIBorn.ExpThreshold.lemL_closed
#print axioms OIBorn.ExpThreshold.pd
#print axioms OIBorn.ExpThreshold.pd_zero
#print axioms OIBorn.ExpThreshold.pd_succ
#print axioms OIBorn.ExpThreshold.pd_succ'
#print axioms OIBorn.ExpThreshold.pd_nat_eq_zero
#print axioms OIBorn.ExpThreshold.coeff_T_comp
#print axioms OIBorn.ExpThreshold.pd_one
#print axioms OIBorn.ExpThreshold.pd_self
#print axioms OIBorn.ExpThreshold.pd_self_pred
#print axioms OIBorn.ExpThreshold.pd_nonneg
#print axioms OIBorn.ExpThreshold.pd_cross
#print axioms OIBorn.ExpThreshold.pd_step4
#print axioms OIBorn.ExpThreshold.pd_conv
#print axioms OIBorn.ExpThreshold.comp_C_mul_T
#print axioms OIBorn.ExpThreshold.lemL_coeff
#print axioms OIBorn.ExpThreshold.lemB
#print axioms OIBorn.ExpThreshold.lemM_nonneg
#print axioms OIBorn.ExpThreshold.lemK_step
#print axioms OIBorn.ExpThreshold.lemK
#print axioms OIBorn.ExpThreshold.pd_natsq_eq_zero
#print axioms OIBorn.ExpThreshold.lemL_comp_coeff_nonneg
#print axioms OIBorn.ExpThreshold.lemL_pos
