import OIBridge.CellsLinks
import OIBridge.CellsFactsModel

/-! # Control: quantum bits have the common ground, both facts and both rules -/

set_option linter.unusedSectionVars false

namespace OIBridge.Cells.Qu
open Matrix Complex World
open scoped ComplexOrder Kronecker

/-! ### Relabelling the cells of a group -/

noncomputable instance (t : Tree) : Fintype (I (t.sys QW)) := (lab (t.sys QW)).f
noncomputable instance (t : Tree) : DecidableEq (I (t.sys QW)) := (lab (t.sys QW)).d
instance (t : Tree) : Nonempty (I (t.sys QW)) := (lab (t.sys QW)).e

/-- the labels of a group, one bit for every cell -/
def lf : (t : Tree) → I (t.sys QW) ≃ (t.L → Fin 2)
  | .leaf => (Equiv.funUnique Unit (Fin 2)).symm
  | .node s t => (Equiv.prodCongr (lf s) (lf t)).trans (Equiv.sumArrowEquivProdArrow _ _ _).symm

theorem lf_node (s t : Tree) (i : I (s.sys QW)) (j : I (t.sys QW)) :
    lf (.node s t) (i, j) = Sum.elim (lf s i) (lf t j) := rfl

/-- the labels, when the cells are renamed -/
def rl {s t : Tree} (σ : s.L ≃ t.L) : I (s.sys QW) ≃ I (t.sys QW) :=
  (lf s).trans ((Equiv.arrowCongr σ (Equiv.refl _)).trans (lf t).symm)

theorem lf_rl {s t : Tree} (σ : s.L ≃ t.L) (i) (l : t.L) : lf t (rl σ i) l = lf s i (σ.symm l) := by
  simp [rl, Equiv.arrowCongr]

theorem rl_eq {s t : Tree} (σ : s.L ≃ t.L) (e : I (s.sys QW) ≃ I (t.sys QW))
    (h : ∀ i l, lf t (e i) (σ l) = lf s i l) : rl σ = e := by
  refine Equiv.ext fun i => (lf t).injective (funext fun l => ?_)
  rw [lf_rl, ← h, Equiv.apply_symm_apply]

theorem rl_refl (s : Tree) : rl (Equiv.refl s.L) = Equiv.refl _ := rl_eq _ _ fun _ _ => rfl
theorem rl_trans {s t p : Tree} (σ : s.L ≃ t.L) (τ : t.L ≃ p.L) : (rl σ).trans (rl τ) = rl (σ.trans τ) :=
  (rl_eq _ _ fun i l => by simp [lf_rl]).symm
theorem rl_node {s t s' t' : Tree} (σ : s.L ≃ s'.L) (τ : t.L ≃ t'.L) :
    rl (s := .node s t) (t := .node s' t') (Equiv.sumCongr σ τ) = Equiv.prodCongr (rl σ) (rl τ) := by
  refine rl_eq _ _ ?_
  rintro ⟨i, j⟩ (l | l)
  · exact (lf_rl σ i (σ l)).trans (congrArg (lf s i) (σ.symm_apply_apply l))
  · exact (lf_rl τ j (τ l)).trans (congrArg (lf t j) (τ.symm_apply_apply l))
theorem rl_comm (s t : Tree) :
    rl (s := .node s t) (t := .node t s) (Equiv.sumComm _ _) = Equiv.prodComm (I (s.sys QW)) (I (t.sys QW)) := by
  refine rl_eq _ _ ?_
  rintro ⟨i, j⟩ (l | l) <;> rfl
theorem rl_assoc (s t p : Tree) : rl (s := .node (.node s t) p) (t := .node s (.node t p)) (Equiv.sumAssoc _ _ _) =
    Equiv.prodAssoc (I (s.sys QW)) (I (t.sys QW)) (I (p.sys QW)) := by
  refine rl_eq _ _ ?_
  rintro ⟨⟨i, j⟩, k⟩ ((l | l) | l) <;> rfl
theorem rl_mid (s t p : Tree) : rl (s := .node (.node s t) p) (t := .node (.node s p) t)
    ((Equiv.sumAssoc _ _ _).trans (((Equiv.refl _).sumCongr (Equiv.sumComm _ _)).trans (Equiv.sumAssoc _ _ _).symm)) =
    midE (I (s.sys QW)) (I (t.sys QW)) (I (p.sys QW)) := by
  refine rl_eq _ _ ?_
  rintro ⟨⟨i, j⟩, k⟩ ((l | l) | l) <;> rfl

