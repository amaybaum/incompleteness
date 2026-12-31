import Mathlib

/-! # Hermitian matrices, products and partial traces

Tools for the model of quantum bits that satisfies the hypotheses of the main theorem. -/

set_option linter.unusedSectionVars false

namespace OIBridge.Cells.Qu
open Matrix Complex
open scoped ComplexOrder Kronecker

/-- Hermitian matrices -/
def H (ι : Type) : Submodule ℝ (Matrix ι ι ℂ) where
  carrier := {x | xᴴ = x}
  add_mem' {x y} hx hy := by
    change (x + y)ᴴ = x + y; rw [conjTranspose_add, show xᴴ = x from hx, show yᴴ = y from hy]
  zero_mem' := conjTranspose_zero
  smul_mem' c x hx := by
    change (c • x)ᴴ = c • x; rw [conjTranspose_smul, show xᴴ = x from hx]; simp

section one
variable {ι κ μ : Type}

theorem herm (x : H ι) : (x : Matrix ι ι ℂ)ᴴ = x := x.2

theorem star_entry {x : Matrix ι ι ℂ} (h : xᴴ = x) (i j) : star (x i j) = x j i := by
  rw [← conjTranspose_apply, h]

variable [Fintype ι] [Fintype κ] [Fintype μ]

/-- the first part when `r` is read on the second -/
def pRm (r : Matrix κ κ ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) : Matrix ι ι ℂ :=
  fun i j => ∑ l, ∑ k, r l k * x (i, k) (j, l)
def pLm (r : Matrix ι ι ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) : Matrix κ κ ℂ :=
  fun k l => ∑ j, ∑ i, r j i * x (i, k) (j, l)

