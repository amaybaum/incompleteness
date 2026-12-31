import OIBridge.CellsThree

/-! # Cells in a row: product readings and coordinates -/

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}

/-- one reading on each of `n + 1` cells -/
def jr (W : World) : ∀ n, (Fin (n + 1) → W.Read W.cell) → W.Read (W.chain n)
  | 0, r => r 0
  | n + 1, r => W.joint (r 0) (jr W n fun i => r i.succ)

theorem jr_local : ∀ n (r : Fin (n + 1) → W.Read W.cell), W.Local (W.jr n r)
  | 0, r => .cell (r 0)
  | n + 1, _ => .joint _ _ (.cell _) (jr_local n _)

/-- Further entries of the frame for three and more cells: brackets can be moved, and the cells of
a row can be listed in any order. Neither changes states or readings. -/
structure Regroup (W : World) where
  assoc : ∀ {s t p}, W.E (W.comp (W.comp s t) p) ≃ₗ[ℝ] W.E (W.comp s (W.comp t p))
  assoc_mem : ∀ {s t p} (z : W.E (W.comp (W.comp s t) p)), assoc z ∈ W.Ω _ ↔ z ∈ W.Ω _
  assoc_cond : ∀ {s t p} (r : W.Read t) (q : W.Read p) (z : W.E (W.comp (W.comp s t) p)),
    W.condR (W.joint r q) (assoc z) = W.condR r (W.condR q z)
  relabel : ∀ n, Equiv.Perm (Fin (n + 1)) → W.E (W.chain n) ≃ₗ[ℝ] W.E (W.chain n)
  relabel_mem : ∀ n σ x, relabel n σ x ∈ W.Ω _ ↔ x ∈ W.Ω _
  relabel_val : ∀ n σ r x, W.val (W.jr n r) (relabel n σ x) = W.val (W.jr n fun i => r (σ i)) x

/-- the frame and the principles together -/
structure Setting (W : World) where
  Q : W.Principles
  Z : W.Regroup
  C : Coord Q.X 3

/-- the three axes -/
noncomputable abbrev ax (i : Fin 3) : EuclideanSpace ℝ (Fin 3) := EuclideanSpace.single i 1

namespace Setting
variable (S : W.Setting)

/-- the state of sharp direction `v` -/
noncomputable abbrev st (v : EuclideanSpace ℝ (Fin 3)) : W.V := S.C.pt 1 v

/-- four readings that fix the state of a cell -/
noncomputable def rd : Fin 4 → W.Read W.cell :=
  Fin.cons (W.one _) fun i => S.Q.X.e (S.st (ax i))

/-- the four coordinates of a cell: total probability and direction -/
noncomputable def co : Fin 4 → Dual ℝ W.V :=
  Fin.cons (W.u _) fun i => (EuclideanSpace.proj i : EuclideanSpace ℝ (Fin 3) →L[ℝ] ℝ).toLinearMap ∘ₗ S.C.vec

noncomputable def bs : Fin 4 → W.V := Fin.cons S.Q.X.c fun i => S.C.pt 0 (ax i)

theorem sharp_ax (i) : W.Sharp (S.st (ax i)) := S.C.sharp_pt (by simp)

theorem val_st {v} (hv : ‖v‖ = 1) (x : W.V) :
    W.val (S.Q.X.e (S.st v)) x = (S.co 0 x + (v 0 * S.co 1 x + v 1 * S.co 2 x + v 2 * S.co 3 x)) / 2 := by
  have h := S.C.sharp_pt hv
  rw [S.C.val_e (S.Q.G h) h S.Q.unlinked, S.C.vec_pt]
  have : inner ℝ (S.C.vec x) v = v 0 * S.co 1 x + v 1 * S.co 2 x + v 2 * S.co 3 x := by
    rw [PiLp.inner_apply]; simp [Fin.sum_univ_three, co]; rfl
  rw [this]; rfl

theorem val_rd0 : W.val (S.rd 0) = S.co 0 := W.val_one _

theorem val_rd (i : Fin 3) (x) : W.val (S.rd i.succ) x = (S.co 0 x + S.co i.succ x) / 2 := by
  have := S.val_st (v := ax i) (by simp) x
  change W.val (S.Q.X.e (S.st (ax i))) x = _
  rw [this]; fin_cases i <;> simp

theorem co_bs (i j) : S.co i (S.bs j) = if i = j then 1 else 0 := by
  refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
  · simp [co, bs, S.Q.X.u_c]
  · simp [co, bs]; intro h; exact absurd h (Fin.succ_ne_zero j).symm
  · simp [co, bs]
  · simp [co, bs, PiLp.single_apply, Fin.succ_inj]

