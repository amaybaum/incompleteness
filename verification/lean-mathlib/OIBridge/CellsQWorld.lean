import OIBridge.CellsQu
import OIBridge.CellsBasic

/-! # Quantum bits as a world of the frame -/

set_option linter.unusedSectionVars false

namespace OIBridge.Cells.Qu
open Matrix Complex
open scoped ComplexOrder Kronecker

section maps
variable {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] [DecidableEq ι] [DecidableEq κ] [DecidableEq μ]

/-- the total -/
noncomputable def tr : H ι →ₗ[ℝ] ℝ where
  toFun x := (x : Matrix ι ι ℂ).trace.re
  map_add' x y := by change (((x : Matrix ι ι ℂ) + y).trace).re = _; simp
  map_smul' c x := by change ((c • (x : Matrix ι ι ℂ)).trace).re = _; simp

/-- `tr (e x)` -/
noncomputable def pair (e : Matrix ι ι ℂ) : H ι →ₗ[ℝ] ℝ where
  toFun x := (e * x).trace.re
  map_add' x y := by change (e * ((x : Matrix ι ι ℂ) + y)).trace.re = _; simp [mul_add]
  map_smul' c x := by change (e * (c • (x : Matrix ι ι ℂ))).trace.re = _; simp

theorem pair_apply (e : Matrix ι ι ℂ) (x : H ι) : pair e x = (e * x).trace.re := rfl