theorem pRm_star (r : Matrix κ κ ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) : (pRm r x)ᴴ = pRm rᴴ xᴴ := by
  ext i j
  simp only [conjTranspose_apply, pRm, star_sum, star_mul']
  exact Finset.sum_comm

theorem pLm_star (r : Matrix ι ι ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) : (pLm r x)ᴴ = pLm rᴴ xᴴ := by
  ext i j
  simp only [conjTranspose_apply, pLm, star_sum, star_mul']
  exact Finset.sum_comm

theorem trace_pRm (e : Matrix ι ι ℂ) (r : Matrix κ κ ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) :
    (e * pRm r x).trace = ((e ⊗ₖ r) * x).trace := by
  simp only [pRm, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fintype.sum_prod_type, kroneckerMap_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_comm]
  simp only [mul_assoc]

theorem trace_pLm (e : Matrix ι ι ℂ) (r : Matrix κ κ ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) :
    (r * pLm e x).trace = ((e ⊗ₖ r) * x).trace := by
  simp only [pLm, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fintype.sum_prod_type, kroneckerMap_apply, Finset.mul_sum]
  have h1 : ∀ k : κ, (∑ l, ∑ j, ∑ i, r k l * (e j i * x (i, l) (j, k))) = ∑ j, ∑ i, ∑ l, e j i * r k l * x (i, l) (j, k) := fun k => by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun l _ => by ring
  rw [Finset.sum_congr rfl fun k _ => h1 k, Finset.sum_comm]

theorem pRm_kr (r : Matrix κ κ ℂ) (x : Matrix ι ι ℂ) (y : Matrix κ κ ℂ) : pRm r (x ⊗ₖ y) = (r * y).trace • x := by
  ext i j
  simp only [pRm, Matrix.trace, Matrix.diag, Matrix.mul_apply, kroneckerMap_apply, Matrix.smul_apply, smul_eq_mul, Finset.sum_mul]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem pLm_kr (r : Matrix ι ι ℂ) (x : Matrix ι ι ℂ) (y : Matrix κ κ ℂ) : pLm r (x ⊗ₖ y) = (r * x).trace • y := by
  ext i j
  simp only [pLm, Matrix.trace, Matrix.diag, Matrix.mul_apply, kroneckerMap_apply, Matrix.smul_apply, smul_eq_mul, Finset.sum_mul]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

variable [DecidableEq ι] [DecidableEq κ] [DecidableEq μ]

theorem pRm_add (r) (x y : Matrix (ι × κ) (ι × κ) ℂ) : pRm r (x + y) = pRm r x + pRm r y := by
  ext; simp [pRm, mul_add, Finset.sum_add_distrib]
theorem pRm_smul (r) (c : ℝ) (x : Matrix (ι × κ) (ι × κ) ℂ) : pRm r (c • x) = c • pRm r x := by
  ext; simp [pRm, Finset.mul_sum, mul_left_comm]
theorem pLm_add (r) (x y : Matrix (ι × κ) (ι × κ) ℂ) : pLm r (x + y) = pLm r x + pLm r y := by
  ext; simp [pLm, mul_add, Finset.sum_add_distrib]
theorem pLm_smul (r) (c : ℝ) (x : Matrix (ι × κ) (ι × κ) ℂ) : pLm r (c • x) = c • pLm r x := by
  ext; simp [pLm, Finset.mul_sum, mul_left_comm]

theorem eq_of_trace {a b : Matrix ι ι ℂ} (h : ∀ e : Matrix ι ι ℂ, (e * a).trace = (e * b).trace) : a = b := by
  ext i j
  have := h (Matrix.single j i 1)
  rwa [trace_single_mul, trace_single_mul, one_smul, one_smul] at this

open scoped MatrixOrder Matrix.Norms.L2Operator in
theorem factor {a : Matrix ι ι ℂ} (ha : a.PosSemidef) : ∃ B : Matrix ι ι ℂ, a = Bᴴ * B :=
  CStarAlgebra.nonneg_iff_eq_star_mul_self.1 ha.nonneg

/-- a law of the first part passes through a reading of the second -/
theorem pRm_conj (r : Matrix κ κ ℂ) (U : Matrix ι ι ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) :
    pRm r ((U ⊗ₖ (1 : Matrix κ κ ℂ)) * x * (U ⊗ₖ (1 : Matrix κ κ ℂ))ᴴ) = U * pRm r x * Uᴴ := by
  refine eq_of_trace fun e => ?_
  rw [trace_pRm, conjTranspose_kronecker, conjTranspose_one]
  have h1 : (e * (U * pRm r x * Uᴴ)).trace = ((Uᴴ * e * U) * pRm r x).trace := by
    rw [← mul_assoc, trace_mul_comm]; simp only [mul_assoc]
  have h2 : ((e ⊗ₖ r) * (U ⊗ₖ (1 : Matrix κ κ ℂ) * x * Uᴴ ⊗ₖ (1 : Matrix κ κ ℂ))).trace =
      ((Uᴴ ⊗ₖ (1 : Matrix κ κ ℂ) * (e ⊗ₖ r) * U ⊗ₖ (1 : Matrix κ κ ℂ)) * x).trace := by
    rw [← mul_assoc, trace_mul_comm]; simp only [mul_assoc]
  rw [h1, h2, trace_pRm, ← mul_kronecker_mul, ← mul_kronecker_mul, one_mul, mul_one]

theorem trace_nonneg {a b : Matrix ι ι ℂ} (ha : a.PosSemidef) (hb : b.PosSemidef) : 0 ≤ (a * b).trace := by
  obtain ⟨B, rfl⟩ := factor ha
  rw [mul_assoc, trace_mul_comm]
  exact (hb.mul_mul_conjTranspose_same B).trace_nonneg

theorem pRm_psd {r : Matrix κ κ ℂ} (hr : r.PosSemidef) {x : Matrix (ι × κ) (ι × κ) ℂ} (hx : x.PosSemidef) :
    (pRm r x).PosSemidef := by
  refine .of_dotProduct_mulVec_nonneg ?_ fun v => ?_
  · exact (pRm_star r x).trans (by rw [hr.1, hx.1])
  · have : star v ⬝ᵥ (pRm r x *ᵥ v) = ((vecMulVec v (star v) ⊗ₖ r) * x).trace := by
      rw [← trace_pRm, trace_mul_comm, mul_vecMulVec, trace_vecMulVec, dotProduct_comm]
    rw [this]
    exact trace_nonneg ((posSemidef_vecMulVec_self_star v).kronecker hr) hx

theorem pLm_psd {r : Matrix ι ι ℂ} (hr : r.PosSemidef) {x : Matrix (ι × κ) (ι × κ) ℂ} (hx : x.PosSemidef) :
    (pLm r x).PosSemidef := by
  refine .of_dotProduct_mulVec_nonneg ?_ fun v => ?_
  · exact (pLm_star r x).trans (by rw [hr.1, hx.1])
  · have : star v ⬝ᵥ (pLm r x *ᵥ v) = ((r ⊗ₖ vecMulVec v (star v)) * x).trace := by
      rw [← trace_pLm, trace_mul_comm, mul_vecMulVec, trace_vecMulVec, dotProduct_comm]
    rw [this]
    exact trace_nonneg (hr.kronecker (posSemidef_vecMulVec_self_star v)) hx

theorem mul_zero_of_trace {a b : Matrix ι ι ℂ} (ha : a.PosSemidef) (hb : b.PosSemidef) (h : (a * b).trace = 0) : a * b = 0 := by
  obtain ⟨A, rfl⟩ := factor ha
  obtain ⟨B, rfl⟩ := factor hb
  have h1 : ((A * Bᴴ) * (A * Bᴴ)ᴴ).trace = 0 := by
    rw [← h, conjTranspose_mul, conjTranspose_conjTranspose, mul_assoc Aᴴ, trace_mul_comm Aᴴ]
    simp only [mul_assoc]
  have h2 : A * Bᴴ = 0 := Matrix.trace_mul_conjTranspose_self_eq_zero_iff.1 h1
  rw [mul_assoc, ← mul_assoc A, h2]; simp

/-! ## The body of density matrices -/

/-- density matrices -/
def D (ι : Type) [Fintype ι] : Set (H ι) := {x | (x : Matrix ι ι ℂ).PosSemidef ∧ (x : Matrix ι ι ℂ).trace = 1}

noncomputable instance : NormedAddCommGroup (H ι) :=
  letI := Matrix.normedAddCommGroup (m := ι) (n := ι) (α := ℂ); Submodule.normedAddCommGroup (H ι)
noncomputable instance : NormedSpace ℝ (H ι) :=
  letI := Matrix.normedAddCommGroup (m := ι) (n := ι) (α := ℂ)
  letI := Matrix.normedSpace (R := ℝ) (m := ι) (n := ι) (α := ℂ); Submodule.normedSpace (H ι)
instance : FiniteDimensional ℝ (H ι) := FiniteDimensional.finiteDimensional_submodule (H ι)

theorem norm_le_one {x : H ι} (h : ∀ i j, ‖(x : Matrix ι ι ℂ) i j‖ ≤ 1) : ‖x‖ ≤ 1 :=
  letI := Matrix.normedAddCommGroup (m := ι) (n := ι) (α := ℂ); (Matrix.norm_le_iff zero_le_one).2 h

theorem cont_entry (i j : ι) : Continuous fun x : H ι => (x : Matrix ι ι ℂ) i j := by
  let f : H ι →ₗ[ℝ] ℂ := { toFun := fun x => (x : Matrix ι ι ℂ) i j, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  exact f.continuous_of_finiteDimensional

theorem D_convex : Convex ℝ (D ι) := by
  rintro x ⟨h1, h2⟩ y ⟨h3, h4⟩ a b ha hb hab
  refine ⟨(h1.smul ha).add (h3.smul hb), ?_⟩
  change (a • (x : Matrix ι ι ℂ) + b • (y : Matrix ι ι ℂ)).trace = 1
  rw [trace_add, trace_smul, trace_smul, h2, h4, ← add_smul, hab, one_smul]

theorem D_compact : IsCompact (D ι) := by
  have : ProperSpace (H ι) := FiniteDimensional.proper ℝ _
  refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
  · have : D ι = (⋂ v : ι → ℂ, {x : H ι | 0 ≤ star v ⬝ᵥ ((x : Matrix ι ι ℂ) *ᵥ v)}) ∩ {x : H ι | (x : Matrix ι ι ℂ).trace = 1} := by
      ext x
      simp only [D, Set.mem_ofPred_eq, Set.mem_inter_iff, Set.mem_iInter]
      exact and_congr_left fun _ => ⟨fun h v => h.dotProduct_mulVec_nonneg v, fun h => .of_dotProduct_mulVec_nonneg (herm x) h⟩
    rw [this]
    refine (isClosed_iInter fun v => ?_).inter ?_
    · refine isClosed_le continuous_const ?_
      simp only [dotProduct, mulVec]
      exact continuous_finsetSum _ fun i _ => continuous_const.mul (continuous_finsetSum _ fun j _ => (cont_entry i j).mul continuous_const)
    · refine isClosed_eq ?_ continuous_const
      simp only [Matrix.trace, Matrix.diag]
      exact continuous_finsetSum _ fun i _ => cont_entry i i
  · refine (Metric.isBounded_closedBall (x := (0 : H ι)) (r := 1)).subset ?_
    rintro x ⟨h1, h2⟩
    rw [mem_closedBall_zero_iff]
    refine norm_le_one fun i j => ?_
    obtain ⟨B, hB⟩ := factor h1
    have hd : ∀ i, (x : Matrix ι ι ℂ) i i = ((∑ m, ‖B m i‖ ^ 2 : ℝ) : ℂ) := fun i => by
      rw [hB, Matrix.mul_apply]; push_cast
      exact Finset.sum_congr rfl fun m _ => by rw [conjTranspose_apply, mul_comm]; exact Complex.mul_conj' _
    have hs : ∑ i, ∑ m, ‖B m i‖ ^ 2 = 1 := by
      have : ((∑ i, ∑ m, ‖B m i‖ ^ 2 : ℝ) : ℂ) = ((1 : ℝ) : ℂ) := by
        rw [Complex.ofReal_sum, ofReal_one, ← h2, Matrix.trace]
        exact Finset.sum_congr rfl fun i _ => (hd i).symm
      exact Complex.ofReal_injective this
    have h1i : ∀ i, ∑ m, ‖B m i‖ ^ 2 ≤ 1 := fun i => by
      rw [← hs]; exact Finset.single_le_sum (f := fun i => ∑ m, ‖B m i‖ ^ 2) (fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _) (Finset.mem_univ i)
    rw [hB, Matrix.mul_apply]
    calc ‖∑ m, Bᴴ i m * B m j‖ ≤ ∑ m, ‖Bᴴ i m * B m j‖ := norm_sum_le _ _
      _ ≤ ∑ m, (‖B m i‖ ^ 2 + ‖B m j‖ ^ 2) / 2 := Finset.sum_le_sum fun m _ => by
        rw [norm_mul, conjTranspose_apply, norm_star]; nlinarith [sq_nonneg (‖B m i‖ - ‖B m j‖)]
      _ = ((∑ m, ‖B m i‖ ^ 2) + ∑ m, ‖B m j‖ ^ 2) / 2 := by rw [← Finset.sum_div, Finset.sum_add_distrib]
      _ ≤ 1 := by linarith [h1i i, h1i j]

/-- the pure state of a vector -/
def pj (v : ι → ℂ) : H ι := ⟨vecMulVec v (star v), by
  change (_)ᴴ = _; ext a b; simp [vecMulVec_apply, conjTranspose_apply, mul_comm]⟩

theorem pj_mem {v : ι → ℂ} (h : star v ⬝ᵥ v = 1) : pj v ∈ D ι :=
  ⟨posSemidef_vecMulVec_self_star v, by change (vecMulVec v (star v)).trace = 1; rw [trace_vecMulVec, dotProduct_comm]; exact h⟩

/-- a pure state is also an exact question -/
theorem pj_le {v : ι → ℂ} (h : star v ⬝ᵥ v = 1) : (1 - (pj v : Matrix ι ι ℂ)).PosSemidef := by
  have hs : (1 - (pj v : Matrix ι ι ℂ))ᴴ = 1 - (pj v : Matrix ι ι ℂ) := by rw [conjTranspose_sub, conjTranspose_one, herm]
  have h2 : (pj v : Matrix ι ι ℂ) * pj v = pj v := by
    change vecMulVec v (star v) * vecMulVec v (star v) = vecMulVec v (star v)
    rw [vecMulVec_mul_vecMulVec, h, one_smul]
  have : 1 - (pj v : Matrix ι ι ℂ) = (1 - (pj v : Matrix ι ι ℂ))ᴴ * (1 - (pj v : Matrix ι ι ℂ)) := by
    rw [hs, mul_sub, sub_mul, sub_mul, h2]; simp
  rw [this]; exact posSemidef_conjTranspose_mul_self _

/-- every Hermitian matrix is a real combination of pure states -/
theorem spectral (x : H ι) : ∃ (c : ι → ℝ) (v : ι → ι → ℂ), (∀ i, star (v i) ⬝ᵥ v i = 1) ∧ x = ∑ i, c i • pj (v i) := by
  have hH : (x : Matrix ι ι ℂ).IsHermitian := herm x
  refine ⟨hH.eigenvalues, fun i => (hH.eigenvectorUnitary : Matrix ι ι ℂ) *ᵥ Pi.single i 1, fun i => ?_, ?_⟩
  · have hU : (hH.eigenvectorUnitary : Matrix ι ι ℂ)ᴴ * hH.eigenvectorUnitary = 1 := Unitary.coe_star_mul_self hH.eigenvectorUnitary
    rw [star_mulVec, dotProduct_mulVec, vecMul_vecMul, hU, vecMul_one]; simp
  · refine Subtype.ext ?_
    rw [AddSubmonoidClass.coe_finsetSum]
    conv_lhs => rw [hH.spectral_theorem, Unitary.conjStarAlgAut_apply]
    ext a b
    simp only [Matrix.sum_apply, Matrix.mul_apply, diagonal_apply, Function.comp, mul_ite, mul_zero, Finset.sum_ite_eq',
      Finset.mem_univ, if_true]
    refine Finset.sum_congr rfl fun i _ => ?_
    change _ = hH.eigenvalues i • (vecMulVec ((hH.eigenvectorUnitary : Matrix ι ι ℂ) *ᵥ Pi.single i 1)
      (star ((hH.eigenvectorUnitary : Matrix ι ι ℂ) *ᵥ Pi.single i 1)) a b)
    simp [vecMulVec_apply]; ring

theorem D_span : Submodule.span ℝ (D ι) = ⊤ := by
  refine eq_top_iff.2 fun x _ => ?_
  obtain ⟨c, v, h, e⟩ := spectral x
  rw [e]; exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span (pj_mem (h i)))

theorem D_nonempty [Nonempty ι] : (D ι).Nonempty := by
  obtain ⟨a⟩ := ‹Nonempty ι›; exact ⟨_, pj_mem (v := Pi.single a 1) (by simp)⟩

theorem scale [Nonempty ι] {y : H ι} (hy : (y : Matrix ι ι ℂ).PosSemidef) : ∃ p : ℝ, 0 ≤ p ∧ ∃ z ∈ D ι, y = p • z := by
  have h0 := hy.trace_nonneg
  obtain ⟨p, hp, e⟩ : ∃ p : ℝ, 0 ≤ p ∧ (y : Matrix ι ι ℂ).trace = p :=
    ⟨_, (Complex.nonneg_iff.1 h0).1, by apply Complex.ext <;> simp [← (Complex.nonneg_iff.1 h0).2]⟩
  by_cases h : p = 0
  · obtain ⟨z, hz⟩ := D_nonempty (ι := ι)
    refine ⟨0, le_rfl, z, hz, Subtype.ext ?_⟩
    rw [h] at e; simpa using hy.trace_eq_zero_iff.1 (by simpa using e)
  · refine ⟨p, hp, p⁻¹ • y, ⟨hy.smul (inv_nonneg.2 hp), ?_⟩, by rw [smul_smul, mul_inv_cancel₀ h, one_smul]⟩
    change (p⁻¹ • (y : Matrix ι ι ℂ)).trace = 1
    rw [trace_smul, e, Complex.real_smul]; rw [← ofReal_mul, inv_mul_cancel₀ h, ofReal_one]

end one
end OIBridge.Cells.Qu
