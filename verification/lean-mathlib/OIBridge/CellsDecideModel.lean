import OIBridge.CellsDecide
import OIBridge.CellsQBits

/-! # Control: quantum bits take undoable decisions about records

The record is the controlled flip of the recorder, the decision the doubly controlled flip. Both only rename
the labels of the matrices. All hypotheses of `Decision` and `Undoable` hold. -/
set_option linter.unusedSimpArgs false
namespace OIBridge.Cells.Qu
open Matrix Complex World
open scoped ComplexOrder Kronecker

abbrev B2 := Fin 2 × Fin 2
abbrev B3 := Fin 2 × (Fin 2 × Fin 2)

def k1 : C2 := !![0, 0; 0, 1]
noncomputable def mi : C2 := !![1 / 2, -1 / 2; -1 / 2, 1 / 2]
theorem k1_star : k1ᴴ = k1 := by ext i j; fin_cases i <;> fin_cases j <;> simp [k1, conjTranspose_apply]
theorem mi_star : miᴴ = mi := by ext i j; fin_cases i <;> fin_cases j <;> simp [mi, conjTranspose_apply]
theorem k1_eq : k1 = 1 - k0 := by ext i j; fin_cases i <;> fin_cases j <;> simp [k1, k0]
theorem mi_eq : mi = 1 - pl := by ext i j; fin_cases i <;> fin_cases j <;> simp [mi, pl] <;> norm_num
theorem k1_pj : Pj k1 := k1_eq ▸ k0_pj.not
theorem mi_pj : Pj mi := mi_eq ▸ pl_pj.not

theorem st_mem {a : C2} (h : Pj a) (hs) : st a hs ∈ D (Fin 2) := ⟨h.psd hs, h.2⟩
/-- the question of a pure state -/
def qs {a : C2} (h : Pj a) (hs : aᴴ = a) : Rd (Fin 2) := ⟨st a hs, h.psd hs, h.not.psd (by
  rw [conjTranspose_sub, conjTranspose_one]; exact congrArg (1 - ·) hs)⟩

theorem p0 (x : H (Fin 2)) : pair k0 x = ((x : C2) 0 0).re := by
  change (k0 * (x : C2)).trace.re = _
  rw [Matrix.trace_fin_two, Matrix.mul_apply, Matrix.mul_apply]
  simp [k0, Fin.sum_univ_two]
theorem only0 {x : H (Fin 2)} (hx : x ∈ D (Fin 2)) (h : pair k0 x = 1) : x = st k0 k0_star :=
  Subtype.ext (certain1 k0_pj k0_star hx.1 hx.2 ((real_trace (st k0 k0_star) x).trans
    ((congrArg (fun t : ℝ => (t : ℂ)) h).trans ofReal_one)))
theorem only1 {x : H (Fin 2)} (hx : x ∈ D (Fin 2)) (h : pair k0 x = 0) : x = st k1 k1_star :=
  Subtype.ext (certain1 k1_pj k1_star hx.1 hx.2 (by
    rw [k1_eq, sub_mul, one_mul, trace_sub, hx.2]
    have := real_trace (st k0 k0_star) x
    rw [show pair ((st k0 k0_star : H (Fin 2)) : C2) x = 0 from h] at this
    change (k0 * (x : C2)).trace = _ at this
    rw [this]; simp))

/-- the controlled flip of the recorder -/
def cf : B2 ≃ B2 where
  toFun p := (p.1, if p.1 = 1 then p.2 + 1 else p.2)
  invFun p := (p.1, if p.1 = 1 then p.2 + 1 else p.2)
  left_inv := by decide
  right_inv := by decide
/-- the doubly controlled flip -/
def ccf : B3 ≃ B3 where
  toFun p := (p.1, (p.2.1, if p.1 = 1 ∧ p.2.1 = 1 then p.2.2 + 1 else p.2.2))
  invFun p := (p.1, (p.2.1, if p.1 = 1 ∧ p.2.1 = 1 then p.2.2 + 1 else p.2.2))
  left_inv := by decide
  right_inv := by decide
