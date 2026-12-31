import Std

/-!
The same cubic update on a side-five torus. Sites are represented by
integer triples and the specified seed is periodic. Substitution changes
the two exterior current slots at date two, leaving all else alone.
-/
namespace Loop

abbrev Site := Int × Int × Int
abbrev Frame := Bool × Bool
abbrev World := Site → Frame
def recSite (x : Int) := x % 5 == 1 || x % 5 == 4
def post (x : Int) := x % 5 == 2 || x % 5 == 3

def seed (h j : Bool) : World := fun (x,y,z) =>
  if y % 5 == 0 && z % 5 == 0 then
    (x % 5 == 0 && j, recSite x && h)
  else (false,false)

def tick (w : World) : World := fun (i,j,k) =>
  ((w (i,j,k)).2,
   (w (i,j,k)).1 ^^ (w (i-1,j,k)).2 ^^ (w (i+1,j,k)).2 ^^
   (w (i,j-1,k)).2 ^^ (w (i,j+1,k)).2 ^^
   (w (i,j,k-1)).2 ^^ (w (i,j,k+1)).2)

def setPosts (w : World) (r : Bool) : World := fun (x,y,z) =>
  if y % 5 == 0 && z % 5 == 0 && post x then ((w (x,y,z)).1, r)
  else w (x,y,z)

def pair (w : World) := (w (-1,0,0),w (1,0,0))
def both (x y : Bool) := ((x,y),(x,y))
def second (h j : Bool) := tick (tick (seed h j))

theorem inside (h j : Bool) (x y z : Int)
    (outside : ¬(y % 5 == 0 && z % 5 == 0 && recSite x) = true) :
    seed h j (x,y,z) = seed false j (x,y,z) := by
  simp only [seed]
  split
  · simp_all
  · rfl

set_option maxHeartbeats 1000000 in
theorem cycle (h j : Bool) :
    pair (seed h j) = both false h ∧
    (seed h j (2,0,0)).2 = false ∧ (seed h j (-2,0,0)).2 = false ∧
    pair (tick (seed h j)) = both h false ∧
    (tick (seed h j) (2,0,0)).2 = h ∧ (tick (seed h j) (-2,0,0)).2 = h ∧
    pair (second h j) = both false j ∧
    (second h j (2,0,0)).2 = h ∧ (second h j (-2,0,0)).2 = h ∧
    pair (tick (second h j)) = both j h ∧
    (tick (second h j) (2,0,0)).2 = j ∧ (tick (second h j) (-2,0,0)).2 = j := by
  cases h <;> cases j <;> decide

set_option maxHeartbeats 1000000 in
theorem interrupt (h j r : Bool) :
    pair (setPosts (second h j) r) = both false j ∧
    pair (tick (setPosts (second h j) r)) = both j r := by
  cases h <;> cases j <;> cases r <;> decide

#print axioms inside
#print axioms cycle
#print axioms interrupt
end Loop
