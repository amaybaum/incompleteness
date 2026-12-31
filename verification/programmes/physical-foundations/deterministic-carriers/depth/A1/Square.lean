import Mathlib
/-! The version with errors. Four preparations; the even mixture of 0 and 1 is the same state as the even mixture of 2 and 3.
`U` is a question meant to tell 0 from 2, `V` a question meant to tell 0 from 3 (answers between -1 and 1).
Quantum-type description: positive functionals on any *-algebra (matrices, operators, any dimension). -/
namespace Square
variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

lemma one_state (φ : A →ₗ[ℝ] ℝ) (pos : ∀ X, 0 ≤ φ (star X * X)) (one : φ 1 = 1) (W : A) (h : star W = W) (c : ℝ) :
    2 * c * φ W ≤ φ (W * W) + c * c := by
  have k := pos (W - c • 1)
  have e : star (W - c • (1 : A)) * (W - c • 1) = W * W - (2 * c) • W + (c * c) • 1 := by
    rw [star_sub, h, star_smul, star_one, star_trivial, sub_mul, mul_sub, mul_sub]
    simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, two_mul, add_smul]
    abel
  rw [e] at k
  simp only [map_add, map_sub, map_smul, one, smul_eq_mul, mul_one] at k
  linarith

/-- **Two exclusive questions about one square: at most 2√2.** (A simplex allows 2, a digit read by one of two sharp questions 4.) -/
theorem quantum_square (φ : Fin 4 → A →ₗ[ℝ] ℝ) (pos : ∀ i X, 0 ≤ φ i (star X * X)) (one : ∀ i, φ i 1 = 1)
    (mix : ∀ X, φ 0 X + φ 1 X = φ 2 X + φ 3 X) (U V : A) (hU : star U = U) (hV : star V = V)
    (bU : ∀ i, φ i (U * U) ≤ 1) (bV : ∀ i, φ i (V * V) ≤ 1) :
    (φ 0 U - φ 2 U) + (φ 0 V - φ 3 V) ≤ 2 * √2 := by
  have r : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have p : 0 < √2 := by positivity
  have sp : star (U + V) = U + V := by rw [star_add, hU, hV]
  have sm : star (U - V) = U - V := by rw [star_sub, hU, hV]
  have ep : (U + V) * (U + V) = U * U + V * V + (U * V + V * U) := by noncomm_ring
  have em : (U - V) * (U - V) = U * U + V * V - (U * V + V * U) := by noncomm_ring
  have a := one_state (φ 0) (pos 0) (one 0) _ sp √2
  have b := one_state (φ 1) (pos 1) (one 1) _ sp (-√2)
  have c := one_state (φ 3) (pos 3) (one 3) _ sm √2
  have d := one_state (φ 2) (pos 2) (one 2) _ sm (-√2)
  rw [ep] at a b
  rw [em] at c d
  simp only [map_add, map_sub] at a b c d
  have mU := mix U
  have mV := mix V
  have m2 := mix (U * V)
  have m3 := mix (V * U)
  have key : 2 * √2 * (2 * ((φ 0 U - φ 2 U) + (φ 0 V - φ 3 V))) ≤ 16 := by
    have := bU 0; have := bU 1; have := bU 2; have := bU 3
    have := bV 0; have := bV 1; have := bV 2; have := bV 3
    have e1 : φ 1 U = φ 2 U + φ 3 U - φ 0 U := by linarith
    have e2 : φ 1 V = φ 2 V + φ 3 V - φ 0 V := by linarith
    rw [e1, e2] at b
    nlinarith
  nlinarith

/-- the ordinary bound: distributions on finitely many values, equal even mixtures -/
theorem ordinary_square {L : Type*} [Fintype L] (μ : Fin 4 → L → ℝ) (nn : ∀ i x, 0 ≤ μ i x) (one : ∀ i, ∑ x, μ i x = 1)
    (mix : ∀ x, μ 0 x + μ 1 x = μ 2 x + μ 3 x) (u v : L → ℝ) (hu : ∀ x, |u x| ≤ 1) (hv : ∀ x, |v x| ≤ 1) :
    (∑ x, μ 0 x * u x - ∑ x, μ 2 x * u x) + (∑ x, μ 0 x * v x - ∑ x, μ 3 x * v x) ≤ 2 := by
  have h : ∀ x, (μ 0 x * u x - μ 2 x * u x) + (μ 0 x * v x - μ 3 x * v x) ≤ (μ 0 x + μ 1 x) := by
    intro x
    have a := abs_le.1 (hu x); have b := abs_le.1 (hv x)
    have := nn 0 x; have := nn 1 x; have h2 := nn 2 x; have h3 := nn 3 x
    have e : μ 1 x = μ 2 x + μ 3 x - μ 0 x := by linarith [mix x]
    have k : (μ 0 x * u x - μ 2 x * u x) + (μ 0 x * v x - μ 3 x * v x) = (μ 0 x - μ 2 x) * u x + (μ 0 x - μ 3 x) * v x := by ring
    rw [k]
    have p : (μ 0 x - μ 2 x) * u x ≤ |μ 0 x - μ 2 x| := by
      calc _ ≤ |(μ 0 x - μ 2 x) * u x| := le_abs_self _
        _ = |μ 0 x - μ 2 x| * |u x| := abs_mul _ _
        _ ≤ _ := mul_le_of_le_one_right (abs_nonneg _) (hu x)
    have q : (μ 0 x - μ 3 x) * v x ≤ |μ 0 x - μ 3 x| := by
      calc _ ≤ |(μ 0 x - μ 3 x) * v x| := le_abs_self _
        _ = |μ 0 x - μ 3 x| * |v x| := abs_mul _ _
        _ ≤ _ := mul_le_of_le_one_right (abs_nonneg _) (hv x)
    rcases abs_cases (μ 0 x - μ 2 x) with ⟨r, _⟩ | ⟨r, _⟩ <;> rcases abs_cases (μ 0 x - μ 3 x) with ⟨s, _⟩ | ⟨s, _⟩ <;> linarith
  have := Finset.sum_le_sum fun x (_ : x ∈ Finset.univ) => h x
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, one] at this
  linarith
end Square
#print axioms Square.quantum_square
#print axioms Square.ordinary_square
