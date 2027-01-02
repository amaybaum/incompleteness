import Mathlib

/-!
# Whole-number wave speeds (D10/PROOFS.md, T1-T3; hypotheses of K1/REPORT-D10.md)

A linear rule of finite reach on cells `ℤ³` with two complex components per cell is a 2x2 matrix
`U` of Laurent polynomials: the coefficient at `n` is the matrix `kernel U n` for contents coming
over the displacement `n`.  As a function of the wave vector `k`, `U(k) = ∑ₙ Uₙ exp(-i k·n)`.
The inverse rule has finite reach iff `det U` is a unit.
-/

open Filter Matrix
open scoped LaurentPolynomial

namespace GravityWholeSpeed

/-! ### 1. Units among Laurent polynomials are single terms -/

section units
variable {F : Type*} [Field F]

/-- A unit of a group algebra over a field, for exponents with the two-unique-sums property (such
as `ℤ` and `ℤ³`), is a single term. -/
theorem single_of_mul_eq_one {G : Type*} [AddMonoid G] [TwoUniqueSums G]
    {p q : AddMonoidAlgebra F G} (h : p * q = 1) :
    ∃ a : F, ∃ m : G, a ≠ 0 ∧ p = AddMonoidAlgebra.single m a := by
  classical
  have hp : p ≠ 0 := by rintro rfl; rw [zero_mul] at h; exact zero_ne_one h
  have hq : q ≠ 0 := by rintro rfl; rw [mul_zero] at h; exact zero_ne_one h
  have hA : p.coeff.support.Nonempty :=
    Finsupp.support_nonempty_iff.2 (by simpa using hp)
  have hB : q.coeff.support.Nonempty :=
    Finsupp.support_nonempty_iff.2 (by simpa using hq)
  have key : ∀ a ∈ p.coeff.support, ∀ b ∈ q.coeff.support,
      UniqueAdd p.coeff.support q.coeff.support a b → a + b = 0 := by
    intro a ha b hb hu
    by_contra hne
    have e := AddMonoidAlgebra.coeff_mul_add_of_uniqueAdd hu
    rw [h, AddMonoidAlgebra.one_def, AddMonoidAlgebra.coeff_single,
      Finsupp.single_eq_of_ne hne] at e
    exact mul_ne_zero (Finsupp.mem_support_iff.1 ha) (Finsupp.mem_support_iff.1 hb) e.symm
  have hc : ¬ 1 < p.coeff.support.card * q.coeff.support.card := by
    intro h1
    obtain ⟨x, hx, y, hy, hxy, ux, uy⟩ := TwoUniqueSums.uniqueAdd_of_one_lt_card h1
    rw [Finset.mem_product] at hx hy
    have e := (key _ hy.1 _ hy.2 uy).trans (key _ hx.1 _ hx.2 ux).symm
    obtain ⟨e1, e2⟩ := ux hy.1 hy.2 e
    exact hxy (Prod.ext e1.symm e2.symm)
  have h1 : p.coeff.support.card = 1 := by
    have a := hA.card_pos
    have b := hB.card_pos
    nlinarith
  obtain ⟨m, hm⟩ := Finset.card_eq_one.1 h1
  obtain ⟨h2, h3⟩ := Finsupp.support_eq_singleton.1 hm
  exact ⟨p.coeff m, m, h2, AddMonoidAlgebra.ext h3⟩

/-- If a product of two Laurent polynomials is a unit, both are single terms. -/
theorem terms_of_isUnit_mul {p q : F[T;T⁻¹]} (h : IsUnit (p * q)) :
    ∃ a b : F, ∃ m n : ℤ, a ≠ 0 ∧ b ≠ 0 ∧
      p = AddMonoidAlgebra.single m a ∧ q = AddMonoidAlgebra.single n b := by
  obtain ⟨p', hp⟩ := (isUnit_of_mul_isUnit_left h).exists_right_inv
  obtain ⟨q', hq⟩ := (isUnit_of_mul_isUnit_right h).exists_right_inv
  obtain ⟨a, m, ha, h1⟩ := single_of_mul_eq_one hp
  obtain ⟨b, n, hb, h2⟩ := single_of_mul_eq_one hq
  exact ⟨a, b, m, n, ha, hb, h1, h2⟩

/-- **Core of T1.**  If `p(z) p(1/z)` is a unit, then `p = a z^m`, and `p(1/z) = a z^(-m)`. -/
theorem core_T1 {p : F[T;T⁻¹]} (h : IsUnit (p * LaurentPolynomial.invert p)) :
    ∃ a : F, ∃ m : ℤ, a ≠ 0 ∧ p = LaurentPolynomial.C a * LaurentPolynomial.T m ∧
      LaurentPolynomial.invert p = LaurentPolynomial.C a * LaurentPolynomial.T (-m) := by
  obtain ⟨a, b, m, n, ha, hb, h1, h2⟩ := terms_of_isUnit_mul h
  rw [LaurentPolynomial.single_eq_C_mul_T] at h1
  exact ⟨a, m, ha, h1, by rw [h1, map_mul, LaurentPolynomial.invert_C, LaurentPolynomial.invert_T]⟩

/-! ### 2. One kind along one axis -/

/-- **T1 along an axis.**  `U` is a 2x2 matrix of Laurent polynomials in `z = e^{-ik}` with unit
determinant (finite reach both ways).  It commutes with `diag(1,-1)` (half-turn about the axis) and
`V U(z) = U(1/z) V` for `V = [[0,1],[-1,0]]` (half-turn about a perpendicular axis).  Then
`U = a diag(z^m, z^(-m))`, and `t` ticks give `a^t diag(z^(tm), z^(-tm))`: the first component moves
exactly `m` cells per tick, the second `-m`, with `m` a whole number.
Not stated: that `m ≠ 0`, and anything about rules without these two symmetries. -/
theorem one_axis (h2 : (2 : F) ≠ 0) (U : Matrix (Fin 2) (Fin 2) F[T;T⁻¹]) (hU : IsUnit U.det)
    (hx : !![1, 0; 0, -1] * U = U * !![1, 0; 0, -1])
    (hy : !![0, 1; -1, 0] * U = U.map LaurentPolynomial.invert * !![0, 1; -1, 0]) :
    ∃ a : F, ∃ m : ℤ, a ≠ 0 ∧ ∀ t : ℕ,
      U ^ t = Matrix.diagonal ![LaurentPolynomial.C (a ^ t) * LaurentPolynomial.T (t * m),
        LaurentPolynomial.C (a ^ t) * LaurentPolynomial.T (t * -m)] := by
  have two : IsUnit (2 : F[T;T⁻¹]) := by
    have := (IsUnit.mk0 _ h2).map (LaurentPolynomial.C (R := F))
    rwa [map_ofNat] at this
  have x01 := congrFun (congrFun hx 0) 1
  have x10 := congrFun (congrFun hx 1) 0
  have y01 := congrFun (congrFun hy 0) 1
  simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_fin_one, Matrix.map_apply] at x01 x10 y01
  have z01 : U 0 1 = 0 := two.mul_right_eq_zero.1 (by linear_combination x01)
  have z10 : U 1 0 = 0 := two.mul_right_eq_zero.1 (by linear_combination -x10)
  have d : U 1 1 = LaurentPolynomial.invert (U 0 0) := by linear_combination y01
  rw [Matrix.det_fin_two, z01, zero_mul, sub_zero, d] at hU
  obtain ⟨a, m, ha, h1, h3⟩ := core_T1 hU
  refine ⟨a, m, ha, fun t => ?_⟩
  have e : U = Matrix.diagonal ![LaurentPolynomial.C a * LaurentPolynomial.T m,
      LaurentPolynomial.C a * LaurentPolynomial.T (-m)] := by
    ext1 i j
    fin_cases i <;> fin_cases j
    · simpa using h1
    · simpa using z01
    · simpa using z10
    · simpa [d] using h3
  rw [e, Matrix.diagonal_pow]
  congr 1
  funext i
  fin_cases i <;> simp [mul_pow, LaurentPolynomial.T_pow]

end units

/-- **Final step of T2.**  If `N` is not a square, `c` is whole and `c √N` is whole, then `c = 0`. -/
theorem whole_sqrt {N : ℕ} (hN : ¬ IsSquare N) (c m : ℤ) (h : (c : ℝ) * √N = m) : c = 0 := by
  by_contra hc
  have h1 : (c : ℝ) ^ 2 * N = (m : ℝ) ^ 2 := by
    rw [← h, mul_pow, Real.sq_sqrt (Nat.cast_nonneg N)]
  have h2 : (c : ℚ) ^ 2 * N = (m : ℚ) ^ 2 := by exact_mod_cast h1
  have hc' : (c : ℚ) ≠ 0 := by exact_mod_cast hc
  refine hN (Rat.isSquare_natCast_iff.1 ⟨m / c, ?_⟩)
  field_simp
  linear_combination h2

theorem whole_sqrt_three_two (c m : ℤ) :
    ((c : ℝ) * √3 = m → c = 0) ∧ ((c : ℝ) * √2 = m → c = 0) :=
  ⟨fun h => whole_sqrt (N := 3) (by norm_num) c m (by exact_mod_cast h),
    fun h => whole_sqrt (N := 2) (by norm_num) c m (by exact_mod_cast h)⟩

/-! ### 3. Three dimensions -/

abbrev M2 := Matrix (Fin 2) (Fin 2) ℂ
abbrev Cell := Fin 3 → ℤ
/-- Rules of finite reach on `ℤ³` with two components. -/
abbrev Rule := Matrix (Fin 2) (Fin 2) (AddMonoidAlgebra ℂ Cell)

/-- The matrix for contents coming over the displacement `n`. -/
def kernel (U : Rule) (n : Cell) : M2 := U.map fun p => p.coeff n

section wt
variable {G : Type*}

