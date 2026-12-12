import OIBridge.EqvK2Block

/-!
The pair-cone selector from special unitary actions on the second control block.
The common rotation in the earlier reachability lemma is absorbed into the
choice of product input.
-/

open Matrix Set
open OIBridge KInfFoundations TransitiveBody CompositeDimension MonoidalCompletion
open OIBridge.EqvK2Schema OIBridge.EqvK2Converse OIBridge.EqvK2Block

noncomputable section
namespace TwoOperationK2

abbrev TargetMatrix := Matrix (Fin 2) (Fin 2) ℂ

/-- The first control block is fixed. The second admits special unitary conjugations. -/
def RightBlockInvariant (K : Set (W 3)) : Prop :=
  ∀ U : TargetMatrix, IsSU U → ∀ ω ∈ K, blockAct 1 U ω ∈ K

private def spinorBloch (a b : ℂ) : Fin 3 → ℝ :=
  ![2 * (a * star b).re, -2 * (a * star b).im, Complex.normSq a - Complex.normSq b]

private theorem spinorBloch_mem {a b : ℂ} (h : Complex.normSq a + Complex.normSq b = 1) :
    spinorBloch a b ∈ eball 3 := by
  rw [mem_eball, Fin.sum_univ_three]
  change (2 * (a * star b).re) ^ 2 + (-2 * (a * star b).im) ^ 2 +
    (Complex.normSq a - Complex.normSq b) ^ 2 ≤ 1
  have hm : (a * star b).re ^ 2 + (a * star b).im ^ 2 =
      Complex.normSq a * Complex.normSq b := by
    rw [← Complex.normSq_conj b, ← Complex.star_def, ← Complex.normSq_mul, Complex.normSq_apply]
    ring
  have hv : (Complex.normSq a + Complex.normSq b) ^ 2 = 1 := by rw [h, one_pow]
  nlinarith only [hm, hv]

private theorem tokMat_spinorBloch {a b : ℂ} (h : Complex.normSq a + Complex.normSq b = 1) :
    tokMat (hom (spinorBloch a b)) = Matrix.vecMulVec ![a, b] (star ![a, b]) := by
  rw [tokMat_eq]
  ext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [spinorBloch, hom, Matrix.vecMulVec_apply,
      Complex.normSq_apply, Complex.mul_re, Complex.mul_im] <;>
    nlinarith [h, Complex.normSq_apply a, Complex.normSq_apply b]

private theorem isSU_inner {U : TargetMatrix} (hU : IsSU U) : Uᴴ * U = 1 := by
  rw [← Matrix.star_eq_conjTranspose]
  exact Matrix.mem_unitaryGroup_iff'.mp hU.1

