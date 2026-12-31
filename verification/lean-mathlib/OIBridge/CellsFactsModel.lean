import OIBridge.CellsFewModel
import OIBridge.CellsFacts

/-! # Control: quantum bits satisfy the two facts -/
namespace OIBridge.Cells.Qu
open World

theorem qw_onlyCells : QW.OnlyCells := fun s => by
  induction s with
  | c => exact ⟨.leaf, rfl⟩
  | n s t hs ht =>
    obtain ⟨a, rfl⟩ := hs
    obtain ⟨b, rfl⟩ := ht
    exact ⟨.node a b, rfl⟩

/-- The hypotheses of `two_facts` hold together in a world made only of quantum bits. -/
theorem facts_hold : ∃ (W : World) (X : W.Exact) (G : ∀ {a}, W.Sharp a → Record X a),
    W.Unlinked ∧ W.PureSeen ∧ NoReversal X G ∧ Nonempty W.Regroup ∧ W.OnlyCells := by
  obtain ⟨X, G, h⟩ := (facts_iff regroup qw_onlyCells).2 ⟨principles.X, qw_notes, fun ha =>
    let G := principles.G ha
    ⟨{ G.toContact with keeps := G.keeps, r := G.r, r_sharp := G.r_sharp, f := G.f
                        rec_yes := G.rec_yes, rec_no := G.rec_no }⟩⟩
  exact ⟨QW, X, G, h.1, h.2.1, h.2.2, ⟨regroup⟩, qw_onlyCells⟩

end OIBridge.Cells.Qu
#print axioms OIBridge.Cells.Qu.facts_hold
