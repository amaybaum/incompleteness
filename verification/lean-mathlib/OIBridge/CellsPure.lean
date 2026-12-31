import OIBridge.CellsReach

/-! # Every pure state is reached

A closed set of matrices that contains the basis projectors and is carried into itself by every
word contains every pure state. The proof takes the state of the set nearest to the target. -/

namespace OIBridge.Cells
open Matrix Complex
variable {N : ℕ}

/-- the pure state of a unit vector -/
def pr (ψ : Ix N → ℂ) : Mt N := vecMulVec ψ (star ψ)

def unitv (N : ℕ) : Set (Ix N → ℂ) := {ψ | star ψ ⬝ᵥ ψ = 1}

theorem isCompact_unitv : IsCompact (unitv N) := by
  refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
  · refine isClosed_eq ?_ continuous_const
    simp only [dotProduct]; fun_prop
  · refine (Metric.isBounded_closedBall (x := (0 : Ix N → ℂ)) (r := 1)).subset fun ψ hψ => ?_
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
    intro a
    have h : ∑ b, ‖ψ b‖ ^ 2 = 1 := by
      have h1 : star ψ ⬝ᵥ ψ = ((∑ b, ‖ψ b‖ ^ 2 : ℝ) : ℂ) := by
        simp only [dotProduct, Pi.star_apply]
        push_cast
        exact Finset.sum_congr rfl fun b _ => by rw [mul_comm]; exact Complex.mul_conj' _
      have h2 : ((∑ b, ‖ψ b‖ ^ 2 : ℝ) : ℂ) = ((1 : ℝ) : ℂ) := by
        rw [← h1, show star ψ ⬝ᵥ ψ = 1 from hψ]; simp
      exact Complex.ofReal_injective h2
    have h2 := Finset.single_le_sum (f := fun b => ‖ψ b‖ ^ 2) (fun b _ => sq_nonneg _) (Finset.mem_univ a)
    rw [h] at h2
    exact (sq_le_one_iff₀ (norm_nonneg _)).1 h2

theorem continuous_pr : Continuous (pr (N := N)) := by
  refine continuous_matrix fun a b => ?_
  simp only [pr, vecMulVec_apply, Pi.star_apply]; fun_prop

theorem pr_star (ψ : Ix N → ℂ) : (pr ψ)ᴴ = pr ψ := by
  ext a b; simp [pr, vecMulVec_apply, conjTranspose_apply, mul_comm]

theorem pr_trace {ψ : Ix N → ℂ} (h : ψ ∈ unitv N) : (pr ψ).trace = 1 := by
  rw [pr, trace_vecMulVec, dotProduct_comm]; exact h

/-- `D X D = tr (D X) D` for a pure state `D` -/
theorem pr_sandwich (ψ : Ix N → ℂ) (X : Mt N) : pr ψ * X * pr ψ = (pr ψ * X).trace • pr ψ := by
  simp only [pr]
  rw [vecMulVec_mul, vecMulVec_mul_vecMulVec, trace_vecMulVec, vecMulVec_smul, dotProduct_comm]

theorem pr_sq {ψ : Ix N → ℂ} (h : ψ ∈ unitv N) : pr ψ * pr ψ = pr ψ := by
  have := pr_sandwich ψ 1
  rwa [mul_one, pr_trace h, one_smul] at this

theorem pr_conj (U : Mt N) (ψ : Ix N → ℂ) : U * pr ψ * Uᴴ = pr (U *ᵥ ψ) := by
  simp only [pr, mul_vecMulVec, vecMulVec_mul, star_mulVec]

theorem unitv_conj {U : Mt N} (hU : Uᴴ * U = 1) {ψ : Ix N → ℂ} (h : ψ ∈ unitv N) : U *ᵥ ψ ∈ unitv N := by
  change star (U *ᵥ ψ) ⬝ᵥ (U *ᵥ ψ) = 1
  rw [star_mulVec, dotProduct_mulVec, vecMul_vecMul, hU, vecMul_one]; exact h