/-- `∑ₙ pₙ w(n)`. -/
noncomputable def wt (w : G → ℂ) : AddMonoidAlgebra ℂ G →ₗ[ℂ] ℂ :=
  Finsupp.linearCombination ℂ w ∘ₗ (AddMonoidAlgebra.coeffLinearEquiv ℂ).toLinearMap

lemma wt_eq (w : G → ℂ) (p : AddMonoidAlgebra ℂ G) :
    wt w p = ∑ n ∈ p.coeff.support, p.coeff n * w n := rfl

lemma wt_single (w : G → ℂ) (n : G) (a : ℂ) : wt w (AddMonoidAlgebra.single n a) = a * w n := by
  simp [wt]

/-- Collect the displacements with the same value of `φ`. -/
noncomputable def pr {H : Type*} (φ : G → H) : AddMonoidAlgebra ℂ G →ₗ[ℂ] AddMonoidAlgebra ℂ H :=
  AddMonoidAlgebra.mapDomainLinearMap ℂ ℂ φ

lemma wt_pr {H : Type*} (φ : G → H) (w : H → ℂ) (p : AddMonoidAlgebra ℂ G) :
    wt w (pr φ p) = wt (fun n => w (φ n)) p :=
  Finsupp.linearCombination_mapDomain ℂ φ p.coeff

end wt

/-- `U(k) = ∑ₙ Uₙ exp(-i k·n)`. -/
noncomputable def symbol (U : Rule) (k : Fin 3 → ℝ) : M2 :=
  U.map (wt fun n => Complex.exp (-(Complex.I * ∑ j, (k j : ℂ) * (n j : ℂ))))

/-- **Symmetry**: the turn `g` of the net, acting on the components by the constant matrix `V`,
maps the rule to itself: `V Uₙ = U_{gn} V` for every `n`.  (For `V` invertible this is
`U(gk) = V U(k) V⁻¹`.) -/
def Covariant (V : M2) (g : Cell → Cell) (U : Rule) : Prop :=
  ∀ n, V * kernel U n = kernel U (g n) * V

/-- Half-turn about axis `j`. -/
def turn (j : Fin 3) (n : Cell) : Cell := fun i => if i = j then n i else -n i

/-- The three-fold turn about (1,1,1): axis 0 to 1 to 2 to 0. -/
def cyc (n : Cell) : Cell := fun i => n (i - 1)

/-- The half-turn about (1,1,0). -/
def diagTurn (n : Cell) : Cell := ![n 1, n 0, -n 2]

/-- **The half-turns act as on a spinor**: matrices of square 1 that *anticommute*.  This is a real
hypothesis.  It fails for the pair (now, before) of the ordinary wave rule. -/
structure Spinor (A : Fin 3 → M2) : Prop where
  sq : ∀ j, A j * A j = 1
  anti : ∀ i j, i ≠ j → A i * A j = -(A j * A i)

namespace Spinor
variable {A : Fin 3 → M2} (hA : Spinor A)
include hA

lemma tr (j : Fin 3) : (A j).trace = 0 := by
  have hne : j + 1 ≠ j := by revert j; decide
  have h1 : A j = -(A (j + 1) * A j * A (j + 1)) := by
    rw [hA.anti _ _ hne, neg_mul, neg_neg, mul_assoc, hA.sq, mul_one]
  have h2 : (A (j + 1) * A j * A (j + 1)).trace = (A j).trace := by
    rw [Matrix.trace_mul_comm, ← mul_assoc, hA.sq, one_mul]
  have h3 := congrArg Matrix.trace h1
  rw [Matrix.trace_neg, h2] at h3
  linear_combination h3 / 2

lemma tr_mul (j : Fin 3) (c : Fin 3 → ℂ) : (A j * ∑ i, c i • A i).trace = 2 * c j := by
  rw [Finset.mul_sum, Matrix.trace_sum, Finset.sum_eq_single j]
  · rw [mul_smul_comm, hA.sq, Matrix.trace_smul, Matrix.trace_one]; simp [mul_comm]
  · intro i _ hi
    have h1 := congrArg Matrix.trace (hA.anti _ _ hi.symm)
    rw [Matrix.trace_neg, Matrix.trace_mul_comm (A i)] at h1
    have : (A j * A i).trace = 0 := by linear_combination h1 / 2
    rw [mul_smul_comm, Matrix.trace_smul, this, smul_zero]
  · simp

lemma sum_sq (c : Fin 3 → ℂ) :
    (∑ i, c i • A i) * (∑ i, c i • A i) = (∑ i, c i ^ 2) • (1 : M2) := by
  have h10 := hA.anti 1 0 (by decide)
  have h20 := hA.anti 2 0 (by decide)
  have h21 := hA.anti 2 1 (by decide)
  simp only [Fin.sum_univ_three, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, hA.sq, h10, h20,
    h21]
  module

end Spinor

/-- `1 + T` and `1 - T` are independent. -/
lemma uniq {T : M2} (hT : T * T = 1) (ht : T.trace = 0) {x y x' y' : ℂ}
    (h : x • (1 + T) + y • (1 - T) = x' • (1 + T) + y' • (1 - T)) : x = x' ∧ y = y' := by
  have h1 := congrArg Matrix.trace h
  have h2 := congrArg (fun X => (T * X).trace) h
  simp only [mul_add, mul_sub, mul_smul_comm, mul_one, hT, Matrix.trace_add, Matrix.trace_sub,
    Matrix.trace_smul, ht, Matrix.trace_one, Fintype.card_fin, smul_eq_mul] at h1 h2
  push_cast at h1 h2
  exact ⟨by linear_combination (h1 + h2) / 4, by linear_combination (h1 - h2) / 4⟩

lemma flip {T B : M2} (hT : T * T = 1) (ht : T.trace = 0) (hB : B * B = 1) (hBT : B * T = -(T * B))
    {x y x' y' : ℂ}
    (h : B * (x' • (1 + T) + y' • (1 - T)) = (x • (1 + T) + y • (1 - T)) * B) : x = y' := by
  have e : B * T * B = -T := by rw [hBT, neg_mul, mul_assoc, hB, mul_one]
  have h1 := congrArg (· * B) h
  simp only [mul_add, mul_sub, add_mul, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul,
    hB, e, mul_assoc _ B B] at h1
  refine ((uniq hT ht (x := x) (y := y) (x' := y') (y' := x') ?_).1)
  rw [← h1]
  module

/-- A symmetry, seen along `φ`. -/
lemma cov_pr {V : M2} {g : Cell → Cell} {U : Rule} (hg : Function.Bijective g)
    (h : Covariant V g U) {φ φ' : Cell → ℤ} (hφ : ∀ n, φ (g n) = φ' n) (i l : Fin 2) :
    ∑ k, V i k • pr φ' (U k l) = ∑ k, V k l • pr φ (U i k) := by
  have e : ∑ k, V k l • U i k = pr g (∑ k, V i k • U k l) := by
    ext m
    obtain ⟨n, rfl⟩ := hg.2 m
    have := congrFun (congrFun (h n) i) l
    rw [pr, AddMonoidAlgebra.coeff_mapDomainLinearMap, Finsupp.mapDomain_apply hg.1]
    simp only [Matrix.mul_apply, kernel, Matrix.map_apply] at this
    simp only [AddMonoidAlgebra.coeff_sum, AddMonoidAlgebra.coeff_smul, Finsupp.finsetSum_apply,
      Finsupp.smul_apply, smul_eq_mul]
    rw [this]
    exact Finset.sum_congr rfl fun k _ => mul_comm _ _
  have e2 : pr φ' = pr φ ∘ₗ pr g := by
    rw [pr, pr, pr, ← AddMonoidAlgebra.mapDomainLinearMap_comp]
    congr 1
    funext n; exact (hφ n).symm
  have := congrArg (pr φ) e
  rw [map_sum, ← LinearMap.comp_apply, ← e2, map_sum] at this
  simpa only [map_smul] using this.symm

/-- Ring form of the splitting. -/
lemma split {R : Type*} [CommRing R] {a b c d x y z r : R} (hr : 2 * r = 1)
    (H : x * x + y * z = 1) (e0 : b * z = y * c) (e1 : y * (a - d) = 2 * x * b)
    (e2 : 2 * x * c = z * (a - d)) :
    ∃ P Q : R, P * Q = a * d - b * c ∧ a = r * (1 + x) * P + r * (1 - x) * Q ∧
      b = r * y * P - r * y * Q ∧ c = r * z * P - r * z * Q ∧
      d = r * (1 - x) * P + r * (1 + x) * Q := by
  have k1 : (x * a + y * c + z * b - x * d) * x = a - d := by
    linear_combination x * e0 + y * e2 + (a - d) * H
  have k2 : (x * a + y * c + z * b - x * d) * y = 2 * b := by
    linear_combination x * e1 - y * e0 + 2 * b * H
  have k3 : (x * a + y * c + z * b - x * d) * z = 2 * c := by
    linear_combination -x * e2 + z * e0 + 2 * c * H
  refine ⟨r * (a + d + (x * a + y * c + z * b - x * d)),
    r * (a + d - (x * a + y * c + z * b - x * d)), ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination -r * r * ((a - d) * k1 + c * k2 + b * k3) + (a * d - b * c) * (2 * r + 1) * hr
  · linear_combination (-2 * r * r) * k1 - a * (2 * r + 1) * hr
  · linear_combination (-2 * r * r) * k2 - b * (2 * r + 1) * hr
  · linear_combination (-2 * r * r) * k3 - c * (2 * r + 1) * hr
  · linear_combination (2 * r * r) * k1 - d * (2 * r + 1) * hr

lemma C_single (u a : ℂ) (m : ℤ) :
    (LaurentPolynomial.C u : ℂ[T;T⁻¹]) * AddMonoidAlgebra.single m a
      = AddMonoidAlgebra.single m (u * a) := by
  rw [← LaurentPolynomial.single_eq_C, AddMonoidAlgebra.single_mul_single, zero_add]

