import Std

/- The three-site binary ring in the common-law calculation.
   Coordinates are (current,previous) and the order is target, left, right.
   No time-dependent control or extra measurement interaction. -/
namespace CommonRing

abbrev Site := Bool × Bool
abbrev Row := Site × Site × Site
def tick : Row → Row
  | ((a,d),(b,e),(c,f)) =>
    ((b ^^ c ^^ d,a),(c ^^ a ^^ e,b),(a ^^ b ^^ f,c))
def run : Nat → Row → Row
  | 0, z => z
  | n+1, z => tick (run n z)
def setup (x y u v : Bool) : Row := ((x,y),(false,u),(v,false))
def left (z : Row) := z.2.1
def right (z : Row) := z.2.2

/-- Two different times, or one shared exterior pair with an extra decoder. -/
theorem relay (x y u v : Bool) :
    let z := setup x y u v
    (right (run 1 z)).1 = x ∧ (right (run 2 z)).2 = x ∧
    (left (run 4 z)).1 = y ∧ (left (run 5 z)).2 = y ∧
    ((right (run 2 z)).1 ^^ (left (run 2 z)).2) = y ∧
    run 6 z = z := by
  cases x <;> cases y <;> cases u <;> cases v <;> decide +kernel

def cell (z w : Site) := ((z.1 && w.2) ^^ (z.2 && w.1))
def form (z w : Row) := cell z.1 w.1 ^^ cell (left z) (left w) ^^ cell (right z) (right w)

theorem conserve (z w : Row) : form (tick z) (tick w) = form z w := by
  revert z w
  simp only [Prod.forall]
  decide +kernel

theorem allTimes (n : Nat) (z w : Row) : form (run n z) (run n w) = form z w := by
  induction n with
  | zero => rfl
  | succ n ih => rw [run,run,conserve,ih]

#print axioms relay
#print axioms conserve
#print axioms allTimes

end CommonRing