private theorem common_block_product {U : TargetMatrix} (hU : IsSU U) (x : Fin 3 → ℝ) :
    ∃ y ∈ eball 3, blockAct U U (prodState x z3) = prodState x y := by
  let a := U 0 0
  let b := U 1 0
  have hentry : star a * a + star b * b = 1 := by
    have hu := congrArg (fun M : TargetMatrix => M 0 0) (isSU_inner hU)
    simpa [a, b, Matrix.mul_apply, Fin.sum_univ_two, Matrix.conjTranspose_apply,
      Matrix.one_apply] using hu
  have hnorm : Complex.normSq a + Complex.normSq b = 1 := by
    apply Complex.ofReal_injective
    push_cast
    simpa only [Complex.normSq_eq_conj_mul_self, Complex.star_def] using hentry
  refine ⟨spinorBloch a b, spinorBloch_mem hnorm, ?_⟩
  apply dict_injective
  rw [dict_blockAct, blockMat_same, dict_prodState, dict_prodState]
  simp only [tensorOf_conjTranspose, Matrix.conjTranspose_one, tensorOf_mul,
    Matrix.one_mul, Matrix.mul_one]
  rw [tokMat_spinorBloch hnorm, tokMat_hom_z3, Matrix.mul_vecMulVec, Matrix.vecMulVec_mul,
    ← Matrix.star_mulVec]
  have hy : U *ᵥ ![1, 0] = ![a, b] := by
    funext i
    fin_cases i <;> simp [a, b, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  rw [hy]

private theorem blockMat_product (A B C D : TargetMatrix) :
    blockMat A B * blockMat C D = blockMat (A * C) (B * D) := by
  ext ⟨i,j⟩ ⟨k,l⟩
  fin_cases i <;> fin_cases k <;>
    simp [blockMat, P0, P1, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, tensorOf_apply]

private theorem blockMat_adjoint (U V : TargetMatrix) :
    (blockMat U V)ᴴ = blockMat Uᴴ Vᴴ := by
  have h0 : P0ᴴ = P0 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [P0]
  have h1 : P1ᴴ = P1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [P1]
  simp only [blockMat, Matrix.conjTranspose_add, tensorOf_conjTranspose, h0, h1]

private theorem pairing_rightBlock_adjoint (U : TargetMatrix) (ω η : W 3) :
    ipW ω (blockAct 1 U η) = ipW (blockAct 1 Uᴴ ω) η := by
  apply Complex.ofReal_injective
  have hAdj : blockMat 1 Uᴴ = (blockMat 1 U)ᴴ := by
    rw [blockMat_adjoint, Matrix.conjTranspose_one]
  rw [ipW_eq_trace, ipW_eq_trace, dict_blockAct, dict_blockAct, hAdj,
    Matrix.conjTranspose_conjTranspose]
  congr 1
  let A := blockMat 1 U
  calc
    Matrix.trace (dict ω * (A * dict η * Aᴴ)) =
        Matrix.trace ((dict ω * A * dict η) * Aᴴ) := by simp only [Matrix.mul_assoc]
    _ = Matrix.trace (Aᴴ * (dict ω * A * dict η)) := Matrix.trace_mul_comm _ _
    _ = Matrix.trace ((Aᴴ * dict ω * A) * dict η) := by simp only [Matrix.mul_assoc]

private theorem product_in_dual {K : Set (W 3)} (hmax : K ⊆ maxCone (eball 3)) :
    ∀ x ∈ eball 3, ∀ y ∈ eball 3, prodState x y ∈ dualW K := by
  intro x hx y hy
  rw [mem_dualW]
  intro ω hω
  have heq : ipW ω (prodState x y) = pairVal (hom x) (hom y) ω := by
    unfold ipW prodState pairVal
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [heq]
  exact pairVal_nonneg_of_maxCone (hmax hω) (lor_hom hx) (lor_hom hy)

private theorem scale_in_dual {K : Set (W 3)} (c : ℝ) (hc : 0 ≤ c) {ω : W 3}
    (hω : ω ∈ dualW K) : c • ω ∈ dualW K := by
  rw [mem_dualW] at hω ⊢
  intro η hη
  rw [ipW_smul_right]
  exact mul_nonneg hc (hω η hη)

private theorem swap_pairing (ω η : W 3) : ipW ω η = ipW η ω := by
  simp only [ipW, mul_comm]

private theorem blockAct_smul (U V : TargetMatrix) (c : ℝ) (ω : W 3) :
    blockAct U V (c • ω) = c • blockAct U V ω := by
  apply dict_injective
  simp only [dict_smul, dict_blockAct, Matrix.mul_smul, Matrix.smul_mul]

private theorem blockAct_comp (A B C D : TargetMatrix) (ω : W 3) :
    blockAct A B (blockAct C D ω) = blockAct (A * C) (B * D) ω := by
  apply dict_injective
  simp only [dict_blockAct, ← blockMat_product, Matrix.conjTranspose_mul, Matrix.mul_assoc]

theorem pure_mem_of_products_scaling_rightBlock {K : Set (W 3)}
    (hprod : ∀ x ∈ eball 3, ∀ y ∈ eball 3, prodState x y ∈ K)
    (hscale : ∀ c : ℝ, 0 ≤ c → ∀ ω ∈ K, c • ω ∈ K)
    (hblock : RightBlockInvariant K) (x : Fin 2 × Fin 2 → ℂ) :
    ∃ ω ∈ K, dict ω = Matrix.vecMulVec x (star x) := by
  obtain ⟨U₀, U₁, hU₀, hU₁, x₀, hx₀, c, hc, hreach⟩ := reach_block x
  obtain ⟨y, hy, hrotate⟩ := common_block_product hU₀ x₀
  let V := U₁ * U₀ᴴ
  have hV : IsSU V := by
    have hcU := isSU_conjTranspose hU₀
    exact ⟨mul_mem hU₁.1 hcU.1, by rw [Matrix.det_mul, hU₁.2, hcU.2, one_mul]⟩
  refine ⟨blockAct 1 V (c • prodState x₀ y),
    hblock V hV _ (hscale c hc _ (hprod x₀ hx₀ y hy)), ?_⟩
  have hfact : blockAct 1 V (c • prodState x₀ y) =
      blockAct U₀ U₁ (c • prodState x₀ z3) := by
    rw [← hrotate, ← blockAct_smul, blockAct_comp, one_mul]
    dsimp [V]
    rw [Matrix.mul_assoc, isSU_inner hU₀, mul_one]
  rw [hfact, dict_blockAct, hreach]

theorem rightBlockInvariant_dual {K : Set (W 3)} (hblock : RightBlockInvariant K) :
    RightBlockInvariant (dualW K) := by
  intro U hU ω hω
  rw [mem_dualW] at hω ⊢
  intro η hη
  rw [pairing_rightBlock_adjoint]
  exact hω _ (hblock Uᴴ (isSU_conjTranspose hU) η hη)

theorem Q3_subset_of_products_cone_rightBlock {K : Set (W 3)}
    (hprod : ∀ x ∈ eball 3, ∀ y ∈ eball 3, prodState x y ∈ K)
    (hadd : ∀ ω ∈ K, ∀ η ∈ K, ω + η ∈ K)
    (hscale : ∀ c : ℝ, 0 ≤ c → ∀ ω ∈ K, c • ω ∈ K)
    (hblock : RightBlockInvariant K) : Q3 ⊆ K :=
  Q3_subset_of_pure hadd (pure_mem_of_products_scaling_rightBlock hprod hscale hblock)

theorem subset_Q3_of_maxCone_rightBlock {K : Set (W 3)}
    (hmax : K ⊆ maxCone (eball 3)) (hblock : RightBlockInvariant K) : K ⊆ Q3 := by
  intro η hη
  apply posSemidef_dict_of_pure
  intro x
  obtain ⟨ω, hω, hx⟩ := pure_mem_of_products_scaling_rightBlock
    (product_in_dual hmax)
    (fun c hc _ h => scale_in_dual c hc h) (rightBlockInvariant_dual hblock) x
  exact ⟨ω, hx, by simpa only [swap_pairing] using (mem_dualW.mp hω) η hη⟩

theorem pairCone_eq_Q3_of_rightBlock {K : Set (W 3)}
    (hprod : ∀ x ∈ eball 3, ∀ y ∈ eball 3, prodState x y ∈ K)
    (hadd : ∀ ω ∈ K, ∀ η ∈ K, ω + η ∈ K)
    (hscale : ∀ c : ℝ, 0 ≤ c → ∀ ω ∈ K, c • ω ∈ K)
    (hmax : K ⊆ maxCone (eball 3)) (hblock : RightBlockInvariant K) : K = Q3 :=
  Set.Subset.antisymm (subset_Q3_of_maxCone_rightBlock hmax hblock)
    (Q3_subset_of_products_cone_rightBlock hprod hadd hscale hblock)


abbrev PairMatrix := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ

/-- The conditional target phase has eigenvalues `exp(±iπ/3)`. -/
def phaseZ : TargetMatrix := dphase (Real.cos (Real.pi / 3)) (-Real.sin (Real.pi / 3))


theorem phaseZ_isSU : IsSU phaseZ := by
  apply dphase_isSU
  nlinarith only [Real.cos_sq_add_sin_sq (Real.pi / 3)]


theorem phaseZ_cube : phaseZ ^ 3 = -1 := by
  have hsq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hcube : Real.sqrt 3 ^ 3 = 3 * Real.sqrt 3 := by
    rw [pow_succ, hsq]
  rw [pow_succ, pow_succ, pow_one, phaseZ, Real.cos_pi_div_three, Real.sin_pi_div_three]
  ext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    norm_num [dphase, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_two,
      Complex.mul_re, Complex.mul_im] <;>
    nlinarith only [hsq, hcube]

theorem cycle_lift_cube : cycMat ^ 3 = -1 := by
  rw [pow_succ, pow_succ, pow_one]
  ext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    norm_num [cycMat, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_two,
      Complex.mul_re, Complex.mul_im]

def phaseX : TargetMatrix := cycMat * phaseZ * cycMatᴴ

theorem phase_word_trace : Matrix.trace (phaseZ * phaseX) = (1 / 2 : ℂ) := by
  unfold phaseX phaseZ
  rw [cycMat_conjTranspose, Real.cos_pi_div_three]
  apply Complex.ext <;>
    simp [cycMat, cycMatH, dphase, Matrix.trace, Matrix.diag_apply,
      Fin.sum_univ_two, Complex.mul_re, Complex.mul_im] <;>
    ring

/-- The lifts of the target cycle and the conditional phase. -/
def menu : Set PairMatrix := {tensorOf 1 cycMat, blockMat 1 phaseZ}

def conjugateTable (A : PairMatrix) (ω : W 3) : W 3 := coordOf (A * dict ω * Aᴴ)

private theorem conjugateTable_mul (A B : PairMatrix) (ω : W 3) :
    conjugateTable (A * B) ω = conjugateTable A (conjugateTable B ω) := by
  unfold conjugateTable
  have hB := Matrix.isHermitian_mul_mul_conjTranspose B (dict_isHermitian ω)
  rw [dict_coordOf _ hB, Matrix.conjTranspose_mul]
  simp only [Matrix.mul_assoc]

private theorem cycle_is_conjugation (ω : W 3) :
    conjugateTable (tensorOf 1 cycMat) ω = actT cycEquiv.toLinearMap ω := by
  rw [conjugateTable, ← dict_actT_cyc, coordOf_dict]

private theorem continuous_coordOf : Continuous (coordOf : PairMatrix → W 3) := by
  apply continuous_pi
  intro i
  apply continuous_pi
  intro j
  simp only [coordOf, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]
  fun_prop

private theorem continuous_conjugateTable (A : PairMatrix) : Continuous (conjugateTable A) := by
  have hdict : Continuous (dict : W 3 → PairMatrix) := dictLin.continuous_of_finiteDimensional
  exact continuous_coordOf.comp ((continuous_const.mul hdict).mul continuous_const)

private theorem continuous_conjugator (ω : W 3) : Continuous (fun A => conjugateTable A ω) := by
  have hAdj : Continuous (Matrix.conjTranspose : PairMatrix → PairMatrix) := by
    apply continuous_pi
    intro i
    apply continuous_pi
    intro j
    have hentry : Continuous (fun A : PairMatrix => A j i) :=
      (continuous_apply i).comp (continuous_apply j)
    change Continuous (star ∘ fun A : PairMatrix => A j i)
    exact continuous_star.comp hentry
  exact continuous_coordOf.comp ((continuous_id.mul continuous_const).mul hAdj)

private theorem maxCone_isClosed : IsClosed (maxCone (eball 3)) := by
  have heq : maxCone (eball 3) =
      ⋂ (e : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (_ : IsEffectOn (eball 3) e)
          (_ : IsEffectOn (eball 3) f), {ω | 0 ≤ prodEffVal e f ω} := by
    ext ω
    simp [maxCone]
  rw [heq]
  refine isClosed_iInter fun e => isClosed_iInter fun f =>
    isClosed_iInter fun _ => isClosed_iInter fun _ => isClosed_le continuous_const ?_
  unfold prodEffVal pairVal
  fun_prop

/-- The topological passage from menu-word density to the pair cone.
The density input is the mathematical statement established in the paper argument. -/
theorem closure_eq_Q3_of_menu_density {K : Set (W 3)}
    (hprod : ∀ x ∈ eball 3, ∀ y ∈ eball 3, prodState x y ∈ K)
    (hadd : ∀ ω ∈ K, ∀ η ∈ K, ω + η ∈ K)
    (hscale : ∀ c : ℝ, 0 ≤ c → ∀ ω ∈ K, c • ω ∈ K)
    (hmax : K ⊆ maxCone (eball 3))
    (hcycle : MapsTo (actT cycEquiv.toLinearMap) K K)
    (hphase : MapsTo (blockAct 1 phaseZ) K K)
    (hdense : ∀ U, IsSU U →
      blockMat 1 U ∈ closure (Submonoid.closure menu : Set PairMatrix)) :
    closure K = Q3 := by
  have hwords (A : PairMatrix) (hA : A ∈ Submonoid.closure menu) :
      MapsTo (conjugateTable A) K K := by
    induction hA using Submonoid.closure_induction with
    | mem A hA =>
        simp only [menu, Set.mem_insert_iff, Set.mem_singleton_iff] at hA
        rcases hA with rfl | rfl
        · intro ω hω
          rw [cycle_is_conjugation]
          exact hcycle hω
        · exact hphase
    | one =>
        intro ω hω
        simpa only [conjugateTable, Matrix.one_mul, Matrix.conjTranspose_one,
          Matrix.mul_one, coordOf_dict] using hω
    | mul A B _ _ hA hB =>
        intro ω hω
        rw [conjugateTable_mul]
        exact hA (hB hω)
  have hRight : RightBlockInvariant (closure K) := by
    intro U hU ω hω
    have hClosed : IsClosed ((fun A => conjugateTable A ω) ⁻¹' closure K) :=
      isClosed_closure.preimage (continuous_conjugator ω)
    have hMaps : (Submonoid.closure menu : Set PairMatrix) ⊆
        (fun A => conjugateTable A ω) ⁻¹' closure K := by
      intro A hA
      exact (hwords A hA).closure (continuous_conjugateTable A) hω
    exact closure_minimal hMaps hClosed (hdense U hU)
  refine pairCone_eq_Q3_of_rightBlock (fun x hx y hy => subset_closure (hprod x hx y hy))
    ?_ ?_ (closure_minimal hmax maxCone_isClosed) hRight
  · intro ω hω η hη
    have hMaps : MapsTo (fun p : W 3 × W 3 => p.1 + p.2) (K ×ˢ K) K := by
      rintro ⟨a,b⟩ ⟨ha,hb⟩
      exact hadd a ha b hb
    have hPair : (ω, η) ∈ closure (K ×ˢ K) := by
      rw [closure_prod_eq]
      exact ⟨hω, hη⟩
    exact hMaps.closure (continuous_fst.add continuous_snd) hPair
  · intro c hc ω hω
    have hMaps : MapsTo (fun a : W 3 => c • a) K K := fun _ ha => hscale c hc _ ha
    exact hMaps.closure (continuous_const_smul c) hω

end TwoOperationK2

#print axioms TwoOperationK2.pure_mem_of_products_scaling_rightBlock
#print axioms TwoOperationK2.subset_Q3_of_maxCone_rightBlock
#print axioms TwoOperationK2.pairCone_eq_Q3_of_rightBlock
#print axioms TwoOperationK2.closure_eq_Q3_of_menu_density
#print axioms TwoOperationK2.phase_word_trace
#print axioms TwoOperationK2.phaseZ_cube
#print axioms TwoOperationK2.cycle_lift_cube
