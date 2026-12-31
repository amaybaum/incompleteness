import Std

/- Full working rails, in the moving frame at the selected z.
   The signal on the rear rail is always C(B,E).
   v=1 transits and instruction timing are accounted for separately. -/
namespace Occupied

structure Atom where
  q : Bool
  p : Bool
  tag : Nat

structure Pack where
  t : Atom
  b : Atom
  e : Atom
  l : Atom

structure Frame extends Pack where
  r : Atom

structure Row where
  f : Frame
  bo : Atom
  eo : Atom
  lo : Atom

structure Blockers where
  b : Bool
  e : Bool
  l : Bool
  ib : Nat
  ie : Nat
  il : Nat

def pack (f : Frame) (b : Blockers) : Row :=
  ⟨f, ⟨false,b.b,b.ib⟩, ⟨false,b.e,b.ie⟩, ⟨false,b.l,b.il⟩⟩

def H (x : Atom) : Atom := {x with q := x.p, p := x.q}
def C (x y : Atom) : Atom × Atom :=
  ({x with p := x.p ^^ y.p}, {y with q := y.q ^^ x.q})

inductive Pulse
  | Ht | TE | ET | TB | LB | BL | BE

def hit (op : Pulse) (f : Frame) : Frame :=
  match op with
  | .Ht => {f with t := H f.t}
  | .TE => {f with t := (C f.t f.e).1, e := (C f.t f.e).2}
  | .ET => {f with e := (C f.e f.t).1, t := (C f.e f.t).2}
  | .TB => {f with t := (C f.t f.b).1, b := (C f.t f.b).2}
  | .LB => {f with l := (C f.l f.b).1, b := (C f.l f.b).2}
  | .BL => {f with b := (C f.b f.l).1, l := (C f.b f.l).2}
  | .BE => {f with b := (C f.b f.e).1, e := (C f.b f.e).2}

-- force = some c is used only to replay the T,R swaps of a chosen path.
def swap (u : Bool) (x y : Atom) : Atom × Atom := if u then (y,x) else (x,y)
def rail (moving : Bool) (x y : Atom) : Bool := moving && x.q && y.q

def move (moving : Bool) (force : Option Bool) (f : Frame) : Frame :=
  let a := swap (force.getD (rail moving f.t f.r)) f.t f.r
  {f with t := a.1, r := a.2}

def travel (moving : Bool) (force : Option Bool) (f : Frame) (s : Row) : Row :=
  let u := move moving force f
  let re := C s.bo s.eo
  let b := swap (rail moving u.b re.1) u.b re.1
  let e := swap (rail moving u.e re.2) u.e re.2
  let l := swap (rail moving u.l s.lo) u.l s.lo
  ⟨{u with b := b.1, e := e.1, l := l.1}, b.2, e.2, l.2⟩

def tick (moving : Bool) (force : Option Bool) (op : Pulse) (s : Row) : Row :=
  travel moving force (hit op s.f) s

def extra (b : Blockers) : Blockers := {b with b := b.b ^^ b.e}

theorem carried (d : Bool) (c : Option Bool) (u f : Frame) (b : Blockers) :
    travel d c u (pack f b) = pack (move d c u) (extra b) := by
  simp [travel,pack,rail,C,swap,extra]

theorem occupiedTick (d : Bool) (c : Option Bool) (op : Pulse) (f : Frame) (b : Blockers) :
    tick d c op (pack f b) = pack (move d c (hit op f)) (extra b) := by
  exact carried d c _ _ _

theorem twiceExtra (b : Blockers) : extra (extra b) = b := by
  simp [extra]

def two (d : Bool) (x y : Option Bool) (i j : Pulse) (s : Row) : Row :=
  tick d y j (tick d x i s)

theorem paired (d : Bool) (x y : Option Bool) (i j : Pulse) (f : Frame) (b : Blockers) :
    two d x y i j (pack f b) = pack (move d y (hit j (move d x (hit i f)))) b := by
  rw [two,occupiedTick,occupiedTick,twiceExtra]

-- None means physical propagation. The three masks suffice for a forced trace.
def body (d : Bool) (u v w : Option Bool) (s : Row) : Row :=
  let a := two d u u .Ht .TE s
  let b := two d v v .ET .TB a
  let c := two d u u .ET .TE b
  let e := two d u w .LB .ET c
  two d w u .TB .ET e

