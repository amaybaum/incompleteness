import Std

/-! A moving charge on the unrestricted binary slot. A prepared scalar
    obeys the real stencil as an integer equality. The response is checked
    algebraically assuming the scheduled data reach the receiving gate. -/
namespace Signal

abbrev BitField := Int → Int → Int → Int → Bool

def Native (q : BitField) : Prop := ∀ t x y z : Int,
    q (t+1) x y z = ((q t x y (z-1) ^^ q t x y (z+1)) ^^ q (t-1) x y z)

def wall (q : BitField) : BitField :=
  fun t x y z => q t x y z ^^ q (t-1) x y (z+1)

theorem stream {q : BitField} (h : Native q) (t x y z : Int) :
    wall q (t+1) x y z = wall q t x y (z-1) := by
  unfold wall
  rw [h, show t+1-1=t by omega, show z-1+1=z by omega]
  cases q t x y (z-1) <;> cases q t x y (z+1) <;> cases q (t-1) x y z <;> rfl

def beam (b : Int → Bool) : BitField :=
  fun t x y z => b (t-x+y-z)

theorem beam_native (b : Int → Bool) : Native (beam b) := by
  intro t x y z
  unfold beam
  rw [show t+1-x+y-z=t-x+y-(z-1) by omega,
      show t-1-x+y-z=t-x+y-(z+1) by omega]
  cases b (t-x+y-(z-1)) <;> cases b (t-x+y-(z+1)) <;> rfl

def value (q : BitField) (t x y z : Int) : Int := if q t x y z then 1 else 0

def Wave (f : Int → Int → Int → Int → Int) : Prop :=
  ∀ t x y z, 3 * (f (t+1) x y z + f (t-1) x y z) =
    f t (x+1) y z + f t (x-1) y z + f t x (y+1) z + f t x (y-1) z +
    f t x y (z+1) + f t x y (z-1)

theorem exact_reading (b : Int → Bool) : Wave (value (beam b)) := by
  intro t x y z
  unfold value beam
  rw [show t-(x+1)+y-z=t-1-x+y-z by omega, show t-(x-1)+y-z=t+1-x+y-z by omega,
      show t-x+(y+1)-z=t+1-x+y-z by omega, show t-x+(y-1)-z=t-1-x+y-z by omega,
      show t-x+y-(z+1)=t-1-x+y-z by omega, show t-x+y-(z-1)=t+1-x+y-z by omega]
  omega

def compare (g a u v H : Bool) :=
  (g ^^ (u && H)) ^^ ((g ^^ a) ^^ (v && H)) ^^ a

theorem change (g a u v H : Bool) (h : u ≠ v) : compare g a u v H = H := by
  cases g <;> cases a <;> cases u <;> cases v <;> cases H <;> first | rfl | contradiction

def record (old g a u v c : Bool) := old ^^ (compare g a u v old ^^ c)
def incident (b : Int → Bool) (x y start n : Int) :=
  beam b (2*(start+n+2)) x (y+2) 0

theorem write (old g a u v : Bool) (h : u ≠ v)
    (b : Int → Bool) (x y start n : Int) :
    record old g a u v (incident b x y start n) =
      b (2*start-x+y+2*(n+3)) := by
  unfold record incident beam
  rw [change _ _ _ _ _ h, show 2*(start+n+2)-x+(y+2)-0=2*start-x+y+2*(n+3) by omega]
  cases old <;> cases b (2*start-x+y+2*(n+3)) <;> rfl

theorem recover_clear (old g a u v : Bool) (h : u ≠ v)
    (b : Int → Bool) (x y start n : Int)
    (g' a' u' v' : Bool) (h' : u' ≠ v') :
    let m := record old g a u v (incident b x y start n)
    let read := compare g' a' u' v' m
    read = b (2*start-x+y+2*(n+3)) ∧ (m ^^ read) = false := by
  dsimp only
  rw [change _ _ _ _ _ h', write _ _ _ _ _ h]
  cases b (2*start-x+y+2*(n+3)) <;> exact ⟨rfl, rfl⟩

theorem lag_graph {α : Type} (add : α → α → α) (P Q : α → α)
    (cancel : ∀ a b, add (add a b) b = a)
    (left : ∀ a, Q (P a) = a)
    (run : Nat → α)
    (initial : run 0 = Q (run 1))
    (tick : ∀ i, run (i+2) =
      add (add (P (run (i+1))) (Q (run (i+1)))) (run i)) :
    ∀ i, run (i+2) = P (run (i+1)) := by
  intro i
  induction i with
  | zero =>
    rw [tick, initial, cancel]
  | succ i ih =>
    rw [tick]
    have eq : run (i+1) = Q (run (i+2)) := by rw [ih, left]
    change add (add (P (run (i+2))) (Q (run (i+2)))) (run (i+1)) = P (run (i+2))
    rw [eq, cancel]

#print axioms stream
#print axioms beam_native
#print axioms exact_reading
#print axioms change
#print axioms write
#print axioms recover_clear
#print axioms lag_graph
end Signal