section ren
variable {ι κ ι' κ' μ : Type} [Fintype ι] [Fintype κ] [Fintype ι'] [Fintype κ'] [Fintype μ]
  [DecidableEq ι] [DecidableEq κ] [DecidableEq ι'] [DecidableEq κ'] [DecidableEq μ]

theorem ren_kr (e : ι ≃ ι') (f : κ ≃ κ') (x : H ι) (y : H κ) :
    ren (Equiv.prodCongr e f) (kr x y) = kr (ren e x) (ren f y) := rfl
theorem ren_kr_comm (x : H ι) (y : H κ) : ren (Equiv.prodComm ι κ) (kr x y) = kr y x := by
  refine Subtype.ext ?_
  ext ⟨i, k⟩ ⟨j, l⟩; exact mul_comm _ _
theorem ren_kr_assoc (x : H ι) (y : H κ) (z : H μ) :
    ren (Equiv.prodAssoc ι κ μ) (kr (kr x y) z) = kr x (kr y z) := by
  refine Subtype.ext ?_
  ext ⟨i, k, m⟩ ⟨j, l, n⟩; exact mul_assoc _ _ _
theorem ren_ren (e : ι ≃ κ) (f : κ ≃ μ) (x : H ι) : ren f (ren e x) = ren (e.trans f) x := rfl

