import Std

/- The moving tracks use the same four-state carriers as the memory.
   A frame contains one incoming carrier and two workspace carriers.
   One stage overwrites the previous memory after recording a comparison.
   The shift of frames along the line is fixed geometric routing. -/
namespace Conveyor
abbrev Slot := Bool × Bool
abbrev Frame := Slot × Slot × Slot
def H (u : Slot) : Slot := (u.2,u.1)
def C (u v : Slot) : Slot × Slot := ((u.1,u.2 ^^ v.2),(u.1 ^^ v.1,v.2))
def exchange (u v : Slot) : Slot × Slot :=
  let x := C u v
  let y := C x.2 x.1
  C y.2 y.1

def tick (m : Slot) (f : Frame) : Slot × Frame :=
  let a := H f.1
  let cmp := C m f.2.2
  let sample := C a f.2.1
  let v := exchange cmp.1 sample.1
  let r := C v.1 cmp.2
  (r.1,v.2,sample.2,r.2)

/-- Even the two blank ports need no knowledge of their hidden bits. -/
theorem account : ∀ b j a h u v : Bool,
    tick (b,j) ((a,h),(false,u),(false,v)) =
       ((h,(a ^^ u) ^^ v),(b,j ^^ v),(h,u),(b ^^ h,v)) := by decide

def run : Slot → List Frame → Slot × List Frame
  | m, [] => (m,[])
  | m, f::fs =>
    let step := tick m f
    let later := run step.1 fs
    (later.1,step.2::later.2)

def expected : Bool → List Frame → Bool × List (Bool × Bool × Bool)
  | m, [] => (m,[])
  | m, f::fs =>
    let later := expected f.1.2 fs
    (later.1,(m,f.1.2,m ^^ f.1.2)::later.2)

def visible (r : Slot × List Frame) :=
  (r.1.1, r.2.map fun f => (f.1.1,f.2.1.1,f.2.2.1))

theorem allRuns (m : Slot) (inputs : List Frame)
    (init : ∀ f ∈ inputs, f.2.1.1 = false ∧ f.2.2.1 = false) :
    visible (run m inputs) = expected m.1 inputs := by
  induction inputs generalizing m with
  | nil => rfl
  | cons f fs ih =>
    rcases m with ⟨b,j⟩
    rcases f with ⟨⟨a,h⟩,⟨u₀,u⟩,⟨v₀,v⟩⟩
    have z : u₀ = false ∧ v₀ = false := init _ (List.mem_cons_self ..)
    rcases z with ⟨rfl,rfl⟩
    have t := ih (h,(a ^^ u) ^^ v) (fun f hf => init f (List.mem_cons_of_mem _ hf))
    unfold visible at t
    simp only [run,account,visible,List.map_cons,expected]
    rw [Prod.mk.injEq] at t
    rw [t.1,t.2]

#print axioms account
#print axioms allRuns
end Conveyor
