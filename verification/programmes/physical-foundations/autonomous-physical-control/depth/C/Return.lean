import Std

/- Surface with two neighbouring open shutters. Only the interior
   pulse meets a deployed receiver. A return loop changes the height
   boundary of the writer's model, not the longitudinal row. -/
namespace Reentry

structure Cell where
  q : Bool
  p : Bool

structure Pulse where
  r : Bool
  s : Bool
  lane : Bool

structure Bank where
  minus : Pulse
  center : Pulse
  plus : Pulse

structure Scene where
  target : Cell
  aux : Cell
  out : Cell
  bank : Bank

def H (x : Cell) : Cell := ⟨x.p,x.q⟩
def C (x y : Cell) : Cell × Cell := (⟨x.q,x.p ^^ y.p⟩,⟨y.q ^^ x.q,y.p⟩)

def contact (x : Cell) (p : Pulse) : Cell × Pulse :=
  (⟨x.q,x.p ^^ p.s⟩,{p with r := p.r ^^ x.q})

def fly (p : Pulse) := {p with lane := p.lane ^^ p.r}

def detector (on : Bool) (p : Pulse) (o : Cell) : Pulse × Cell :=
  if on && p.lane then
    ({p with s := p.s ^^ o.p}, {o with q := o.q ^^ p.r})
  else (p,o)

def sweep (deploy : Bool) (w : Scene) : Scene :=
  let a := contact w.target w.bank.center
  let b := contact w.aux w.bank.plus
  let c := contact a.1 (fly w.bank.minus)
  let d := contact b.1 (fly a.2)
  let e := detector deploy d.2 w.out
  ⟨c.1,d.1,e.2,⟨c.2,e.1,fly b.2⟩⟩

def prepare (w : Scene) : Scene :=
  let z := C (H w.target) w.aux
  {w with target := z.1, aux := z.2}

def finish (w : Scene) : Scene :=
  let z := C w.target w.aux
  {w with target := H z.1, aux := z.2}

def Ready (w : Scene) :=
  w.aux.q = false ∧ w.out.q = false ∧
  w.bank.center.r = true ∧ w.bank.center.lane = true

def edge (b : Bank) := b.minus.s ^^ b.plus.s

theorem readout (w : Scene) (h : Ready w) :
    let a := sweep true (prepare w)
    a.out.q = w.target.p ∧
    a.bank.center.s = (w.bank.center.s ^^ (w.target.p && w.out.p)) ∧
    edge a.bank = edge w.bank := by
  rcases h with ⟨ha,ho,hr,hl⟩
  cases u : w.target.p <;>
    simp [sweep,prepare,H,C,contact,fly,detector,edge,ha,ho,hr,hl,u]

/-- Arbitrary first and second pulse banks. Only their two edge parities
    enter the recovered target. The interior s may have changed. -/
theorem two_passes (w : Scene) (b : Bank) :
    let a := sweep true (prepare w)
    let z := finish (sweep false {a with bank := b})
    z.target = ⟨w.target.q ^^ edge w.bank ^^ edge b,w.target.p⟩ ∧
    z.aux.q = w.aux.q ∧ z.out = a.out := by
  simp [sweep,prepare,finish,H,C,contact,detector,fly,edge,
    Bool.xor_comm,Bool.xor_left_comm]

def coast : Nat → Pulse → Pulse
  | 0, p => p
  | n+1, p => fly (coast n p)

theorem free (n : Nat) (p : Pulse) :
    (coast n p).r = p.r ∧ (coast n p).s = p.s := by
  induction n with
  | zero => exact ⟨rfl,rfl⟩
  | succ _ ih => exact ih

def loop (n : Nat) (b : Bank) : Bank :=
  ⟨coast n b.minus, coast n b.center, coast n b.plus⟩

def circuit (n : Nat) (w : Scene) :=
  let a := sweep true (prepare w)
  finish (sweep false {a with bank := loop n a.bank})

theorem any_period (n : Nat) (w : Scene) (h : Ready w) :
    let z := circuit n w
    z.target = w.target ∧ z.aux.q = false ∧ z.out.q = w.target.p ∧
    (C z.out z.aux).2.q = w.target.p := by
  let a := sweep true (prepare w)
  obtain ⟨mark,_,boundary⟩ := readout w h
  have eq : edge (loop n a.bank) = edge w.bank := by
    rw [← boundary]
    simp [edge,loop,(free _ _).2,a]
  obtain ⟨recover,aux,copy⟩ := two_passes w (loop n a.bank)
  change (circuit n w).target = _ at recover
  change (circuit n w).aux.q = _ at aux
  change (circuit n w).out = _ at copy
  simp [recover,eq,aux,copy,h.1,mark,C]

theorem sweep_out (a : Scene) (n : Nat) :
    (finish (sweep false {a with bank := loop n a.bank})).aux.p =
    (a.aux.p ^^ a.bank.plus.s ^^ a.bank.center.s) := by
  simp [finish, C, sweep, contact, fly, loop, (free _ _).2]

theorem discharge (n : Nat) (w : Scene) (h : Ready w) :
    (circuit n w).aux.p = (w.aux.p ^^ (w.target.p && w.out.p)) := by
  obtain ⟨_,kick,_⟩ := readout w h
  change (sweep true (prepare w)).bank.center.s = _ at kick
  simp only [circuit,sweep_out,kick]
  simp [sweep,prepare,C,contact,fly,Bool.xor_comm,Bool.xor_left_comm]

#print axioms readout
#print axioms two_passes
#print axioms any_period
#print axioms discharge
end Reentry