/-- A rule of one variable with unit determinant that commutes with a constant `S`, `S² = 1`,
trace 0, is two shifts by whole numbers, on the two eigenspaces of `S`. -/
lemma two_shifts {M : Matrix (Fin 2) (Fin 2) ℂ[T;T⁻¹]} (hdet : IsUnit M.det) {S : M2}
    (hS : S * S = 1) (ht : S.trace = 0)
    (hc : ∀ i l, ∑ k, S i k • M k l = ∑ k, S k l • M i k) :
    ∃ a b : ℂ, ∃ m n : ℤ, ∀ i l, M i l = AddMonoidAlgebra.single m (a / 2 * (1 + S) i l)
      + AddMonoidAlgebra.single n (b / 2 * (1 - S) i l) := by
  have t : S 1 1 = -S 0 0 := by rw [Matrix.trace_fin_two] at ht; linear_combination ht
  have s := congrFun (congrFun hS 0) 0
  have c00 := hc 0 0
  have c01 := hc 0 1
  have c10 := hc 1 0
  simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply_eq,
    LaurentPolynomial.smul_eq_C_mul, t, map_neg] at s c00 c01 c10
  have H := congrArg (LaurentPolynomial.C (R := ℂ)) s
  simp only [map_add, map_mul, map_one] at H
  have hr : 2 * (LaurentPolynomial.C (1 / 2 : ℂ)) = 1 := by
    have : (2 : ℂ[T;T⁻¹]) = LaurentPolynomial.C 2 := (map_ofNat _ 2).symm
    rw [this, ← map_mul]; norm_num
  obtain ⟨P, Q, h, h1, h2, h3, h4⟩ := split (a := M 0 0) (b := M 0 1) (c := M 1 0) (d := M 1 1)
    hr H (by linear_combination -c00) (by linear_combination -c01) (by linear_combination -c10)
  rw [Matrix.det_fin_two, ← h] at hdet
  obtain ⟨a, b, m, n, -, -, hP, hQ⟩ := terms_of_isUnit_mul hdet
  refine ⟨a, b, m, n, fun i l => ?_⟩
  have e : ∀ (u v : ℂ) (k : ℤ), (AddMonoidAlgebra.single k (u / 2 * v) : ℂ[T;T⁻¹])
      = LaurentPolynomial.C (1 / 2) * LaurentPolynomial.C v * AddMonoidAlgebra.single k u := by
    intro u v k
    rw [← map_mul, C_single]; congr 1; ring
  rw [e, e, ← hP, ← hQ]
  fin_cases i <;> fin_cases l
  · simpa [Matrix.add_apply, Matrix.sub_apply] using h1
  · simpa [Matrix.add_apply, Matrix.sub_apply, sub_eq_add_neg] using h2
  · simpa [Matrix.add_apply, Matrix.sub_apply, sub_eq_add_neg] using h3
  · simpa [Matrix.add_apply, Matrix.sub_apply, t, sub_eq_add_neg] using h4

/-- `n ↦ ∑ ε_j n_j`. -/
def dir (ε : Fin 3 → ℤ) : Cell →+ ℤ where
  toFun n := ∑ j, ε j * n j
  map_zero' := by simp
  map_add' a b := by simp [mul_add, Finset.sum_add_distrib]

lemma isUnit_pr {U : Rule} (hU : IsUnit U.det) (φ : Cell →+ ℤ) : IsUnit (U.map (pr φ)).det := by
  have h := hU.map (AddMonoidAlgebra.mapDomainRingHom ℂ φ)
  rw [RingHom.map_det] at h
  exact h

lemma turn_bij (j : Fin 3) : Function.Bijective (turn j) :=
  Function.Involutive.bijective fun n => by
    funext i; by_cases h : i = j <;> simp [turn, h]