def close (d : Bool) (u : Option Bool) (s : Row) : Row :=
  two d u u .Ht .LB s

def active (d : Bool) (s : Row) : Row :=
  close d none (body d none none none s)

def forced (c a : Bool) (s : Row) : Row :=
  close true (some a) (body true (some c) (some true) (some (!c)) s)

structure IDs where
  t : Nat
  b : Nat
  e : Nat
  l : Nat
  r : Nat

def sample (i : IDs) (a h r e l w : Bool) : Frame :=
  ⟨⟨⟨a,h,i.t⟩, ⟨false,r,i.b⟩, ⟨true,e,i.e⟩, ⟨false,l,i.l⟩⟩, ⟨true,w,i.r⟩⟩

def reported (i : IDs) (a h r e l w c : Bool) : Frame :=
  ⟨⟨⟨a,h,i.t⟩, ⟨c,r,i.b⟩, ⟨true,e ^^ (c && r),i.e⟩,
    ⟨false,l,i.l⟩⟩, ⟨true,w,i.r⟩⟩

def raw (i : IDs) (a h c r d e u l y w : Bool) : Frame :=
  ⟨⟨⟨a,h,i.t⟩, ⟨c,r,i.b⟩, ⟨d,e,i.e⟩, ⟨u,l,i.l⟩⟩, ⟨y,w,i.r⟩⟩

section
variable (i : IDs) (a h c r d e u l y w : Bool)
theorem atH :
    hit .Ht (raw i a h c r d e u l y w) = raw i h a c r d e u l y w := rfl
theorem atTE :
    hit .TE (raw i a h c r d e u l y w) = raw i a (h ^^ e) c r (d ^^ a) e u l y w := rfl
theorem atET :
    hit .ET (raw i a h c r d e u l y w) = raw i (a ^^ d) h c r d (e ^^ h) u l y w := rfl
theorem atTB :
    hit .TB (raw i a h c r d e u l y w) = raw i a (h ^^ r) (c ^^ a) r d e u l y w := rfl
theorem atLB :
    hit .LB (raw i a h c r d e u l y w) = raw i a h (c ^^ u) r d e u (l ^^ r) y w := rfl
theorem atMove (m : Bool) (z : Option Bool) :
    move m z (raw i a h c r d e u l y w) =
    if z.getD (m && a && y) then raw {i with t := i.r, r := i.t} y w c r d e u l a h
    else raw i a h c r d e u l y w := by
  unfold move rail raw
  dsimp only
  split <;> simp_all [swap]
end

theorem stageSix (i : IDs) (a h r e l w : Bool) (b : Blockers) :
    let u := two true none none .Ht .TE (pack (sample i a h r e l w) b)
    let v := two true none none .ET .TB u
    two true none none .ET .TE v = pack (raw i h a true r true e false l true (w ^^ r)) b := by
  dsimp only
  simp only [paired]
  have init : sample i a h r e l w = raw i a h false r true e false l true w := rfl
  rw [init]
  cases h <;> simp [atH,atTE,atET,atTB,atMove]
  all_goals cases e <;> cases r <;> cases w <;> rfl

theorem toggle (i : IDs) (a h u r e l w : Bool) (b : Blockers) :
    active true (pack (raw i a h u r true e false l true w) b) =
    pack (raw i a h (u ^^ h) r true (e ^^ (h && r)) false l true w) b := by
  simp only [active,close,body,paired]
  cases h <;> cases a <;> cases u <;>
    simp [atH,atTE,atET,atTB,atLB,atMove]
  all_goals first | rfl | (cases e <;> cases r <;> cases w <;> rfl)

theorem read (i : IDs) (a h r e l w : Bool) (b : Blockers) :
    active true (pack (sample i a h r e l w) b) =
    pack (reported i a h r e l w h) b := by
  have lemma0 := toggle i a h false r e l w b
  rw [Bool.false_xor] at lemma0
  exact lemma0

theorem erase (i : IDs) (a h r e l w : Bool) (b : Blockers) :
    active true (pack (reported i a h r e l w h) b) =
    pack (sample i a h r e l w) b := by
  have lemma0 := toggle i a h h r (e ^^ (h && r)) l w b
  simp at lemma0
  exact lemma0

