import OIBridge.CellsQWorld
import OIBridge.CellsThree

/-! # Sharp states of a quantum bit, and readings that fix a state -/

set_option linter.unusedSectionVars false

namespace OIBridge.Cells.Qu
open Matrix Complex
open scoped ComplexOrder Kronecker

abbrev C2 := Matrix (Fin 2) (Fin 2) ℂ

/-- the projectors on a line -/
def Pj (a : C2) : Prop := a * a = a ∧ a.trace = 1

theorem Pj.det {a : C2} (h : Pj a) : a 0 0 * a 1 1 = a 0 1 * a 1 0 := by
  have h1 := congrFun (congrFun h.1 0) 0
  have h2 := h.2
  simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace, Matrix.diag] at h1 h2
  linear_combination a 0 0 * h2 - h1

theorem Pj.not {a : C2} (h : Pj a) : Pj (1 - a) := by
  refine ⟨?_, ?_⟩
  · rw [mul_sub, sub_mul, sub_mul, h.1]; simp
  · rw [trace_sub, h.2]; simp; norm_num

theorem Pj.swap {a : C2} (h : Pj a) (i i' j' j : Fin 2) : a i i' * a j' j = a i j * a j' i' := by
  have := h.det
  fin_cases i <;> fin_cases i' <;> fin_cases j' <;> fin_cases j <;>
    first | (simp; done) | (simp; ring; done) | (simp; linear_combination this) | (simp; linear_combination -this)

theorem Pj.sand {a : C2} (h : Pj a) (x : C2) : a * x * a = (a * x).trace • a := by
  ext i j
  simp only [Matrix.mul_apply, Matrix.trace, Matrix.diag, Matrix.smul_apply, smul_eq_mul, Finset.sum_mul]
  refine Finset.sum_congr rfl fun j' _ => Finset.sum_congr rfl fun i' _ => ?_
  linear_combination x i' j' * h.swap i i' j' j

