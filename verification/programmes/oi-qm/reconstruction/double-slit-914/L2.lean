import Std

/-!
On the infinite cubic lattice test two prepared planes and the first
downstream readings. Tick zero is the prepared current with blank lag.
-/

namespace SlitContact

abbrev Field := Int → Int → Int → Int

def center (s : Int) := (s + 32768) % 65536 - 32768
def g (s : Int) := (s + 1) / 3

def six (u : Field) (x y z : Int) : Int :=
  u (x+1) y z + u (x-1) y z + u x (y+1) z + u x (y-1) z +
  u x y (z+1) + u x y (z-1)

structure State where
  old : Field
  cur : Field

def step (p : State) : State :=
  ⟨p.cur, fun x y z => center (g (six p.cur x y z) - p.old x y z)⟩

inductive Mask | off | left | middle | right
inductive Shot | empty | low | high
open Mask Shot

def magnitude : Shot → Int | empty => 0 | low => 2 | high => 29

def bar (m : Mask) (x y : Int) : Int :=
  match m with
  | off => 0
  | left => if (x+1).natAbs = 2 ∧ y.natAbs ≤ 2 then 1 else 0
  | middle => if x.natAbs = 2 ∧ y.natAbs ≤ 2 then 1 else 0
  | right => if (x-1).natAbs = 2 ∧ y.natAbs ≤ 2 then 1 else 0

def sheet (x y : Int) : Int :=
  if x.natAbs ≤ 2 ∧ y.natAbs ≤ 2 ∧ ¬(x.natAbs = 1 ∧ y = 0) then 3 else 0

def initial (m : Mask) (a : Shot) : Field := fun x y z =>
  if z = 0 then sheet x y
  else if z = 1 then bar m x y
  else if z = -1 ∧ x = 0 ∧ y = 0 then magnitude a
  else 0

def run (m : Mask) (a : Shot) : Nat → State
  | 0 => ⟨fun _ _ _ => 0, initial m a⟩
  | n+1 => step (run m a n)

def u (m : Mask) (a : Shot) (t : Nat) := (run m a t).cur

def read3 (m : Mask) (a : Shot) (t : Nat) :=
  let f := u m a t
  (f (-1) 0 2, f 0 0 2, f 1 0 2)

theorem simultaneous :
    (read3 middle empty 3, read3 middle low 3, read3 middle empty 4, read3 middle low 4) =
    ((1,0,1), (1,1,1), (2,3,2), (3,3,3)) := by rfl

/-- The six face neighbours in signed axis order and the subtracted lag. -/
structure Port where
  xp : Int
  xm : Int
  yp : Int
  ym : Int
  zp : Int
  zm : Int
  lag : Int

def inputs (m : Mask) (a : Shot) (t : Nat) (x z : Int) : Port :=
  let p := run m a t
  ⟨p.cur (x+1) 0 z, p.cur (x-1) 0 z, p.cur x 1 z, p.cur x (-1) z,
   p.cur x 0 (z+1), p.cur x 0 (z-1), p.old x 0 z⟩

def out (p : Port) : Int :=
  center (g (p.xp+p.xm+p.yp+p.ym+p.zp+p.zm) - p.lag)

structure Cone where
  hole : Port
  axis : Port
  shutter : Port
  early : Port
  flank : Port
  late : Port
  contacts : Int × Int × Int

def actual (m : Mask) (a : Shot) : Cone :=
  ⟨inputs m a 1 1 0, inputs m a 1 0 1, inputs m a 2 1 1,
   inputs m a 2 0 2, inputs m a 3 1 2, inputs m a 3 0 2,
   (u m a 1 1 0 0, u m a 2 0 0 0, u m a 2 1 0 1)⟩

def reduced (m : Mask) (a : Shot) : Cone :=
  let v := g (magnitude a)
  let c := bar m 1 0
  let d := bar m (-1) 0
  let w := c+d
  let b := w + bar m 2 0
  let h := g (10+2*v+c)
  let j := g (4+v+w)
  let k := g (h+j+5+w-2*c) - c
  ⟨⟨2,2+v,3,3,c,v,0⟩, ⟨c,d,1,1,0,2+v,0⟩,
   ⟨1+w,j,2-c,2-c,0,h,c⟩, ⟨0,0,0,0,0,j,0⟩,
   ⟨b,g j,1-c,1-c,0,k,0⟩, ⟨1,1,1,1,0,4,0⟩, (4,3,3-c)⟩

