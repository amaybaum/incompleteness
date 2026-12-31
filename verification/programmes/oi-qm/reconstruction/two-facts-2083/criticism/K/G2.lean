import OIBridge.CellsLinks
import OIBridge.CellsQWorld
namespace OIBridge.Cells
namespace World
variable {W : World}
def RelMid (Z : W.Labels) : Prop := ∀ (s t p : Tree) (z : W.E (W.comp (W.comp (s.sys W) (t.sys W)) (p.sys W))),
  Z.rel (.node (.node s t) p) (.node (.node s p) t)
    ((Equiv.sumAssoc _ _ _).trans ((Equiv.sumCongr (Equiv.refl _) (Equiv.sumComm _ _)).trans (Equiv.sumAssoc _ _ _).symm)) z = W.mid z
/-- every system is a group of cells, written in one way only -/
def Groups (W : World) : Prop := Function.Bijective (Tree.sys W)
theorem Groups.only (h : Groups W) : W.OnlyCells := h.2
end World
theorem qw_groups : World.Groups Qu.QW := by
  let f : Qu.Tr → World.Tree := fun s => s.rec .leaf fun _ _ a b => .node a b
  refine ⟨fun s t h => ?_, fun s => ⟨f s, ?_⟩⟩
  · have k : ∀ s : World.Tree, f (s.sys Qu.QW) = s := by
      intro s; induction s with
      | leaf => rfl
      | node a b ha hb => exact congrArg₂ World.Tree.node ha hb
    rw [← k s, h, k]
  · induction s with
    | c => rfl
    | n a b ha hb => exact congrArg₂ Qu.Tr.n ha hb
end OIBridge.Cells