/-- T1 in terms of Laurent polynomials along the three axes. -/
lemma axes {A : Fin 3 → M2} (hA : Spinor A) {U : Rule} (hU : IsUnit U.det)
    (hturn : ∀ j, Covariant (A j) (turn j) U) :
    ∃ a : ℂ, ∃ m : Fin 3 → ℤ, ∀ j i l, pr (fun n : Cell => n j) (U i l)
      = AddMonoidAlgebra.single (m j) (a / 2 * (1 + A j) i l)
        + AddMonoidAlgebra.single (-m j) (a / 2 * (1 - A j) i l) := by
  have h1 : ∀ j, ∃ a : ℂ, ∃ m : ℤ, ∀ i l, pr (fun n : Cell => n j) (U i l)
      = AddMonoidAlgebra.single m (a / 2 * (1 + A j) i l)
        + AddMonoidAlgebra.single (-m) (a / 2 * (1 - A j) i l) := by
    intro j
    have hne : j ≠ j + 1 := by revert j; decide
    obtain ⟨a, b, m, n, h⟩ := two_shifts
      (isUnit_pr hU (Pi.evalAddMonoidHom (fun _ : Fin 3 => ℤ) j)) (hA.sq j) (hA.tr j)
      (cov_pr (turn_bij j) (hturn j) (by simp [turn]))
    have h' : ∀ i l, pr (fun n : Cell => n j) (U i l)
      = AddMonoidAlgebra.single m (a / 2 * (1 + A j) i l)
        + AddMonoidAlgebra.single n (b / 2 * (1 - A j) i l) := h
    have w : ∀ w : ℤ → ℂ, a / 2 * w m = b / 2 * w (-n) := by
      intro w
      refine flip (B := A (j + 1)) (hA.sq j) (hA.tr j) (hA.sq _) (hA.anti _ _ hne.symm)
        (y := b / 2 * w n) (x' := a / 2 * w (-m)) ?_
      ext i l
      have c := congrArg (wt w) (cov_pr (φ := fun n => n j) (φ' := fun n => -n j)
        (turn_bij (j + 1)) (hturn (j + 1)) (by simp [turn, hne]) i l)
      have p : ∀ i l, wt w (pr (fun n : Cell => -n j) (U i l))
          = wt (fun z => w (-z)) (pr (fun n : Cell => n j) (U i l)) := fun i l => by
        rw [wt_pr, wt_pr]
      simp only [map_sum, map_smul, p, h', map_add, wt_single, smul_eq_mul] at c
      simp only [Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
      calc _ = _ := Finset.sum_congr rfl fun k _ => by simp only [Matrix.add_apply]; ring
        _ = _ := c
        _ = _ := Finset.sum_congr rfl fun k _ => by simp only [Matrix.add_apply]; ring
    by_cases hb : b = 0
    · have := w fun _ => 1
      have ha : a = 0 := by rw [hb] at this; linear_combination 2 * this
      exact ⟨0, 0, fun i l => by rw [h', ha, hb]; simp⟩
    · have := w fun z => if z = -n then 1 else 0
      by_cases hm : m = -n
      · rw [if_pos hm, if_pos rfl] at this
        have ha : a = b := by linear_combination 2 * this
        refine ⟨a, m, fun i l => ?_⟩
        rw [h', ha, hm, neg_neg]
      · rw [if_neg hm, if_pos rfl] at this
        exact absurd (by linear_combination -2 * this) hb
  choose a m h using h1
  have h0 : ∀ j, a j = a 0 := by
    have : ∀ j, wt (fun _ => 1) (U 0 0) = a j := fun j => by
      have := congrArg (wt fun _ => 1) (h j 0 0)
      rw [wt_pr, map_add, wt_single, wt_single, Matrix.add_apply, Matrix.sub_apply,
        Matrix.one_apply_eq] at this
      rw [this]; ring
    exact fun j => (this j).symm.trans (this 0)
  exact ⟨a 0, m, fun j i l => by rw [h, h0 j]⟩

/-- The coordinate `k_j`, as a complex-valued linear function. -/
noncomputable def coord (j : Fin 3) : (Fin 3 → ℝ) →L[ℝ] ℂ :=
  Complex.ofRealCLM.comp (ContinuousLinearMap.proj j)

lemma hasFDerivAt_symbol (U : Rule) (i l : Fin 2) :
    HasFDerivAt (fun k => symbol U k i l)
      (∑ j, (-Complex.I * wt (fun n : Cell => (n j : ℂ)) (U i l)) • coord j) 0 := by
  set p := U i l
  let D : Cell → (Fin 3 → ℝ) →L[ℝ] ℂ := fun n => ∑ j, (-Complex.I * (n j : ℂ)) • coord j
  have hD : ∀ n k, D n k = -(Complex.I * ∑ j, (k j : ℂ) * (n j : ℂ)) := by
    intro n k
    simp only [D, coord, _root_.sum_apply, _root_.smul_apply,
      ContinuousLinearMap.comp_apply, ContinuousLinearMap.proj_apply, Complex.ofRealCLM_apply,
      smul_eq_mul, Finset.mul_sum, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun j _ => by ring
  have h : HasFDerivAt (fun k => ∑ n ∈ p.coeff.support, p.coeff n * Complex.exp (D n k))
      (∑ n ∈ p.coeff.support, p.coeff n • (Complex.exp (D n 0) • D n)) 0 :=
    HasFDerivAt.fun_sum fun n _ => ((D n).hasFDerivAt.cexp).const_mul (p.coeff n)
  have e : (fun k => symbol U k i l)
      = fun k => ∑ n ∈ p.coeff.support, p.coeff n * Complex.exp (D n k) := by
    funext k
    simp only [hD]
    exact wt_eq _ _
  rw [e]
  refine h.congr_fderiv (ContinuousLinearMap.ext fun k => ?_)
  simp only [_root_.sum_apply, _root_.smul_apply, smul_eq_mul, map_zero, Complex.exp_zero, D,
    wt_eq, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun n _ => by ring

lemma zero_coord (j : Fin 3) : (0 : ℂ) • coord j = 0 :=
  ContinuousLinearMap.ext fun k => zero_mul (coord j k)

section consequences
variable {A : Fin 3 → M2} {U : Rule} {a : ℂ} {m : Fin 3 → ℤ}

lemma sum_weights (h : ∀ j i l, pr (fun n : Cell => n j) (U i l)
      = AddMonoidAlgebra.single (m j) (a / 2 * (1 + A j) i l)
        + AddMonoidAlgebra.single (-m j) (a / 2 * (1 - A j) i l)) (i l : Fin 2) :
    wt (fun _ => 1) (U i l) = a * (1 : M2) i l ∧
    ∀ j, wt (fun n : Cell => (n j : ℂ)) (U i l) = a * m j * A j i l := by
  constructor
  · have := congrArg (wt fun _ => 1) (h 0 i l)
    rw [wt_pr, map_add, wt_single, wt_single, Matrix.add_apply, Matrix.sub_apply] at this
    rw [this]; ring
  · intro j
    have := congrArg (wt fun z : ℤ => (z : ℂ)) (h j i l)
    rw [wt_pr, map_add, wt_single, wt_single, Matrix.add_apply, Matrix.sub_apply] at this
    rw [this]; push_cast; ring

/-- `U(0) = a`, and the first derivative at `k = 0`. -/
lemma first_order (h : ∀ j i l, pr (fun n : Cell => n j) (U i l)
      = AddMonoidAlgebra.single (m j) (a / 2 * (1 + A j) i l)
        + AddMonoidAlgebra.single (-m j) (a / 2 * (1 - A j) i l)) :
    symbol U 0 = a • 1 ∧ ∀ i l, HasFDerivAt (fun k => symbol U k i l)
      (∑ j, (-Complex.I * (a * m j * A j i l)) • coord j) 0 := by
  constructor
  · ext i l
    have := (sum_weights h i l).1
    simpa [symbol] using this
  · intro i l
    have := hasFDerivAt_symbol U i l
    simpa only [(sum_weights h i l).2] using this

lemma ne_zero (hU : IsUnit U.det) (h0 : ∀ i l, wt (fun _ => 1) (U i l) = a * (1 : M2) i l) :
    a ≠ 0 := by
  rintro rfl
  have h1 := isUnit_pr hU 0
  obtain ⟨q, hq⟩ := h1.exists_right_inv
  have e : ∀ i l, U.map (pr (0 : Cell →+ ℤ)) i l = 0 := by
    intro i l
    have : pr (0 : Cell →+ ℤ) (U i l) = AddMonoidAlgebra.single 0 (wt (fun _ => 1) (U i l)) := by
      rw [wt_eq, pr]
      ext z
      rw [AddMonoidAlgebra.coeff_mapDomainLinearMap, AddMonoidAlgebra.coeff_single,
        Finsupp.mapDomain, Finsupp.sum, Finsupp.single_finsetSum]
      simp
    rw [Matrix.map_apply, this, h0, zero_mul, AddMonoidAlgebra.single_zero]
  rw [Matrix.det_fin_two, e 0 0, e 0 1, zero_mul, zero_mul, sub_zero, zero_mul] at hq
  exact zero_ne_one hq

end consequences

/-- **T1: whole-number speeds.**  `U` is a rule on `ℤ³` with two components, finite reach both ways,
and the three half-turns as exact symmetries acting *as on a spinor*.  Then there are `a ≠ 0` and
whole numbers `m_j` with: (1) for `k` along axis `j`,
`U(k) = a e^{-i m_j k} (1+A_j)/2 + a e^{i m_j k} (1-A_j)/2`, so waves along the axis move exactly
`m_j` cells per tick; (2) `U(0) = a`; (3) the first derivative at `k = 0` is `-i a ∑ m_j k_j A_j`.
Not stated: `|a| = 1` (it needs norm-keeping), `m_j ≠ 0`, equal `m_j`, or anything about a rule
that isn't complex-linear, such as rounded, whole-number or finite contents. -/
theorem whole_speeds {A : Fin 3 → M2} (hA : Spinor A) {U : Rule} (hU : IsUnit U.det)
    (hturn : ∀ j, Covariant (A j) (turn j) U) :
    ∃ a : ℂ, ∃ m : Fin 3 → ℤ, a ≠ 0 ∧
      (∀ j (q : ℝ), symbol U (Pi.single j q)
        = (a / 2 * Complex.exp (-(Complex.I * (q * m j)))) • (1 + A j)
          + (a / 2 * Complex.exp (Complex.I * (q * m j))) • (1 - A j)) ∧
      symbol U 0 = a • 1 ∧
      ∀ i l, HasFDerivAt (fun k => symbol U k i l)
        (∑ j, (-Complex.I * (a * m j * A j i l)) • coord j) 0 := by
  obtain ⟨a, m, h⟩ := axes hA hU hturn
  refine ⟨a, m, ne_zero hU fun i l => (sum_weights h i l).1, fun j q => ?_, first_order h⟩
  ext i l
  have := congrArg (wt fun z : ℤ => Complex.exp (-(Complex.I * (q * z)))) (h j i l)
  rw [wt_pr, map_add, wt_single, wt_single] at this
  have e : ∀ n : Cell, ∑ x, ((Pi.single j q : Fin 3 → ℝ) x : ℂ) * (n x : ℂ) = q * n j := by
    intro n
    rw [Finset.sum_eq_single j]
    · simp
    · intro b _ hb; simp [hb]
    · simp
  simp only [symbol, Matrix.map_apply, e, this, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  push_cast
  rw [mul_neg, mul_neg, neg_neg]
  ring

/-- If the rule commutes with `∑ ε_j A_j` along the direction `ε`, and `∑ ε_j²` isn't a square, the
speeds `m_j` with `ε_j ≠ 0` vanish. -/
lemma diagonal_zero {A : Fin 3 → M2} (hA : Spinor A) {U : Rule} (hU : IsUnit U.det) {a : ℂ}
    {m : Fin 3 → ℤ} (h : ∀ j i l, pr (fun n : Cell => n j) (U i l)
      = AddMonoidAlgebra.single (m j) (a / 2 * (1 + A j) i l)
        + AddMonoidAlgebra.single (-m j) (a / 2 * (1 - A j) i l))
    (ε : Fin 3 → ℤ) (N : ℕ) (hN : ¬ IsSquare N) (hε : ∑ j, ε j ^ 2 = N)
    (hc : ∀ i l, ∑ k, (∑ j, (ε j : ℂ) • A j) i k • pr (dir ε) (U k l)
      = ∑ k, (∑ j, (ε j : ℂ) • A j) k l • pr (dir ε) (U i k)) (j : Fin 3) (hj : ε j ≠ 0) :
    m j = 0 := by
  have ha := ne_zero hU fun i l => (sum_weights h i l).1
  set S : M2 := ∑ j, (ε j : ℂ) • A j with hS
  set s : ℂ := ((√N : ℝ) : ℂ) with hs
  have hs2 : s * s = N := by
    rw [hs, ← Complex.ofReal_mul, Real.mul_self_sqrt (Nat.cast_nonneg N)]; simp
  have hN0 : (N : ℂ) ≠ 0 := by
    intro h0; rw [Nat.cast_eq_zero] at h0; exact hN (h0 ▸ ⟨0, rfl⟩)
  have hs0 : s ≠ 0 := by rintro h0; rw [h0, zero_mul] at hs2; exact hN0 hs2.symm
  have hSS : S * S = (N : ℂ) • 1 := by
    rw [hS, hA.sum_sq]; congr 1; exact_mod_cast hε
  have trS : S.trace = 0 := by simp [hS, Matrix.trace_sum, Matrix.trace_smul, hA.tr]
  have hT : (s⁻¹ • S) * (s⁻¹ • S) = 1 := by
    rw [smul_mul_smul_comm, hSS, smul_smul, ← hs2]
    rw [show s⁻¹ * s⁻¹ * (s * s) = 1 by field_simp, one_smul]
  have trT : (s⁻¹ • S).trace = 0 := by rw [Matrix.trace_smul, trS, smul_zero]
  obtain ⟨a', b', p, q, h'⟩ := two_shifts (isUnit_pr hU (dir ε)) hT trT (by
    intro i l
    have := congrArg (s⁻¹ • ·) (hc i l)
    simpa only [Finset.smul_sum, smul_smul, Matrix.smul_apply, smul_eq_mul, Matrix.map_apply]
      using this)
  have h'' : ∀ i l, pr (dir ε) (U i l) = _ := h'
  have hab : a / 2 = a' / 2 ∧ a / 2 = b' / 2 := by
    refine uniq hT trT ?_
    ext i l
    have := congrArg (wt fun _ => 1) (h'' i l)
    rw [wt_pr, map_add, wt_single, wt_single, (sum_weights h i l).1] at this
    simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul] at this ⊢
    linear_combination this
  have hm : ∑ j, (a * m j * ε j) • A j
      = (a / 2 * p) • (1 + s⁻¹ • S) + (a / 2 * q) • (1 - s⁻¹ • S) := by
    ext i l
    have := congrArg (wt fun z : ℤ => (z : ℂ)) (h'' i l)
    rw [wt_pr, map_add, wt_single, wt_single, ← hab.1, ← hab.2] at this
    have e : wt (fun n => ((dir ε n : ℤ) : ℂ)) (U i l)
        = ∑ j, (ε j : ℂ) * wt (fun n : Cell => (n j : ℂ)) (U i l) := by
      simp only [wt_eq, dir, AddMonoidHom.coe_mk, ZeroHom.coe_mk, Finset.mul_sum]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun n _ => ?_
      push_cast
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => by ring
    rw [e] at this
    simp only [(sum_weights h i l).2] at this
    simp only [Matrix.sum_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at this ⊢
    calc _ = _ := Finset.sum_congr rfl fun j _ => by ring
      _ = _ := this
      _ = _ := by ring
  have t1 := congrArg Matrix.trace hm
  have t2 := congrArg (fun X => (A j * X).trace) hm
  have t3 : (A j * S).trace = 2 * ε j := hA.tr_mul j _
  simp only [hA.tr_mul j, mul_add, mul_sub, mul_smul_comm, mul_one, Matrix.trace_add,
    Matrix.trace_sub, Matrix.trace_smul, hA.tr, t3, smul_eq_mul] at t2
  simp only [Matrix.trace_sum, Matrix.trace_add, Matrix.trace_sub, Matrix.trace_smul, hA.tr, trS,
    Matrix.trace_one, Fintype.card_fin, smul_eq_mul, mul_zero, Finset.sum_const_zero] at t1
  have hεj : (ε j : ℂ) ≠ 0 := by exact_mod_cast hj
  have hpq : (q : ℂ) = -p := by
    have : a * ((p : ℂ) + q) = 0 := by push_cast at t1; linear_combination -t1
    have := (mul_eq_zero.1 this).resolve_left ha
    linear_combination this
  have hmj : (m j : ℂ) = s⁻¹ * p := by
    rw [hpq] at t2
    have : (2 * a * ε j) * ((m j : ℂ) - s⁻¹ * p) = 0 := by linear_combination t2
    exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left (by simp [ha, hεj]))
  refine whole_sqrt hN (m j) p ?_
  have : (m j : ℂ) * s = p := by rw [hmj]; field_simp
  rw [hs] at this
  exact_mod_cast this

/-- Whatever commutes with a non-scalar 2x2 matrix is a combination of it and 1. -/
lemma lincomb {W S : M2} (hWS : W * S = S * W) (hW : ∀ c : ℂ, W ≠ c • 1) :
    ∃ α β : ℂ, S = α • 1 + β • W := by
  have e00 := congrFun (congrFun hWS 0) 0
  have e01 := congrFun (congrFun hWS 0) 1
  have e10 := congrFun (congrFun hWS 1) 0
  simp only [Matrix.mul_apply, Fin.sum_univ_two] at e00 e01 e10
  have mk : ∀ α β : ℂ, S 0 0 = α + β * W 0 0 → S 0 1 = β * W 0 1 → S 1 0 = β * W 1 0 →
      S 1 1 = α + β * W 1 1 → ∃ α β : ℂ, S = α • 1 + β • W := by
    intro α β h1 h2 h3 h4
    refine ⟨α, β, ?_⟩
    ext i l
    fin_cases i <;> fin_cases l <;> simp [*]
  by_cases h01 : W 0 1 = 0
  · by_cases h10 : W 1 0 = 0
    · by_cases hd : W 0 0 - W 1 1 = 0
      · refine absurd ?_ (hW (W 0 0))
        ext i l
        fin_cases i <;> fin_cases l
        · simp
        · simpa using h01
        · simpa using h10
        · simp; linear_combination -hd
      · refine mk (S 0 0 - (S 0 0 - S 1 1) / (W 0 0 - W 1 1) * W 0 0)
          ((S 0 0 - S 1 1) / (W 0 0 - W 1 1)) (by ring) ?_ ?_ ?_
        · field_simp; linear_combination e01
        · field_simp; linear_combination -e10
        · field_simp; ring
    · refine mk (S 0 0 - S 1 0 / W 1 0 * W 0 0) (S 1 0 / W 1 0) (by ring) ?_ ?_ ?_
      · field_simp; linear_combination -e00
      · field_simp
      · field_simp; linear_combination -e10
  · refine mk (S 0 0 - S 0 1 / W 0 1 * W 0 0) (S 0 1 / W 0 1) (by ring) ?_ ?_ ?_
    · field_simp
    · field_simp; linear_combination e00
    · field_simp; linear_combination e01

/-- Symmetry under `V` gives commutation with every `S` that commutes with `V`. -/
lemma commute_of_cov {V S : M2} {g : Cell → Cell} {U : Rule} (hg : Function.Bijective g)
    (h : Covariant V g U) (φ : Cell → ℤ) (hφ : ∀ n, φ (g n) = φ n) (hVS : V * S = S * V)
    (hV : ∀ c : ℂ, V ≠ c • 1) (i l : Fin 2) :
    ∑ k, S i k • pr φ (U k l) = ∑ k, S k l • pr φ (U i k) := by
  obtain ⟨α, β, rfl⟩ := lincomb hVS hV
  have e := congrArg (β • ·) (cov_pr hg h hφ i l)
  simp only [Finset.smul_sum, smul_smul] at e
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, add_smul, Finset.sum_add_distrib, e]
  congr 1
  simp [Matrix.one_apply, ite_smul]

lemma not_scalar {A : Fin 3 → M2} (hA : Spinor A) {V : M2} (hV0 : V ≠ 0)
    (h : V * A 0 = A 1 * V) (c : ℂ) : V ≠ c • 1 := by
  rintro rfl
  have hc : c ≠ 0 := by rintro rfl; exact hV0 (zero_smul _ _)
  rw [smul_mul_assoc, one_mul, mul_smul_comm, mul_one] at h
  have h1 : A 0 = A 1 := smul_right_injective _ hc h
  have h2 := hA.anti 0 1 (by decide)
  rw [← h1, hA.sq] at h2
  have h3 := congrFun (congrFun h2 0) 0
  simp only [Matrix.neg_apply, Matrix.one_apply_eq] at h3
  norm_num at h3

lemma cyc_bij : Function.Bijective cyc :=
  Function.bijective_iff_has_inverse.2 ⟨fun n i => n (i + 1),
    fun n => by funext i; simp [cyc], fun n => by funext i; simp [cyc]⟩

/-- **T2: no moving spinor with the three-fold turn.**  In addition to the hypotheses of
`whole_speeds` (half-turns acting *as on a spinor*) let the three-fold turn about (1,1,1) be an
exact symmetry, acting by some `W ≠ 0` with `W A_j = A_{j+1} W`.  Then `U(0) = a ≠ 0` and the first
derivative of `U(k)` at `k = 0` is zero: waves near `k = 0` have speed 0 in every direction.
**Not stated** for every two-component rule: the ordinary wave rule, with components (now, before),
moves and has the same turns, acting trivially, so `Spinor` fails (`waveRule_spec`, `waveRule_symm`).  Nothing is
said about waves away from `k = 0`. -/
theorem no_moving_spinor {A : Fin 3 → M2} (hA : Spinor A) {U : Rule} (hU : IsUnit U.det)
    (hturn : ∀ j, Covariant (A j) (turn j) U) {W : M2} (hW0 : W ≠ 0)
    (hW : ∀ j, W * A j = A (j + 1) * W) (hcyc : Covariant W cyc U) :
    ∃ a : ℂ, a ≠ 0 ∧ symbol U 0 = a • 1 ∧
      ∀ i l, HasFDerivAt (fun k => symbol U k i l) (0 : (Fin 3 → ℝ) →L[ℝ] ℂ) 0 := by
  obtain ⟨a, m, h⟩ := axes hA hU hturn
  have hm : ∀ j, m j = 0 := fun j => by
    refine diagonal_zero hA hU h (fun _ => 1) 3 (by norm_num) (by simp) ?_ j one_ne_zero
    refine commute_of_cov cyc_bij hcyc _ (fun n => ?_) ?_ (not_scalar hA hW0 (hW 0))
    · simp only [dir, AddMonoidHom.coe_mk, ZeroHom.coe_mk, cyc, Fin.sum_univ_three, one_mul]
      change n 2 + n 0 + n 1 = _; ring
    · have h0 := hW 0
      have h1 := hW 1
      have h2 := hW 2
      change _ = A 1 * W at h0
      change _ = A 2 * W at h1
      change _ = A 0 * W at h2
      simp only [Fin.sum_univ_three, Int.cast_one, one_smul, mul_add, add_mul, h0, h1, h2]
      abel
  refine ⟨a, ne_zero hU fun i l => (sum_weights h i l).1, (first_order h).1, fun i l => ?_⟩
  refine ((first_order h).2 i l).congr_fderiv (Finset.sum_eq_zero fun j _ => ?_)
  rw [hm j, Int.cast_zero, mul_zero, zero_mul, mul_zero]
  exact zero_coord j

/-- A small matrix has small eigenvalues. -/
lemma eigenvalue_le {X : M2} {v : Fin 2 → ℂ} (hv : v ≠ 0) {μ : ℂ} (h : X *ᵥ v = μ • v) :
    ‖μ‖ ≤ ∑ i, ∑ l, ‖X i l‖ := by
  obtain ⟨i, hi⟩ := Finite.exists_max fun i => ‖v i‖
  have h0 : 0 < ‖v i‖ := by
    obtain ⟨j, hj⟩ := Function.ne_iff.1 hv
    exact (norm_pos_iff.2 hj).trans_le (hi j)
  have h1 : μ * v i = ∑ l, X i l * v l := (congrFun h i).symm
  have h2 : ‖μ‖ * ‖v i‖ ≤ (∑ l, ‖X i l‖) * ‖v i‖ := by
    rw [← norm_mul, h1, Finset.sum_mul]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun l _ => ?_)
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_left (hi l) (norm_nonneg _)
  exact (le_of_mul_le_mul_right h2 h0).trans (Finset.single_le_sum
    (f := fun i => ∑ l, ‖X i l‖) (fun i _ => Finset.sum_nonneg fun l _ => norm_nonneg _)
    (Finset.mem_univ i))

/-- **T2 in terms of waves.**  Under the hypotheses of `no_moving_spinor`, let `v(q) ≠ 0` be a wave
with wave vector `q h` and factor `e(q)` per tick, for every real `q`.  Then `e` has derivative 0 at
`q = 0`.  For `e(q) = a e^{-iw(q)}` this says that the speed `w'(0)` is 0. -/
theorem spinor_wave_speed_zero {A : Fin 3 → M2} (hA : Spinor A) {U : Rule} (hU : IsUnit U.det)
    (hturn : ∀ j, Covariant (A j) (turn j) U) {W : M2} (hW0 : W ≠ 0)
    (hW : ∀ j, W * A j = A (j + 1) * W) (hcyc : Covariant W cyc U)
    (h : Fin 3 → ℝ) (e : ℝ → ℂ) (v : ℝ → Fin 2 → ℂ) (hv : ∀ q, v q ≠ 0)
    (he : ∀ q, symbol U (q • h) *ᵥ v q = e q • v q) : HasDerivAt e 0 0 := by
  obtain ⟨a, -, h0, hd⟩ := no_moving_spinor hA hU hturn hW0 hW hcyc
  have b : ∀ q, ‖e q - a‖ ≤ ∑ i, ∑ l, ‖symbol U (q • h) i l - symbol U 0 i l‖ := fun q => by
    refine eigenvalue_le (X := symbol U (q • h) - symbol U 0) (hv q) ?_
    rw [Matrix.sub_mulVec, he, h0, Matrix.smul_mulVec, Matrix.one_mulVec, sub_smul]
  have e0 : e 0 = a := by
    have := b 0
    simp only [zero_smul, sub_self, norm_zero, Finset.sum_const_zero] at this
    exact sub_eq_zero.1 (norm_le_zero_iff.1 this)
  have d : ∀ i l, HasDerivAt (fun q : ℝ => symbol U (q • h) i l) 0 0 := fun i l => by
    have h1 : HasDerivAt (fun q : ℝ => q • h) ((1 : ℝ) • h) 0 := (hasDerivAt_id 0).smul_const h
    have h2 : HasFDerivAt (fun k => symbol U k i l) (0 : (Fin 3 → ℝ) →L[ℝ] ℂ) ((0 : ℝ) • h) := by
      rw [zero_smul]; exact hd i l
    exact h2.comp_hasDerivAt 0 h1
  rw [hasDerivAt_iff_isLittleO]
  have s : (fun q : ℝ => ∑ i, ∑ l, ‖symbol U (q • h) i l - symbol U 0 i l‖)
      =o[nhds 0] fun q : ℝ => q - 0 := by
    refine Asymptotics.IsLittleO.fun_sum fun i _ => Asymptotics.IsLittleO.fun_sum fun l _ => ?_
    have := hasDerivAt_iff_isLittleO.1 (d i l)
    simp only [smul_zero, sub_zero, zero_smul] at this ⊢
    exact this.norm_left
  refine (Asymptotics.IsBigO.of_bound 1 (Eventually.of_forall fun q => ?_)).trans_isLittleO s
  rw [e0, smul_zero, sub_zero, one_mul]
  exact (b q).trans (le_abs_self _)

/-- **T2 with the half-turn about (1,1,0)** instead of the three-fold turn: the speeds along the
axes 0 and 1 are zero, so a round cone has speed 0.  Not stated: that the speed along axis 2
vanishes; nothing here excludes it. -/
theorem no_round_cone_diag {A : Fin 3 → M2} (hA : Spinor A) {U : Rule} (hU : IsUnit U.det)
    (hturn : ∀ j, Covariant (A j) (turn j) U) {V : M2} (hV0 : V ≠ 0)
    (h01 : V * A 0 = A 1 * V) (h10 : V * A 1 = A 0 * V) (hdiag : Covariant V diagTurn U) :
    ∃ a : ℂ, ∃ m₂ : ℤ, a ≠ 0 ∧ symbol U 0 = a • 1 ∧
      ∀ i l, HasFDerivAt (fun k => symbol U k i l)
        ((-Complex.I * (a * m₂ * A 2 i l)) • coord 2) 0 := by
  obtain ⟨a, m, h⟩ := axes hA hU hturn
  have bij : Function.Bijective diagTurn := Function.Involutive.bijective fun n => by
    funext i; fin_cases i <;> simp [diagTurn]
  have hm : ∀ j : Fin 3, (![1, 1, 0] : Fin 3 → ℤ) j ≠ 0 → m j = 0 := fun j => by
    refine diagonal_zero hA hU h ![1, 1, 0] 2 (by norm_num) (by simp [Fin.sum_univ_three]) ?_ j
    refine commute_of_cov bij hdiag _ (fun n => ?_) ?_ (not_scalar hA hV0 h01)
    · simp [dir, diagTurn, Fin.sum_univ_three, add_comm]
    · simp [Fin.sum_univ_three, mul_add, add_mul, h01, h10, add_comm]
  refine ⟨a, m 2, ne_zero hU fun i l => (sum_weights h i l).1, (first_order h).1, fun i l => ?_⟩
  refine ((first_order h).2 i l).congr_fderiv ?_
  rw [Fin.sum_univ_three, hm 0 (by simp), hm 1 (by simp), Int.cast_zero, mul_zero, zero_mul,
    zero_mul, mul_zero]
  rw [zero_coord, zero_coord, zero_add, zero_add]

/-! ### Examples: the hypotheses can be met -/

/-- The Pauli matrices. -/
noncomputable def pauli : Fin 3 → M2 :=
  ![!![0, 1; 1, 0], !![0, -Complex.I; Complex.I, 0], !![1, 0; 0, -1]]

theorem pauli_spinor : Spinor pauli := by
  constructor
  · intro j; fin_cases j <;> ext i l <;> fin_cases i <;> fin_cases l <;> simp [pauli]
  · intro i j h
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | skip
    all_goals ext i l; fin_cases i <;> fin_cases l <;> simp [pauli]

/-- `1 - i(σ₁+σ₂+σ₃)`, twice the three-fold turn on a spinor. -/
noncomputable def pauliTurn : M2 := 1 - Complex.I • (pauli 0 + pauli 1 + pauli 2)

theorem pauliTurn_spec : pauliTurn ≠ 0 ∧ ∀ j, pauliTurn * pauli j = pauli (j + 1) * pauliTurn := by
  constructor
  · intro h
    have h1 := congrArg Matrix.trace h
    simp [pauliTurn, pauli, Matrix.trace_fin_two] at h1
  · intro j
    fin_cases j <;> ext i l <;> fin_cases i <;> fin_cases l <;>
      simp [pauliTurn, pauli, Matrix.mul_apply, Fin.sum_univ_two] <;>
      ring_nf <;> simp [Complex.I_sq] <;> ring

/-- All hypotheses of `no_moving_spinor` hold for the rule that does nothing. -/
example : IsUnit (1 : Rule).det ∧ (∀ j, Covariant (pauli j) (turn j) 1) ∧
    Covariant pauliTurn cyc 1 := by
  have e : ∀ n : Cell, kernel 1 n = if n = 0 then 1 else 0 := by
    intro n; ext i l
    by_cases h : i = l <;> by_cases hn : n = 0 <;>
      simp [kernel, Matrix.one_apply, h, hn, AddMonoidAlgebra.one_def]
  have g : ∀ (V : M2) (g : Cell → Cell), Function.Injective g → g 0 = 0 → Covariant V g 1 := by
    intro V g hg h0 n
    rw [e, e]
    by_cases hn : n = 0
    · simp [hn, h0]
    · have h1 : g n ≠ 0 := fun h => hn (hg (h.trans h0.symm))
      simp [hn, h1]
  exact ⟨by simp, fun j => g _ _ (turn_bij j).1 (by funext i; simp [turn]),
    g _ _ cyc_bij.1 (by funext i; simp [cyc])⟩

/-- One cell along axis 0. -/
def e₀ : Cell := ![1, 0, 0]

/-- `z₀ (1+σ₁)/2 + z₀⁻¹ (1-σ₁)/2`: the two eigenspaces of `σ₁` move one cell per tick in opposite
directions along axis 0. -/
noncomputable def movingRule : Rule := fun i l =>
  AddMonoidAlgebra.single e₀ (((1 + pauli 0) i l) / 2)
    + AddMonoidAlgebra.single (-e₀) (((1 - pauli 0) i l) / 2)

/-- A moving rule meets all hypotheses of `whole_speeds`, with `m = (1,0,0)`. -/
theorem movingRule_ok : IsUnit movingRule.det ∧ ∀ j, Covariant (pauli j) (turn j) movingRule := by
  constructor
  · have hz : (AddMonoidAlgebra.single e₀ (1 / 2 : ℂ)) * AddMonoidAlgebra.single (-e₀) (1 / 2 : ℂ)
        = AddMonoidAlgebra.single 0 (1 / 4) := by
      rw [AddMonoidAlgebra.single_mul_single, add_neg_cancel]; norm_num
    have hn : (AddMonoidAlgebra.single (-e₀) (-(1 / 2) : ℂ))
        = -AddMonoidAlgebra.single (-e₀) (1 / 2 : ℂ) := AddMonoidAlgebra.single_neg _ _
    have h00 : movingRule 0 0 = AddMonoidAlgebra.single e₀ (1 / 2)
        + AddMonoidAlgebra.single (-e₀) (1 / 2) := by simp [movingRule, pauli]
    have h11 : movingRule 1 1 = AddMonoidAlgebra.single e₀ (1 / 2)
        + AddMonoidAlgebra.single (-e₀) (1 / 2) := by simp [movingRule, pauli]
    have h01 : movingRule 0 1 = AddMonoidAlgebra.single e₀ (1 / 2)
        - AddMonoidAlgebra.single (-e₀) (1 / 2) := by
      rw [sub_eq_add_neg, ← hn]; simp [movingRule, pauli, neg_div]
    have h10 : movingRule 1 0 = AddMonoidAlgebra.single e₀ (1 / 2)
        - AddMonoidAlgebra.single (-e₀) (1 / 2) := by
      rw [sub_eq_add_neg, ← hn]; simp [movingRule, pauli, neg_div]
    have : movingRule.det = 1 := by
      rw [Matrix.det_fin_two, h00, h11, h01, h10]
      have h4 : (4 : ℂ) • AddMonoidAlgebra.single (0 : Cell) (1 / 4 : ℂ) = 1 := by
        rw [AddMonoidAlgebra.smul_single, AddMonoidAlgebra.one_def]; norm_num
      rw [← h4, ← hz, ofNat_smul_eq_nsmul ℂ 4, nsmul_eq_mul]
      push_cast; ring
    rw [this]; exact isUnit_one
  · have k : ∀ n, kernel movingRule n = (if e₀ = n then (1 / 2 : ℂ) else 0) • (1 + pauli 0)
        + (if -e₀ = n then (1 / 2 : ℂ) else 0) • (1 - pauli 0) := by
      intro n; ext i l
      simp only [kernel, movingRule, Matrix.map_apply, AddMonoidAlgebra.coeff_add,
        AddMonoidAlgebra.coeff_single, Finsupp.add_apply, Finsupp.single_apply, Matrix.add_apply,
        Matrix.smul_apply, smul_eq_mul]
      split_ifs <;> ring
    have inv : ∀ j n, turn j (turn j n) = n := fun j n => by
      funext i; by_cases h : i = j <;> simp [turn, h]
    have t0 : turn 0 e₀ = e₀ ∧ turn 0 (-e₀) = -e₀ := by decide
    have t1 : ∀ j, j ≠ 0 → turn j e₀ = -e₀ ∧ turn j (-e₀) = e₀ := by decide
    have eqv : ∀ j m n, m = turn j n ↔ turn j m = n := fun j m n =>
      ⟨fun h => by rw [h, inv], fun h => by rw [← h, inv]⟩
    intro j n
    rw [k, k]
    simp only [eqv]
    by_cases hj : j = 0
    · subst hj
      rw [t0.1, t0.2]
      simp only [mul_add, add_mul, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]
    · rw [(t1 j hj).1, (t1 j hj).2]
      simp only [mul_add, add_mul, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one,
        one_mul, pauli_spinor.anti _ _ hj]
      module

/-- K1's counterexample to T2 without the spinor hypothesis: the ordinary wave rule
`x'' = (1/3) ∑ neighbours - x` with components (now, before). -/
noncomputable def waveRule : Rule :=
  !![∑ j, (AddMonoidAlgebra.single (Pi.single j 1) (1 / 3)
      + AddMonoidAlgebra.single (-Pi.single j 1) (1 / 3)), -1; 1, 0]

/-- The wave rule has finite reach both ways, and factors `μ` with
`μ² - (2/3)(cos k₀ + cos k₁ + cos k₂) μ + 1 = 0`, i.e. `cos w = (cos k₀ + cos k₁ + cos k₂)/3`,
whose expansion at `k = 0` gives speed `1/√3` (expansion on paper, not in Lean). -/
theorem waveRule_spec (k : Fin 3 → ℝ) (μ : ℂ) : waveRule.det = 1 ∧
    (symbol waveRule k - μ • 1).det = μ ^ 2 - 2 / 3 * (∑ j, Complex.cos (k j)) * μ + 1 := by
  constructor
  · simp [waveRule, Matrix.det_fin_two]
  · have h : ∀ j, wt (fun n : Cell => Complex.exp (-(Complex.I * ∑ j, (k j : ℂ) * (n j : ℂ))))
        (AddMonoidAlgebra.single (Pi.single j 1) (1 / 3)
          + AddMonoidAlgebra.single (-Pi.single j 1) (1 / 3)) = 2 / 3 * Complex.cos (k j) := by
      intro j
      have e : ∑ x, (k x : ℂ) * (((Pi.single j 1 : Cell) x : ℤ) : ℂ) = k j := by
        rw [Finset.sum_eq_single j]
        · simp
        · intro b _ hb; simp [hb]
        · simp
      have e' : ∑ x, (k x : ℂ) * (((-Pi.single j 1 : Cell) x : ℤ) : ℂ) = -k j := by
        rw [← e, ← Finset.sum_neg_distrib]
        exact Finset.sum_congr rfl fun x _ => by simp
      rw [map_add, wt_single, wt_single, e, e']
      have := Complex.two_cos (k j)
      rw [show -(Complex.I * (k j : ℂ)) = -(k j : ℂ) * Complex.I by ring,
        show -(Complex.I * -(k j : ℂ)) = (k j : ℂ) * Complex.I by ring]
      linear_combination -(1 / 3) * this
    have w1 : wt (fun n : Cell => Complex.exp (-(Complex.I * ∑ j, (k j : ℂ) * (n j : ℂ)))) 1 = 1 := by
      rw [AddMonoidAlgebra.one_def, wt_single]; simp
    rw [Matrix.det_fin_two]
    simp only [symbol, waveRule, Matrix.sub_apply, Matrix.map_apply, Matrix.smul_apply,
      Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_fin_one, map_sum, h, map_neg, w1, map_zero, Matrix.one_apply_eq,
      Matrix.one_apply_ne (show (0 : Fin 2) ≠ 1 by decide),
      Matrix.one_apply_ne (show (1 : Fin 2) ≠ 0 by decide), smul_eq_mul, ← Finset.mul_sum]
    ring

/-- The wave rule has the half-turns and the three-fold turn as symmetries acting trivially. -/
theorem waveRule_symm : (∀ j, Covariant 1 (turn j) waveRule) ∧ Covariant 1 cyc waveRule := by
  have key : ∀ g : Cell → Cell, Function.Injective g → g 0 = 0 →
      (∀ n, (waveRule 0 0).coeff (g n) = (waveRule 0 0).coeff n) → Covariant 1 g waveRule := by
    intro g hg h0 h n
    rw [one_mul, mul_one]
    have h1 : (1 : AddMonoidAlgebra ℂ Cell).coeff (g n) = (1 : AddMonoidAlgebra ℂ Cell).coeff n := by
      have : 0 = g n ↔ 0 = n := ⟨fun h => hg (h0.trans h), fun h => by rw [← h, h0]⟩
      simp only [AddMonoidAlgebra.one_def, AddMonoidAlgebra.coeff_single, Finsupp.single_apply, this]
    ext i l
    fin_cases i <;> fin_cases l
    · exact (h n).symm
    · simp [kernel, waveRule, h1]
    · simp [kernel, waveRule, h1]
    · simp [kernel, waveRule]
  have c : ∀ n, (waveRule 0 0).coeff n = ∑ j : Fin 3, ((if Pi.single j 1 = n then (1 / 3 : ℂ) else 0)
      + if -Pi.single j 1 = n then (1 / 3 : ℂ) else 0) := by
    intro n
    simp [waveRule, Finsupp.single_apply]
  constructor
  · intro j
    refine key _ (turn_bij j).1 (by funext i; simp [turn]) fun n => ?_
    rw [c, c]
    refine Finset.sum_congr rfl fun x _ => ?_
    have inv : ∀ n, turn j (turn j n) = n := fun n => by
      funext i; by_cases h : i = j <;> simp [turn, h]
    have eqv : ∀ m n, m = turn j n ↔ turn j m = n := fun m n =>
      ⟨fun h => by rw [h, inv], fun h => by rw [← h, inv]⟩
    simp only [eqv]
    by_cases hx : x = j
    · have t : turn j (Pi.single x 1) = Pi.single x 1 ∧ turn j (-Pi.single x 1) = -Pi.single x 1 := by
        clear eqv inv c key; subst hx; revert x; decide
      rw [t.1, t.2]
    · have t : turn j (Pi.single x 1) = -Pi.single x 1 ∧ turn j (-Pi.single x 1) = Pi.single x 1 := by
        clear eqv inv c key; revert x j; decide
      rw [t.1, t.2, add_comm]
  · refine key _ cyc_bij.1 (by funext i; simp [cyc]) fun n => ?_
    have t : ∀ x : Fin 3, cyc (Pi.single x 1) = Pi.single (x + 1) 1 ∧
        cyc (-Pi.single x 1) = -Pi.single (x + 1) 1 := by decide
    rw [c, c, ← Equiv.sum_comp (Equiv.addRight (1 : Fin 3))]
    refine Finset.sum_congr rfl fun x _ => ?_
    change ((if Pi.single (x + 1) 1 = cyc n then _ else _)
      + if -Pi.single (x + 1) 1 = cyc n then _ else _) = _
    rw [← (t x).2, ← (t x).1]
    simp only [cyc_bij.1.eq_iff]

/-! ### 4. T3: a partner frees the speed -/

section partner

/-- `exp(-i f X/2)` for `X = [[0,1],[1,0]]`, written out. -/
noncomputable def mix (f : ℝ) : M2 :=
  !![Complex.cos (f / 2), -Complex.I * Complex.sin (f / 2);
    -Complex.I * Complex.sin (f / 2), Complex.cos (f / 2)]

/-- The reduced 2x2 matrix `m diag(e^{-iw}, -e^{iw}) m`. -/
noncomputable def reduced (f w : ℝ) : M2 :=
  mix f * !![Complex.exp (-w * Complex.I), 0; 0, -Complex.exp (w * Complex.I)] * mix f

/-- Eigenvalues of the reduced matrix: `e^{-iw'}` and `-e^{iw'}` with `sin w' = cos f sin w`. -/
theorem reduced_eigenvalues (f w w' : ℝ) (h : Real.sin w' = Real.cos f * Real.sin w) (μ : ℂ) :
    (reduced f w - μ • 1).det
      = (μ - Complex.exp (-w' * Complex.I)) * (μ + Complex.exp (w' * Complex.I)) := by
  have ex : ∀ t : ℂ, Complex.exp (-t * Complex.I) * Complex.exp (t * Complex.I) = 1 := fun t => by
    rw [← Complex.exp_add]; simp
  have sn : ∀ t : ℂ, Complex.exp (t * Complex.I) - Complex.exp (-t * Complex.I)
      = 2 * Complex.I * Complex.sin t := fun t => by
    linear_combination (-Complex.I) * Complex.two_sin t
      + (Complex.exp (t * Complex.I) - Complex.exp (-t * Complex.I)) * Complex.I_sq
  have h' : Complex.sin w' = Complex.cos f * Complex.sin w := by exact_mod_cast h
  have cf : Complex.cos f = Complex.cos (f / 2) ^ 2 - Complex.sin (f / 2) ^ 2 := by
    rw [← Complex.cos_two_mul']; congr 1; ring
  have sc := Complex.sin_sq_add_cos_sq ((f : ℂ) / 2)
  have e1 := ex w
  have e2 := ex w'
  have s1 := sn w
  have s2 := sn w'
  rw [h', cf] at s2
  simp only [reduced, mix, Matrix.det_fin_two, Matrix.sub_apply, Matrix.smul_apply,
    Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_fin_one, Matrix.one_apply_eq, smul_eq_mul,
    Matrix.one_apply_ne (show (0 : Fin 2) ≠ 1 by decide),
    Matrix.one_apply_ne (show (1 : Fin 2) ≠ 0 by decide)]
  generalize Complex.exp (-(w : ℂ) * Complex.I) = E at *
  generalize Complex.exp ((w : ℂ) * Complex.I) = E' at *
  generalize Complex.exp (-(w' : ℂ) * Complex.I) = G at *
  generalize Complex.exp ((w' : ℂ) * Complex.I) = G' at *
  generalize Complex.cos ((f : ℂ) / 2) = c at *
  generalize Complex.sin ((f : ℂ) / 2) = s at *
  have I2 := Complex.I_sq
  have t1 : c * E * c + -Complex.I * s * -E' * (-Complex.I * s) = c ^ 2 * E + s ^ 2 * E' := by
    linear_combination -s ^ 2 * E' * I2
  have t2 : -Complex.I * s * E * (-Complex.I * s) + c * -E' * c = -(s ^ 2 * E) - c ^ 2 * E' := by
    linear_combination s ^ 2 * E * I2
  have goal : (c ^ 2 * E + s ^ 2 * E' - μ) * (-(s ^ 2 * E) - c ^ 2 * E' - μ)
      + (s * c) ^ 2 * (E - E') ^ 2 = (μ - G) * (μ + G') := by
    linear_combination μ * (c ^ 2 - s ^ 2) * s1 - μ * s2
      - ((s ^ 2 + c ^ 2) ^ 2) * e1 + e2 - (s ^ 2 + c ^ 2 + 1) * sc
  rw [← goal]
  linear_combination
    (-(s ^ 2 * E) - c ^ 2 * E' - μ + (s ^ 2 * E * (Complex.I ^ 2 + 1))) * t1
      + (c ^ 2 * E + s ^ 2 * E' - μ) * t2
      - s ^ 2 * c ^ 2 * (E - E') ^ 2 * I2

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `m (U ⊕ (-U⁻¹)) m`: the carrier `U` with its partner. -/
noncomputable def withPartner (f : ℝ) (U : Matrix ι ι ℂ) : Matrix (ι ⊕ ι) (ι ⊕ ι) ℂ :=
  fromBlocks (mix f 0 0 • 1) (mix f 0 1 • 1) (mix f 1 0 • 1) (mix f 1 1 • 1)
    * fromBlocks U 0 0 (-U⁻¹)
    * fromBlocks (mix f 0 0 • 1) (mix f 0 1 • 1) (mix f 1 0 • 1) (mix f 1 1 • 1)

/-- The reduction: on `(α v, β v)` the big matrix acts as the 2x2 matrix on `(α, β)`. -/
lemma withPartner_mulVec (f w : ℝ) {U : Matrix ι ι ℂ} (hU : IsUnit U.det) {v : ι → ℂ}
    (hv : U *ᵥ v = Complex.exp (-w * Complex.I) • v) (x : Fin 2 → ℂ) :
    withPartner f U *ᵥ Sum.elim (x 0 • v) (x 1 • v)
      = Sum.elim ((reduced f w *ᵥ x) 0 • v) ((reduced f w *ᵥ x) 1 • v) := by
  have hv' : U⁻¹ *ᵥ v = Complex.exp (w * Complex.I) • v := by
    have h1 := congrArg (Complex.exp (w * Complex.I) • U⁻¹ *ᵥ ·) hv
    simp only [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hU, Matrix.one_mulVec,
      Matrix.mulVec_smul, smul_smul, ← Complex.exp_add] at h1
    rw [h1]; simp
  have hmix : ∀ y : Fin 2 → ℂ,
      fromBlocks (mix f 0 0 • 1) (mix f 0 1 • 1) (mix f 1 0 • 1) (mix f 1 1 • (1 : Matrix ι ι ℂ))
        *ᵥ Sum.elim (y 0 • v) (y 1 • v)
      = Sum.elim ((mix f *ᵥ y) 0 • v) ((mix f *ᵥ y) 1 • v) := by
    intro y
    rw [Matrix.fromBlocks_mulVec]
    simp only [Sum.elim_comp_inl, Sum.elim_comp_inr, Matrix.smul_mulVec, Matrix.one_mulVec,
      smul_smul, ← add_smul, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  have hmid : ∀ y : Fin 2 → ℂ, fromBlocks U 0 0 (-U⁻¹) *ᵥ Sum.elim (y 0 • v) (y 1 • v)
      = Sum.elim ((!![Complex.exp (-w * Complex.I), 0; 0, -Complex.exp (w * Complex.I)] *ᵥ y) 0 • v)
        ((!![Complex.exp (-w * Complex.I), 0; 0, -Complex.exp (w * Complex.I)] *ᵥ y) 1 • v) := by
    intro y
    rw [Matrix.fromBlocks_mulVec]
    simp only [Sum.elim_comp_inl, Sum.elim_comp_inr, Matrix.mulVec_smul, hv, hv', Matrix.neg_mulVec,
      Matrix.zero_mulVec]
    congr 1 <;> funext i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring
  rw [withPartner, reduced, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hmix, hmid, hmix,
    Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]

/-- **T3.**  `U` is an invertible matrix (the carrier at one `k`, any number of components) with a
wave `v` of frequency `w`: `U v = e^{-iw} v`.  Joined with a partner moving by `-U⁻¹` through the
angle `f`, the rule has waves with the factors `e^{-iw'}` and `-e^{iw'}`, for every `w'` with
`sin w' = cos f sin w`.
Not stated: finite reach or symmetries of the joined rule; that this list of its waves is complete;
where else in `k` light waves occur (K1: the partner has some at other places). -/
theorem partner_waves (f w w' : ℝ) (h : Real.sin w' = Real.cos f * Real.sin w)
    {U : Matrix ι ι ℂ} (hU : IsUnit U.det) {v : ι → ℂ} (hv0 : v ≠ 0)
    (hv : U *ᵥ v = Complex.exp (-w * Complex.I) • v) :
    (∃ x ≠ 0, withPartner f U *ᵥ x = Complex.exp (-w' * Complex.I) • x) ∧
    ∃ x ≠ 0, withPartner f U *ᵥ x = (-Complex.exp (w' * Complex.I)) • x := by
  have key : ∀ μ : ℂ, (reduced f w - μ • 1).det = 0 → ∃ x ≠ 0, withPartner f U *ᵥ x = μ • x := by
    intro μ hμ
    obtain ⟨y, hy0, hy⟩ := Matrix.exists_mulVec_eq_zero_iff.2 hμ
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at hy
    refine ⟨Sum.elim (y 0 • v) (y 1 • v), fun h0 => hy0 ?_, ?_⟩
    · have h1 : y 0 • v = 0 := funext fun i => congrFun h0 (Sum.inl i)
      have h2 : y 1 • v = 0 := funext fun i => congrFun h0 (Sum.inr i)
      funext i
      fin_cases i
      · exact (smul_eq_zero.1 h1).resolve_right hv0
      · exact (smul_eq_zero.1 h2).resolve_right hv0
    · rw [withPartner_mulVec f w hU hv, hy]
      funext i
      cases i <;> simp [mul_assoc]
  exact ⟨key _ (by rw [reduced_eigenvalues f w w' h, sub_self, zero_mul]),
    key _ (by rw [reduced_eigenvalues f w w' h, neg_add_cancel, mul_zero])⟩

/-- **The slope is multiplied by `cos f`.**  If `w(0) = 0` and `w'(0) = c`, then
`v(q) = arcsin(cos f · sin w(q))` solves `sin v = cos f sin w`, vanishes at 0, and has slope
`cos f · c` there. -/
theorem partner_speed (f c : ℝ) (w : ℝ → ℝ) (h0 : w 0 = 0) (hw : HasDerivAt w c 0) :
    (∀ q, Real.sin (Real.arcsin (Real.cos f * Real.sin (w q))) = Real.cos f * Real.sin (w q)) ∧
    Real.arcsin (Real.cos f * Real.sin (w 0)) = 0 ∧
    HasDerivAt (fun q => Real.arcsin (Real.cos f * Real.sin (w q))) (Real.cos f * c) 0 := by
  refine ⟨fun q => ?_, by simp [h0], ?_⟩
  · have : |Real.cos f * Real.sin (w q)| ≤ 1 := by
      rw [abs_mul]
      exact mul_le_one₀ (Real.abs_cos_le_one _) (abs_nonneg _) (Real.abs_sin_le_one _)
    exact Real.sin_arcsin (abs_le.1 this).1 (abs_le.1 this).2
  · have h1 := (hw.sin).const_mul (Real.cos f)
    have h2 := (Real.hasDerivAt_arcsin (x := Real.cos f * Real.sin (w 0)) (by simp [h0])
      (by simp [h0])).comp (0 : ℝ) h1
    simpa [h0, Function.comp_def] using h2

end partner

end GravityWholeSpeed

#print axioms GravityWholeSpeed.core_T1
#print axioms GravityWholeSpeed.one_axis
#print axioms GravityWholeSpeed.whole_sqrt_three_two
#print axioms GravityWholeSpeed.whole_speeds
#print axioms GravityWholeSpeed.no_moving_spinor
#print axioms GravityWholeSpeed.spinor_wave_speed_zero
#print axioms GravityWholeSpeed.no_round_cone_diag
#print axioms GravityWholeSpeed.pauli_spinor
#print axioms GravityWholeSpeed.pauliTurn_spec
#print axioms GravityWholeSpeed.movingRule_ok
#print axioms GravityWholeSpeed.waveRule_spec
#print axioms GravityWholeSpeed.waveRule_symm
#print axioms GravityWholeSpeed.partner_waves
#print axioms GravityWholeSpeed.partner_speed
