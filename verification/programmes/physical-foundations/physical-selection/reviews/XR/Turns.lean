import Mathlib

/-! Steps c to e of P1A, linear part: a skew motion that fixes only its own question. -/
namespace XR
open Module
open scoped InnerProductSpace
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- A skew map has range equal to the complement of its kernel. -/
theorem range_skew (A : E →ₗ[ℝ] E) (skew : ∀ x y, ⟪A x, y⟫_ℝ = -⟪x, A y⟫_ℝ) :
    LinearMap.range A = (LinearMap.ker A)ᗮ := by
  apply Submodule.eq_of_le_of_finrank_eq
  · rintro _ ⟨x, rfl⟩
    rw [Submodule.mem_orthogonal']
    intro k hk
    rw [skew, LinearMap.mem_ker.mp hk, inner_zero_right, neg_zero]
  · have h1 := LinearMap.finrank_range_add_finrank_ker A
    have h2 := Submodule.finrank_add_finrank_orthogonal (LinearMap.ker A)
    omega

/-- **Step e.** If motions depend linearly on questions, each question is kept by its own motion,
motions are skew, and the motion of `v` keeps nothing else, then the directions in which the
state `v` can be moved are all directions at right angles to `v`. No roundness is assumed. -/
theorem directions (M : E →ₗ[ℝ] E →ₗ[ℝ] E) (skew : ∀ f x y, ⟪M f x, y⟫_ℝ = -⟪x, M f y⟫_ℝ)
    (self : ∀ f, M f f = 0) (v : E) (hker : LinearMap.ker (M v) = Submodule.span ℝ {v}) :
    LinearMap.range (M.flip v) = (Submodule.span ℝ {v})ᗮ := by
  have anti : ∀ f g, M f g = - M g f := by
    intro f g
    have := self (f + g)
    simp only [map_add, LinearMap.add_apply, self, zero_add, add_zero] at this
    exact eq_neg_of_add_eq_zero_right this
  have : M.flip v = -(M v) := by
    ext f; simpa using anti f v
  rw [this, LinearMap.range_neg, range_skew (M v) (skew v), hker]

/-- **Even numbers are impossible.** A skew map that kills exactly one line lives in odd dimension. -/
theorem odd_of_ker (A : E →ₗ[ℝ] E) (skew : ∀ x y, ⟪A x, y⟫_ℝ = -⟪x, A y⟫_ℝ)
    (v : E) (hv : v ≠ 0) (hker : LinearMap.ker A = Submodule.span ℝ {v}) :
    Odd (finrank ℝ E) := by
  set W := (Submodule.span ℝ {v})ᗮ with hW
  let b := stdOrthonormalBasis ℝ W
  let N : Matrix (Fin (finrank ℝ W)) (Fin (finrank ℝ W)) ℝ :=
    Matrix.of fun i j => ⟪(b i : E), A (b j)⟫_ℝ
  have hT : N.transpose = -N := by
    ext i j
    simp only [N, Matrix.transpose_apply, Matrix.of_apply, Matrix.neg_apply]
    rw [real_inner_comm, skew]
  have hmem : ∀ x, A x ∈ W := by
    intro x
    have : A x ∈ LinearMap.range A := ⟨x, rfl⟩
    rwa [range_skew A skew, hker] at this
  have hdet : N.det ≠ 0 := by
    intro h0
    obtain ⟨c, hc, hz⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    apply hc
    let x : W := ∑ j, c j • b j
    have hAx : A x = 0 := by
      have h1 : (⟨A x, hmem x⟩ : W) = 0 := by
        refine InnerProductSpace.ext_inner_left_basis (𝕜 := ℝ) b.toBasis fun i => ?_
        have := congrFun hz i
        simp only [N, Matrix.mulVec, dotProduct, Matrix.of_apply, Pi.zero_apply] at this
        rw [inner_zero_right, OrthonormalBasis.coe_toBasis, Submodule.coe_inner]
        simp only [x, Submodule.coe_sum, Submodule.coe_smul, map_sum, map_smul, inner_sum,
          inner_smul_right]
        rw [← this]; exact Finset.sum_congr rfl fun j _ => by ring
      exact congrArg Subtype.val h1
    have hxk : (x : E) ∈ Submodule.span ℝ {v} := by rw [← hker]; exact hAx
    have hx0 : x = 0 := by
      have := (Submodule.mem_orthogonal _ _).mp x.2 x hxk
      exact Subtype.ext (inner_self_eq_zero.mp this)
    have := b.orthonormal.linearIndependent
    rw [Fintype.linearIndependent_iff] at this
    exact funext fun i => this c hx0 i
  have hev : Even (finrank ℝ W) := by
    by_contra ho
    rw [Nat.not_even_iff_odd] at ho
    have h1 := congrArg Matrix.det hT
    rw [Matrix.det_transpose, Matrix.det_neg, Fintype.card_fin, ho.neg_one_pow] at h1
    exact hdet (by linarith)
  have h2 := Submodule.finrank_add_finrank_orthogonal (Submodule.span ℝ {v})
  rw [finrank_span_singleton hv] at h2
  rw [← h2, add_comm]; exact hev.add_one

#print axioms directions
#print axioms odd_of_ker
end XR