theorem cb00 : S.co 0 (S.bs 0) = 1 := by simp [S.co_bs]
theorem cb0s (j : Fin 3) : S.co 0 (S.bs j.succ) = 0 := by
  rw [S.co_bs, if_neg (Fin.succ_ne_zero j).symm]
theorem cbs0 (i : Fin 3) : S.co i.succ (S.bs 0) = 0 := by rw [S.co_bs, if_neg (Fin.succ_ne_zero i)]
theorem cbss (i j : Fin 3) : S.co i.succ (S.bs j.succ) = if i = j then 1 else 0 := by
  simp [S.co_bs, Fin.succ_inj]

theorem co_ext {x y : W.V} (h : ∀ i, S.co i x = S.co i y) : x = y :=
  S.C.ext (h 0) (by ext i; exact h i.succ)

theorem eta (x : W.V) : x = ∑ i, S.co i x • S.bs i := S.co_ext fun i => by
  simp [map_sum, S.co_bs]

theorem st_ax (i : Fin 3) : S.st (ax i) = S.bs 0 + S.bs i.succ := S.co_ext fun j => by
  rw [map_add, S.co_bs, S.co_bs]
  refine Fin.cases ?_ (fun j => ?_) j
  · simp [co]; exact (Fin.succ_ne_zero i).symm
  · simp [co, PiLp.single_apply]

/-- the basis of a cell that belongs to the four readings -/
noncomputable def rb : Basis (Fin 4) ℝ W.V := by
  refine Basis.ofEquivFun (LinearEquiv.ofLinearMap (LinearMap.pi fun k => W.val (S.rd k))
    (Fintype.linearCombination ℝ (Fin.cons (S.bs 0 - ∑ i : Fin 3, S.bs i.succ) fun i : Fin 3 => (2 : ℝ) • S.bs i.succ)) ?_ ?_)
  · refine LinearMap.pi_ext' fun k => LinearMap.ext_ring ?_
    ext j
    simp only [LinearMap.comp_apply, Fintype.linearCombination_apply_single, LinearMap.pi_apply,
      LinearMap.single_apply, one_smul, LinearMap.id_apply]
    refine Fin.cases ?_ (fun k => ?_) k <;> refine Fin.cases ?_ (fun j => ?_) j
    · simp [val_rd0, cb00, cb0s]
    · simp only [Fin.cons_zero, S.val_rd, map_sub, map_sum, cb00, cb0s, cbs0, cbss]; simp
    · simp [val_rd0, cb0s, (Fin.succ_ne_zero k).symm]
    · simp only [Fin.cons_succ, S.val_rd, map_smul, cb0s, cbss]
      simp [Pi.single_apply, Fin.succ_inj]; split_ifs <;> norm_num
  · refine LinearMap.ext fun x => S.co_ext fun j => ?_
    simp only [LinearMap.comp_apply, Fintype.linearCombination_apply, map_sum, map_smul,
      LinearMap.pi_apply, LinearMap.id_apply, Fin.sum_univ_succ (n := 3), Fin.cons_zero, Fin.cons_succ,
      S.val_rd, val_rd0, map_sub, map_add]
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [cb00, cb0s]
    · simp only [cbs0, cbss]; fin_cases j <;> simp

theorem rb_dual (k) : S.rb.dualBasis k = W.val (S.rd k) := by
  ext x; simp [rb]

theorem dual_eta (φ : Dual ℝ W.V) : φ = ∑ k, φ (S.rb k) • W.val (S.rd k) := by
  refine S.rb.ext fun i => ?_
  simp [← rb_dual]

/-- `x` with the first cell read by the functional `φ` -/
noncomputable def cL {R : W.Sys} : Dual ℝ W.V →ₗ[ℝ] W.E (W.comp W.cell R) →ₗ[ℝ] W.E R where
  toFun φ := ∑ k, φ (S.rb k) • W.condL (S.rd k)
  map_add' φ ψ := by simp [add_smul, Finset.sum_add_distrib]
  map_smul' c φ := by simp [mul_smul, Finset.smul_sum]

