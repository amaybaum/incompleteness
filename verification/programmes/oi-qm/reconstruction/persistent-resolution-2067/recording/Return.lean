import Std

/-!
Two ticks of the binary cubic update. A frame lists the previous and
current slots. The record systems are the complete frames at x = -1, +1
on the first axis. This verifies deterministic transitions, including
a controlled change to the centre. Probability and access are separate.
-/

namespace Return

abbrev Site := Int × Int × Int
abbrev Frame := Bool × Bool
abbrev World := Site → Frame
def axis (i : Int) : Site := (i,0,0)

def step (w : World) : World := fun (i,j,k) =>
  ((w (i,j,k)).2,
   (w (i,j,k)).1 ^^ (w (i-1,j,k)).2 ^^ (w (i+1,j,k)).2 ^^
   (w (i,j-1,k)).2 ^^ (w (i,j+1,k)).2 ^^
   (w (i,j,k-1)).2 ^^ (w (i,j,k+1)).2)

def seed (h j : Bool) : World :=
  fun v => if v = axis 0 then (h,j) else (false,false)

def read (w : World) := (w (axis (-1)), w (axis 1))

def replace (w : World) (r : Bool) : World :=
  fun v => if v = axis 0 then ((w v).1,r) else w v

theorem recorded (h j : Bool) :
    read (step (seed h j)) = ((false,j),(false,j)) ∧
    step (seed h j) (axis 0) = (j,h) := by
  cases h <;> cases j <;> decide

theorem returned (h j : Bool) :
    read (step (step (seed h j))) = ((j,h),(j,h)) := by
  cases h <;> cases j <;> decide

theorem diverted (h j r : Bool) :
    read (step (replace (step (seed h j)) r)) = ((j,r),(j,r)) := by
  cases h <;> cases j <;> cases r <;> decide

theorem isolated {A B : Type} (test : (Frame × Frame) → A → B)
    (h h' j : Bool) (aux : A) :
    test (read (step (seed h j))) aux =
    test (read (step (seed h' j))) aux := by
  rw [(recorded h j).1, (recorded h' j).1]

#print axioms recorded
#print axioms returned
#print axioms diverted
#print axioms isolated
end Return

namespace Return

/-- Pivot the previous slot at each site to specify the next slot. -/
def loadFrame (u v : Site → Bool) : World :=
  fun s => (v s ^^ (step (fun t => (false,u t)) s).2, u s)

theorem target (u v : Site → Bool) (s : Site) :
    step (loadFrame u v) s = (u s, v s) := by
  rcases s with ⟨i,j,k⟩
  have cancel : ∀ a b c d e f x : Bool,
      ((x ^^ (false ^^ a ^^ b ^^ c ^^ d ^^ e ^^ f)) ^^
        a ^^ b ^^ c ^^ d ^^ e ^^ f) = x := by decide
  simp only [step, loadFrame, cancel]

def side (v : Site → Bool) (a : Int) :=
  v (axis (2*a)) ^^ v (a,-1,0) ^^ v (a,1,0) ^^ v (a,0,-1) ^^ v (a,0,1)

theorem cleared (h j : Bool) (u v : Site → Bool)
    (ul : u (axis (-1)) = false) (ur : u (axis 1) = false)
    (vl : v (axis (-1)) = j) (vr : v (axis 1) = j)
    (c : v (axis 0) = h) (l : side v (-1) = false) (r : side v 1 = false) :
    read (step (loadFrame u v)) = ((false,j),(false,j)) ∧
    read (step (step (loadFrame u v))) = ((j,h),(j,h)) := by
  constructor
  · simp only [read, target, ul, ur, vl, vr]
  have whole : step (loadFrame u v) = fun s => (u s,v s) := funext (target u v)
  rw [whole]
  unfold side axis at l r
  unfold read step axis
  unfold axis at ul ur vl vr c
  simp only [Int.reduceAdd, Int.reduceSub, Int.reduceMul] at l r ⊢
  rw [vl, vr, ul, ur, c]
  have swap (a b c d e f : Bool) (s : (a ^^ c ^^ d ^^ e ^^ f) = false) :
      (false ^^ a ^^ b ^^ c ^^ d ^^ e ^^ f) = b := by
    rw [Bool.false_xor, Bool.xor_comm a b]
    simp only [Bool.xor_assoc] at s ⊢
    rw [s, Bool.xor_false]
  have swap' (a b c d e f : Bool) (s : (a ^^ c ^^ d ^^ e ^^ f) = false) :
      (false ^^ b ^^ a ^^ c ^^ d ^^ e ^^ f) = b := by
    rw [Bool.false_xor, Bool.xor_comm b a, ← Bool.false_xor a]
    exact swap _ _ _ _ _ _ s
  rw [swap _ _ _ _ _ _ l, swap' _ _ _ _ _ _ r]

#print axioms target
#print axioms cleared
end Return