theorem replay (i : IDs) (a h r e l w c : Bool) (b : Blockers) :
    forced c a (pack (sample i a h r e l w) b) =
    pack (reported i a h r e l w c) b := by
  simp only [forced,close,body,paired]
  have init : sample i a h r e l w = raw i a h false r true e false l true w := rfl
  rw [init]
  cases c <;> cases a <;> cases h <;>
    simp [atH,atTE,atET,atTB,atLB,atMove]
  all_goals first | rfl | (cases e <;> cases r <;> cases w <;> rfl)

theorem disabled (i : IDs) (a h r e l w : Bool) (b : Blockers) :
    active false (pack (sample i a h r e l w) b) =
    pack (raw i (a ^^ r) h h r true e false l true w) b := by
  simp only [active,close,body,paired]
  have init : sample i a h r e l w = raw i a h false r true e false l true w := rfl
  rw [init]
  cases h <;> simp [atH,atTE,atET,atTB,atLB,atMove]
  all_goals cases e <;> cases r <;> cases a <;> rfl

-- An optional two-tick use of the record on independent destination L.
def useRecord (go : Bool) (s : Row) : Row :=
  if go then two true none none .BL .BE s else s

def returned (go : Bool) (i : IDs) (a h r e l w : Bool) : Frame :=
  if go then
    raw i a h h ((r ^^ l) ^^ (e ^^ (h && r))) (!h) (e ^^ (h && r)) h l true w
  else reported i a h r e l w h

theorem acted (go : Bool) (i : IDs) (a h r e l w : Bool) (b : Blockers) :
    useRecord go (pack (reported i a h r e l w h) b) =
    pack (returned go i a h r e l w) b := by
  cases go
  · rfl
  simp only [useRecord,if_true,paired]
  cases a <;> cases h <;> rfl

-- Docks group the four v=1 passengers by their respective crossing times.
-- No crossing or interaction occurs for a passenger away from its own bend.
inductive Port
  | T | B | E | L

def exchange (i : Port) (f : Frame) (u : Pack) : Frame × Pack :=
  match i with
  | .T => ({f with t := u.t}, {u with t := f.t})
  | .B => ({f with b := u.b}, {u with b := f.b})
  | .E => ({f with e := u.e}, {u with e := f.e})
  | .L => ({f with l := u.l}, {u with l := f.l})

def bend (i : Port) (s : Row × Pack) : Row × Pack :=
  let a := exchange i s.1.f s.2
  (travel true none a.1 s.1, a.2)

def dock (s : Row × Pack) : Row × Pack :=
  bend .L (bend .E (bend .B (bend .T s)))

theorem passenger (x : Atom) (p : Bool) (j : Nat) :
    swap (rail true x ⟨false,p,j⟩) x ⟨false,p,j⟩ = (x,⟨false,p,j⟩) := by
  simp [rail,swap]

theorem transfer (a t : Pack) (r : Atom) (b : Blockers) :
    dock (pack ⟨a,r⟩ b, t) = (pack ⟨t,r⟩ b, a) := by
  simp only [dock,bend,carried,twiceExtra]
  cases t with
  | mk x _ _ _ =>
    cases x with
    | mk q _ _ =>
      cases r with
      | mk y _ _ => cases q <;> cases y <;> rfl

theorem filler (f : Frame) (b : Blockers) :
    two true none none .BE .BE (pack f b) = pack f b := by
  rw [paired]
  cases f with
  | mk s r =>
    cases s with
    | mk t v e l =>
      cases t with
      | mk tq _ _ =>
        cases r with
        | mk rq _ _ =>
          cases tq <;> cases rq <;> simp [move,swap,rail,hit,C]

def pause : Nat → Row → Row
  | 0, s => s
  | n+1, s => pause n (two true none none .BE .BE s)

theorem pauseOK (f : Frame) (b : Blockers) (n : Nat) :
    pause n (pack f b) = pack f b := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pause,filler,ih]

-- The incoming offsets are -4j-i, with four successive channels per batch.
theorem distinctRays {m n j k i l : Nat} (width : 4*n ≤ m)
    (hj : j < n) (hk : k < n) (hi : i < 4) (hl : l < 4)
    (same : (4*j+i) % m = (4*k+l) % m) : j = k ∧ i = l := by
  rw [Nat.mod_eq_of_lt (by omega : 4*j+i < m),
      Nat.mod_eq_of_lt (by omega : 4*k+l < m)] at same
  omega

