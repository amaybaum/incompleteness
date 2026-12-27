import Contacts
/- Variable-width agreement on either coordinate. The distinguished first
   cell remains, all following cells are used for the equality tests. -/
open Lean.Grind Std Contacts
namespace Agreement
variable {R : Type} [CommRing R]

theorem x_step (a b : R) (l : List (R × R)) :
    a*(b+sy l) + dot (rest a 0 l) = a*b + dot l ∧
    rest (-a) 0 (rest a 0 l) = l ∧
    (b+sy l)-sy (rest a 0 l) = b ∧
    ((∀ z ∈ rest a 0 l, z.1=0) ↔ ∀ z ∈ l, z.1=a) := by
  induction l with
  | nil => simp [dot,sy,rest]; grind
  | cons z l ih =>
    have e (a : R) (z : R × R) (l) : rest a 0 (z::l) = (z.1-a,z.2-0)::rest a 0 l := rfl
    obtain ⟨p,q,t,h⟩ := ih
    simp only [e,dot,sy,q,List.cons.injEq,List.forall_mem_cons,h]
    constructor
    · grind
    refine ⟨⟨?_,True.intro⟩,?_,?_⟩
    · cases z; congr 1 <;> grind
    · grind
    · grind

theorem y_step (a b : R) (l : List (R × R)) :
    (a+sx l)*b + dot (rest 0 b l) = a*b + dot l ∧
    rest 0 (-b) (rest 0 b l) = l ∧
    (a+sx l)-sx (rest 0 b l) = a ∧
    ((∀ z ∈ rest 0 b l, z.2=0) ↔ ∀ z ∈ l, z.2=b) := by
  induction l with
  | nil => simp [dot,sx,rest]; grind
  | cons z l ih =>
    have e (b : R) (z : R × R) (l) : rest 0 b (z::l) = (z.1-0,z.2-b)::rest 0 b l := rfl
    obtain ⟨p,q,t,h⟩ := ih
    simp only [e,dot,sx,q,List.cons.injEq,List.forall_mem_cons,h]
    constructor
    · grind
    refine ⟨⟨?_,True.intro⟩,?_,?_⟩
    · cases z; congr 1 <;> grind
    · grind
    · grind
#print axioms x_step
#print axioms y_step
end Agreement
