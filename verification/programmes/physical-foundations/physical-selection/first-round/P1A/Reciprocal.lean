import Mathlib

/-! Algebraic steps used in REPORT.md. The passage from flows to these statements is on paper. -/
namespace P1A
open Matrix

/-- If every question is conserved by its own motion, motions and questions are antisymmetric. -/
theorem polar {A : Type*} [AddCommGroup A] [Module ℝ A] (M : A →ₗ[ℝ] A →ₗ[ℝ] A)
    (h : ∀ f, M f f = 0) (f g : A) : M f g = - M g f := by
  have := h (f + g)
  simp only [map_add, LinearMap.add_apply, h, zero_add, add_zero] at this
  exact eq_neg_of_add_eq_zero_left (by rwa [add_comm] at this)

/-- Rate argument: a relation between states that survives turning each of them at its own rate
is trivial, if the rates differ. -/
theorem rates {n : ℕ} {V : Type*} [AddCommGroup V] [Module ℝ V]
    (s : Fin n → ℝ) (hs : Function.Injective s) (c : Fin n → ℝ) (b : Fin n → V)
    (h : ∀ j : Fin n, ∑ i, (c i * s i ^ (j : ℕ)) • b i = 0) :
    ∀ i, c i • b i = 0 := by
  intro i
  by_contra hne
  obtain ⟨φ, hφ⟩ : ∃ φ : Module.Dual ℝ V, φ (c i • b i) ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hne ((Module.forall_dual_apply_eq_zero_iff ℝ _).mp hall)
  have key : (fun i => c i * φ (b i)) = 0 := by
    apply Matrix.eq_zero_of_forall_pow_sum_mul_pow_eq_zero hs
    intro j
    have := congrArg φ (h j)
    simp only [map_sum, map_smul, smul_eq_mul, map_zero] at this
    rw [← this]
    exact Finset.sum_congr rfl fun i _ => by ring
  exact hφ (by simpa using congrFun key i)

/-- With two numbers no question has a motion of its own. -/
theorem two_numbers (M : Matrix (Fin 2) (Fin 2) ℝ) (hM : Mᵀ = -M) (f : Fin 2 → ℝ) (hf : f ≠ 0)
    (h : M *ᵥ f = 0) : M = 0 := by
  have e00 : M 0 0 = -M 0 0 := congrFun (congrFun hM 0) 0
  have e11 : M 1 1 = -M 1 1 := congrFun (congrFun hM 1) 1
  have e01 : M 1 0 = -M 0 1 := congrFun (congrFun hM 0) 1
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  simp only [mulVec, dotProduct, Fin.sum_univ_two, Pi.zero_apply] at h0 h1
  have a0 : M 0 0 = 0 := by linarith
  have a1 : M 1 1 = 0 := by linarith
  have b0 : M 0 1 = 0 := by
    by_contra hb
    apply hf
    have x1 : f 1 = 0 := by
      rw [a0] at h0; simpa [hb] using h0
    have x0 : f 0 = 0 := by
      have hb' : M 1 0 ≠ 0 := by rw [e01]; simpa using hb
      rw [a1] at h1; simpa [hb'] using h1
    ext i; fin_cases i <;> simp [x0, x1]
  ext i j; fin_cases i <;> fin_cases j <;> simp [a0, a1, b0]
  rw [e01, b0]; simp

/-- What the recorder (first factor) and the helper undergo when the recorded cell says "yes".
Real entries only. -/
noncomputable def B (c s : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (1/2 : ℝ) • !![1 + c, -s, 1 - c, s; s, 1 + c, -s, 1 - c; 1 - c, s, 1 + c, -s; -s, 1 - c, s, 1 + c]

theorem B_undo (c s : ℝ) (h : c ^ 2 + s ^ 2 = 1) : B c s * (B c s)ᵀ = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [B, Matrix.mul_apply, Fin.sum_univ_four] <;> linarith

theorem B_start : B 1 0 = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [B] <;> norm_num

/-- At the end the recorder is flipped and the helper is as before. -/
theorem B_end : B (-1) 0 = !![0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [B] <;> norm_num

/-- The even start of the recorder is quiet all the way, whatever the helper. -/
theorem B_quiet (c s x y : ℝ) : B c s *ᵥ ![x, y, x, y] = ![x, y, x, y] := by
  ext i; fin_cases i <;> simp [B, mulVec, dotProduct, Fin.sum_univ_four] <;> ring

/-- Without the helper there is no real way: the flip has determinant -1. -/
theorem bare : (!![(0:ℝ), 1; 1, 0]).det = -1 := by simp [det_fin_two]

#print axioms polar
#print axioms rates
#print axioms two_numbers
#print axioms B_undo
#print axioms B_start
#print axioms B_end
#print axioms B_quiet
#print axioms bare
end P1A
