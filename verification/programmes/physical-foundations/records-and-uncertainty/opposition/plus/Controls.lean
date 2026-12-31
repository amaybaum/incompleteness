import Std

/- Standalone opposition controls. All gates operate on the same ordered pair.
   A true q is a visible one, and all sums are binary. -/
namespace Opposition

abbrev Slot := Bool × Bool
abbrev Pair := Slot × Slot
def H1 (z : Pair) : Pair := ((z.1.2,z.1.1),z.2)
def H2 (z : Pair) : Pair := (z.1,(z.2.2,z.2.1))
def C12 : Pair → Pair
  | ((a,u),(b,v)) => ((a,u ^^ v),(a ^^ b,v))
def C21 : Pair → Pair
  | ((a,u),(b,v)) => ((a ^^ b,u),(b,u ^^ v))
def F12 : Pair → Pair
  | ((a,u),(b,v)) => ((a,u ^^ (a ^^ b)),(b,v ^^ b))

def Q : Pair → Bool
  | ((a,u),(b,v)) => (a && u) ^^ (b && v)
def B : Pair → Pair → Bool
  | ((a,u),(b,v)), ((c,w),(d,t)) =>
    ((a && w) ^^ (u && c)) ^^ ((b && t) ^^ (v && d))

theorem physicalCopy : ∀ u v : Bool,
    H1 (C12 (H1 ((false,u),(false,v)))) = ((v,u),(u,v)) := by decide

theorem printedFails :
    let z : Pair := ((true,true),(true,true))
    Q z = false ∧ H1 (C21 (C12 z)) = ((false,true),(false,true)) ∧
    C21 (H1 (C12 z)) = ((false,true),(false,false)) := by decide

theorem clearingAfterSwitch : ∀ v : Bool,
    let z : Pair := ((true,false),(false,v))
    (if v then C21 (H1 z) else H1 z) = ((false,true),(false,false)) := by decide

theorem defect : ∀ a u b v : Bool,
    let z : Pair := ((a,u),(b,v))
    Q (F12 z) = (Q z ^^ (a || b)) := by decide

set_option maxHeartbeats 600000 in
theorem unchangedPairing : ∀ a u b v c w d t : Bool,
    let z : Pair := ((a,u),(b,v))
    let y : Pair := ((c,w),(d,t))
    Q (F12 z) = Q z → B (F12 z) (F12 y) = B z y := by decide

def five (z : Pair) := H1 (F12 (H2 (F12 (H1 z))))
def seven (z : Pair) := C12 (H1 (F12 (C21 (H2 (F12 (H1 z))))))
def eight (z : Pair) := C12 (H2 (C12 (five z)))

theorem twoCalls : ∀ a b : Bool,
    let z : Pair := ((false,a),(false,b))
    five z = ((b,a),(b,b)) ∧
    seven z = ((false,false),(b,a ^^ b)) ∧
    eight z = ((b,a ^^ b),(false,false)) := by decide

#print axioms physicalCopy
#print axioms printedFails
#print axioms clearingAfterSwitch
#print axioms defect
#print axioms unchangedPairing
#print axioms twoCalls
end Opposition
