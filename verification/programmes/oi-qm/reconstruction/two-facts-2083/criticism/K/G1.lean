import OIBridge.CellsLinks
namespace OIBridge.Cells.World
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys
variable {W : World}
/-- proposed extra field of `Labels` -/
def RelVal (Z : W.Labels) : Prop := ∀ (s t : Tree) (σ : s.L ≃ t.L) (r : t.L → W.Read W.cell) x,
  W.val (t.fam W r) (Z.rel s t σ x) = W.val (s.fam W fun i => r (σ i)) x
/-- the field holds whenever the leaves are only renamed inside two parts (not for general σ) -/
example (Z : W.Labels) (s t s' t' : Tree) (σ : s.L ≃ s'.L) (τ : t.L ≃ t'.L) (h : ∀ r x,
    W.val (s'.fam W r) (Z.rel s s' σ x) = W.val (s.fam W fun i => r (σ i)) x) (r) (x) :
    W.val ((Tree.node s' t').fam W r) (Z.rel (.node s t) (.node s' t') (Equiv.sumCongr σ τ) x) =
      W.val ((Tree.node s t).fam W fun i => r (Equiv.sumCongr σ τ i)) x := by
  change W.val (W.joint _ _) _ = W.val (W.joint _ _) _
  rw [W.val_joint, W.val_joint, Z.fam_rel, h]; rfl
/-- `CountAlike` is implied by "single-cell readings are enough" -/
example (Z : W.Labels) (h : ∀ (s : Tree), ∀ x ∈ W.Ω (s.sys W), ∀ y ∈ W.Ω (s.sys W),
    (∀ r, W.val (s.fam W r) x = W.val (s.fam W r) y) → x = y) : W.CountAlike Z :=
  fun s x hx y hy k => h s x hx y hy fun r => by simpa [Z.rel_refl] using k s _ (.rel s s (Equiv.refl _)) r
/-- `NoCovert` is empty in a world without a blank start -/
example (Z : W.Labels) (X : W.Exact) (a) (ha : W.Sharp a) (h : IsEmpty (Record X a)) : NoCovert Z X :=
  fun G _ => (h.false (G ha)).elim
end OIBridge.Cells.World