/-- independent parts -/
noncomputable def kr : H ι →ₗ[ℝ] H κ →ₗ[ℝ] H (ι × κ) := LinearMap.mk₂ ℝ
  (fun x y => ⟨(x : Matrix ι ι ℂ) ⊗ₖ (y : Matrix κ κ ℂ), by
    change (_ ⊗ₖ _)ᴴ = _; rw [conjTranspose_kronecker, herm, herm]⟩)
  (fun x x' y => Subtype.ext (add_kronecker _ _ _)) (fun c x y => Subtype.ext (smul_kronecker _ _ _))
  (fun x y y' => Subtype.ext (kronecker_add _ _ _)) (fun c x y => Subtype.ext (kronecker_smul _ _ _))

theorem kr_coe (x : H ι) (y : H κ) : (kr x y : Matrix (ι × κ) (ι × κ) ℂ) = (x : Matrix ι ι ℂ) ⊗ₖ (y : Matrix κ κ ℂ) := rfl

theorem pRm_mem (r : H κ) (x : H (ι × κ)) : (pRm (r : Matrix κ κ ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ))ᴴ = pRm (r : Matrix κ κ ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) := by
  rw [pRm_star, herm, herm]
theorem pLm_mem (r : H ι) (x : H (ι × κ)) : (pLm (r : Matrix ι ι ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ))ᴴ = pLm (r : Matrix ι ι ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) := by
  rw [pLm_star, herm, herm]

def pR (r : H κ) : H (ι × κ) →ₗ[ℝ] H ι where
  toFun x := ⟨pRm (r : Matrix κ κ ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ), pRm_mem r x⟩
  map_add' x y := Subtype.ext (pRm_add (r : Matrix κ κ ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) y)
  map_smul' c x := Subtype.ext (pRm_smul (r : Matrix κ κ ℂ) c (x : Matrix (ι × κ) (ι × κ) ℂ))

def pL (r : H ι) : H (ι × κ) →ₗ[ℝ] H κ where
  toFun x := ⟨pLm (r : Matrix ι ι ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ), pLm_mem r x⟩
  map_add' x y := Subtype.ext (pLm_add (r : Matrix ι ι ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) y)
  map_smul' c x := Subtype.ext (pLm_smul (r : Matrix ι ι ℂ) c (x : Matrix (ι × κ) (ι × κ) ℂ))

theorem pR_coe (r : H κ) (x : H (ι × κ)) : (pR r x : Matrix ι ι ℂ) = pRm (r : Matrix κ κ ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) := rfl
theorem pL_coe (r : H ι) (x : H (ι × κ)) : (pL r x : Matrix κ κ ℂ) = pLm (r : Matrix ι ι ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) := rfl

/-- labels renamed -/
def ren (e : ι ≃ κ) : H ι ≃ₗ[ℝ] H κ where
  toFun x := ⟨(x : Matrix ι ι ℂ).submatrix e.symm e.symm, by change (_)ᴴ = _; rw [conjTranspose_submatrix, herm]⟩
  invFun x := ⟨(x : Matrix κ κ ℂ).submatrix e e, by change (_)ᴴ = _; rw [conjTranspose_submatrix, herm]⟩
  map_add' x y := rfl
  map_smul' c x := rfl
  left_inv x := Subtype.ext (by ext; simp)
  right_inv x := Subtype.ext (by ext; simp)

theorem ren_apply (e : ι ≃ κ) (x : H ι) (a b) : (ren e x : Matrix κ κ ℂ) a b = (x : Matrix ι ι ℂ) (e.symm a) (e.symm b) := rfl

theorem ren_mem (e : ι ≃ κ) (x : H ι) : ren e x ∈ D κ ↔ x ∈ D ι := by
  refine and_congr (Matrix.posSemidef_submatrix_equiv e.symm) ?_
  change ((x : Matrix ι ι ℂ).submatrix e.symm e.symm).trace = 1 ↔ _
  rw [show ((x : Matrix ι ι ℂ).submatrix e.symm e.symm).trace = (x : Matrix ι ι ℂ).trace from Equiv.sum_comp e.symm fun i => (x : Matrix ι ι ℂ) i i]

/-- a unitary law -/
def cj (U : Matrix ι ι ℂ) (h : Uᴴ * U = 1) : H ι ≃ₗ[ℝ] H ι where
  toFun x := ⟨U * x * Uᴴ, by change (_)ᴴ = _; simp only [conjTranspose_mul, conjTranspose_conjTranspose, herm, mul_assoc]⟩
  invFun x := ⟨Uᴴ * x * U, by change (_)ᴴ = _; simp only [conjTranspose_mul, conjTranspose_conjTranspose, herm, mul_assoc]⟩
  map_add' x y := Subtype.ext (by change U * ((x : Matrix ι ι ℂ) + y) * Uᴴ = _; rw [mul_add, add_mul]; rfl)
  map_smul' c x := Subtype.ext (by change U * (c • (x : Matrix ι ι ℂ)) * Uᴴ = _; rw [Matrix.mul_smul, Matrix.smul_mul]; rfl)
  left_inv x := Subtype.ext (by
    change Uᴴ * (U * x * Uᴴ) * U = x
    rw [show Uᴴ * (U * (x : Matrix ι ι ℂ) * Uᴴ) * U = (Uᴴ * U) * x * (Uᴴ * U) by simp only [mul_assoc], h, one_mul, mul_one])
  right_inv x := Subtype.ext (by
    have h' : U * Uᴴ = 1 := mul_eq_one_comm.1 h
    change U * (Uᴴ * x * U) * Uᴴ = x
    rw [show U * (Uᴴ * (x : Matrix ι ι ℂ) * U) * Uᴴ = (U * Uᴴ) * x * (U * Uᴴ) by simp only [mul_assoc], h', one_mul, mul_one])

theorem cj_coe (U : Matrix ι ι ℂ) (h) (x : H ι) : (cj U h x : Matrix ι ι ℂ) = U * x * Uᴴ := rfl

theorem cj_mem (U : Matrix ι ι ℂ) (h) (x : H ι) : cj U h x ∈ D ι ↔ x ∈ D ι := by
  have a : ∀ (V : Matrix ι ι ℂ) (h : Vᴴ * V = 1) (y : H ι), y ∈ D ι → cj V h y ∈ D ι := fun V h y hy =>
    ⟨hy.1.mul_mul_conjTranspose_same V, by
      change (V * y * Vᴴ).trace = 1; rw [trace_mul_comm, ← mul_assoc, h, one_mul]; exact hy.2⟩
  refine ⟨fun hx => ?_, a U h x⟩
  have h' : Uᴴᴴ * Uᴴ = 1 := by rw [conjTranspose_conjTranspose]; exact mul_eq_one_comm.1 h
  have := a Uᴴ h' _ hx
  convert this using 1
  refine Subtype.ext ?_
  change _ = Uᴴ * (U * x * Uᴴ) * Uᴴᴴ
  rw [conjTranspose_conjTranspose, show Uᴴ * (U * (x : Matrix ι ι ℂ) * Uᴴ) * U = (Uᴴ * U) * x * (Uᴴ * U) by simp only [mul_assoc], h, one_mul, mul_one]

theorem pRm_sub (r s : Matrix κ κ ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) : pRm (r - s) x = pRm r x - pRm s x := by
  ext; simp [pRm, sub_mul, Finset.sum_sub_distrib]
theorem pLm_sub (r s : Matrix ι ι ℂ) (x : Matrix (ι × κ) (ι × κ) ℂ) : pLm (r - s) x = pLm r x - pLm s x := by
  ext; simp [pLm, sub_mul, Finset.sum_sub_distrib]

theorem trace_pRm_one (x : Matrix (ι × κ) (ι × κ) ℂ) : (pRm (1 : Matrix κ κ ℂ) x).trace = x.trace := by
  have := trace_pRm (1 : Matrix ι ι ℂ) (1 : Matrix κ κ ℂ) x
  rwa [one_mul, one_kronecker_one, one_mul] at this
theorem trace_pLm_one (x : Matrix (ι × κ) (ι × κ) ℂ) : (pLm (1 : Matrix ι ι ℂ) x).trace = x.trace := by
  have := trace_pLm (1 : Matrix ι ι ℂ) (1 : Matrix κ κ ℂ) x
  rwa [one_mul, one_kronecker_one, one_mul] at this

/-- a trace of two Hermitian matrices is real -/
theorem real_trace (e x : H ι) : ((e : Matrix ι ι ℂ) * (x : Matrix ι ι ℂ)).trace = ((pair (e : Matrix ι ι ℂ) x : ℝ) : ℂ) := by
  refine (Complex.conj_eq_iff_re.1 ?_).symm
  have h := Matrix.trace_conjTranspose ((e : Matrix ι ι ℂ) * (x : Matrix ι ι ℂ))
  rw [conjTranspose_mul, herm, herm, trace_mul_comm] at h
  exact h.symm

theorem sum4 {α β γ δ : Type} [Fintype α] [Fintype β] [Fintype γ] [Fintype δ] (F : α → β → γ → δ → ℂ) :
    ∑ a, ∑ b, ∑ c, ∑ d, F a b c d = ∑ c, ∑ d, ∑ a, ∑ b, F a b c d := by
  have h : ∀ G : α → β → ℂ, ∑ a, ∑ b, G a b = ∑ p : α × β, G p.1 p.2 := fun G => (Fintype.sum_prod_type' G).symm
  rw [h, Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun d _ => (h fun a b => F a b c d).symm
end maps

/-! ## Systems -/

/-- a cell, or two systems together -/
inductive Tr | c | n (a b : Tr)

/-- labels, with what is needed to sum over them -/
structure Lab where
  T : Type
  f : Fintype T
  d : DecidableEq T
  e : Nonempty T

def lab : Tr → Lab
  | .c => ⟨Fin 2, inferInstance, inferInstance, inferInstance⟩
  | .n a b => letI := (lab a).f; letI := (lab b).f; letI := (lab a).d; letI := (lab b).d
    haveI := (lab a).e; haveI := (lab b).e
    ⟨(lab a).T × (lab b).T, inferInstance, inferInstance, inferInstance⟩

abbrev I (s : Tr) : Type := (lab s).T
instance (s) : Fintype (I s) := (lab s).f
instance (s) : DecidableEq (I s) := (lab s).d
instance (s) : Nonempty (I s) := (lab s).e

/-- a reading: a matrix between `0` and `1` -/
def Rd (ι : Type) [Fintype ι] [DecidableEq ι] := {r : H ι // (r : Matrix ι ι ℂ).PosSemidef ∧ (1 - (r : Matrix ι ι ℂ)).PosSemidef}

section rd
variable {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
def Rd.m (r : Rd ι) : Matrix ι ι ℂ := r.1
def rdOne : Rd ι := ⟨⟨1, conjTranspose_one⟩, PosSemidef.one, by change (1 - (1 : Matrix ι ι ℂ)).PosSemidef; rw [sub_self]; exact .zero⟩
def rdNot (r : Rd ι) : Rd ι := ⟨⟨1 - r.m, by change (_)ᴴ = _; rw [conjTranspose_sub, conjTranspose_one]; congr 1; exact herm _⟩, r.2.2, by
  change (1 - (1 - r.m)).PosSemidef; rw [sub_sub_cancel]; exact r.2.1⟩
noncomputable def rdAnd (e : Rd ι) (r : Rd κ) : Rd (ι × κ) := ⟨kr e.1 r.1, e.2.1.kronecker r.2.1, by
  have : (1 - (e.m ⊗ₖ r.m)) = (1 - e.m) ⊗ₖ (1 : Matrix κ κ ℂ) + e.m ⊗ₖ (1 - r.m) := by
    ext ⟨a, b⟩ ⟨c, d⟩
    simp only [Matrix.sub_apply, Matrix.add_apply, kroneckerMap_apply, Matrix.one_apply, Prod.mk.injEq]
    split_ifs <;> simp_all <;> ring
  change (1 - (e.m ⊗ₖ r.m)).PosSemidef
  rw [this]; exact (e.2.2.kronecker .one).add (e.2.1.kronecker r.2.2)⟩
end rd

/-! ## The world of quantum bits -/

section fields
variable {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] [DecidableEq ι] [DecidableEq κ] [DecidableEq μ]

theorem pair_nonneg {e x : H ι} (he : (e : Matrix ι ι ℂ).PosSemidef) (hx : (x : Matrix ι ι ℂ).PosSemidef) :
    0 ≤ pair (e : Matrix ι ι ℂ) x := (Complex.nonneg_iff.1 (trace_nonneg he hx)).1

theorem pair_one (x : H ι) : pair (1 : Matrix ι ι ℂ) x = tr x := by simp [pair, tr]

theorem pair_sub (a b : Matrix ι ι ℂ) (x : H ι) : pair (a - b) x = pair a x - pair b x := by simp [pair, sub_mul]

theorem pR_kr (r : H κ) (x : H ι) (y : H κ) : pR r (kr x y) = pair (r : Matrix κ κ ℂ) y • x := by
  refine Subtype.ext ((pRm_kr _ _ _).trans ?_)
  rw [real_trace]; exact Complex.coe_smul _ _

theorem pL_kr (r : H ι) (x : H ι) (y : H κ) : pL r (kr x y) = pair (r : Matrix ι ι ℂ) x • y := by
  refine Subtype.ext ((pLm_kr _ _ _).trans ?_)
  rw [real_trace]; exact Complex.coe_smul _ _

theorem pair_pR (e : H ι) (r : H κ) (x : H (ι × κ)) :
    pair (e : Matrix ι ι ℂ) (pR r x) = pair ((e : Matrix ι ι ℂ) ⊗ₖ (r : Matrix κ κ ℂ)) x := by
  rw [pair_apply, pR_coe, trace_pRm]; rfl

theorem pair_pL (e : H ι) (r : H κ) (x : H (ι × κ)) :
    pair (r : Matrix κ κ ℂ) (pL e x) = pair ((e : Matrix ι ι ℂ) ⊗ₖ (r : Matrix κ κ ℂ)) x := by
  rw [pair_apply, pL_coe, trace_pLm]; rfl

/-- `(a b) c` as `(a c) b` -/
def midE (ι κ μ : Type) : (ι × κ) × μ ≃ (ι × μ) × κ where
  toFun p := ((p.1.1, p.2), p.1.2)
  invFun p := ((p.1.1, p.2), p.1.2)
  left_inv _ := rfl
  right_inv _ := rfl

theorem mid_cond (r : H κ) (q : H μ) (z : H ((ι × κ) × μ)) : pR q (pR r (ren (midE ι κ μ) z)) = pR r (pR q z) := by
  refine Subtype.ext ?_
  ext i j
  simp only [pR_coe, pRm, ren_apply, Finset.mul_sum]
  rw [sum4]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
    Finset.sum_congr rfl fun _ _ => mul_left_comm _ _ _

theorem mid_prod (r : H κ) (x : H (ι × κ)) (y : H μ) : pR r (ren (midE ι κ μ) (kr x y)) = kr (pR r x) y := by
  refine Subtype.ext ?_
  ext ⟨i, k⟩ ⟨j, l⟩
  simp only [pR_coe, pRm, ren_apply, kr_coe, kroneckerMap_apply, Finset.sum_mul]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => (mul_assoc _ _ _).symm

theorem mid_marg (z : H ((ι × κ) × μ)) :
    pL ⟨1, conjTranspose_one⟩ z = pL ⟨1, conjTranspose_one⟩ (pR ⟨1, conjTranspose_one⟩ (ren (midE ι κ μ) z)) := by
  refine Subtype.ext ?_
  ext i j
  simp only [pR_coe, pL_coe, pRm, pLm, ren_apply, Fintype.sum_prod_type, Matrix.one_apply, ite_mul, one_mul, zero_mul,
    Prod.mk.injEq, Finset.sum_ite_eq, Finset.mem_univ, if_true, ite_and]
  simp [midE]
end fields

/-- **Quantum bits.** The states of a system are the density matrices, the readings the matrices
between `0` and `1`, and parts are read by partial traces. -/
noncomputable def QW : World where
  Sys := Tr
  cell := .c
  comp := .n
  E s := H (I s)
  normed _ := inferInstance
  space _ := inferInstance
  finite _ := inferInstance
  u _ := tr
  Ω s := D (I s)
  Ω_unit h := by change (_ : ℂ).re = 1; rw [h.2]; rfl
  Ω_nonempty _ := D_nonempty
  Ω_convex _ := D_convex
  Ω_compact _ := D_compact
  Ω_span _ := D_span
  prod {s t} := kr (ι := I s) (κ := I t)
  prod_mem {s t x y} hx hy := ⟨hx.1.kronecker hy.1, by
    change ((x : Matrix (I s) (I s) ℂ) ⊗ₖ (y : Matrix (I t) (I t) ℂ)).trace = 1
    rw [trace_kronecker, hx.2, hy.2, one_mul]⟩
  Read s := Rd (I s)
  val {s} r := pair (ι := I s) r.m
  val_nonneg r _ hx := pair_nonneg r.2.1 hx.1
  one s := rdOne
  val_one s := LinearMap.ext fun x => pair_one x
  compl := rdNot
  val_compl r := LinearMap.ext fun x => by
    rw [LinearMap.sub_apply, ← pair_one]; exact pair_sub _ _ x
  condR {s t} r := pR (ι := I s) (κ := I t) r.1
  condL {s t} r := pL (ι := I s) (κ := I t) r.1
  condR_mem {s t} r x hx := scale (ι := I s) (pRm_psd r.2.1 hx.1)
  condL_mem {s t} r x hx := scale (ι := I t) (pLm_psd r.2.1 hx.1)
  condR_one_mem {s t x} hx := ⟨pRm_psd .one hx.1, (trace_pRm_one (ι := I s) (κ := I t) _).trans hx.2⟩
  condL_one_mem {s t x} hx := ⟨pLm_psd .one hx.1, (trace_pLm_one (ι := I s) (κ := I t) _).trans hx.2⟩
  condR_compl {s t} r x := Subtype.ext (pRm_sub (ι := I s) (κ := I t) _ _ _)
  condL_compl {s t} r x := Subtype.ext (pLm_sub (ι := I s) (κ := I t) _ _ _)
  condR_prod {s t} r x y := pR_kr (ι := I s) (κ := I t) r.1 x y
  condL_prod {s t} r x y := pL_kr (ι := I s) (κ := I t) r.1 x y
  joint {s t} e r := rdAnd (ι := I s) (κ := I t) e r
  val_joint {s t} e r x := (pair_pR (ι := I s) (κ := I t) e.1 r.1 x).symm
  val_joint' {s t} e r x := (pair_pL (ι := I s) (κ := I t) e.1 r.1 x).trans (pair_pR (ι := I s) (κ := I t) e.1 r.1 x).symm
  mid {s t p} := ren (midE (I s) (I t) (I p))
  mid_mem {s t p} z := ren_mem (midE (I s) (I t) (I p)) z
  mid_cond {s t p} r q z := mid_cond (ι := I s) (κ := I t) (μ := I p) r.1 q.1 z
  mid_prod {s t p} r x y := mid_prod (ι := I s) (κ := I t) (μ := I p) r.1 x y
  mid_marg {s t p} z := mid_marg (ι := I s) (κ := I t) (μ := I p) z

end OIBridge.Cells.Qu
