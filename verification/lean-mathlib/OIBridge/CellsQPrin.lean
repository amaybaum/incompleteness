import OIBridge.CellsQBits

/-! # Quantum bits satisfy the six principles: linked cells, half turns, relabelling -/

set_option linter.unusedSectionVars false

namespace OIBridge.Cells.Qu
open Matrix Complex
open scoped ComplexOrder Kronecker

/-! ### Principle 3 -/

section link
variable {κ : Type} [Fintype κ] [DecidableEq κ]

theorem split_left {a : H (Fin 2)} (ha : QW.Sharp a) {x : H (Fin 2 × κ)} (hx : x ∈ D (Fin 2 × κ)) (h : pR oneH x = a) :
    ∃ y ∈ D κ, x = kr a y := by
  have hp := (sharp_iff a).1 ha
  have h1 : pRm (1 : Matrix κ κ ℂ) (x : Matrix (Fin 2 × κ) (Fin 2 × κ) ℂ) = a := congrArg Subtype.val h
  have h2 := certain hp (herm a) hx.1 (by rw [← trace_pRm, h1, hp.1, hp.2, hx.2])
  refine ⟨pL a x, ⟨pLm_psd (hp.psd (herm a)) hx.1, ?_⟩, Subtype.ext h2⟩
  have h3 := congrArg Matrix.trace h2
  rw [trace_kronecker, hp.2, hx.2, one_mul] at h3
  exact h3.symm

theorem split_right {a : H (Fin 2)} (ha : QW.Sharp a) {x : H (κ × Fin 2)} (hx : x ∈ D (κ × Fin 2)) (h : pL oneH x = a) :
    ∃ y ∈ D κ, x = kr y a := by
  have h1 : pR oneH (ren (Equiv.prodComm κ (Fin 2)) x) = a := by
    rw [← h]; refine Subtype.ext ?_
    ext i j; rfl
  obtain ⟨y, hy, e⟩ := split_left ha ((ren_mem (Equiv.prodComm κ (Fin 2)) x).2 hx) h1
  refine ⟨y, hy, ?_⟩
  rw [← (ren (Equiv.prodComm κ (Fin 2))).injective.eq_iff, e]
  refine Subtype.ext ?_
  ext ⟨i, k⟩ ⟨j, l⟩
  exact mul_comm _ _
end link

theorem split_leftR (R : Tr) {a : H (Fin 2)} (ha : QW.Sharp a) {x : H (Fin 2 × I R)} (hx : x ∈ D (Fin 2 × I R))
    (h : pR oneH x = a) : ∃ y ∈ D (I R), x = kr a y := split_left ha hx h
theorem split_rightR (R : Tr) {a : H (Fin 2)} (ha : QW.Sharp a) {x : H (I R × Fin 2)} (hx : x ∈ D (I R × Fin 2))
    (h : pL oneH x = a) : ∃ y ∈ D (I R), x = kr y a := split_right ha hx h

/-- principle 3 -/
theorem unlinked : QW.Unlinked where
  left {R _ _} hx ha h := split_leftR R ha hx h
  right {R _ _} hx ha h := split_rightR R ha hx h

theorem tomoR2 (R : Tr) {x y : H (Fin 2 × I R)} (h : ∀ r : QW.Read R, QW.Local r → pR (κ := I R) r.1 x = pR (κ := I R) r.1 y) :
    x = y :=
  sub_eq_zero.1 (tomoR R fun r hr => by rw [map_sub, h r hr, sub_self])

/-! ### Half turns -/

theorem mi_sharp : QW.Sharp ((2 : ℝ) • ctr - st pl pl_star : H (Fin 2)) := x_opp pl_sharp

theorem flip_star {a : C2} (hs : aᴴ = a) : (2 • a - 1)ᴴ = 2 • a - 1 := by
  rw [conjTranspose_sub, conjTranspose_one, two_smul, conjTranspose_add, hs]
theorem flip_sq {a : C2} (h : Pj a) : (2 • a - 1) * (2 • a - 1) = 1 := by
  rw [two_smul, sub_mul, mul_sub, add_mul, mul_add, h.1]; simp

section turn
variable {a : H (Fin 2)} (ha : QW.Sharp a)

theorem rec_z : (rec ha).z = (show QW.V from st pl pl_star) := by
  have e : pL oneH (gg ha (kr a (st pl pl_star))) = st pl pl_star := by rw [gg_pl, pL_kr_one ha.1.2]
  exact e

/-- conjugation with `2 a - 1` -/
def flp : H (Fin 2) ≃ₗ[ℝ] H (Fin 2) :=
  cj (2 • (a : C2) - 1) (by rw [flip_star (herm a), flip_sq ((sharp_iff a).1 ha)])