/-- The incoming histories, including offsets even on empty shots. -/
theorem contact (m : Mask) (a : Shot) : actual m a = reduced m a := by
  cases m <;> cases a <;> rfl

def response (m : Mask) (a : Shot) :=
  center (u m a 4 1 0 2 - u m empty 4 1 0 2)

theorem response_formula (m : Mask) (a : Shot) :
    response m a = center (out (reduced m a).flank - out (reduced m empty).flank) := by
  change center (out (actual m a).flank - out (actual m empty).flank) = _
  rw [contact, contact]

/-- Complete current histories through tick three on the three nominal
columns at the first plane, second plane and readout. All initial lags vanish. -/
abbrev Row := Int × Int × Int
abbrev Cross := Row × Row × Row
abbrev History := Cross × Cross × Cross × Cross

def cross (m : Mask) (a : Shot) (t : Nat) : Cross :=
  let f := u m a t
  let row := fun z => (f (-1) 0 z, f 0 0 z, f 1 0 z)
  (row 0, row 1, row 2)

def history (m : Mask) (a : Shot) : History :=
  (cross m a 0, cross m a 1, cross m a 2, cross m a 3)

def common (a : Shot) : History :=
  let rows := fun (b h j p k n : Int) =>
    (((0,3,0), (0,0,0), (0,0,0)),
     ((4,b,4), (0,1,0), (0,0,0)),
     ((h,3,h), (3,j,3), (0,0,0)),
     ((1,p,1), (k,4,k), (1,n,1)))
  match a with
  | empty => rows 2 3 1 1 3 0
  | low => rows 3 4 2 2 4 1
  | high => rows 12 10 5 (-1) 7 2

theorem collision (a : Shot) : history middle a = history off a := by
  exact Eq.trans (show history middle a = common a by cases a <;> rfl)
    (show common a = history off a by cases a <;> rfl)

theorem insufficient :
    ¬ ∃ f : Shot → History → History → Int,
      ∀ m a, f a (history m empty) (history m a) = response m a := by
  rintro ⟨f, h⟩
  have he := h middle low
  rw [collision, collision, h off low, response_formula, response_formula] at he
  exact (by decide : center (out (reduced off low).flank - out (reduced off empty).flank) ≠
    center (out (reduced middle low).flank - out (reduced middle empty).flank)) he

def extra (m : Mask) (a : Shot) := u m a 3 2 0 2

theorem extra_bit (m : Mask) (a : Shot) :
    extra m a = extra m empty ∧ (extra m a = 0 ∨ extra m a = 1) := by
  change (actual m a).flank.xp = (actual m empty).flank.xp ∧
    ((actual m a).flank.xp = 0 ∨ (actual m a).flank.xp = 1)
  rw [contact, contact]
  cases m <;> constructor <;> first | rfl | exact Or.inl rfl | exact Or.inr rfl

def recover (h : History) (b : Int) : Port :=
  let (first, _, prev, last) := h
  let c := first.2.1.2.2
  ⟨b, last.2.2.2.1, 1-c, 1-c, 0, last.2.1.2.2, prev.2.2.2.2⟩

/-- A single extra parent suffices to reconstruct the actual update. -/
theorem restored (m : Mask) (a : Shot) :
    recover (history m a) (extra m a) = inputs m a 3 1 2 := by
  change { (actual m a).flank with yp := 1 - bar m 1 0, ym := 1 - bar m 1 0, zp := 0 } =
    (actual m a).flank
  rw [contact]
  rfl

def screen (m : Mask) (a : Shot) :=
  let r := read3 m a
  (r 0, r 1, r 2, r 3, r 4)

def baseline (x y : Int) : Row × Row × Row × Row × Row :=
  ((0,0,0), (0,0,0), (0,0,0), (1,1,1), (x,3,y))

theorem shifted :
    screen left empty = screen left low ∧ screen right empty = screen right low :=
  ⟨Eq.trans (show screen left empty = baseline 3 1 by rfl)
      (show baseline 3 1 = screen left low by rfl),
   Eq.trans (show screen right empty = baseline 1 3 by rfl)
      (show baseline 1 3 = screen right low by rfl)⟩

#print axioms simultaneous
#print axioms contact
#print axioms response_formula
#print axioms collision
#print axioms insufficient
#print axioms extra_bit
#print axioms restored
#print axioms shifted

end SlitContact