/-- a number that stays below its first value along every turn has no linear part -/
theorem no_slope {b k : ℝ} (h : ∀ θ : ℝ, Real.sin θ ^ 2 * b + Real.sin θ * Real.cos θ * k ≤ 0) : k = 0 := by
  have h1 : ∀ t : ℝ, t ^ 2 * b + t * k ≤ 0 := fun t => by
    have := h (Real.arctan t)
    rw [Real.sin_arctan, Real.cos_arctan] at this
    have hp : 0 < 1 + t ^ 2 := by positivity
    have hs := Real.sq_sqrt hp.le
    have hs0 : Real.sqrt (1 + t ^ 2) ≠ 0 := (Real.sqrt_pos.2 hp).ne'
    have e : (t / Real.sqrt (1 + t ^ 2)) ^ 2 * b + t / Real.sqrt (1 + t ^ 2) * (1 / Real.sqrt (1 + t ^ 2)) * k =
        (t ^ 2 * b + t * k) / (1 + t ^ 2) := by
      rw [← hs]; field_simp; rw [Real.sqrt_sq (Real.sqrt_nonneg _)]
    rw [e] at this
    by_contra hc
    exact absurd this (not_le.2 (div_pos (not_le.1 hc) hp))
  by_contra hk
  have hb : 0 < |b| + 1 := by positivity
  have h2 := h1 (k / (|b| + 1))
  have e : (k / (|b| + 1)) ^ 2 * b + k / (|b| + 1) * k = k ^ 2 * (b + |b| + 1) / (|b| + 1) ^ 2 := by
    field_simp; ring
  rw [e] at h2
  have : 0 < b + |b| + 1 := by linarith [neg_abs_le b]
  exact absurd h2 (not_le.2 (by positivity))

