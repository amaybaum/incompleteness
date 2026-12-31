import Std

/- A co-moving, fully occupied frame of C's drift law E.
   Labels are passive, with arbitrary initial values. -/
namespace Collision

structure Wire where
  q : Bool
  p : Bool
  label : Nat

def H (x : Wire) : Wire := ⟨x.p, x.q, x.label⟩

def C (x y : Wire) : Wire × Wire :=
  ({x with p := x.p ^^ y.p}, {y with q := y.q ^^ x.q})

def drift (x y : Wire) : Wire × Wire :=
  if x.q && y.q then (y, x)
  else ({x with q := y.q}, {y with q := x.q})

/-- Collisions with a lone walker include either vacancy. -/
def transverse : Option Wire × Option Wire → Option Wire × Option Wire
  | (none, none) => (none, none)
  | (some x, none) => if x.q then (none, some x) else (some x, none)
  | (none, some y) => if y.q then (some y, none) else (none, some y)
  | (some x, some y) => (some (drift x y).1, some (drift x y).2)

theorem involution (z : Option Wire × Option Wire) :
    transverse (transverse z) = z := by
  rcases z with ⟨_|⟨_|_, _, _⟩, _|⟨_|_, _, _⟩⟩ <;> rfl

def short (t l r : Wire) : Wire × Wire × Wire :=
  let a := C (H t) l
  let b := drift a.2 r
  let c := C a.1 b.1
  (H c.1, c.2, b.2)

theorem short_effect (t l r : Wire) (hr : r.q = false) :
    short t l r = (t, {l with q := t.p}, {r with q := l.q ^^ t.p}) := by
  simp [short, C, H, drift, hr]

theorem two_records (t l r : Wire) (hl : l.q = false) (hr : r.q = false) :
    short t l r = (t, {l with q := t.p}, {r with q := t.p}) := by
  simp [short_effect t l r hr, hl]

theorem reset_left (t l r : Wire) (hl : l.q = false) (hr : r.q = false) :
    let out := short t l r
    let use := C out.2.2 out.2.1
    (out.1, use.2, use.1) = (t, l, {r with q := t.p, p := r.p ^^ l.p}) := by
  rw [two_records t l r hl hr]
  rcases l with ⟨a,b,c⟩
  change a = false at hl
  subst a
  simp [C]

/-- Add between straight lanes using two crossings. -/
def add (x y : Wire) (lr : Wire × Wire) : (Wire × Wire) × (Wire × Wire) :=
  let a := C x lr.1
  let b := drift a.2 lr.2
  let c := C b.2 y
  let d := drift b.1 c.1
  let e := C d.2 c.2
  let f := C a.1 d.1
  ((f.1,e.2),(f.2,e.1))

theorem add_effect (x y : Wire) (lr : Wire × Wire)
    (hl : lr.1.q = false) (hr : lr.2.q = false) :
    add x y lr = ((x,{y with q := y.q ^^ x.q}),lr) := by
  rcases lr with ⟨⟨a,l,i⟩,⟨b,r,j⟩⟩
  change a = false at hl
  change b = false at hr
  subst a b
  simp [add, C, drift]

structure Frame where
  t : Wire
  b : Wire
  d : Wire
  lr : Wire × Wire

def write (f : Frame) : Frame :=
  let z := add (H f.t) f.b f.lr
  ⟨H z.1.1,z.1.2,f.d,z.2⟩

def relay (f : Frame) : Frame :=
  let z := add f.b f.d f.lr
  ⟨f.t,z.1.1,z.1.2,z.2⟩

def clear (f : Frame) : Frame :=
  let z := add f.d f.b f.lr
  ⟨f.t,z.1.2,z.1.1,z.2⟩

theorem write_effect (f : Frame) (hl : f.lr.1.q = false) (hr : f.lr.2.q = false) :
    write f = {f with b := {f.b with q := f.b.q ^^ f.t.p}} := by
  simp [write, add_effect _ _ _ hl hr, H]

theorem undo_write (f : Frame) (hl : f.lr.1.q = false) (hr : f.lr.2.q = false) :
    write (write f) = f := by
  simp [write, add_effect _ _ _ hl hr, H]

theorem clean (f : Frame) (hl : f.lr.1.q = false) (hr : f.lr.2.q = false)
    (hb : f.b.q = false) (hd : f.d.q = false) :
    relay (write f) =
        {f with b := {f.b with q := f.t.p}, d := {f.d with q := f.t.p}} ∧
    clear (relay (write f)) = {f with d := {f.d with q := f.t.p}} := by
  rcases f with ⟨t,⟨a,b,i⟩,⟨e,d,j⟩,lr⟩
  change a = false at hb
  change e = false at hd
  change lr.1.q = false at hl
  change lr.2.q = false at hr
  subst a e
  simp [clear, relay, write, add_effect _ _ _ hl hr, H]

def signal (f : Frame) : Frame :=
  let x := drift (H f.lr.1) f.lr.2
  let y := C (H f.t) x.1
  let z := C y.2 f.b
  let w := C x.2 f.d
  ⟨H y.1,z.2,w.2,(z.1,w.1)⟩

theorem signal_effect (f : Frame) (hl : f.lr.1.q = false) (hr : f.lr.2.q = true)
    (hb : f.b.q = true) (hd : f.d.q = true) :
    (signal f).t = {f.t with q := f.t.q ^^ (f.lr.1.p && f.lr.2.p)} ∧
    (signal f).b.q = f.t.p ∧ (signal f).d.q = !f.lr.1.p := by
  cases h : f.lr.1.p <;> simp [signal, C, H, drift, hl, hr, hb, hd, h]

theorem certification (f : Frame) (hl : f.lr.1.q = false) (hr : f.lr.2.q = true)
    (hb : f.b.q = true) (hd : f.d.q = true) (ok : (signal f).d.q = true) :
    (signal f).t = f.t ∧ (signal f).b.q = f.t.p := by
  obtain ⟨ht,hm,hf⟩ := signal_effect f hl hr hb hd
  rw [hf] at ok
  have h : f.lr.1.p = false := by simpa using ok
  exact ⟨by simp [ht,h], hm⟩

/- Physical action in a nested timing probe. The source of the
   controlled write into the specimen initially has q = 0. -/
def consult (t a d : Wire) : Wire × Wire × Wire :=
  let z := C a t
  let w := C d (H z.1)
  (z.2,w.2,w.1)

def undo_consult (t a d : Wire) : Wire × Wire × Wire :=
  let z := C d a
  let w := C (H z.2) t
  (w.2,w.1,z.1)

theorem timing_probe (t a d : Wire) (ha : a.q = false) (hd : d.q = true) :
    let z := consult t a d
    z.1 = t ∧ z.2.2 = d ∧ (z.2.1.q = t.p ↔ a.p = true) ∧
    undo_consult z.1 z.2.1 z.2.2 = (t,a,d) := by
  rcases a with ⟨av,e,i⟩
  change av = false at ha
  subst av
  rcases d with ⟨dv,w,j⟩
  change dv = true at hd
  subst dv
  rcases t with ⟨a,u,k⟩
  cases u <;> cases e <;> simp [consult, undo_consult, C, H]

#print axioms timing_probe
#print axioms involution
#print axioms short_effect
#print axioms two_records
#print axioms reset_left
#print axioms add_effect
#print axioms write_effect
#print axioms undo_write
#print axioms clean
#print axioms signal_effect
#print axioms certification
end Collision
