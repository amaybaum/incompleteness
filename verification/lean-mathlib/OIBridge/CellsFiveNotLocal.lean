import OIBridge.CellsFive
import OIBridge.CellsNotLocal

/-! # No finite list of common hidden states supplies a world with `Five`

Bell's inequality is broken with four readings of a cell. All four are among the exact questions of its sharp
states. That these are readings follows from the field `follow` of `Five`. -/
namespace OIBridge.Cells
namespace World
variable {W : World} {Z : W.Labels}

/-- **Not local.** In a world with `Five`, some state of a pair has answers that no finite list of common hidden
states, independent of the questions, gives. -/
theorem five_not_local (F : Five W Z) : ∃ x ∈ W.Ω (W.comp W.cell W.cell), ¬ LocalPair x := by
  obtain ⟨X, -, -, h⟩ := n_bits_of_five F
  exact bits_not_local h
end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.five_not_local
