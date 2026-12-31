import Std

/- Independent encoding by the coordinator of the operations review's
   anonymous co-release counterexample. Only the drift moves identities.
   An inert tag tracks the initial A particle. All assignments allowed. -/
namespace Delivery
structure Body where
  q : Bool
  p : Bool
  original : Bool
  deriving DecidableEq

def H (x : Body) : Body := { x with q := x.p, p := x.q }
def C (x y : Body) : Body × Body :=
  ({ x with p := x.p ^^ y.p }, { y with q := x.q ^^ y.q })

def drift (x y : Body) : Body × Body :=
  if x.q == y.q then (x,y) else ({y with q := x.q}, {x with q := y.q})

structure Frame where
  left : Body
  right : Body
  mark : Body
  user : Body
  deriving DecidableEq

def eject (a h v r d : Bool) : Frame :=
  let x := H ⟨a,h,true⟩
  let y := H ⟨a,v,false⟩
  let (x,m) := C x ⟨false,r,false⟩
  let (y,x) := C y x
  let (x,y) := C x y
  let (x,y) := drift x y
  let (m,u) := C m ⟨false,d,false⟩
  ⟨H x,H y,m,u⟩

theorem eject_formula (a h v r d : Bool) :
    eject a h v r d =
      ⟨⟨if v then r else a,h ^^ v,!v⟩,
       ⟨if v then a else r,h,v⟩,⟨h,r ^^ d,false⟩,⟨h,d,false⟩⟩ := by
  decide +revert

theorem together (a h v r d : Bool) :
    let o := eject a h v r d
    (if v then o.right else o.left) = ⟨a,h,true⟩ ∧
    (if v then o.left else o.right).original = false ∧
    o.mark.q = h ∧ o.user.q = h := by
  decide +revert

def visible (o : Frame) := (o.left.q,o.right.q,o.mark.q,o.user.q)

theorem ambiguity (a h d : Bool) :
    visible (eject a h false a d) = visible (eject a h true a d) ∧
    (eject a h false a d).left.original ≠ (eject a h true a d).left.original := by
  decide +revert

def n (b : Bool) := if b then 1 else 0
def named (a h d : Bool) (g : Bool × Bool × Bool × Bool → Bool)
    (v r : Bool) :=
  n (g (visible (eject a h v r d)) == v)

theorem lane_bound (a h d : Bool) (g : Bool × Bool × Bool × Bool → Bool) :
    named a h d g false a + named a h d g true a +
      named a h d g false (!a) + named a h d g true (!a) ≤ 3 := by
  simp only [named, (ambiguity a h d).1]
  generalize g (visible (eject a h true a d)) = u
  generalize g (visible (eject a h false (!a) d)) = v
  generalize g (visible (eject a h true (!a) d)) = w
  cases u <;> cases v <;> cases w <;> decide

theorem mark_bound (a h d r : Bool) (g : Bool × Bool → Bool) :
    let x := eject a h false r d
    let y := eject a h true r d
    n (g (x.mark.q,x.user.q) == false) + n (g (y.mark.q,y.user.q) == true) = 1 := by
  simp only [eject_formula]
  cases g (h,h) <;> decide

#print axioms eject_formula
#print axioms together
#print axioms ambiguity
#print axioms lane_bound
#print axioms mark_bound
/- The mathematical reviewer independently exhibited a whole class
   admitting anonymous delivery.  At the selected b, f(u,b) holds just for
   u=z.  As f = sigma xor t, the body moves iff (u=z) xor t.
   The wiring constants are set before the specimen arrives. -/
def pre (a h b v u w : Bool) : Frame :=
  let (x,m) := C ⟨a,h,true⟩ ⟨false,u,false⟩
  let (m,x) := C m x
  let (x,m) := C x m
  ⟨H x,⟨b,v,false⟩,H m,⟨true,w,false⟩⟩

theorem pre_formula (a h b v u w : Bool) :
    pre a h b v u w =
      ⟨⟨u,false,true⟩,⟨b,v,false⟩,⟨h,a,false⟩,⟨true,w,false⟩⟩ := by
  decide +revert

def cross (o : Frame) (t move : Bool) : Frame :=
  let (x,y) := if move then (o.right,o.left) else (o.left,o.right)
  let (l,r) := if t then (o.right.q,o.left.q) else (o.left.q,o.right.q)
  {o with left := {x with q := l}, right := {y with q := r}}

def addMark (i m d : Body) (flip : Bool) : Body × Body × Body :=
  let (d,i) := if flip then C d i else (d,i)
  let (m,j) := C m (H i)
  (H j,m,d)

def send (o : Frame) (a z b t : Bool) : Frame :=
  let l := if t then b else !z
  let r := if t then !z else b
  let (x,m,d) := addMark o.left o.mark o.user (l ^^ a)
  let (y,m,d) := addMark o.right m d (r ^^ a)
  ⟨x,y,m,d⟩

def delivered (a h move : Bool) (o : Frame) : Prop :=
  (if move then o.right else o.left) = ⟨a,h,true⟩ ∧
  (if move then o.left else o.right).original = false ∧ o.mark.q = h

instance (a h move : Bool) (o : Frame) : Decidable (delivered a h move o) := by
  unfold delivered
  infer_instance

set_option maxHeartbeats 3000000 in
theorem group (a h b v u w z t : Bool) :
    let k := (u == z) ^^ t
    delivered a h k (send (cross (pre a h b v u w) t k) a z b t) := by
  decide +revert

theorem usingTable (a h b v u w z t : Bool) (sigma : Bool → Bool → Bool)
    (active : ∀ i, sigma i b = ((i == z) ^^ t)) :
    let o := pre a h b v u w
    let k := sigma o.left.q o.right.q
    delivered a h k (send (cross o t k) a z b t) := by
  have e : sigma (pre a h b v u w).left.q (pre a h b v u w).right.q =
      ((u == z) ^^ t) := by
    rw [pre_formula]
    exact active u
  dsimp only
  rw [e]
  exact group a h b v u w z t

#print axioms pre_formula
#print axioms group
#print axioms usingTable
end Delivery