theorem gg_mi (x : H (Fin 2)) : gg ha (kr x ((2 : ℝ) • ctr - st pl pl_star)) = kr (flp ha x) ((2 : ℝ) • ctr - st pl pl_star) := by
  refine Subtype.ext ?_
  change CX (a : C2) * ((x : C2) ⊗ₖ (((2 : ℝ) • ctr - st pl pl_star : H (Fin 2)) : C2)) * (CX (a : C2))ᴴ =
    ((2 • (a : C2) - 1) * (x : C2) * (2 • (a : C2) - 1)ᴴ) ⊗ₖ (((2 : ℝ) • ctr - st pl pl_star : H (Fin 2)) : C2)
  rw [opp_coe, flip_star (herm a)]
  exact CX_mi ((sharp_iff a).1 ha) (herm a) x

theorem rec_bwd (x : H (Fin 2)) : (rec ha).bwd (st pl pl_star : H (Fin 2)) x = x := by
  have e1 : (gg ha).symm (kr x (st pl pl_star)) = kr x (st pl pl_star) := by
    rw [LinearEquiv.symm_apply_eq]; exact (gg_pl ha x).symm
  exact (congrArg (pR oneH) e1).trans (pR_kr_one pl_sharp.1.2 x)

theorem rec_fwd (x : H (Fin 2)) : (rec ha).fwd ((2 : ℝ) • ctr - st pl pl_star : H (Fin 2)) x = flp ha x :=
  (congrArg (pR oneH) (gg_mi ha x)).trans (pR_kr_one mi_sharp.1.2 _)

theorem rec_bwdz (x : H (Fin 2)) : (rec ha).bwd (rec ha).z x = x :=
  (congrArg (fun z => (rec ha).bwd z x) (rec_z ha)).trans (rec_bwd ha x)

/-- the half turn is conjugation with `2 a - 1` -/
theorem rec_turn (x : H (Fin 2)) : (rec ha).turn x = flp ha x :=
  (congrArg ((rec ha).fwd ((2 : ℝ) • ctr - st pl pl_star : H (Fin 2))) (rec_bwdz ha x)).trans (rec_fwd ha x)
end turn

/-! ### Principle 4 -/

theorem covert (L : List {a // QW.Sharp a}) (h : (L.map fun a => (rec a.2).turn).prod = 1) (R : Tr) :
    (L.map fun a => (rec a.2).turnR R).prod = 1 := by
  have key : ∀ (L : List {a // QW.Sharp a}) (x : QW.E (QW.comp QW.cell R)) (r : QW.Read R), QW.Local r →
      QW.condR r ((L.map fun a => (rec a.2).turnR R).prod x) = (L.map fun a => (rec a.2).turn).prod (QW.condR r x) := by
    intro L x r hr
    induction L with
    | nil => rfl
    | cons a L ih =>
      simp only [List.map_cons, List.prod_cons, Module.End.mul_apply]
      rw [(rec a.2).turnR_cond _ hr, ih]
  refine LinearMap.ext fun x => ?_
  refine tomoR2 R fun r hr => ?_
  have h1 := key L x r hr
  rw [h] at h1
  exact h1

/-! ### Principle 6 -/

def qt : C2 := !![1, 0; 0, Complex.I]
theorem qt_unit : qtᴴ * qt = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [qt, Matrix.mul_apply, Fin.sum_univ_two, conjTranspose_apply]

theorem qt_flip (x : H (Fin 2)) : cj qt qt_unit (cj qt qt_unit x) = flp k0_sharp x := by
  refine Subtype.ext ?_
  change qt * (qt * (x : C2) * qtᴴ) * qtᴴ = (2 • k0 - 1) * (x : C2) * (2 • k0 - 1)ᴴ
  rw [flip_star k0_star, show qt * (qt * (x : C2) * qtᴴ) * qtᴴ = (qt * qt) * x * (qtᴴ * qtᴴ) by simp only [mul_assoc]]
  congr 1
  · congr 1
    ext i j; fin_cases i <;> fin_cases j <;> simp [qt, k0, Matrix.mul_apply, Fin.sum_univ_two] <;> norm_num
  · ext i j; fin_cases i <;> fin_cases j <;> simp [qt, k0, Matrix.mul_apply, Fin.sum_univ_two, conjTranspose_apply] <;> norm_num

theorem halving : ∃ (a : QW.V) (h : QW.Sharp a) (L : Module.End ℝ QW.V), (∀ x ∈ QW.K, L x ∈ QW.K) ∧ L * L = (rec h).turn :=
  ⟨st k0 k0_star, k0_sharp, (cj qt qt_unit).toLinearMap, fun x hx => (cj_mem qt qt_unit x).2 hx,
    LinearMap.ext fun x => (qt_flip x).trans (rec_turn k0_sharp x).symm⟩

/-- **Quantum bits satisfy the six principles.** -/
noncomputable def principles : QW.Principles where
  X := exact
  G ha := rec ha
  unlinked := unlinked
  covert L h R := covert L h R
  halving := halving

end OIBridge.Cells.Qu
