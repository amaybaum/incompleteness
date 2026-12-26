import N1
/- The four sites are a subset of the existing apparatus. No imposed boundary.
   The rebased slots 0,1 denote physical ticks 6,7. -/
open N1
namespace Payload

abbrev I : Site := ⟨1,0,0⟩
abbrev R : Site := ⟨1,1,0⟩
abbrev D : Site := ⟨2,0,0⟩
abbrev S : Site := ⟨2,1,0⟩
abbrev Slice := Site → Bool

def box (i r d s : Bool) : Slice := fun p =>
  if p.z = 0 then
    if p.x = 1 then (if p.y = 0 then i else if p.y = 1 then r else false)
    else if p.x = 2 then (if p.y = 0 then d else if p.y = 1 then s else false)
    else false
  else false

def drive (u v : Slice) : Slice :=
  fun p => update (u p) ((neighbours p).map v)

theorem little (b x : Bool) :
  update b [x,false,false,false,false,false] = b ∧
  update b [false,x,false,false,false,false] = b ∧
  update b [false,false,x,false,false,false] = b ∧
  update b [false,false,false,x,false,false] = b ∧
  update b [false,false,false,false,x,false] = b ∧
  update b [false,false,false,false,false,x] = b := by
  cases b <;> cases x <;> decide

theorem rule (a b c d e f g h : Bool) :
    drive (box a b c d) (box e f g h) =
    box (a ^^ (f && g)) (b ^^ (e && h)) (c ^^ (e && h)) (d ^^ (f && g)) := by
  funext ⟨x,y,z⟩
  dsimp only [drive, neighbours,List.map_cons,List.map_nil]
  by_cases hz : z=0
  · subst z
    by_cases hx : x=1 ∨ x=2
    · by_cases hy : y=0 ∨ y=1
      · rcases hx with rfl|rfl <;> rcases hy with rfl|rfl
        · change update a [g,false,f,false,false,false] = _
          change _ = (a ^^ (f && g))
          cases a <;> cases f <;> cases g <;> decide
        · change update b [h,false,false,e,false,false] = _
          change _ = (b ^^ (e && h))
          cases b <;> cases e <;> cases h <;> decide
        · change update c [false,e,h,false,false,false] = _
          change _ = (c ^^ (e && h))
          cases c <;> cases e <;> cases h <;> decide
        · change update d [false,f,false,g,false,false] = _
          change _ = (d ^^ (f && g))
          cases d <;> cases f <;> cases g <;> decide
      · have ny : y≠0 := by omega
        have n1 : y≠1 := by omega
        by_cases ht : y-1=0 ∨ y-1=1
        · have hp : y+1≠0 := by omega
          have hp' : y+1≠1 := by omega
          simp [box, ny, n1, hp, hp']
          exact (little _ _).2.2.2.1
        · have hm : y-1≠0 := by omega
          have hm' : y-1≠1 := by omega
          simp [box, ny, n1, hm, hm']
          exact (little _ _).2.2.1
    · have nx : x≠1 := by omega
      have n2 : x≠2 := by omega
      by_cases ht : x-1=1 ∨ x-1=2
      · have hp : x+1≠1 := by omega
        have hp' : x+1≠2 := by omega
        simp [box,nx,n2,hp,hp']
        exact (little _ _).2.1
      · have hm : x-1≠1 := by omega
        have hm' : x-1≠2 := by omega
        simp [box,nx,n2,hm,hm']
        exact (little _ _).1
  · by_cases hm : z-1=0
    · have hp : z+1≠0 := by omega
      simp [box,hz,hp]
      exact (little _ _).2.2.2.2.2
    · simp [box,hz,hm]
      exact (little _ _).2.2.2.2.1

end Payload
