import JointAccess

/- Exact lists of complete runs. The selector readout can be implemented
   with two ordinary bits and an independent five-valued choice coin. -/
namespace AccessControls
open Coaction JointAccess

def register : List (Entry (Bool × Bool)) :=
  [⟨false,false,some false,some false,(false,false)⟩,
   ⟨false,true,some false,some true,(false,true)⟩,
   ⟨true,false,some true,some false,(true,false)⟩,
   ⟨true,true,some true,some true,(true,true)⟩]

def lost : Readout (Bool × Bool) :=
  ⟨fun r => some r.1, fun _ => none, fun _ => false, false, false⟩

def retained : Readout (Bool × Bool) :=
  ⟨fun r => some r.1, fun r => some r.2, fun r => r.1 && r.2, false, false⟩

theorem blocked : Common lost register ∧ total (register.map lost.alts) a = 4 ∧
    total (register.map lost.alts) b = 4 ∧ total (register.map lost.joint) a = 4 ∧
    total (register.map lost.joint) b = 0 := by
  refine ⟨⟨by decide, ?_, by decide, ?_, ?_, by decide⟩,by decide⟩
  · unfold Uniform
    decide
  · decide
  · intro r _
    change false = (r.record.1 && false)
    simp

theorem copied : Agrees retained register ∧
    total (register.map retained.joint) left = 0 ∧ total (register.map retained.joint) right = 0 ∧
    total (register.map retained.joint) a = 4 ∧ total (register.map retained.joint) b = 4 ∧
    observed retained register = 1 := by
  exact ⟨fun _ _ => rfl,by decide⟩

def selected : Readout Bool := ⟨some,some,id,false,false⟩

def block (s t : Bool) : List (Entry Bool) :=
  (List.range 25).map fun i =>
    let x := if i%5 < 4 then s else t
    let y := if i%5 < 3 then t else s
    ⟨s,t,some x,some y,if i/5 < 3 then x else y⟩

def horizontal := block false false ++ block false true ++ block true false ++ block true true

set_option maxRecDepth 4000 in
theorem reciprocal : Common selected horizontal ∧ horizontal.length = 100 ∧
    total (horizontal.map selected.alts) a = 80 ∧ total (horizontal.map selected.alts) b = 60 ∧
    total (horizontal.map selected.joint) a = 64 ∧ total (horizontal.map selected.joint) b = 36 ∧
    total (horizontal.map selected.joint) miss = 0 := by
  refine ⟨⟨?_,?_,?_,?_,?_,?_⟩,?_⟩
  · decide
  · unfold Uniform
    decide
  · decide
  · decide
  · intro r _
    change r.record = (r.record && r.record)
    simp
  · decide
  · decide


def half : List (Entry Bool) :=
  register.map (fun r => ⟨r.s,r.t,some r.s,some r.s,r.s⟩) ++
  register.map (fun r => ⟨r.s,r.t,some r.t,some r.t,r.t⟩)

theorem preserving : Common selected half ∧ half.length = 8 ∧
    total (half.map selected.alts) a = 4 ∧ total (half.map selected.alts) b = 4 ∧
    total (half.map selected.joint) a = 4 ∧ total (half.map selected.joint) b = 4 ∧
    total (half.map selected.joint) miss = 0 := by
  refine ⟨⟨by decide,?_,by decide,by decide,?_,by decide⟩,by decide⟩
  · unfold Uniform
    decide
  · intro r _
    change r.record = (r.record && r.record)
    simp

end AccessControls
