import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing
/-! ONE REPRESENTATION, AND SILENCE FROM EVERY *SEPARATELY PREPARED* PAIR, GIVE S ≤ 2√2 FOR EVERY PAIR.  Written by D2.
The commuting argument is LIT's (`../LIT/BARANDES.md`, part b), the last step is the known sum of squares. New here: unlinked starts a ⊗ b are enough, and no product form is assumed.
Given, not derived: finite complex matrices, a split into two parts, ONE unitary U x y per pair of settings, whatever the start.  R, T: the two readings (answers ±1).
`silentA`: part one's average answer doesn't depend on the far setting y; `silentB` likewise. -/
namespace Ceiling
open Matrix Kronecker
def av {k : Type} [Fintype k] (N : Matrix k k ℂ) (Ψ : k → ℂ) : ℂ := star Ψ ⬝ᵥ (N *ᵥ Ψ)
variable {k : Type} [Fintype k]
theorem av_sub (N M : Matrix k k ℂ) (Ψ : k → ℂ) : av (N - M) Ψ = av N Ψ - av M Ψ := by simp [av, Matrix.sub_mulVec, dotProduct_sub]
theorem av_add (N M : Matrix k k ℂ) (Ψ : k → ℂ) : av (N + M) Ψ = av N Ψ + av M Ψ := by simp [av, Matrix.add_mulVec, dotProduct_add]
theorem av_sum (N : Matrix k k ℂ) (Ψ : k → ℂ) : av N Ψ = ∑ i, ∑ j, star (Ψ i) * N i j * Ψ j := by
  simp only [av, dotProduct, Matrix.mulVec, Pi.star_apply, Finset.mul_sum, mul_assoc]
/-- averages in all starts fix the matrix. Used: only starts on one or two places, with factors 1 and i. -/
theorem zero_of_av [DecidableEq k] (N : Matrix k k ℂ) (h : ∀ Ψ, av N Ψ = 0) : N = 0 := by
  have bil : ∀ (i j : k) (c d : ℂ), star c * c * N i i + star c * d * N i j + star d * c * N j i + star d * d * N j j = 0 := by
    intro i j c d
    have e := h (Pi.single i c + Pi.single j d)
    simp only [av_sum, Pi.add_apply, star_add, add_mul, mul_add, Finset.sum_add_distrib, Pi.single_apply, apply_ite star, star_zero, ite_mul, mul_ite, zero_mul, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true] at e
    linear_combination e
  ext i j
  have a := bil i j 1 0; have b := bil i j 0 1; have c := bil i j 1 1; have d := bil i j 1 Complex.I
  simp at a b c d
  rw [a, b] at c d; simp at c d
  have e : N j i = -N i j := by linear_combination c
  rw [e] at d
  have : (2 * Complex.I) * N i j = 0 := by linear_combination d
  simpa using this