theorem cf_symm (i k) : cf.symm (i, k) = (i, if i = 1 then k + 1 else k) := rfl
theorem ccf_symm (i j k) : ccf.symm (i, (j, k)) = (i, (j, if i = 1 ∧ j = 1 then k + 1 else k)) := rfl

theorem ccf_0 (w : H B2) : ren ccf (kr (st k0 k0_star) w) = kr (st k0 k0_star) w := by
  refine Subtype.ext ?_
  ext ⟨i, j, k⟩ ⟨i', j', k'⟩
  rw [ren_apply, ccf_symm, ccf_symm, kr_coe]
  simp only [kroneckerMap_apply, st, k0]
  fin_cases i <;> fin_cases i' <;> simp
theorem ccf_1 (w : H B2) : ren ccf (kr (st k1 k1_star) w) = kr (st k1 k1_star) (ren cf w) := by
  refine Subtype.ext ?_
  ext ⟨i, j, k⟩ ⟨i', j', k'⟩
  rw [ren_apply, ccf_symm, ccf_symm, kr_coe, kr_coe]
  simp only [kroneckerMap_apply, st, k1, ren_apply, cf_symm]
  fin_cases i <;> fin_cases i' <;> simp
theorem ccf_quiet (y w : H (Fin 2)) : ren ccf (kr y (kr (st k0 k0_star) w)) = kr y (kr (st k0 k0_star) w) := by
  refine Subtype.ext ?_
  ext ⟨i, j, k⟩ ⟨i', j', k'⟩
  rw [ren_apply, ccf_symm, ccf_symm, kr_coe, kr_coe]
  simp only [kroneckerMap_apply, st, k0]
  fin_cases j <;> fin_cases j' <;> simp
theorem cf_0 (w : H (Fin 2)) : ren cf (kr (st k0 k0_star) w) = kr (st k0 k0_star) w := by
  refine Subtype.ext ?_
  ext ⟨i, k⟩ ⟨i', k'⟩
  rw [ren_apply, cf_symm, cf_symm, kr_coe]
  simp only [kroneckerMap_apply, st, k0]
  fin_cases i <;> fin_cases i' <;> simp
theorem cf_1 : ren cf (kr (st k1 k1_star) (st k0 k0_star)) = kr (st k1 k1_star) (st k1 k1_star) := by
  refine Subtype.ext ?_
  ext ⟨i, k⟩ ⟨i', k'⟩
  rw [ren_apply, cf_symm, cf_symm, kr_coe, kr_coe]
  simp only [kroneckerMap_apply, st, k0, k1]
  fin_cases i <;> fin_cases i' <;> fin_cases k <;> fin_cases k' <;> simp

theorem cf_keeps (z : H B2) : pair k0 (pR oneH (ren cf z)) = pair k0 (pR oneH z) := by
  rw [p0, p0, pR_coe, pR_coe]; simp only [pRm, ren_apply, cf_symm]; simp
theorem ccf_keeps (z : H B3) : pair k0 (pR oneH (ren ccf z)) = pair k0 (pR oneH z) := by
  rw [p0, p0, pR_coe, pR_coe]; simp only [pRm, ren_apply]
  congr 1

