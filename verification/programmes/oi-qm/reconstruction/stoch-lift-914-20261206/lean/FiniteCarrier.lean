import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# RB on a finite carrier (Q2)

On a finite carrier, every law whose terms are bijections with a common fixed configuration `x₀`,
and whose coefficients sum to zero, annihilates the indicator of `x₀`.  Any target `b` with
`b x₀ ≠ 0` then fails RB(C) for every `C` (`finite_not_RB`), and in every record subspace that
is invariant under each law term and its inverse (a factor) and contains `b` there is an exact
escape: zero law defect, the same correlation with `b`, and no larger norm
(`factor_exact_escape`).  The binary cubic law, `U + U⁻¹ − ⅓ Σ_k (T_{e_k} + T_{−e_k})`, has
coefficients summing to zero and fixes the all-zero configuration; so does the second-order
majority rule.  The inner product is the counting one; a uniform probability measure rescales
it, which does not affect the negation.  Volume-uniform RB is not addressed.
-/

open scoped InnerProductSpace

namespace StochLift

/-- A kernel vector of the law with nonzero correlation with `b` refutes RB(C) for every `C`. -/
theorem not_RB_of_kernel {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {ι : Type*} [Fintype ι] (W : ι → E →L[ℝ] E) (a : ι → ℝ) (b v : E)
    (hv : ∑ i, a i • W i v = 0) (hbv : ⟪b, v⟫_ℝ ≠ 0) (C : ℝ) :
    ¬ ∀ lam : ℝ, 0 < lam → ∀ Z : E,
      ⟪b, Z⟫_ℝ ^ 2 ≤ C / lam * (‖∑ i, a i • W i Z‖ ^ 2 + lam ^ 2 * ‖Z‖ ^ 2) := by
  intro h
  set c := ⟪b, v⟫_ℝ ^ 2 with hc
  have hcpos : 0 < c := by positivity
  set n := ‖v‖ ^ 2
  have hn : 0 ≤ n := by positivity
  set lam := c / (2 * (|C| * n + 1)) with hlam
  have hden : 0 < 2 * (|C| * n + 1) := by positivity
  have hlpos : 0 < lam := div_pos hcpos hden
  have key := h lam hlpos v
  rw [hv, norm_zero] at key
  have e1 : C / lam * ((0:ℝ) ^ 2 + lam ^ 2 * n) = C * n * lam := by
    field_simp
    ring
  rw [e1] at key
  have e2 : C * n * lam ≤ |C| * n * lam := by
    apply mul_le_mul_of_nonneg_right _ hlpos.le
    exact mul_le_mul_of_nonneg_right (le_abs_self C) hn
  have e3 : |C| * n * lam < c := by
    rw [hlam, ← mul_div_assoc, div_lt_iff₀ hden]
    nlinarith [abs_nonneg C, mul_nonneg (abs_nonneg C) hn]
  linarith

/-- **Finite carrier.** Permutation operators of bijections with a common fixed point `x₀` and
coefficients summing to zero: every target with `b x₀ ≠ 0` fails RB(C), for every `C`. -/
theorem finite_not_RB {X : Type*} [Fintype X] [DecidableEq X] {ι : Type*} [Fintype ι]
    (σ : ι → X ≃ X) (a : ι → ℝ) (ha : ∑ i, a i = 0) (x₀ : X) (hfix : ∀ i, σ i x₀ = x₀)
    (b : EuclideanSpace ℝ X) (hb : b x₀ ≠ 0) (C : ℝ) :
    ¬ ∀ lam : ℝ, 0 < lam → ∀ Z : EuclideanSpace ℝ X,
      ⟪b, Z⟫_ℝ ^ 2 ≤ C / lam *
        (‖∑ i, a i • LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (σ i) Z‖ ^ 2 + lam ^ 2 * ‖Z‖ ^ 2) := by
  let W : ι → EuclideanSpace ℝ X →L[ℝ] EuclideanSpace ℝ X := fun i =>
    (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (σ i)).toContinuousLinearEquiv.toContinuousLinearMap
  set v : EuclideanSpace ℝ X := EuclideanSpace.single x₀ 1
  have hWv : ∀ i, W i v = v := by
    intro i
    show LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (σ i) (PiLp.single 2 x₀ (1:ℝ)) = _
    rw [LinearIsometryEquiv.piLpCongrLeft_single, hfix]
  have hv : ∑ i, a i • W i v = 0 := by
    simp_rw [hWv, ← Finset.sum_smul, ha, zero_smul]
  have hbv : ⟪b, v⟫_ℝ ≠ 0 := by
    rw [EuclideanSpace.inner_single_right]; simpa using hb
  exact not_RB_of_kernel W a b v hv hbv C

/-- The orthogonal projection onto a subspace invariant under a linear isometry and its inverse
commutes with it. -/
theorem starProjection_comm {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (K : Submodule ℝ E) [K.HasOrthogonalProjection] (W : E ≃ₗᵢ[ℝ] E)
    (hK : ∀ x ∈ K, W x ∈ K) (hK' : ∀ x ∈ K, W.symm x ∈ K) (x : E) :
    K.starProjection (W x) = W (K.starProjection x) := by
  apply Submodule.eq_starProjection_of_mem_of_inner_eq_zero (hK _ (K.starProjection_apply_mem x))
  intro w hw
  have h1 : W x - W (K.starProjection x) = W (x - K.starProjection x) := by simp
  rw [h1, ← W.apply_symm_apply w, LinearIsometryEquiv.inner_map_map]
  rw [real_inner_comm]
  exact Submodule.sub_starProjection_mem_orthogonal x _ (hK' w hw)

/-- **Record half.** In a factor record subspace containing `b`, the projected kernel vector is
an exact escape: zero law defect, the same correlation with `b`, and no larger norm. -/
theorem factor_exact_escape {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (K : Submodule ℝ E) [K.HasOrthogonalProjection] {ι : Type*} [Fintype ι]
    (W : ι → E ≃ₗᵢ[ℝ] E) (hK : ∀ i, ∀ x ∈ K, W i x ∈ K) (hK' : ∀ i, ∀ x ∈ K, (W i).symm x ∈ K)
    (a : ι → ℝ) (v b : E) (hv : ∑ i, a i • W i v = 0) (hb : b ∈ K) :
    ∃ Z ∈ K, ∑ i, a i • W i Z = 0 ∧ ⟪b, Z⟫_ℝ = ⟪b, v⟫_ℝ ∧ ‖Z‖ ≤ ‖v‖ := by
  refine ⟨K.starProjection v, K.starProjection_apply_mem v, ?_, ?_, K.norm_starProjection_apply_le v⟩
  · have : ∀ i, W i (K.starProjection v) = K.starProjection (W i v) := fun i =>
      (starProjection_comm K (W i) (hK i) (hK' i) v).symm
    calc ∑ i, a i • W i (K.starProjection v) = ∑ i, a i • K.starProjection (W i v) :=
          Finset.sum_congr rfl fun i _ => by rw [this i]
      _ = K.starProjection (∑ i, a i • W i v) := by simp [map_sum, map_smul]
      _ = 0 := by rw [hv, map_zero]
  · rw [← Submodule.inner_starProjection_left_eq_right, Submodule.starProjection_eq_self_iff.mpr hb]

end StochLift
