import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Data.Complex.Basic
/-! WHEN DOES A FAMILY U_xy HAVE THE FORM (common start), THEN A_x ⊗ B_y?  Written by D2.
Given (not derived): finite matrices over ℂ, one tensor split, one unitary U x y for each pair of settings, used with one preparation.
Condition: no reading whatever of one part, from any joint start, reveals the other part's setting. -/
namespace Tensor
open Matrix Kronecker
variable {m n X Y : Type} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
theorem right_commutant [Nonempty n] (W : Matrix (m × n) (m × n) ℂ) (h : ∀ M : Matrix n n ℂ, W * ((1 : Matrix m m ℂ) ⊗ₖ M) = ((1 : Matrix m m ℂ) ⊗ₖ M) * W) :
    ∃ P : Matrix m m ℂ, W = P ⊗ₖ (1 : Matrix n n ℂ) := by
  obtain ⟨c⟩ := ‹Nonempty n›
  refine ⟨Matrix.of fun a a' => W (a, c) (a', c), ?_⟩
  ext ⟨a, k⟩ ⟨a', b⟩
  have e := congrFun (congrFun (h (Matrix.single b c 1)) (a, k)) (a', c)
  simp only [Matrix.mul_apply, Fintype.sum_prod_type, kroneckerMap_apply, Matrix.one_apply, Matrix.single_apply] at e
  simp only [kroneckerMap_apply, Matrix.one_apply, Matrix.of_apply]
  by_cases kb : k = b
  · subst kb; simpa [ite_and, Finset.sum_ite_eq, Finset.sum_ite_eq'] using e
  · simpa [ite_and, Finset.sum_ite_eq, Finset.sum_ite_eq', kb, Ne.symm kb] using e
theorem left_commutant [Nonempty m] (W : Matrix (m × n) (m × n) ℂ) (h : ∀ M : Matrix m m ℂ, W * (M ⊗ₖ (1 : Matrix n n ℂ)) = (M ⊗ₖ (1 : Matrix n n ℂ)) * W) :
    ∃ Q : Matrix n n ℂ, W = (1 : Matrix m m ℂ) ⊗ₖ Q := by
  obtain ⟨c⟩ := ‹Nonempty m›
  refine ⟨Matrix.of fun a a' => W (c, a) (c, a'), ?_⟩
  ext ⟨k, a⟩ ⟨b, a'⟩
  have e := congrFun (congrFun (h (Matrix.single b c 1)) (k, a)) (c, a')
  simp only [Matrix.mul_apply, Fintype.sum_prod_type, kroneckerMap_apply, Matrix.one_apply, Matrix.single_apply] at e
  simp only [kroneckerMap_apply, Matrix.one_apply, Matrix.of_apply]
  by_cases kb : k = b
  · subst kb; simpa [ite_and, Finset.sum_ite_eq, Finset.sum_ite_eq'] using e
  · simpa [ite_and, Finset.sum_ite_eq, Finset.sum_ite_eq', kb, Ne.symm kb] using e
/-- equal readings through U and V ⇒ U Vᴴ commutes with the readings -/
theorem comm_of_same {k : Type} [Fintype k] [DecidableEq k] (U V N : Matrix k k ℂ) (u : U * Uᴴ = 1) (v : V * Vᴴ = 1) (e : Uᴴ * N * U = Vᴴ * N * V) : (U * Vᴴ) * N = N * (U * Vᴴ) := by
  have a : U * (Uᴴ * N * U) * Vᴴ = U * (Vᴴ * N * V) * Vᴴ := by rw [e]
  have l : U * (Uᴴ * N * U) * Vᴴ = (U * Uᴴ) * N * (U * Vᴴ) := by simp only [Matrix.mul_assoc]
  have r : U * (Vᴴ * N * V) * Vᴴ = (U * Vᴴ) * N * (V * Vᴴ) := by simp only [Matrix.mul_assoc]
  rw [l, r, u, v, Matrix.one_mul, Matrix.mul_one] at a; exact a.symm
/-- **Silence under every local reading from every start forces the product form**, up to a factor for each pair of settings, after one common operation U x₀ y₀ (which may link the parts and can be counted to the preparation). -/
theorem family_factors [Nonempty m] [Nonempty n] (U : X → Y → Matrix (m × n) (m × n) ℂ) (u : ∀ x y, U x y * (U x y)ᴴ = 1) (u' : ∀ x y, (U x y)ᴴ * U x y = 1)
    (silentB : ∀ x x' y, ∀ M : Matrix n n ℂ, (U x y)ᴴ * ((1 : Matrix m m ℂ) ⊗ₖ M) * U x y = (U x' y)ᴴ * ((1 : Matrix m m ℂ) ⊗ₖ M) * U x' y)
    (silentA : ∀ x y y', ∀ M : Matrix m m ℂ, (U x y)ᴴ * (M ⊗ₖ (1 : Matrix n n ℂ)) * U x y = (U x y')ᴴ * (M ⊗ₖ (1 : Matrix n n ℂ)) * U x y')
    (x₀ : X) (y₀ : Y) : ∃ (A : X → Matrix m m ℂ) (B : Y → Matrix n n ℂ) (f : X → Y → ℂ), ∀ x y, U x y = f x y • ((A x ⊗ₖ B y) * U x₀ y₀) := by
  have hP : ∀ x x' y, ∃ P : Matrix m m ℂ, U x y * (U x' y)ᴴ = P ⊗ₖ (1 : Matrix n n ℂ) := fun x x' y => right_commutant _ fun M => comm_of_same _ _ _ (u x y) (u x' y) (silentB x x' y M)
  have hQ : ∀ x y y', ∃ Q : Matrix n n ℂ, U x y * (U x y')ᴴ = (1 : Matrix m m ℂ) ⊗ₖ Q := fun x y y' => left_commutant _ fun M => comm_of_same _ _ _ (u x y) (u x y') (silentA x y y' M)
  choose P hP using hP; choose Q hQ using hQ
  have back : ∀ x y x' y', U x y = (U x y * (U x' y')ᴴ) * U x' y' := fun x y x' y' => by rw [Matrix.mul_assoc, u', Matrix.mul_one]
  have one : ∀ x y, U x y = (P x x₀ y₀ ⊗ₖ Q x y y₀) * U x₀ y₀ := fun x y => by
    have a := back x y x y₀; rw [hQ] at a; have b := back x y₀ x₀ y₀; rw [hP] at b
    rw [a, b, ← Matrix.mul_assoc, ← mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one]
  have two : ∀ x y, U x y = (P x x₀ y ⊗ₖ Q x₀ y y₀) * U x₀ y₀ := fun x y => by
    have a := back x y x₀ y; rw [hP] at a; have b := back x₀ y x₀ y₀; rw [hQ] at b
    rw [a, b, ← Matrix.mul_assoc, ← mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one]
  have same : ∀ x y, P x x₀ y₀ ⊗ₖ Q x y y₀ = P x x₀ y ⊗ₖ Q x₀ y y₀ := fun x y => by
    have e := congrArg (· * (U x₀ y₀)ᴴ) ((one x y).symm.trans (two x y))
    simpa only [Matrix.mul_assoc, u, Matrix.mul_one] using e
  have nz : ∀ x, ∃ a a', P x x₀ y₀ a a' ≠ 0 := fun x => by
    by_contra c; push Not at c
    have z : P x x₀ y₀ = 0 := by ext a a'; exact c a a'
    have t := u x y₀; rw [one x y₀, z, zero_kronecker, Matrix.zero_mul, Matrix.zero_mul] at t
    obtain ⟨i⟩ := ‹Nonempty m›; obtain ⟨j⟩ := ‹Nonempty n›
    have := congrFun (congrFun t (i, j)) (i, j); simp at this
  choose a a' ne using nz
  refine ⟨fun x => P x x₀ y₀, fun y => Q x₀ y y₀, fun x y => P x x₀ y (a x) (a' x) / P x x₀ y₀ (a x) (a' x), fun x y => ?_⟩
  have q : Q x y y₀ = (P x x₀ y (a x) (a' x) / P x x₀ y₀ (a x) (a' x)) • Q x₀ y y₀ := by
    ext b b'
    have e := congrFun (congrFun (same x y) (a x, b)) (a' x, b')
    simp only [kroneckerMap_apply] at e
    rw [Matrix.smul_apply, smul_eq_mul, div_mul_eq_mul_div, eq_div_iff (ne x), mul_comm, e]
  rw [one x y, q, kronecker_smul, Matrix.smul_mul]
/-- converse: the product form is silent for every reading, in this direction (the other is the same with the names exchanged) -/
theorem product_silent (A : Matrix m m ℂ) (B M : Matrix n n ℂ) (V : Matrix (m × n) (m × n) ℂ) (uA : Aᴴ * A = 1) :
    ((A ⊗ₖ B) * V)ᴴ * ((1 : Matrix m m ℂ) ⊗ₖ M) * ((A ⊗ₖ B) * V) = Vᴴ * ((1 : Matrix m m ℂ) ⊗ₖ (Bᴴ * M * B)) * V := by
  have : (A ⊗ₖ B)ᴴ * ((1 : Matrix m m ℂ) ⊗ₖ M) * (A ⊗ₖ B) = (1 : Matrix m m ℂ) ⊗ₖ (Bᴴ * M * B) := by
    rw [conjTranspose_kronecker, ← mul_kronecker_mul, ← mul_kronecker_mul, Matrix.mul_one, uA]
  rw [conjTranspose_mul, ← this]; simp only [Matrix.mul_assoc]
#print axioms family_factors
#print axioms product_silent
end Tensor