/-- a control beside a cell certainly in `k0` and a recorder certainly in `k0` is not linked to them -/
theorem apart {z : H B3} (hz : z ∈ D B3) (h : pair (k0 ⊗ₖ k0) (pL oneH z) = 1) :
    z = kr (pR oneH z) (kr (st k0 k0_star) (st k0 k0_star)) := by
  let Q : H B2 := kr (st k0 k0_star) (st k0 k0_star)
  have qe : ∀ p : B2, p ≠ 0 → ∀ p', (Q : Matrix B2 B2 ℂ) p p' = 0 ∧ (Q : Matrix B2 B2 ℂ) p' p = 0 := by
    rintro ⟨i, j⟩ hp ⟨i', j'⟩
    simp only [Q, kr_coe, kroneckerMap_apply, st, k0]
    fin_cases i <;> fin_cases j <;> fin_cases i' <;> fin_cases j' <;> simp_all
  have q0 : (Q : Matrix B2 B2 ℂ) 0 0 = 1 := by simp [Q, kr_coe, kroneckerMap_apply, st, k0]
  have h1 : pair ((oneH : H (Fin 2)) : C2 ) (pR Q z) = 1 := by rw [pair_pR, ← pair_pL]; exact h
  have h2 : ((((oneH : H (Fin 2)) : C2) ⊗ₖ (Q : Matrix B2 B2 ℂ)) * (z : Matrix B3 B3 ℂ)).trace = 1 := by
    rw [← trace_pRm]; exact (real_trace oneH (pR Q z)).trans (by rw [h1, ofReal_one])
  have hp : (1 - ((oneH : H (Fin 2)) : C2) ⊗ₖ (Q : Matrix B2 B2 ℂ)).PosSemidef :=
    (rdAnd (rdOne : Rd (Fin 2)) (rdAnd (qs k0_pj k0_star) (qs k0_pj k0_star))).2.2
  have h3 := mul_zero_of_trace hp hz.1 (by rw [sub_mul, one_mul, trace_sub, hz.2, h2, sub_self])
  have row : ∀ i p, p ≠ 0 → ∀ c, (z : Matrix B3 B3 ℂ) (i, p) c = 0 := fun i p hp c => by
    have := congrFun (congrFun h3 (i, p)) c
    rw [sub_mul, one_mul, Matrix.sub_apply, Matrix.mul_apply] at this
    rw [Finset.sum_eq_zero fun x _ => by rw [kroneckerMap_apply, (qe p hp x.2).1, mul_zero, zero_mul], sub_zero] at this
    exact this
  have col : ∀ i p, p ≠ 0 → ∀ c, (z : Matrix B3 B3 ℂ) c (i, p) = 0 := fun i p hp c => by
    rw [← star_entry (herm z), row i p hp, star_zero]
  refine Subtype.ext ?_
  ext ⟨i, p⟩ ⟨i', p'⟩
  rw [kr_coe, kroneckerMap_apply]
  change _ = _ * (Q : Matrix B2 B2 ℂ) p p'
  by_cases h : p = 0
  · by_cases h' : p' = 0
    · subst h h'
      rw [q0, mul_one, pR_coe]
      simp only [pRm]
      rw [Finset.sum_eq_single (0 : B2) (fun a _ ha => Finset.sum_eq_zero fun b _ => ?_) (by simp),
        Finset.sum_eq_single (0 : B2) (fun b _ hb => ?_) (by simp)]
      · simp [oneH]
      · simp [oneH, hb.symm]
      · first
          | rw [row _ _ ha, mul_zero]
          | rw [col _ _ ha, mul_zero]
    · rw [col _ _ h', (qe p' h' p).2, mul_zero]
  · rw [row _ _ h, (qe p h p').1, mul_zero]

theorem apart' (z : H B3) (hz : z ∈ D B3) (h : pair (k0 ⊗ₖ k0) (pL oneH z) = 1) :
    ∃ y ∈ D (Fin 2), z = kr y (kr (st k0 k0_star) (st k0 k0_star)) :=
  ⟨pR oneH z, ⟨pRm_psd .one hz.1, (trace_pRm_one _).trans hz.2⟩, apart hz h⟩

theorem tr_one {ι : Type} [Fintype ι] [DecidableEq ι] {y : H ι} (hy : y ∈ D ι) :
    pair (((oneH : H ι)) : Matrix ι ι ℂ) y = 1 := (pair_one y).trans (by change (_ : ℂ).re = 1; rw [hy.2]; rfl)
theorem pR_one {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ] (x : H ι) {y : H κ}
    (hy : y ∈ D κ) : pR oneH (kr x y) = x := by rw [pR_kr, tr_one hy, one_smul]
theorem kr_mem {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ] {x : H ι} {y : H κ}
    (hx : x ∈ D ι) (hy : y ∈ D κ) : kr x y ∈ D (ι × κ) := ⟨hx.1.kronecker hy.1, by
    change ((x : Matrix ι ι ℂ) ⊗ₖ (y : Matrix κ κ ℂ)).trace = 1
    rw [trace_kronecker, hx.2, hy.2, one_mul]⟩

theorem keep1 (x : H (Fin 2)) : pair k0 (pR oneH (ren cf (kr x (st k0 k0_star)))) = pair k0 x := by
  rw [cf_keeps, pR_one x (st_mem k0_pj k0_star)]
theorem keep2 (y : H (Fin 2)) {x : H (Fin 2)} (hx : x ∈ D (Fin 2)) :
    pair k0 (pR oneH (ren ccf (kr y (kr x (st k0 k0_star))))) = pair k0 y := by
  rw [ccf_keeps, pR_one y (kr_mem hx (st_mem k0_pj k0_star))]
theorem keep3 (y : H (Fin 2)) :
    pair pl y = pair pl (pR oneH ((ren ccf).symm (kr y (kr (st k0 k0_star) (st k0 k0_star))))) := by
  rw [(LinearEquiv.symm_apply_eq _).2 (ccf_quiet y _).symm,
    pR_one y (kr_mem (st_mem k0_pj k0_star) (st_mem k0_pj k0_star))]

/-- **The doubly controlled flip is a decision.** -/
noncomputable def toffoli : QW.Decision where
  e := qs k0_pj k0_star
  a := st k0 k0_star
  a' := st k1 k1_star
  a_mem := st_mem k0_pj _
  a'_mem := st_mem k1_pj _
  yes := (p0 _).trans (by simp [st, k0])
  no := (p0 _).trans (by simp [st, k1])
  yes_only x hx h := only0 hx h
  no_only x hx h := only1 hx h
  n := st pl pl_star
  n' := st mi mi_star
  n_mem := st_mem pl_pj _
  n'_mem := st_mem mi_pj _
  mix := Subtype.ext (by
    change pl + mi = k0 + k1
    rw [mi_eq, k1_eq]; abel)
  half := (p0 _).trans (by simp [st, pl])
  s := qs k0_pj k0_star
  r := st k0 k0_star
  r' := st k1 k1_star
  r_mem := st_mem k0_pj _
  r'_mem := st_mem k1_pj _
  s_r := (p0 _).trans (by simp [st, k0])
  s_r' := (p0 _).trans (by simp [st, k1])
  g := ren cf
  g_a := cf_0 _
  g_a' := cf_1
  g_keeps x _ := keep1 x
  D := (ren ccf).toLinearMap
  D_mem z hz := (ren_mem ccf z).2 hz
  D_a x _ := ccf_0 _
  D_a' x _ := ccf_1 _
  D_keeps y _ x hx := keep2 y hx

/-- **It can be undone**, with all that `Undoable` asks. -/
noncomputable def toffoli_undoable : Decision.Undoable toffoli where
  B := (ren ccf).symm.toLinearMap
  back z := (ren ccf).symm_apply_apply z
  f := qs pl_pj pl_star
  f_n := by
    change (pl * pl).trace.re = 1
    rw [pl_pj.1, pl_pj.2]; rfl
  f_n' := by
    change (pl * mi).trace.re = 0
    rw [mi_eq, mul_sub, mul_one, pl_pj.1, sub_self]; simp
  q := qs pl_pj pl_star
  q_eq y _ := keep3 y
  apart z hz h := apart' z hz h

/-- The hypotheses of the theorem hold together. -/
theorem decision_holds : ∃ d : QW.Decision, Nonempty (Decision.Undoable d) := ⟨toffoli, ⟨toffoli_undoable⟩⟩
end OIBridge.Cells.Qu
#print axioms OIBridge.Cells.Qu.decision_holds