/-- readings on the second part, both parts renamed -/
theorem pR_ren (e : ι ≃ ι') (f : κ ≃ κ') (r : H κ') (r' : H κ)
    (h : (r' : Matrix κ κ ℂ) = (r : Matrix κ' κ' ℂ).submatrix f f) (z : H (ι × κ)) :
    pR r (ren (Equiv.prodCongr e f) z) = ren e (pR r' z) := by
  refine Subtype.ext ?_
  ext i j
  simp only [pR_coe, pRm, ren_apply, h, submatrix_apply]
  rw [← f.sum_comp]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [← f.sum_comp]
  refine Finset.sum_congr rfl fun k _ => ?_
  simp

theorem pR_comm (r : H ι) (z : H (ι × κ)) : pR r (ren (Equiv.prodComm ι κ) z) = pL r z := rfl

theorem one_sub (f : κ ≃ κ') : ((oneH : H κ) : Matrix κ κ ℂ) = ((oneH : H κ') : Matrix κ' κ' ℂ).submatrix f f :=
  (submatrix_one_equiv f).symm

theorem kr_one : kr (oneH : H ι) (oneH : H κ) = oneH := Subtype.ext one_kronecker_one

/-- renaming what a law doesn't touch -/
theorem ren_cj (f : κ ≃ κ') (U : Matrix ι ι ℂ) (h : (U ⊗ₖ (1 : Matrix κ κ ℂ))ᴴ * (U ⊗ₖ (1 : Matrix κ κ ℂ)) = 1)
    (h' : (U ⊗ₖ (1 : Matrix κ' κ' ℂ))ᴴ * (U ⊗ₖ (1 : Matrix κ' κ' ℂ)) = 1) (z : H (ι × κ)) :
    cj (U ⊗ₖ (1 : Matrix κ' κ' ℂ)) h' (ren (Equiv.prodCongr (Equiv.refl ι) f) z) =
      ren (Equiv.prodCongr (Equiv.refl ι) f) (cj (U ⊗ₖ (1 : Matrix κ κ ℂ)) h z) := by
  refine Subtype.ext ?_
  let e := (Equiv.prodCongr (Equiv.refl ι) f).symm
  have hU : U ⊗ₖ (1 : Matrix κ' κ' ℂ) = (U ⊗ₖ (1 : Matrix κ κ ℂ)).submatrix e e := by
    ext ⟨i, k⟩ ⟨j, l⟩
    simp [e, kroneckerMap_apply, Matrix.one_apply]
  change (U ⊗ₖ (1 : Matrix κ' κ' ℂ)) * (z : Matrix (ι × κ) (ι × κ) ℂ).submatrix e e * (U ⊗ₖ (1 : Matrix κ' κ' ℂ))ᴴ =
    ((U ⊗ₖ (1 : Matrix κ κ ℂ)) * (z : Matrix (ι × κ) (ι × κ) ℂ) * (U ⊗ₖ (1 : Matrix κ κ ℂ))ᴴ).submatrix e e
  rw [hU, conjTranspose_submatrix, submatrix_mul_equiv, submatrix_mul_equiv]
end ren

instance lFin : (t : Tree) → Fintype t.L
  | .leaf => inferInstanceAs (Fintype Unit)
  | .node s t => letI := lFin s; letI := lFin t; inferInstanceAs (Fintype (s.L ⊕ t.L))

/-- the entries of a reading of single cells -/
theorem fam_entry : ∀ (t : Tree) (r : t.L → QW.Read QW.cell) (a b : I (t.sys QW)),
    Rd.m (ι := I (t.sys QW)) (t.fam QW r) a b = ∏ l, Rd.m (ι := Fin 2) (r l) (lf t a l) (lf t b l)
  | .leaf, r, a, b => (Fintype.prod_unique (ι := Unit)
    fun l => Rd.m (ι := Fin 2) (r l) (lf .leaf a l) (lf .leaf b l)).symm
  | .node s t, r, a, b => by
    refine Eq.trans ?_ (Fintype.prod_sum_type _).symm
    exact congrArg₂ (· * ·) (fam_entry s (fun i => r (.inl i)) a.1 b.1) (fam_entry t (fun i => r (.inr i)) a.2 b.2)

theorem fam_sub {s t : Tree} (σ : s.L ≃ t.L) (r : t.L → QW.Read QW.cell) :
    Rd.m (ι := I (s.sys QW)) (s.fam QW fun i => r (σ i)) =
      (Rd.m (ι := I (t.sys QW)) (t.fam QW r)).submatrix (rl σ) (rl σ) := by
  funext a b
  refine (fam_entry s _ a b).trans (Eq.trans ?_ (fam_entry t r _ _).symm)
  rw [← σ.prod_comp]
  refine Finset.prod_congr rfl fun l _ => ?_
  rw [lf_rl, lf_rl, Equiv.symm_apply_apply]

theorem qw_groups : Function.Bijective (Tree.sys QW) := by
  let f : Tr → Tree := fun s => s.rec .leaf fun _ _ a b => .node a b
  refine ⟨fun s t h => ?_, fun s => ⟨f s, ?_⟩⟩
  · have k : ∀ s : Tree, f (s.sys QW) = s := by
      intro s; induction s with
      | leaf => rfl
      | node a b ha hb => exact congrArg₂ World.Tree.node ha hb
    rw [← k s, h, k]
  · induction s with
    | c => rfl
    | n a b ha hb => exact congrArg₂ Tr.n ha hb

/-- **The cells of a group of quantum bits can be listed and bracketed in any order.** -/
noncomputable def labels : QW.Labels where
  groups := qw_groups
  rel s t σ := ren (rl σ)
  rel_refl s x := by rw [rl_refl]; rfl
  rel_trans s t p σ τ x := by rw [← rl_trans]; rfl
  rel_mem s t σ x := ren_mem (rl σ) x
  rel_prod s t s' t' σ τ x y := by rw [rl_node]; exact ren_kr (rl σ) (rl τ) x y
  rel_comm s t x y := by rw [rl_comm]; exact ren_kr_comm (ι := I (s.sys QW)) (κ := I (t.sys QW)) x y
  rel_assoc s t p x y z := by
    rw [rl_assoc]; exact ren_kr_assoc (ι := I (s.sys QW)) (κ := I (t.sys QW)) (μ := I (p.sys QW)) x y z
  fam_rel s t s' t' σ τ r z := by
    rw [rl_node]; exact pR_ren (rl σ) (rl τ) _ _ (fam_sub τ r) z
  one_rel s t s' t' σ τ z := by
    rw [rl_node]; exact pR_ren (rl σ) (rl τ) oneH oneH (one_sub (rl τ)) z
  cond_comm s t r z := by rw [rl_comm]; rfl
  cond_assoc s t p r q z := by rw [rl_assoc]; exact assoc_condR (s.sys QW) (t.sys QW) (p.sys QW) r q z
  one_assoc s t p z := by
    rw [rl_assoc]
    refine Eq.trans ?_ (assoc_condR (s.sys QW) (t.sys QW) (p.sys QW) rdOne rdOne z)
    exact congrArg (fun r => pR r (ren (Equiv.prodAssoc (I (s.sys QW)) (I (t.sys QW)) (I (p.sys QW))) z))
      (kr_one (ι := I (t.sys QW)) (κ := I (p.sys QW))).symm
  rel_val s t σ r x := by
    refine (pair_ren (rl σ) (Rd.m (ι := I (t.sys QW)) (t.fam QW r)) x).trans ?_
    exact congrArg (fun m => pair m x) (fam_sub σ r).symm
  rel_mid s t p z := by rw [rl_mid]; rfl

/-! ### The contacts act on their two cells only -/

/-- In a world where single-cell readings are enough, given a result on some other cells a contact acts on
the rest as if those were absent. -/
theorem part_of_notes {W : World} (N : W.Notes) (Z : W.Labels) (G : W.Contact) (s t : Tree) (r : W.Read (t.sys W))
    (hr : W.Local r) (z) : W.condR r (Z.out s t (G.ext (W.comp (s.sys W) (t.sys W)) z)) =
      G.ext (s.sys W) (W.condR r (Z.out s t z)) := by
  have key : ∀ (q : W.Read (s.sys W)) z, W.condR q (W.condR r (Z.out s t z)) = W.condR (W.joint q r) z :=
    fun q z => by
      have h := Z.cond_assoc .two s t q r (Z.out s t z)
      have e : Z.rel (.node (.node .two s) t) (.node .two (.node s t)) (Equiv.sumAssoc _ _ _) (Z.out s t z) = z := by
        refine (Z.rel_trans (.node .two (.node s t)) (.node (.node .two s) t) (.node .two (.node s t)) _ _ z).trans ?_
        rw [Equiv.symm_trans_self]; exact Z.rel_refl (.node .two (.node s t)) z
      exact h.symm.trans (congrArg _ e)
  refine N _ _ _ _ fun e q _ hq => ?_
  rw [W.val_joint, W.val_joint, key, G.natural _ _ hq, key, G.natural _ _ (.joint q r hq hr)]

theorem ctc_coh {a : C2} (h : Pj a) (hs : aᴴ = a) : Coherent labels (ctc h hs) where
  move s t τ z := by
    have e : rl (s := .node .two s) (t := .node .two t) (Equiv.sumCongr (Equiv.refl _) τ) =
        Equiv.prodCongr (Equiv.refl (Fin 2 × Fin 2)) (rl τ) := by rw [rl_node, rl_refl]; rfl
    change ctE h hs (ren (rl (s := .node .two s) (t := .node .two t) (Equiv.sumCongr (Equiv.refl _) τ)) z) =
      ren (rl (s := .node .two s) (t := .node .two t) (Equiv.sumCongr (Equiv.refl _) τ)) (ctE h hs z)
    rw [e]; exact ren_cj (rl τ) (CX a) (ctE_unit h hs) (ctE_unit h hs) z
  part s t r hr z := part_of_notes qw_notes labels _ s t r hr z

/-- the records of a quantum bit -/
noncomputable def recC {a : QW.V} (ha : QW.Sharp a) : Rec labels exact a :=
  { Record.toContact (rec ha) with
    keeps := (rec ha).keeps, r := (rec ha).r, r_sharp := (rec ha).r_sharp, f := (rec ha).f
    rec_yes := (rec ha).rec_yes, rec_no := (rec ha).rec_no
    coh := ctc_coh ((sharp_iff a).1 ha) (herm a) }

/-- **Quantum bits have the common ground.** -/
noncomputable def common : Common QW labels where
  X := exact
  unlinked := unlinked
  G ha := recC ha

/-! ### Fact 1 -/

/-- the first question, and one at right angles to it -/
noncomputable def zq : QW.Read QW.cell := ask (st k0 k0_star)
noncomputable def xq : QW.Read QW.cell := ask (st pl pl_star)
theorem zq_val (p : QW.V) : QW.val zq p = pair (ι := Fin 2) k0 p := congrArg (fun m => pair (ι := Fin 2) m p) (ask_m k0_pj)
theorem xq_val (p : QW.V) : QW.val xq p = pair (ι := Fin 2) pl p := congrArg (fun m => pair (ι := Fin 2) m p) (ask_m pl_pj)

/-- how often two questions, asked on both cells, give the same answers -/
noncomputable def agree : QW.P →ₗ[ℝ] ℝ :=
  QW.val (QW.joint zq zq) + QW.val (QW.joint (QW.compl zq) (QW.compl zq)) +
  QW.val (QW.joint xq xq) + QW.val (QW.joint (QW.compl xq) (QW.compl xq))

/-- the two chances of a state lie in a disc -/
theorem disc {p : H (Fin 2)} (hp : p ∈ D (Fin 2)) :
    (2 * pair k0 p - 1) ^ 2 + (2 * pair pl p - 1) ^ 2 ≤ 1 := by
  have h1 := (det_nonneg hp.1).1
  have h2 : ((p : C2) 0 0 + (p : C2) 1 1 : ℂ) = 1 := by
    have := hp.2; simpa [Matrix.trace, Fin.sum_univ_two] using this
  have h3 := star_entry (herm p) 0 1
  have r2 := congrArg Complex.re h2
  have i0 := congrArg Complex.im (star_entry (herm p) 0 0)
  have r3 := congrArg Complex.re h3
  have i3 := congrArg Complex.im h3
  rw [Matrix.det_fin_two] at h1
  simp only [pair_apply, k0, pl, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two]
  simp at h1 r2 i0 r3 i3 ⊢
  have i0' : ((p : C2) 0 0).im = 0 := by linarith
  rw [i0', ← r3, ← i3] at h1
  rw [← r3]
  have e1 : ((p : C2) 1 1).re = 1 - ((p : C2) 0 0).re := by linarith
  rw [e1] at h1 ⊢
  nlinarith [sq_nonneg ((p : C2) 0 1).im]

theorem disc' {p : QW.V} (hp : p ∈ QW.K) : (2 * QW.val zq p - 1) ^ 2 + (2 * QW.val xq p - 1) ^ 2 ≤ 1 := by
  rw [zq_val, xq_val]; exact disc hp

theorem agree_prod {p q : QW.V} (hp : p ∈ QW.K) (hq : q ∈ QW.K) : agree (QW.prod p q) = 1 +
    ((2 * QW.val zq p - 1) * (2 * QW.val zq q - 1) + (2 * QW.val xq p - 1) * (2 * QW.val xq q - 1)) / 2 := by
  have v : ∀ e : QW.Read QW.cell, QW.val (QW.joint e e) (QW.prod p q) = QW.val e q * QW.val e p := fun e =>
    (QW.val_joint e e _).trans ((congrArg (QW.val e) (QW.condR_prod e p q)).trans (map_smul (QW.val e) _ _))
  have n : ∀ (e : QW.Read QW.cell) {p : QW.V}, p ∈ QW.K → QW.val (QW.compl e) p = 1 - QW.val e p :=
    fun e _ hp => Blank.compl_zero e hp
  simp only [agree, LinearMap.add_apply]
  rw [v, v, v, v, n _ hp, n _ hq, n _ hp, n _ hq]; ring

theorem agree_link : agree (gg k0_sharp (kr (st pl pl_star) (st k0 k0_star))) = 2 := by
  let T : C2 → ℝ := fun m => ((m ⊗ₖ m) * (CX k0 * (pl ⊗ₖ k0) * (CX k0)ᴴ)).trace.re
  have hz : Rd.m (ι := Fin 2) zq = k0 := ask_m k0_pj
  have hx : Rd.m (ι := Fin 2) xq = pl := ask_m pl_pj
  change T (Rd.m (ι := Fin 2) zq) + T (1 - Rd.m (ι := Fin 2) zq) + T (Rd.m (ι := Fin 2) xq) +
    T (1 - Rd.m (ι := Fin 2) xq) = 2
  refine Eq.trans (b := T k0 + T (1 - k0) + T pl + T (1 - pl)) (congrArg₂ (· + ·) (congrArg₂ (· + ·)
    (congrArg₂ (· + ·) (congrArg T hz) (congrArg (fun m => T (1 - m)) hz)) (congrArg T hx))
    (congrArg (fun m => T (1 - m)) hx)) ?_
  have e0 : 1 - k0 = !![0, 0; 0, 1] := by ext i j; fin_cases i <;> fin_cases j <;> simp [k0]
  have e1 : 1 - pl = !![1 / 2, -(1 / 2); -(1 / 2), 1 / 2] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [pl] <;> norm_num
  simp only [T]
  rw [CX_conj k0_star, e0, e1]
  simp only [mul_add, ← mul_kronecker_mul, trace_add, trace_kronecker]
  simp [Matrix.trace, Fin.sum_univ_two, k0, pl, sx]
  norm_num

/-- **Fact 1 holds**: the contact of the question of `k0` on a cell in `pl`. -/
theorem strong : StrongLink labels exact := by
  refine ⟨st k0 k0_star, k0_sharp, recC k0_sharp, st pl pl_star, pl_sharp, ?_⟩
  rintro ⟨m, hm, h⟩
  have h1 : agree m ≤ 3 / 2 := by
    refine convexHull_min (t := {z | agree z ≤ 3 / 2}) ?_ (convex_halfSpace_le agree.isLinear _) hm
    rintro _ ⟨p, hp, q, hq, rfl⟩
    have a := disc' hp
    have b := disc' hq
    refine (agree_prod hp hq).trans_le ?_
    nlinarith [sq_nonneg ((2 * QW.val zq p - 1) - (2 * QW.val zq q - 1)),
      sq_nonneg ((2 * QW.val xq p - 1) - (2 * QW.val xq q - 1))]
  have h2 : agree m = 2 := by
    refine Eq.trans ?_ agree_link
    exact congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) (h _ _).symm (h _ _).symm) (h _ _).symm) (h _ _).symm
  rw [h2] at h1; norm_num at h1

/-! ### Fact 2 -/

/-- the third direction -/
noncomputable def yp : C2 := !![1 / 2, -(Complex.I / 2); Complex.I / 2, 1 / 2]
theorem yp_star : ypᴴ = yp := by ext i j; fin_cases i <;> fin_cases j <;> simp [yp, conjTranspose_apply, neg_div]
theorem yp_pj : Pj yp := ⟨by
  have := Complex.I_mul_I
  ext i j; fin_cases i <;> fin_cases j <;> simp [yp, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | (ring; done) | linear_combination (-1 / 4 : ℂ) * this,
  by simp [yp, Matrix.trace, Fin.sum_univ_two]; norm_num⟩

/-- **Fact 2 holds**, without error: the three directions at right angles. -/
theorem three_even : ThreeEven exact := by
  let a : Fin 3 → H (Fin 2) := ![st k0 k0_star, st pl pl_star, st yp yp_star]
  have hp : ∀ i, Pj (a i : C2) := fun i => by
    fin_cases i
    exacts [k0_pj, pl_pj, yp_pj]
  refine ⟨a, fun i => (sharp_iff _).2 (hp i), fun i j hij => ?_⟩
  have e : QW.val (exact.e (a i)) (a j) = ((a i : C2) * (a j : C2)).trace.re := ask_val (hp i) (a j)
  have e2 : ((a i : C2) * (a j : C2)).trace.re = 1 / 2 := by
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl hij
      | (simp [a, st, k0, pl, yp, Matrix.trace, Fin.sum_univ_two] <;> norm_num)
  rw [e, e2]; norm_num

/-! ### The rules -/

theorem no_covert : NoCovert labels exact := fun G _ L h R =>
  covert_of_pure (fun s t x _ y _ h => qw_notes s t x y h) unlinked (fun ha => G ha) L h R

/-- readings of every single cell fix the state of a group -/
theorem fam_sep : ∀ (t : Tree) (x : H (I (t.sys QW))), (∀ r : t.L → QW.Read QW.cell, QW.val (t.fam QW r) x = 0) → x = 0
  | .leaf, _, h => zero_of_questions fun r => h fun _ => r
  | .node s t, x, h => by
    refine zero_of_parts (ι := I (s.sys QW)) (κ := I (t.sys QW)) fun e => fam_sep t _ fun r => ?_
    refine (QW.val_joint' (s := s.sys QW) (t := t.sys QW) e (t.fam QW r) x).trans ?_
    have : pR (ι := I (s.sys QW)) (κ := I (t.sys QW)) (t.fam QW r).1 x = 0 := fam_sep s _ fun q =>
      (QW.val_joint (s := s.sys QW) (t := t.sys QW) _ _ x).symm.trans (h (Sum.elim q r))
    exact (congrArg (pair (ι := I (s.sys QW)) e.m) this).trans (map_zero _)

theorem count_alike : CountAlike QW labels := fun s x _ y _ h => by
  rw [← sub_eq_zero]
  refine fam_sep s _ fun r => (map_sub (QW.val (s.fam QW r)) x y).trans (sub_eq_zero.2 ?_)
  have h1 := h s _ (.rel s s (Equiv.refl _)) r
  have e : ∀ x, (labels.rel s s (Equiv.refl _)).toLinearMap x = x := labels.rel_refl s
  rwa [e, e] at h1

/-- **Control.** The common ground, both facts and both rules hold together. -/
theorem links_hold : ∃ (W : World) (Z : W.Labels) (C : Common W Z),
    StrongLink Z C.X ∧ ThreeEven C.X ∧ NoCovert Z C.X ∧ CountAlike W Z :=
  ⟨QW, labels, common, strong, three_even, no_covert, count_alike⟩

end OIBridge.Cells.Qu
#print axioms OIBridge.Cells.Qu.links_hold