/-- **Every pure state is reached.** -/
theorem reach {S : Set (Mt N)} (hS : IsClosed S)
    (hinv : ∀ f : Fin N → Fin 4, f ≠ 0 → ∀ θ, ∀ D ∈ S, ex θ (Pw f) * D * (ex θ (Pw f))ᴴ ∈ S)
    (hb : ∀ a : Ix N, pr (Pi.single a 1) ∈ S) {ψ : Ix N → ℂ} (hψ : ψ ∈ unitv N) : pr ψ ∈ S := by
  set D := pr ψ with hD
  let g : Mt N → ℝ := fun ρ => (D * ρ).trace.re
  have hg : Continuous g := Complex.continuous_re.comp ((continuous_const.matrix_mul continuous_id).matrix_trace)
  have hsingle : ∀ a : Ix N, (Pi.single a 1 : Ix N → ℂ) ∈ unitv N := fun a => by
    change star (Pi.single a 1 : Ix N → ℂ) ⬝ᵥ Pi.single a 1 = 1; simp
  let C := unitv N ∩ pr ⁻¹' S
  have hC : IsCompact C := isCompact_unitv.inter_right (hS.preimage continuous_pr)
  obtain ⟨a0⟩ : Nonempty (Ix N) := inferInstance
  obtain ⟨φ, ⟨hφ, hφS⟩, hmax⟩ := hC.exists_isMaxOn ⟨_, hsingle a0, hb a0⟩ (hg.comp continuous_pr).continuousOn
  have hmax' : ∀ χ ∈ unitv N, pr χ ∈ S → g (pr χ) ≤ g (pr φ) := fun χ h1 h2 => hmax ⟨h1, h2⟩
  set ρ := pr φ with hρ
  -- the nearest state is not at right angles to the target
  have hpos : 0 < g ρ := by
    have h1 : ∑ a : Ix N, g (pr (Pi.single a 1)) = 1 := by
      have h2 : ∀ a : Ix N, (D * pr (Pi.single a 1)).trace = D a a := fun a => by
        simp only [pr, mul_vecMulVec, trace_vecMulVec]; simp
      simp only [g, h2, ← Complex.re_sum]
      change (D.trace).re = 1
      rw [hD, pr_trace hψ]; simp
    by_contra h0
    have h3 : ∑ a : Ix N, g (pr (Pi.single a 1)) ≤ 0 :=
      Finset.sum_nonpos fun a _ => (hmax' _ (hsingle a) (hb a)).trans (not_lt.1 h0)
    linarith
  let Z : Mt N := I • (ρ * D - D * ρ)
  have hZs : Zᴴ = Z := by
    simp only [Z, conjTranspose_smul, conjTranspose_sub, conjTranspose_mul, hD, hρ, pr_star]
    simp only [RCLike.star_def, conj_I]; module
  have hre : ∀ f : Fin N → Fin 4, (starRingEnd ℂ) (Pw f * Z).trace = (Pw f * Z).trace := fun f => by
    have h1 := Matrix.trace_conjTranspose (Pw f * Z)
    rw [conjTranspose_mul, hZs, Pw_star, trace_mul_comm] at h1
    exact h1.symm
  have hZ0 : ∀ f : Fin N → Fin 4, (Pw f * Z).trace = 0 := by
    intro f
    by_cases hf : f = 0
    · subst hf
      have : Pw (0 : Fin N → Fin 4) = 1 := Pw_zero
      rw [this, one_mul]
      simp only [Z, trace_smul, trace_sub, trace_mul_comm ρ D, sub_self, smul_zero]
    have hk : (Pw f * Z).trace.re = 0 := by
      refine no_slope (b := g (Pw f * ρ * Pw f) - g ρ) fun θ => ?_
      have hU := ex_unitary (Pw_star f) (Pw_sq f) θ
      have h1 := hmax' _ (unitv_conj hU hφ) (by rw [← pr_conj]; exact hinv f hf θ _ hφS)
      rw [← pr_conj, ← hρ] at h1
      have e : ex θ (Pw f) * ρ * (ex θ (Pw f))ᴴ = ((Real.cos θ ^ 2 : ℝ) : ℂ) • ρ +
          ((Real.sin θ ^ 2 : ℝ) : ℂ) • (Pw f * ρ * Pw f) + ((Real.sin θ * Real.cos θ : ℝ) : ℂ) • (I • (Pw f * ρ - ρ * Pw f)) := by
        rw [ex_star (Pw_star f)]
        simp only [ex, Real.cos_neg, Real.sin_neg, mul_add, add_mul, Matrix.mul_smul, Matrix.smul_mul, mul_one, one_mul]
        have hI : I * I = -1 := I_mul_I
        push_cast
        match_scalars
        · ring
        · ring
        · ring
        · linear_combination (-(Complex.sin θ * Complex.sin θ)) * hI
      have e2 : (D * (I • (Pw f * ρ - ρ * Pw f))).trace = (Pw f * Z).trace := by
        simp only [Z, Matrix.mul_smul, trace_smul, mul_sub, trace_sub]
        congr 2
        · rw [← mul_assoc, trace_mul_comm (D * Pw f), ← mul_assoc, trace_mul_comm (ρ * D)]
        · rw [← mul_assoc, trace_mul_comm (D * ρ)]
      have e3 : g (ex θ (Pw f) * ρ * (ex θ (Pw f))ᴴ) = Real.cos θ ^ 2 * g ρ + Real.sin θ ^ 2 * g (Pw f * ρ * Pw f) +
          Real.sin θ * Real.cos θ * (Pw f * Z).trace.re := by
        simp only [g]
        rw [e]
        simp only [mul_add, trace_add, Matrix.mul_smul D, trace_smul, smul_eq_mul, Complex.add_re, Complex.re_ofReal_mul]
        rw [← e2]; simp only [Matrix.mul_smul, trace_smul, smul_eq_mul]
      rw [e3] at h1
      have := Real.sin_sq_add_cos_sq θ
      nlinarith [this]
    have := Complex.conj_eq_iff_real.1 (hre f)
    obtain ⟨r, hr⟩ := this
    rw [hr] at hk ⊢; simpa using hk
  have hZ : Z = 0 := by rw [Pw_complete Z]; simp [hZ0]
  have hcomm : ρ * D = D * ρ := by
    have := (smul_eq_zero.1 hZ).resolve_left I_ne_zero
    exact sub_eq_zero.1 this
  have h1 : ρ * D * ρ = (ρ * D).trace • ρ := pr_sandwich φ D
  have h2 : D * ρ * D = (D * ρ).trace • D := pr_sandwich ψ ρ
  have h3 : ρ * D * ρ = ρ * D := by rw [hcomm, mul_assoc, hρ, pr_sq hφ]
  have h4 : D * ρ * D = D * ρ := by rw [← hcomm, mul_assoc, hD, pr_sq hψ]
  have h5 : (D * ρ).trace ≠ 0 := fun h => by
    have : g ρ = 0 := by simp only [g]; rw [h]; simp
    linarith
  have h6 : (D * ρ).trace • D = (D * ρ).trace • ρ := 
    h2.symm.trans (h4.trans (hcomm.symm.trans (h3.symm.trans (h1.trans (by rw [trace_mul_comm])))))
  have : D = ρ := smul_right_injective _ h5 h6
  rw [this]; exact hφS

end OIBridge.Cells