/-- readings after `cL` -/
theorem val_cL {R : W.Sys} (φ : Dual ℝ W.V) (r : W.Read R) (x) :
    W.val r (S.cL φ x) = φ (W.condR r x) := by
  conv_rhs => rw [S.dual_eta φ]
  simp [cL, LinearMap.sum_apply, W.val_joint']

theorem cL_val {n} (e : W.Read W.cell) (x : W.E (W.comp W.cell (W.chain n))) :
    S.cL (W.val e) x = W.condL e x := by
  rw [← sub_eq_zero]
  refine local_fixed S.Q n _ fun r _ => ?_
  rw [map_sub, S.val_cL, W.val_joint', sub_self]

/-- **Product functionals** on `n + 1` cells. -/
noncomputable def F : ∀ n, MultilinearMap ℝ (fun _ : Fin (n + 1) => Dual ℝ W.V) (Dual ℝ (W.E (W.chain n)))
  | 0 => LinearMap.uncurryLeft
      { toFun := fun φ => MultilinearMap.constOfIsEmpty ℝ _ φ
        map_add' := fun _ _ => by ext; rfl
        map_smul' := fun _ _ => by ext; rfl }
  | n + 1 => LinearMap.uncurryLeft
      { toFun := fun φ => (LinearMap.lcomp ℝ ℝ (S.cL (R := W.chain n) φ)).compMultilinearMap (F n)
        map_add' := fun φ ψ => by ext v x; simp [LinearMap.compMultilinearMap_apply]; rfl
        map_smul' := fun c φ => by ext v x; simp [LinearMap.compMultilinearMap_apply]; rfl }

theorem F_zero (φ : Fin 1 → Dual ℝ W.V) (x) : S.F 0 φ x = φ 0 x := rfl

theorem F_succ (n) (φ : Fin (n + 2) → Dual ℝ W.V) (x) :
    S.F (n + 1) φ x = S.F n (fun i => φ i.succ) (S.cL (φ 0) x) := rfl

theorem F_val : ∀ n (r : Fin (n + 1) → W.Read W.cell) (x), S.F n (fun i => W.val (r i)) x = W.val (W.jr n r) x
  | 0, _, _ => rfl
  | n + 1, r, x => by
    exact (F_val n (fun i => r i.succ) _).trans
      ((S.val_cL _ _ _).trans (W.val_joint _ _ _).symm)

/-- the first cell read by any functional, the others by readings -/
theorem F_first (n) (φ : Dual ℝ W.V) (r : Fin (n + 1) → W.Read W.cell)
    (x : W.E (W.comp W.cell (W.chain n))) :
    S.F (n + 1) (Fin.cons φ fun i => W.val (r i)) x = φ (W.condR (W.jr n r) x) := by
  exact (S.F_val n r _).trans (S.val_cL _ _ _)

include S in
/-- Two multilinear expressions agree if they agree on readings. -/
theorem mult_ext {n} {M : Type*} [AddCommGroup M] [Module ℝ M]
    {f g : MultilinearMap ℝ (fun _ : Fin n => Dual ℝ W.V) M}
    (h : ∀ r : Fin n → W.Read W.cell, f (fun i => W.val (r i)) = g fun i => W.val (r i)) : f = g :=
  Basis.ext_multilinear (fun _ => S.rb.dualBasis) fun v => by
    simpa only [rb_dual] using h fun i => S.rd (v i)

/-- Product readings fix the state. -/
theorem F_sep : ∀ n (x y : W.E (W.chain n)), (∀ φ, S.F n φ x = S.F n φ y) → x = y
  | 0, x, y, h => S.co_ext fun i => h fun _ => S.co i
  | n + 1, x, y, h => by
    have hL : ∀ φ, S.cL (R := W.chain n) φ x = S.cL φ y := fun φ => F_sep n _ _ fun ψ => by
      have := h (Fin.cons φ ψ)
      rw [S.F_succ, S.F_succ] at this; simpa using this
    refine joint_ext S.Q fun r _ => S.co_ext fun i => ?_
    exact (S.val_cL (S.co i) r x).symm.trans ((congrArg (W.val r) (hL _)).trans (S.val_cL (S.co i) r y))

include S in
theorem jr_sep (n) (x y : W.E (W.chain n)) (h : ∀ r, W.val (W.jr n r) x = W.val (W.jr n r) y) : x = y := by
  refine S.F_sep n x y fun φ => ?_
  have : (LinearMap.applyₗ x).compMultilinearMap (S.F n) = (LinearMap.applyₗ y).compMultilinearMap (S.F n) :=
    S.mult_ext fun r => by
      change S.F n _ x = S.F n _ y
      rw [S.F_val, S.F_val, h]
  exact congrArg (fun f => f φ) this

theorem F_relabel (n) (σ : Equiv.Perm (Fin (n + 1))) (φ : Fin (n + 1) → Dual ℝ W.V) (x) :
    S.F n φ (S.Z.relabel n σ x) = S.F n (fun i => φ (σ i)) x := by
  have : (LinearMap.applyₗ (S.Z.relabel n σ x)).compMultilinearMap (S.F n) =
      ((LinearMap.applyₗ x).compMultilinearMap (S.F n)).domDomCongr σ := S.mult_ext fun r => by
    change S.F n _ _ = S.F n (fun i => W.val (r (σ i))) x
    rw [S.F_val, S.F_val, S.Z.relabel_val]
  exact congrArg (fun f => f φ) this

end Setting
end World
end OIBridge.Cells
