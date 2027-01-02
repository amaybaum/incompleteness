import Coexist
namespace Matched
open Coexist

/- Two logical three-bit registers on disjoint sets of stored coordinates.
   Use the same Boolean projection for the input and both output ports.
   The source contains a redundant complementary pair encoding r. -/
abbrev Word := Bool × Bool × Bool
def X (s : Word) := s.2.1
def P (s : Word) := s.1
def N (s : Word) := xor (P s) (X s)
def targets (x u v w : Bool) : Data := fun y =>
  if y = 9 then w else data u x v y
def encode (s t : Word) :=
  code (data s.1 (!s.2.2) s.2.2) (data true true true)
       (targets (X s) t.1 (X t) t.2.2)
def update (s t : Word) : Word × Word :=
  ((s.1, xor (!s.2.2) (X s),s.2.2),
   (xor s.1 t.1, xor s.2.2 (X t),t.2.2))

theorem realized (s t : Word) :
    step (step (encode s t)) = encode (update s t).1 (update s t).2 := by
  unfold encode
  rw [half]
  apply congrArg (code _ _)
  funext y
  by_cases a : y = 0
  · subst y; simp [add,targets,data,update,X]
  by_cases b : y = 3
  · subst y; simp [add,targets,data,update,X]
  by_cases c : y = 6
  · subst y; simp [add,targets,data,update,X]
  simp [add,targets,data,update,X,a,b,c]

def blank : Word := (false,false,false)
theorem same_question (z x r : Bool) :
    let s := (z,x,r)
    let out := update s blank
    (P s,X s,N s,P out.1,P out.2,X out.1,X out.2) =
       (z,x,xor z x,z,z,x == r,r) := by
  cases z <;> cases x <;> cases r <;> rfl

theorem same_event (z x r : Bool) :
    let out := update (z,x,r) blank
    (X out.1 && X out.2) = (r && (x == r)) := by
  cases z <;> cases x <;> cases r <;> rfl
end Matched
#print axioms Matched.realized
#print axioms Matched.same_question
#print axioms Matched.same_event
