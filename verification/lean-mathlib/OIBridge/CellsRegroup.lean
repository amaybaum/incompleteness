import OIBridge.CellsLinks

/-! # Listing and bracketing the cells of a group gives the older entry `Regroup` -/
namespace OIBridge.Cells
namespace World
variable {W : World} (Z : W.Labels)
include Z

/-- brackets can be moved for all systems, since every system is a group of cells -/
theorem Labels.assoc_ex (s t p : W.Sys) :
    ∃ A : W.E (W.comp (W.comp s t) p) ≃ₗ[ℝ] W.E (W.comp s (W.comp t p)), (∀ z, A z ∈ W.Ω _ ↔ z ∈ W.Ω _) ∧
      ∀ (r : W.Read t) (q : W.Read p) z, W.condR (W.joint r q) (A z) = W.condR r (W.condR q z) := by
  obtain ⟨s, rfl⟩ := Z.groups.2 s
  obtain ⟨t, rfl⟩ := Z.groups.2 t
  obtain ⟨p, rfl⟩ := Z.groups.2 p
  exact ⟨Z.rel (.node (.node s t) p) (.node s (.node t p)) (Equiv.sumAssoc _ _ _), Z.rel_mem (.node (.node s t) p) (.node s (.node t p)) _,
    Z.cond_assoc s t p⟩

omit Z in
/-- a system with one reading for every choice of `n + 1` readings of a cell -/
abbrev Listed (W : World) (n : ℕ) : Type := Σ s : W.Sys, (Fin (n + 1) → W.Read W.cell) → W.Read s

omit Z in
/-- one more cell in front -/
def frontE {L : Type} {n : ℕ} (e : L ≃ Fin (n + 1)) : Unit ⊕ L ≃ Fin (n + 1 + 1) where
  toFun := Sum.elim (fun _ => 0) fun i => (e i).succ
  invFun := Fin.cases (.inl ()) fun i => .inr (e.symm i)
  left_inv := by rintro (_ | i) <;> simp
  right_inv i := by refine Fin.cases ?_ (fun i => ?_) i <;> simp

omit Z in
/-- a row of cells is a group, with its cells numbered as in `jr` -/
theorem row_ex (W : World) : ∀ n, ∃ (t : Tree) (e : t.L ≃ Fin (n + 1)),
    (⟨t.sys W, fun r => t.fam W fun i => r (e i)⟩ : Listed W n) = ⟨W.chain n, W.jr n⟩
  | 0 => ⟨.leaf, (Equiv.ofUnique Unit (Fin 1)), Sigma.ext rfl (heq_of_eq (funext fun r =>
      congrArg r (Subsingleton.elim (α := Fin 1) _ _)))⟩
  | n + 1 => by
    obtain ⟨t, e, h⟩ := row_ex W n
    exact ⟨.node .leaf t, frontE e, congrArg (fun p : Listed W n =>
      (⟨W.comp W.cell p.1, fun r => W.joint (r 0) (p.2 fun i => r i.succ)⟩ : Listed W (n + 1))) h⟩

/-- the cells of a row can be listed in any order -/
theorem Labels.order_ex (n : ℕ) : ∃ L : Equiv.Perm (Fin (n + 1)) → W.E (W.chain n) ≃ₗ[ℝ] W.E (W.chain n),
    (∀ σ x, L σ x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧
      ∀ σ r x, W.val (W.jr n r) (L σ x) = W.val (W.jr n fun i => r (σ i)) x := by
  obtain ⟨t, e, h⟩ := row_ex W n
  have key : ∃ L : Equiv.Perm (Fin (n + 1)) → W.E (t.sys W) ≃ₗ[ℝ] W.E (t.sys W),
      (∀ σ x, L σ x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧ ∀ σ (r : Fin (n + 1) → W.Read W.cell) x,
        W.val (t.fam W fun i => r (e i)) (L σ x) = W.val (t.fam W fun i => r (σ (e i))) x :=
    ⟨fun σ => Z.rel t t ((e.trans σ).trans e.symm), fun σ x => Z.rel_mem _ _ _ x, fun σ r x => by
      rw [Z.rel_val]; simp⟩
  exact Eq.rec (motive := fun (p : Listed W n) _ => ∃ L : Equiv.Perm (Fin (n + 1)) → W.E p.1 ≃ₗ[ℝ] W.E p.1,
    (∀ σ x, L σ x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧ ∀ σ (r : Fin (n + 1) → W.Read W.cell) x,
      W.val (p.2 r) (L σ x) = W.val (p.2 fun i => r (σ i)) x) key h

/-- **Labels give the older entry.** -/
noncomputable def Labels.regroup : W.Regroup where
  assoc {s t p} := (Z.assoc_ex s t p).choose
  assoc_mem {s t p} := (Z.assoc_ex s t p).choose_spec.1
  assoc_cond {s t p} := (Z.assoc_ex s t p).choose_spec.2
  relabel n := (Z.order_ex n).choose
  relabel_mem n := (Z.order_ex n).choose_spec.1
  relabel_val n := (Z.order_ex n).choose_spec.2

theorem Labels.onlyCells : W.OnlyCells := Z.groups.2

end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.Labels.regroup
