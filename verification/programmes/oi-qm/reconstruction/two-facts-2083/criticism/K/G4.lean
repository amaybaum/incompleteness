import OIBridge.CellsMain
import OIBridge.CellsLinksModel
open OIBridge.Cells OIBridge.Cells.World
#check @two_facts_rules
#check @two_facts_covert
#check @notes_of_two_facts
#check @two_or_three
#print axioms Qu.links_hold
#print axioms notes_of_rules
#print axioms two_facts_rules
/-- the model meets exactly the hypotheses of the main theorem -/
example : ∃ (W : World) (Z : W.Labels) (H : Common W Z), StrongLink Z H.X ∧ ThreeEven H.X ∧ CountAlike W Z ∧ AreBits H.X := by
  obtain ⟨W, Z, H, a, b, -, d⟩ := Qu.links_hold
  exact ⟨W, Z, H, a, b, d, two_facts_rules H a b d⟩
