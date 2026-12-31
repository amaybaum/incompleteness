import Std
/- One square of the four-port law. Corner pulses in cyclic order
   0 SW, 1 SE, 2 NE, 3 NW. Only the SW receiver is enabled.
   Each variable s is an incoming pulse value. -/
namespace Square
abbrev Wire := Bool × Bool

def H (x : Wire) : Wire := (x.2,x.1)
def C (x y : Wire) : Wire × Wire :=
  ((x.1,x.2 ^^ y.2),(y.1 ^^ x.1,y.2))
def kick (x : Wire) (a b : Bool) := (x.1,x.2 ^^ a ^^ b)

def fly (l r e n w south : Bool) : Wire :=
  let x := r ^^ e
  let y := x ^^ n
  let z := y ^^ w
  (l ^^ x ^^ y ^^ z, z ^^ south)

theorem weights (l r e n w south : Bool) :
    fly l r e n w south = (l ^^ r ^^ e ^^ w,r ^^ e ^^ n ^^ w ^^ south) := by
  revert l r e n w south
  decide

def port (e n s v : Bool) :=
  let z := fly true true e n false false
  if z.1 then C (z.2,s) (false,v) else ((z.2,s),(false,v))

theorem hit (q s v : Bool) :
    port q q s v = ((true,s ^^ (q && v)),(q,v)) := by
  revert q s v
  decide

structure Layout where
  a : Wire
  b : Wire
  c : Wire
  d : Wire

def chain (x : Layout) :=
  let (a,b) := C (H x.a) x.b
  let (b,c) := C b x.c
  let (c,d) := C c x.d
  Layout.mk a b c d

def undo (x : Layout) :=
  let (c,d) := C x.c x.d
  let (b,c) := C x.b c
  let (a,b) := C x.a b
  Layout.mk (H a) b c d

def cross (x : Layout) (s t u v : Bool) :=
  Layout.mk (kick x.a s t) (kick x.b t u) (kick x.c u v) (kick x.d s v)

def start (a h j k m : Bool) := Layout.mk (a,h) (false,j) (false,k) (false,m)

theorem outgoing (a h j k m s v : Bool) :
    let f := chain (start a h j k m)
    port f.a.1 f.d.1 s v = ((true,s ^^ (h && v)),(h,v)) := by
  simp [chain,start,C,H,hit]

theorem restored (a h j k m s t u v : Bool) :
    undo (cross (chain (start a h j k m)) s t u v) =
      start a h (j ^^ s ^^ t) (k ^^ s ^^ u) (m ^^ s ^^ v) := by
  simp [chain,undo,start,cross,kick,C,H]
  decide +revert

theorem everyCorner (a h j k m : Bool) :
    let f := chain (start a h j k m)
    f.a.1 = h ∧ f.b.1 = h ∧ f.c.1 = h ∧ f.d.1 = h := by
  simp [chain,start,H,C]

#print axioms weights
#print axioms hit
#print axioms outgoing
#print axioms restored
#print axioms everyCorner
end Square