-- The second block receives the displaced first block after one z circuit.
def cycle (n : Nat) (go : Bool) (s : Row) (u : Pack) : Row × Pack :=
  let i := dock (s,u)
  let j := useRecord go (active true i.1)
  dock (pause n j,i.2)

theorem clean (n : Nat) (go : Bool) (i : IDs) (a h r e l w : Bool) (b : Blockers) (p : Pack) :
    let station := pack ⟨p,⟨true,w,i.r⟩⟩ b
    cycle n go station (sample i a h r e l w).toPack =
      (station, (returned go i a h r e l w).toPack) := by
  dsimp only [cycle]
  rw [transfer]
  change dock (pause n (useRecord go (active true (pack (sample i a h r e l w) b))),p) = _
  rw [read,acted,pauseOK]
  cases go <;> exact transfer _ _ _ _

structure Job where
  a : Bool
  h : Bool
  r : Bool
  e : Bool
  l : Bool
  labels : IDs

def enter (x : Job) : Pack :=
  (sample x.labels x.a x.h x.r x.e x.l false).toPack

def leave (go : Bool) (x : Job) : Pack :=
  (returned go x.labels x.a x.h x.r x.e x.l false).toPack

def train (n : Nat) (go : Bool) (s : Row) : List Pack → Row × List Pack
  | [] => (s,[])
  | x :: xs =>
    let u := cycle n go s x
    let v := train n go u.1 xs
    (v.1, u.2 :: v.2)

theorem repeated (n : Nat) (go : Bool) (p : Pack) (j : Nat) (w : Bool) (b : Blockers)
    (xs : List Job) :
    let station := pack ⟨p,⟨true,w,j⟩⟩ b
    train n go station (xs.map enter) = (station,xs.map (leave go)) := by
  dsimp only
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have one : cycle n go (pack ⟨p,⟨true,w,j⟩⟩ b) (enter x) =
          (pack ⟨p,⟨true,w,j⟩⟩ b,leave go x) := by
      cases go <;> exact clean n _ {x.labels with r := j} x.a x.h x.r x.e x.l w b p
    simp only [List.map_cons,train,one,ih]

def charge (a : Atom) : Bool := a.q && a.p

theorem chargeH (x : Atom) : charge (H x) = charge x := by
  simp [charge,H,Bool.and_comm]

theorem chargeC (x y : Atom) :
    (charge (C x y).1 ^^ charge (C x y).2) = (charge x ^^ charge y) := by
  cases x with
  | mk a h _ =>
    cases y with
    | mk b r _ => cases a <;> cases h <;> cases b <;> cases r <;> rfl

theorem chargeExchange (u : Bool) (x y : Atom) :
    (charge (swap u x y).1 ^^ charge (swap u x y).2) = (charge x ^^ charge y) := by
  cases u <;> simp [swap,Bool.xor_comm]

-- A single isolated changing note cannot absorb every possible p under
-- an injective parity-preserving transformation returning all other data.
theorem singleNote {α : Type} (F : α × Bool × Bool → α × Bool × Bool)
    (Q : α → Bool) (inj : Function.Injective F)
    (preserve : ∀ x, (Q (F x).1 ^^ ((F x).2.1 && (F x).2.2)) =
                     (Q x.1 ^^ (x.2.1 && x.2.2)))
    (s : α) (record : ∀ r, ∃ u, F (s,false,r) = (s,true,u)) : False := by
  have fixed : ∀ r, F (s,false,r) = (s,true,false) := by
    intro r
    obtain ⟨u,hu⟩ := record r
    have q := preserve (s,false,r)
    rw [hu] at q
    cases u
    · exact hu
    cases g : Q s <;> simp [g] at q
  have bad := inj ((fixed false).trans (fixed true).symm)
  simp at bad

#print axioms occupiedTick
#print axioms stageSix
#print axioms toggle
#print axioms read
#print axioms erase
#print axioms replay
#print axioms disabled
#print axioms acted
#print axioms passenger
#print axioms transfer
#print axioms pauseOK
#print axioms distinctRays
#print axioms clean
#print axioms repeated
#print axioms chargeH
#print axioms chargeC
#print axioms chargeExchange
#print axioms singleNote
end Occupied
