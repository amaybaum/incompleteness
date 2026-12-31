import R3.NoDice
import R3.Sat
open QMR QMR.World
/-- same contact, given exact questions, notes and regrouping -/
theorem same_contact {W : World} (X : W.Exact) (N : W.Notes) (Z : W.Regroup) {a : W.V} (ha : W.Sharp a) :
    Nonempty (Clean X a) ↔ Nonempty (Plain X a) :=
  ⟨fun ⟨G⟩ => ⟨G.plain N Z ha⟩, fun ⟨P⟩ => ⟨P.clean⟩⟩
example {W : World} (X : W.Exact) (N : W.Notes) (Z : W.Regroup) {a : W.V} (ha : W.Sharp a) (G : Clean X a) (x) :
    (G.plain N Z ha).g x = G.g x := rfl
/-- control: the hypotheses of `no_dice` can be met -/
theorem clean_hold : ∃ (W : World) (X : W.Exact), W.Notes ∧
    (∀ {a}, W.Sharp a → Nonempty (Clean X a)) ∧ Nonempty W.Regroup := by
  obtain ⟨W, X, N, G, Z⟩ := QMR.Qu.three_hold
  exact ⟨W, X, N, fun ha => ⟨(G ha).some.clean⟩, Z⟩
#print axioms same_contact
#print axioms clean_hold
#print axioms QMR.World.no_dice