theorem Pj.sandR {κ : Type} [Fintype κ] [DecidableEq κ] {a : C2} (h : Pj a) (x : Matrix (Fin 2 × κ) (Fin 2 × κ) ℂ) :
    (a ⊗ₖ (1 : Matrix κ κ ℂ)) * x * (a ⊗ₖ (1 : Matrix κ κ ℂ)) = a ⊗ₖ pLm a x := by
  ext ⟨i, k⟩ ⟨j, l⟩
  simp only [Matrix.mul_apply, kroneckerMap_apply, Fintype.sum_prod_type, Matrix.one_apply, mul_ite, mul_one, mul_zero,
    ite_mul, zero_mul, Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, if_true, pLm, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun j' _ => Finset.sum_congr rfl fun i' _ => ?_
  linear_combination x (i', k) (j', l) * h.swap i i' j' j

theorem Pj.psd {a : C2} (h : Pj a) (hs : aᴴ = a) : a.PosSemidef := by
  have := posSemidef_conjTranspose_mul_self a
  rwa [hs, h.1] at this

/-- a certain "yes" fixes the first cell -/
theorem certain {κ : Type} [Fintype κ] [DecidableEq κ] {a : C2} (h : Pj a) (hs : aᴴ = a)
    {x : Matrix (Fin 2 × κ) (Fin 2 × κ) ℂ} (hx : x.PosSemidef) (h1 : ((a ⊗ₖ (1 : Matrix κ κ ℂ)) * x).trace = x.trace) :
    x = a ⊗ₖ pLm a x := by
  have hn : (1 - a)ᴴ = 1 - a := by rw [conjTranspose_sub, conjTranspose_one, hs]
  have e : (1 - a) ⊗ₖ (1 : Matrix κ κ ℂ) = 1 - a ⊗ₖ (1 : Matrix κ κ ℂ) := by
    rw [eq_sub_iff_add_eq, ← add_kronecker, sub_add_cancel, one_kronecker_one]
  have h2 : ((1 - a) ⊗ₖ (1 : Matrix κ κ ℂ)) * x = 0 :=
    mul_zero_of_trace ((h.not.psd hn).kronecker .one) hx (by rw [e, sub_mul, trace_sub, one_mul, h1, sub_self])
  rw [e, sub_mul, one_mul, sub_eq_zero] at h2
  have h3 : x = x * (a ⊗ₖ (1 : Matrix κ κ ℂ)) := by
    have := congrArg conjTranspose h2
    rwa [conjTranspose_mul, hx.1, conjTranspose_kronecker, hs, conjTranspose_one] at this
  rw [← h.sandR, ← h2, ← h3]

theorem certain1 {a : C2} (h : Pj a) (hs : aᴴ = a) {x : C2} (hx : x.PosSemidef) (ht : x.trace = 1) (h1 : (a * x).trace = 1) :
    x = a := by
  have hn : (1 - a)ᴴ = 1 - a := by rw [conjTranspose_sub, conjTranspose_one, hs]
  have h2 : (1 - a) * x = 0 := mul_zero_of_trace (h.not.psd hn) hx (by rw [sub_mul, trace_sub, one_mul, h1, ht, sub_self])
  rw [sub_mul, one_mul, sub_eq_zero] at h2
  have h3 : x = x * a := by
    have := congrArg conjTranspose h2
    rwa [conjTranspose_mul, hx.1, hs] at this
  have h4 := h.sand x
  rwa [← h2, ← h3, ht, one_smul] at h4

theorem ch (a : C2) (ht : a.trace = 1) : a * a = a - a.det • 1 := by
  simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_two] at ht
  rw [Matrix.det_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination a 0 0 * ht
  · linear_combination a 0 1 * ht
  · linear_combination a 1 0 * ht
  · linear_combination a 1 1 * ht

theorem psd_of_det {a : C2} (hs : aᴴ = a) (ht : a.trace = 1) (hd : 0 < a.det.re) : a.PosSemidef := by
  have hH : a.IsHermitian := hs
  rw [hH.posSemidef_iff_eigenvalues_nonneg]
  have h1 := hH.trace_eq_sum_eigenvalues
  have h2 := hH.det_eq_prod_eigenvalues
  rw [ht, Fin.sum_univ_two] at h1
  rw [Fin.prod_univ_two] at h2
  have h1' : 1 = hH.eigenvalues 0 + hH.eigenvalues 1 := by
    have := congrArg Complex.re h1; simpa using this
  rw [h2] at hd
  have h2' : 0 < hH.eigenvalues 0 * hH.eigenvalues 1 := by simpa using hd
  have : ∀ i, 0 ≤ hH.eigenvalues i := by
    intro i
    by_contra hc
    push Not at hc
    fin_cases i
    · have hc : hH.eigenvalues 0 < 0 := hc
      nlinarith
    · have hc : hH.eigenvalues 1 < 0 := hc
      nlinarith
  exact this

theorem det_nonneg {a : C2} (h : a.PosSemidef) : 0 ≤ a.det.re ∧ a.det.im = 0 := by
  have h2 := h.1.det_eq_prod_eigenvalues
  rw [Fin.prod_univ_two] at h2
  rw [h2]
  have := mul_nonneg (h.eigenvalues_nonneg 0) (h.eigenvalues_nonneg 1)
  simpa using this

/-- **The sharp states are the projectors.** -/
theorem sharp_iff (a : H (Fin 2)) : QW.Sharp a ↔ Pj (a : C2) := by
  constructor
  · rintro ⟨hK, hf⟩
    have hK : a ∈ D (Fin 2) := hK
    refine ⟨?_, hK.2⟩
    obtain ⟨d1, d2⟩ := det_nonneg hK.1
    rcases d1.eq_or_lt with h | h
    · have : (a : C2).det = 0 := Complex.ext h.symm d2
      rw [ch _ hK.2, this, zero_smul, sub_zero]
    · exfalso
      have hi : a ∈ intrinsicInterior ℝ (D (Fin 2)) := by
        have haff : ∀ y ∈ affineSpan ℝ (D (Fin 2)), (y : C2).trace = 1 := by
          intro y hy
          refine affineSpan_induction (p := fun y : H (Fin 2) => (y : C2).trace = 1) hy (fun x hx => hx.2) ?_
          · intro c u v w hu hv hw
            change (c • ((u : C2) - (v : C2)) + (w : C2)).trace = 1
            rw [trace_add, trace_smul, trace_sub, hu, hv, hw]; simp
        have hc : Continuous fun y : H (Fin 2) => (y : C2).det.re := by
          simp only [Matrix.det_fin_two]
          exact Complex.continuous_re.comp (((cont_entry 0 0).mul (cont_entry 1 1)).sub ((cont_entry 0 1).mul (cont_entry 1 0)))
        rw [mem_intrinsicInterior]
        refine ⟨⟨a, subset_affineSpan ℝ _ hK⟩, ?_, rfl⟩
        rw [mem_interior]
        refine ⟨{y | 0 < ((y : H (Fin 2)) : C2).det.re}, fun y hy => ?_, isOpen_lt continuous_const (hc.comp continuous_subtype_val), h⟩
        exact ⟨psd_of_det (herm _) (haff _ y.2) hy, haff _ y.2⟩
      have hf : a ∈ intrinsicFrontier ℝ (D (Fin 2)) := hf
      rw [← intrinsicClosure_sdiff_intrinsicInterior] at hf
      exact hf.2 hi
  · intro h
    have hs := herm a
    have hK : a ∈ D (Fin 2) := ⟨h.psd hs, h.2⟩
    have hcm : ((2 : ℝ)⁻¹ • (1 : C2))ᴴ = (2 : ℝ)⁻¹ • 1 := by rw [conjTranspose_smul, conjTranspose_one]; simp
    have hc : (⟨(2 : ℝ)⁻¹ • 1, hcm⟩ : H (Fin 2)) ∈ D (Fin 2) := by
      refine ⟨PosSemidef.one.smul (by norm_num : (0 : ℝ) ≤ 2⁻¹), ?_⟩
      change ((2 : ℝ)⁻¹ • (1 : C2)).trace = 1
      rw [trace_smul]; simp
    refine ⟨hK, mem_frontier_of_stop (K := D (Fin 2)) hK hc fun ε hε hx => ?_⟩
    have hn : (1 - (a : C2))ᴴ = 1 - (a : C2) := by rw [conjTranspose_sub, conjTranspose_one, hs]
    have h1 := (Complex.nonneg_iff.1 (trace_nonneg (h.not.psd hn) hx.1)).1
    have h2 : (1 - (a : C2)) * ((a : C2) + ε • ((a : C2) - (2 : ℝ)⁻¹ • 1)) = -(ε / 2) • (1 - (a : C2)) := by
      have : (1 - (a : C2)) * a = 0 := by rw [sub_mul, one_mul, h.1, sub_self]
      rw [mul_add, this, Matrix.mul_smul, mul_sub, this, Matrix.mul_smul, mul_one]; module
    change 0 ≤ ((1 - (a : C2)) * ((a : C2) + ε • ((a : C2) - (2 : ℝ)⁻¹ • 1))).trace.re at h1
    rw [h2, trace_smul, h.not.2] at h1
    simp at h1; linarith

/-! ## Readings that fix a state -/

section fix
variable {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]

/-- the question of a vector -/
def qv {v : ι → ℂ} (h : star v ⬝ᵥ v = 1) : Rd ι := ⟨pj v, (pj_mem h).1, pj_le h⟩

theorem zero_of_questions {x : H ι} (h : ∀ r : Rd ι, pair r.m x = 0) : x = 0 := by
  obtain ⟨c, v, hv, e⟩ := spectral x
  have h1 : pair (x : Matrix ι ι ℂ) x = 0 := by
    have : pair (x : Matrix ι ι ℂ) x = ∑ i, c i * pair (qv (hv i)).m x := by
      conv_lhs => rw [show (x : Matrix ι ι ℂ) = ∑ i, c i • (pj (v i) : Matrix ι ι ℂ) by
        conv_lhs => rw [e]
        rw [AddSubmonoidClass.coe_finsetSum]; rfl]
      simp only [pair_apply, Finset.sum_mul, Matrix.smul_mul, trace_sum, trace_smul, Complex.re_sum, Complex.real_smul, Complex.re_ofReal_mul]
      rfl
    rw [this]; simp [h]
  have h2 : ((x : Matrix ι ι ℂ) * (x : Matrix ι ι ℂ)ᴴ).trace = 0 := by rw [herm, real_trace, h1]; rfl
  exact Subtype.ext (Matrix.trace_mul_conjTranspose_self_eq_zero_iff.1 h2)

theorem pLm_lin (a b : Matrix ι ι ℂ) (z : ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) : pLm (a + z • b) x = pLm a x + z • pLm b x := by
  ext; simp [pLm, add_mul, Finset.sum_add_distrib, Finset.mul_sum, mul_assoc]

theorem zero_of_parts {x : H (ι × κ)} (h : ∀ r : Rd ι, pL r.1 x = 0) : x = 0 := by
  have h1 : ∀ m : H ι, pLm (m : Matrix ι ι ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) = 0 := by
    intro m
    refine congrArg Subtype.val (zero_of_questions (x := pL m x) fun r => ?_)
    change pair (r.1 : Matrix κ κ ℂ) _ = 0
    rw [pair_pL, ← pair_pR, pair_apply, trace_mul_comm]
    have : pR r.1 x = 0 := zero_of_questions fun e => by
      change pair (e.1 : Matrix ι ι ℂ) _ = 0
      rw [pair_pR, ← pair_pL, h e, map_zero]
    rw [this]; simp
  refine Subtype.ext ?_
  ext ⟨i, k⟩ ⟨j, l⟩
  let m : Matrix ι ι ℂ := Matrix.single j i 1
  have a1 : (((2 : ℝ)⁻¹ • (m + mᴴ))ᴴ) = (2 : ℝ)⁻¹ • (m + mᴴ) := by
    rw [conjTranspose_smul, conjTranspose_add, conjTranspose_conjTranspose, add_comm]; simp
  have a2 : (((2 : ℝ)⁻¹ • (Complex.I • (mᴴ - m)))ᴴ) = (2 : ℝ)⁻¹ • (Complex.I • (mᴴ - m)) := by
    rw [conjTranspose_smul, conjTranspose_smul, conjTranspose_sub, conjTranspose_conjTranspose]
    simp only [star_trivial, RCLike.star_def, conj_I]; module
  have e : m = (2 : ℝ)⁻¹ • (m + mᴴ) + Complex.I • ((2 : ℝ)⁻¹ • (Complex.I • (mᴴ - m))) := by
    rw [smul_comm Complex.I, smul_smul Complex.I Complex.I, I_mul_I]; module
  have h2 : pLm m (x : Matrix (ι × κ) (ι × κ) ℂ) = 0 := by
    rw [e, pLm_lin, h1 ⟨_, a1⟩, h1 ⟨_, a2⟩]; simp
  have h3 := congrFun (congrFun h2 k) l
  simp only [pLm, m, Matrix.single_apply, ite_mul, one_mul, zero_mul, ite_and] at h3
  simpa using h3
end fix

theorem tomoN (a b : Tr) (ha : ∀ x : H (I a), (∀ r : QW.Read a, QW.Local r → QW.val r x = 0) → x = 0)
    (hb : ∀ x : H (I b), (∀ r : QW.Read b, QW.Local r → QW.val r x = 0) → x = 0) (x : H (I a × I b))
    (h : ∀ (e : QW.Read a) (r : QW.Read b), QW.Local e → QW.Local r → QW.val e (pR (ι := I a) (κ := I b) r.1 x) = 0) : x = 0 := by
  refine zero_of_parts (ι := I a) (κ := I b) fun e => hb _ fun r hr => ?_
  refine (QW.val_joint' (s := a) (t := b) e r x).trans ?_
  have : pR (ι := I a) (κ := I b) r.1 x = 0 := ha _ fun e' he' => h e' r he' hr
  exact (congrArg (pair (ι := I a) e.m) this).trans (map_zero _)

/-- readings of the cells fix the state of any system -/
theorem tomo : ∀ (s : Tr) (x : H (I s)), (∀ r : QW.Read s, QW.Local r → QW.val r x = 0) → x = 0
  | .c, _, h => zero_of_questions fun r => h r (.cell (W := QW) r)
  | .n a b, x, h => tomoN a b (tomo a) (tomo b) x fun e r he hr =>
    (QW.val_joint (s := a) (t := b) e r x).symm.trans (h _ (.joint (W := QW) e r he hr))

/-- a state of a cell and a system is fixed by what is found on the cell when the system is read -/
theorem tomoR (R : Tr) {x : H (Fin 2 × I R)} (h : ∀ r : QW.Read R, QW.Local r → pR (κ := I R) r.1 x = 0) : x = 0 :=
  tomoN .c R (tomo .c) (tomo R) x fun e r _ hr => (congrArg (pair (ι := Fin 2) e.m) (h r hr)).trans (map_zero _)

end OIBridge.Cells.Qu
