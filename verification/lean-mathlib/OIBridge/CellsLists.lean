import OIBridge.CellsThree
import OIBridge.CellsChain
import OIBridge.CellsFew

/-! # The six principles and the three conditions describe the same worlds of cells

The six principles make single-cell readings enough for every group of cells, whatever the brackets
(`sep_all`). In a world in which every system is a group of cells the six principles and the three
conditions are therefore equivalent (`lists_agree`). Nothing here explains either list: single-cell
readings follow from principles 4 and 6 together with principle 2. -/
namespace OIBridge.Cells
namespace World
variable {W : World}

/-- a way of putting cells together, with any brackets -/
inductive Tree | leaf | node (s t : Tree)
def Tree.sys (W : World) : Tree → W.Sys
  | .leaf => W.cell
  | .node s t => W.comp (s.sys W) (t.sys W)
/-- one reading on every single cell of the group -/
def Tree.PR (W : World) : (t : Tree) → W.Read (t.sys W) → Prop
  | .leaf => fun _ => True
  | .node s t => fun q => ∃ e r, Tree.PR W s e ∧ Tree.PR W t r ∧ q = W.joint e r
theorem Tree.PR.isLocal : ∀ (t : Tree) (r : W.Read (t.sys W)), t.PR W r → W.Local r
  | .leaf, r, _ => .cell r
  | .node s t, _, ⟨e, r, h1, h2, h⟩ => h ▸ .joint e r (isLocal s e h1) (isLocal t r h2)
/-- readings of single cells fix the state of the group -/
def Tree.Sep (W : World) (t : Tree) : Prop :=
  ∀ y : W.E (t.sys W), (∀ r, t.PR W r → W.val r y = 0) → y = 0

/-- the readings `P` fix the state -/
def Fix (s : W.Sys) (P : W.Read s → Prop) : Prop := ∀ y : W.E s, (∀ r, P r → W.val r y = 0) → y = 0
def JP {s t : W.Sys} (P : W.Read s → Prop) (P' : W.Read t → Prop) (q : W.Read (W.comp s t)) : Prop :=
  ∃ e r, P e ∧ P' r ∧ q = W.joint e r

theorem fix_cell (Q : W.Principles) {R : W.Sys} {P : W.Read R → Prop} (hl : ∀ r, P r → W.Local r)
    (hp : Fix R P) : Fix (W.comp W.cell R) (JP (fun _ => True) P) := fun x h => by
  refine nothing_hidden Q (odd_dim Q) (fun y hy => hp y fun r hr => hy r (hl r hr)) x fun r _ => ?_
  refine cell_fixed Q.X fun e => ?_
  have : W.condL e x = 0 := hp _ fun q hq => by
    rw [W.val_joint', ← W.val_joint]; exact h _ ⟨e, q, trivial, hq, rfl⟩
  rw [← W.val_joint', this, map_zero]

theorem fix_assoc (Z : W.Regroup) {s t p : W.Sys} {A : W.Read s → Prop} {B : W.Read t → Prop}
    {C : W.Read p → Prop} (h1 : Fix _ (JP A (JP B C))) : Fix _ (JP (JP A B) C) := fun z h => by
  have h2 : Z.assoc z = 0 := h1 _ fun q ⟨e, q', he, ⟨r, q, hr, hq, e2⟩, e1⟩ => by
    subst e1; subst e2
    rw [W.val_joint, Z.assoc_cond, ← W.val_joint, ← W.val_joint]
    exact h _ ⟨_, q, ⟨e, r, he, hr, rfl⟩, hq, rfl⟩
  exact (LinearEquiv.map_eq_zero_iff _).1 h2

theorem fix_diff {s t : W.Sys} {A : W.Read s → Prop} {B : W.Read t → Prop} (hA : ∀ r, A r → W.Local r)
    (hB : ∀ r, B r → W.Local r) (F : Fix _ (JP A B)) (x y : W.E (W.comp s t))
    (h : ∀ (e : W.Read s) (r : W.Read t), W.Local e → W.Local r →
      W.val (W.joint e r) x = W.val (W.joint e r) y) : x = y :=
  sub_eq_zero.1 (F _ fun q ⟨e, r, he, hr, hq⟩ => by
    subst hq; rw [map_sub, sub_eq_zero]; exact h e r (hA e he) (hB r hr))

theorem sep_leaf (Q : W.Principles) : Tree.Sep W .leaf := fun y h => cell_fixed Q.X fun r => h r trivial

theorem sep_node (Q : W.Principles) (Z : W.Regroup) :
    ∀ (t p : Tree), p.Sep W → Tree.Sep W (.node t p)
  | .leaf, p, hp => fix_cell Q (Tree.PR.isLocal p) hp
  | .node a b, p, hp => fix_assoc Z (sep_node Q Z a (.node b p) (sep_node Q Z b p hp))

/-- **R1.** The six principles and regrouping: for every bracketing, single-cell readings fix the state. -/
theorem sep_all (Q : W.Principles) (Z : W.Regroup) : ∀ t : Tree, t.Sep W
  | .leaf => sep_leaf Q
  | .node s t => sep_node Q Z s t (sep_all Q Z t)

/-- a row of cells needs no regrouping -/
theorem sep_chain (Q : W.Principles) (n) (y : W.E (W.chain n))
    (h : ∀ r, W.Local r → W.val r y = 0) : y = 0 := local_fixed Q n y h

/-- If every system is a group of cells, `Notes` follows. -/
theorem notes_of_principles (Q : W.Principles) (Z : W.Regroup) (H : ∀ s, ∃ t : Tree, t.sys W = s) :
    W.Notes := by
  intro s t x y h
  obtain ⟨s, rfl⟩ := H s
  obtain ⟨t, rfl⟩ := H t
  exact fix_diff (Tree.PR.isLocal s) (Tree.PR.isLocal t) (sep_all Q Z (.node s t)) x y h
/-- every system of the world is a group of cells -/
def OnlyCells (W : World) : Prop := ∀ s, ∃ t : Tree, t.sys W = s

/-- **The two lists agree.** In a world made only of cells, which can be regrouped and exchanged, the
six principles hold exactly when questions are exact, single-cell readings are enough, and every sharp
question has a record that can be undone. -/
theorem lists_agree (Z : W.Regroup) (H : W.OnlyCells) :
    Nonempty W.Principles ↔ ∃ X : W.Exact, W.Notes ∧ ∀ {a}, W.Sharp a → Nonempty (Plain X a) := by
  constructor
  · rintro ⟨Q⟩
    refine ⟨Q.X, notes_of_principles Q Z H, fun ha => ⟨?_⟩⟩
    let G := Q.G ha
    exact { G.toContact with
      keeps := G.keeps, r := G.r, r_sharp := G.r_sharp, f := G.f, rec_yes := G.rec_yes, rec_no := G.rec_no }
  · rintro ⟨X, N, G⟩
    obtain ⟨P, -⟩ := Full.six ⟨X, fun ha => (G ha).some.record N ha, N.unlinked X, N⟩
    exact ⟨P⟩

end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.sep_chain
#print axioms OIBridge.Cells.World.sep_all
#print axioms OIBridge.Cells.World.lists_agree
