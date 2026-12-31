import OIBridge.CellsModel
import OIBridge.CellsFew

/-! # Control: quantum bits satisfy the three conditions -/
namespace OIBridge.Cells.Qu
open OIBridge.Cells.World

theorem qw_notes : QW.Notes := fun a b x y h => by
  rw [← sub_eq_zero]
  refine tomoN a b (tomo a) (tomo b) _ fun e r he hr => ?_
  refine (QW.val_joint (s := a) (t := b) e r (x - y)).symm.trans ?_
  exact (map_sub (QW.val (QW.joint e r)) x y).trans (sub_eq_zero.2 (h e r he hr))

/-- The hypotheses of `three_conditions` can be satisfied. -/
theorem three_hold : ∃ (W : World) (X : W.Exact), W.Notes ∧
    (∀ {a}, W.Sharp a → Nonempty (Plain X a)) ∧ Nonempty W.Regroup :=
  ⟨QW, principles.X, qw_notes, fun ha =>
    let G := principles.G ha
    ⟨{ G.toContact with keeps := G.keeps, r := G.r, r_sharp := G.r_sharp, f := G.f
                        rec_yes := G.rec_yes, rec_no := G.rec_no }⟩, ⟨regroup⟩⟩

end OIBridge.Cells.Qu
#print axioms OIBridge.Cells.Qu.three_hold
