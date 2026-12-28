import OIBridge.CellsQPrin
import OIBridge.CellsStates

/-! # The hypotheses of the main theorem hold for quantum bits -/

set_option linter.unusedSectionVars false

namespace OIBridge.Cells.Qu
open Matrix Complex
open scoped ComplexOrder Kronecker

section assoc
variable {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] [DecidableEq ι] [DecidableEq κ] [DecidableEq μ]

theorem assoc_cond (r : H κ) (q : H μ) (z : H ((ι × κ) × μ)) :
    pR (kr r q) (ren (Equiv.prodAssoc ι κ μ) z) = pR r (pR q z) := by
  refine Subtype.ext ?_
  ext i j
  simp only [pR_coe, pRm, ren_apply, kr_coe, kroneckerMap_apply, Fintype.sum_prod_type, Finset.mul_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_assoc _ _ _

theorem pair_ren (e : ι ≃ κ) (m : Matrix κ κ ℂ) (x : H ι) : pair m (ren e x) = pair (m.submatrix e e) x := by
  rw [pair_apply, pair_apply]
  congr 1
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, ren_apply, submatrix_apply]
  rw [← e.sum_comp]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← e.sum_comp]
  simp
end assoc

theorem assoc_condR (s t p : Tr) (r : Rd (I t)) (q : Rd (I p)) (z : H ((I s × I t) × I p)) :
    pR (rdAnd r q).1 (ren (Equiv.prodAssoc (I s) (I t) (I p)) z) = pR r.1 (pR q.1 z) := assoc_cond r.1 q.1 z

theorem assoc_memR (s t p : Tr) (z : H ((I s × I t) × I p)) :
    ren (Equiv.prodAssoc (I s) (I t) (I p)) z ∈ D (I s × (I t × I p)) ↔ z ∈ D ((I s × I t) × I p) := ren_mem _ z

/-- a row of cells -/
noncomputable def rowT (n : ℕ) : Tr := QW.chain n

/-- the labels of a row, listed -/
noncomputable def lst : ∀ n, I (rowT n) ≃ (Fin (n + 1) → Fin 2)
  | 0 => (Equiv.funUnique (Fin 1) (Fin 2)).symm
  | n + 1 => (Equiv.prodCongr (Equiv.refl (Fin 2)) (lst n)).trans (Fin.consEquiv fun _ => Fin 2)

theorem jr_entry : ∀ n (r : Fin (n + 1) → QW.Read QW.cell) (a b : I (rowT n)),
    Rd.m (ι := I (rowT n)) (QW.jr n r) a b = ∏ i, Rd.m (ι := Fin 2) (r i) (lst n a i) (lst n b i)
  | 0, r, a, b => by rw [Fin.prod_univ_one]; rfl
  | n + 1, r, a, b => by
    rw [Fin.prod_univ_succ]
    exact congrArg (Rd.m (ι := Fin 2) (r 0) a.1 b.1 * ·) (jr_entry n (fun i => r i.succ) a.2 b.2)

/-- the row in another order -/
noncomputable def ord (n : ℕ) (σ : Equiv.Perm (Fin (n + 1))) : I (rowT n) ≃ I (rowT n) :=
  ((lst n).trans (Equiv.arrowCongr σ (Equiv.refl (Fin 2)))).trans (lst n).symm

theorem lst_ord (n σ a i) : lst n (ord n σ a) i = lst n a (σ.symm i) := by simp [ord, Equiv.arrowCongr]

theorem ord_val (n : ℕ) (σ : Equiv.Perm (Fin (n + 1))) (r : Fin (n + 1) → QW.Read QW.cell) (x : H (I (rowT n))) :
    pair (Rd.m (ι := I (rowT n)) (QW.jr n r)) (ren (ord n σ) x) =
      pair (Rd.m (ι := I (rowT n)) (QW.jr n fun i => r (σ i))) x := by
  have e : (Rd.m (ι := I (rowT n)) (QW.jr n r)).submatrix (ord n σ) (ord n σ) =
      Rd.m (ι := I (rowT n)) (QW.jr n fun i => r (σ i)) := by
    funext a b
    refine (jr_entry n r _ _).trans (Eq.trans ?_ (jr_entry n _ a b).symm)
    rw [← Equiv.prod_comp σ]
    simp [lst_ord]
  exact (pair_ren _ _ x).trans (congrArg (fun m => pair m x) e)

theorem ord_mem (n σ) (x : H (I (rowT n))) : ren (ord n σ) x ∈ D (I (rowT n)) ↔ x ∈ D (I (rowT n)) := ren_mem _ x

noncomputable def regroup : QW.Regroup where
  assoc {s t p} := ren (Equiv.prodAssoc (I s) (I t) (I p))
  assoc_mem {s t p} z := assoc_memR s t p z
  assoc_cond {s t p} r q z := assoc_condR s t p r q z
  relabel n σ := ren (ord n σ)
  relabel_mem n σ x := ord_mem n σ x
  relabel_val n σ r x := ord_val n σ r x

/-- **The hypotheses of `six_principles` can be satisfied**: quantum bits satisfy them. -/
theorem hypotheses_hold : ∃ W : World, Nonempty W.Principles ∧ Nonempty W.Regroup :=
  ⟨QW, ⟨principles⟩, ⟨regroup⟩⟩

end OIBridge.Cells.Qu
#print axioms OIBridge.Cells.Qu.hypotheses_hold