variable {m n : Type} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
/-- separately prepared pairs are enough -/
theorem zero_of_sep (N : Matrix (m × n) (m × n) ℂ) (h : ∀ (a : m → ℂ) (b : n → ℂ), av N (fun t => a t.1 * b t.2) = 0) : N = 0 := by
  have one : ∀ b : n → ℂ, (Matrix.of fun i j => av (Matrix.of fun p q => N (i, p) (j, q)) b : Matrix m m ℂ) = 0 := fun b => zero_of_av _ fun a => by
    rw [← h a b]; simp only [av_sum, Matrix.of_apply, Fintype.sum_prod_type, Finset.mul_sum, Finset.sum_mul, star_mul']
    refine Finset.sum_congr rfl fun i _ => ?_; rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun q _ => by ring
  have two : ∀ i j, (Matrix.of fun p q => N (i, p) (j, q) : Matrix n n ℂ) = 0 := fun i j => zero_of_av _ fun b => by
    have := congrFun (congrFun (one b) i) j; simpa using this
  ext ⟨i, p⟩ ⟨j, q⟩; have := congrFun (congrFun (two i j) p) q; simpa using this
theorem same (N M : Matrix (m × n) (m × n) ℂ) (h : ∀ (a : m → ℂ) (b : n → ℂ), av N (fun t => a t.1 * b t.2) = av M (fun t => a t.1 * b t.2)) : N = M :=
  sub_eq_zero.1 (zero_of_sep _ fun a b => by rw [av_sub, h, sub_self])
theorem av_sq_nonneg (X : Matrix k k ℂ) (Ψ : k → ℂ) : 0 ≤ (av (Xᴴ * X) Ψ).re := by
  have : av (Xᴴ * X) Ψ = star (X *ᵥ Ψ) ⬝ᵥ (X *ᵥ Ψ) := by rw [av, ← Matrix.mulVec_mulVec, dotProduct_mulVec, ← Matrix.star_mulVec]
  rw [this, dotProduct, Complex.re_sum]; refine Finset.sum_nonneg fun i _ => ?_
  rw [Pi.star_apply, Complex.star_def, mul_comm, Complex.mul_conj, Complex.ofReal_re]; exact Complex.normSq_nonneg _
/-- the algebra of the limit -/
theorem squares [DecidableEq k] (A₀ A₁ B₀ B₁ : Matrix k k ℂ) (s : ℂ) (hs : s * s = 2) (a0 : A₀ * A₀ = 1) (a1 : A₁ * A₁ = 1) (b0 : B₀ * B₀ = 1) (b1 : B₁ * B₁ = 1)
    (c00 : B₀ * A₀ = A₀ * B₀) (c01 : B₁ * A₀ = A₀ * B₁) (c10 : B₀ * A₁ = A₁ * B₀) (c11 : B₁ * A₁ = A₁ * B₁) :
    (s • A₀ - (B₀ + B₁)) * (s • A₀ - (B₀ + B₁)) + (s • A₁ - (B₀ - B₁)) * (s • A₁ - (B₀ - B₁)) = (8:ℂ) • 1 - (2 * s) • (A₀ * B₀ + A₁ * B₀ + A₀ * B₁ - A₁ * B₁) := by
  have h : (s • A₀ - (B₀ + B₁)) * (s • A₀ - (B₀ + B₁)) + (s • A₁ - (B₀ - B₁)) * (s • A₁ - (B₀ - B₁))
      = (4 + 2 * (s * s)) • (1 : Matrix k k ℂ) - (2 * s) • (A₀ * B₀ + A₁ * B₀ + A₀ * B₁ - A₁ * B₁) := by
    simp only [sub_mul, mul_sub, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, a0, a1, b0, b1, c00, c01, c10, c11]
    module
  rw [h, hs]; norm_num
theorem ceiling (U : Bool → Bool → Matrix (m × n) (m × n) ℂ) (u : ∀ x y, U x y * (U x y)ᴴ = 1) (u' : ∀ x y, (U x y)ᴴ * U x y = 1)
    (R : Matrix m m ℂ) (T : Matrix n n ℂ) (r1 : Rᴴ = R) (r2 : R * R = 1) (t1 : Tᴴ = T) (t2 : T * T = 1)
    (silentA : ∀ x y y' (a : m → ℂ) (b : n → ℂ), av ((U x y)ᴴ * (R ⊗ₖ (1 : Matrix n n ℂ)) * U x y) (fun t => a t.1 * b t.2) = av ((U x y')ᴴ * (R ⊗ₖ (1 : Matrix n n ℂ)) * U x y') (fun t => a t.1 * b t.2))
    (silentB : ∀ x x' y (a : m → ℂ) (b : n → ℂ), av ((U x y)ᴴ * ((1 : Matrix m m ℂ) ⊗ₖ T) * U x y) (fun t => a t.1 * b t.2) = av ((U x' y)ᴴ * ((1 : Matrix m m ℂ) ⊗ₖ T) * U x' y) (fun t => a t.1 * b t.2))
    (Ψ : m × n → ℂ) (norm : av 1 Ψ = 1) :
    (av ((U false false)ᴴ * (R ⊗ₖ T) * U false false) Ψ).re + (av ((U true false)ᴴ * (R ⊗ₖ T) * U true false) Ψ).re
      + (av ((U false true)ᴴ * (R ⊗ₖ T) * U false true) Ψ).re - (av ((U true true)ᴴ * (R ⊗ₖ T) * U true true) Ψ).re ≤ 2 * √2 := by
  let A := fun x => (U x false)ᴴ * (R ⊗ₖ (1 : Matrix n n ℂ)) * U x false
  let B := fun y => (U false y)ᴴ * ((1 : Matrix m m ℂ) ⊗ₖ T) * U false y
  have eA : ∀ x y, A x = (U x y)ᴴ * (R ⊗ₖ (1 : Matrix n n ℂ)) * U x y := fun x y => same _ _ (silentA x false y)
  have eB : ∀ x y, B y = (U x y)ᴴ * ((1 : Matrix m m ℂ) ⊗ₖ T) * U x y := fun x y => same _ _ (silentB false x y)
  have mid : ∀ x y (N M : Matrix (m × n) (m × n) ℂ), ((U x y)ᴴ * N * U x y) * ((U x y)ᴴ * M * U x y) = (U x y)ᴴ * (N * M) * U x y := fun x y N M => by
    calc _ = (U x y)ᴴ * N * (U x y * (U x y)ᴴ) * M * U x y := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [u, Matrix.mul_one]; simp only [Matrix.mul_assoc]
  have AB : ∀ x y, A x * B y = (U x y)ᴴ * (R ⊗ₖ T) * U x y := fun x y => by rw [eA x y, eB x y, mid, ← mul_kronecker_mul, Matrix.mul_one, Matrix.one_mul]
  have BA : ∀ x y, B y * A x = A x * B y := fun x y => by rw [AB, eA x y, eB x y, mid, ← mul_kronecker_mul, Matrix.mul_one, Matrix.one_mul]
  have AA : ∀ x, A x * A x = 1 := fun x => by
    show ((U x false)ᴴ * _ * _) * ((U x false)ᴴ * _ * _) = 1; rw [mid, ← mul_kronecker_mul, r2, Matrix.one_mul, one_kronecker_one, Matrix.mul_one, u']
  have BB : ∀ y, B y * B y = 1 := fun y => by
    show ((U false y)ᴴ * _ * _) * ((U false y)ᴴ * _ * _) = 1; rw [mid, ← mul_kronecker_mul, t2, Matrix.one_mul, one_kronecker_one, Matrix.mul_one, u']
  have hA : ∀ x, (A x)ᴴ = A x := fun x => by simp only [A, conjTranspose_mul, conjTranspose_kronecker, conjTranspose_conjTranspose, conjTranspose_one, r1, Matrix.mul_assoc]
  have hB : ∀ y, (B y)ᴴ = B y := fun y => by simp only [B, conjTranspose_mul, conjTranspose_kronecker, conjTranspose_conjTranspose, conjTranspose_one, t1, Matrix.mul_assoc]
  have hs : ((√2 : ℝ) : ℂ) * ((√2 : ℝ) : ℂ) = 2 := by rw [← Complex.ofReal_mul, Real.mul_self_sqrt (by norm_num)]; norm_num
  have sq := squares (A false) (A true) (B false) (B true) _ hs (AA _) (AA _) (BB _) (BB _) (BA _ _) (BA _ _) (BA _ _) (BA _ _)
  have st : star ((√2 : ℝ) : ℂ) = ((√2 : ℝ) : ℂ) := Complex.conj_ofReal _
  have x1 := av_sq_nonneg (((√2 : ℝ) : ℂ) • A false - (B false + B true)) Ψ
  have x2 := av_sq_nonneg (((√2 : ℝ) : ℂ) • A true - (B false - B true)) Ψ
  simp only [conjTranspose_sub, conjTranspose_add, conjTranspose_smul, hA, hB, st] at x1 x2
  have t := congrArg (fun N => (av N Ψ).re) sq
  have smul : ∀ (c : ℂ) (N : Matrix (m × n) (m × n) ℂ), av (c • N) Ψ = c * av N Ψ := fun c N => by simp [av, Matrix.smul_mulVec, dotProduct_smul]
  simp only [av_add, av_sub, smul, norm, AB, Complex.add_re, Complex.sub_re] at t x1 x2
  have sc : ∀ z : ℂ, (2 * ((√2 : ℝ) : ℂ) * z).re = 2 * √2 * z.re := fun z => by
    rw [show (2 * ((√2 : ℝ) : ℂ) * z) = ((2 * √2 : ℝ) : ℂ) * z by push_cast; ring, Complex.re_ofReal_mul]
  rw [sc] at t; simp only [Complex.add_re, Complex.sub_re] at t
  have e8 : ((8:ℂ) * 1).re = 8 := by norm_num
  rw [e8] at t
  have r : (0:ℝ) < √2 := by positivity
  have rr : √2 * √2 = (2:ℝ) := Real.mul_self_sqrt (by norm_num)
  by_contra g; push Not at g
  nlinarith [mul_lt_mul_of_pos_left g (by positivity : 0 < 2 * √2)]
#print axioms zero_of_sep
#print axioms ceiling
end Ceiling
