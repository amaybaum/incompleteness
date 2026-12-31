import Std
/- The full drift has two particles. A particle keeps its own second
   bit. The visible velocities are permuted independently of p. -/
namespace Elastic

structure Body where
  q : Bool
  p : Bool
  deriving DecidableEq

def C (x y : Body) : Body × Body :=
  (⟨x.q,x.p ^^ y.p⟩,⟨x.q ^^ y.q,y.p⟩)

def H (x : Body) : Body := ⟨x.p,x.q⟩

def exchange (x y : Body) :=
  let (a,b) := C x y
  let (c,d) := C b a
  C d c

theorem swap (x y : Body) : exchange x y = (y,x) := by
  rcases x with ⟨(_|_),(_|_)⟩ <;> rcases y with ⟨(_|_),(_|_)⟩ <;> rfl

def drift (t m : Bool) (x y : Body) : Body × Body :=
  (⟨if t then y.q else x.q, if m then y.p else x.p⟩,
   ⟨if t then x.q else y.q, if m then x.p else y.p⟩)

def fixed (t m : Bool) (x y : Body) :=
  let z := drift t m x y
  if t then exchange z.1 z.2 else z

def dual (f : Bool) (x y : Body) :=
  (Body.mk x.q (if f then y.p else x.p), Body.mk y.q (if f then x.p else y.p))

theorem normalize (t m : Bool) (x y : Body) :
    fixed t m x y = dual (t ^^ m) x y := by
  cases t <;> cases m <;> simp [fixed,swap,drift,dual]

-- A normalized swap changes both p by a common bit. Adding the
-- displacement itself to the input cannot change this multiplier.
def shift (f : Bool → Bool → Bool) (x y : Body) :=
  f x.q y.q && (x.p ^^ y.p)
def addP (x : Body) (v : Bool) : Body := ⟨x.q,x.p ^^ v⟩

theorem representation (f : Bool → Bool → Bool) (x y : Body) :
    dual (f x.q y.q) x y = (addP x (shift f x y),addP y (shift f x y)) ∧
    shift f (addP x true) (addP y true) = shift f x y := by
  rcases x with ⟨a,(_|_)⟩ <;> rcases y with ⟨b,(_|_)⟩ <;>
    simp only [shift,addP,dual] <;> cases f a b <;> exact ⟨rfl,rfl⟩

def adjacent (f : Bool → Bool → Bool) :=
  (∃ x, f x false = true ∧ f x true = true) ∨
  (∃ y, f false y = true ∧ f true y = true)

theorem parity (f : Bool → Bool → Bool) (h : ¬ adjacent f)
    (a b : Bool) (onRow : f a b = true) (x y : Body)
    (on : shift f x y = true) : (x.q ^^ y.q) = (a ^^ b) := by
  have hw := (Bool.and_eq_true _ _).mp on |>.1
  rcases x with ⟨i,_⟩
  rcases y with ⟨j,_⟩
  simp only at hw ⊢
  unfold adjacent at h
  cases i <;> cases j <;> cases a <;> cases b <;>
    simp_all [Bool.exists_bool]

-- One normalized use. Visible one on the donor is a supplied resource.
def finish (x y : Body) :=
  let (a,c) := C (H x) y
  (H a,c)

theorem readBlank (t : Body) (w : Bool) :
    (finish t ⟨false,w⟩).1 = t ↔ w = false := by
  rcases t with ⟨(_|_),(_|_)⟩ <;> cases w <;> decide +revert

theorem recorded (t : Body) (w : Bool) :
    (finish t ⟨false,w⟩).2.q = t.p := by simp [finish,C,H]

def calibrate (f : Bool → Bool → Bool) (v b w : Bool) :=
  dual (f v b) (Body.mk v false) (Body.mk b w)

theorem one (f : Bool → Bool → Bool) (v b w : Bool) :
    (calibrate f v b w).2.p = false ↔ f v b = true ∨ w = false := by
  unfold calibrate dual
  cases f v b <;> cases w <;> simp

def twice (f : Bool → Bool → Bool) (v b w d : Bool) :=
  let z := calibrate f v b w
  let a := (C (Body.mk true d) z.1).2
  dual (f a.q z.2.q) a z.2

theorem reuse (f : Bool → Bool → Bool) (b : Bool) (diff : f false b ≠ f true b)
    (v w d : Bool) : (twice f v b w d).2 = Body.mk b false := by
  unfold twice calibrate dual C
  cases v <;> simp only [Bool.true_xor, Bool.not_false, Bool.not_true] <;>
    revert diff <;> cases f false b <;> cases f true b <;> simp

theorem visibleZero (b w d : Bool) :
    (if b then (C (Body.mk true d) (Body.mk b w)).2 else Body.mk b w) =
    Body.mk false w := by cases b <;> rfl

-- With one transverse particle the second broadcast meets it on
-- whichever rail the intervening motion selected.
def gap (g : Bool → Bool) (x : Body) (w : Bool) :=
  let (a,b) := C (H x) (Body.mk true w)
  let loc := g b.q
  let (x',b') := C a b
  let report := if loc == g false then b'.q else false
  (H x', b', report)

theorem vacancy (g : Bool → Bool) (h : g false ≠ g true)
    (x : Body) (w : Bool) :
    gap g x w = (x, Body.mk true w, x.p) := by
  rcases x with ⟨(_|_),(_|_)⟩ <;> cases w <;>
    simp [gap,C,H,Ne.symm h]

#print axioms vacancy
#print axioms normalize
#print axioms representation
#print axioms parity
#print axioms readBlank
#print axioms recorded
#print axioms one
#print axioms reuse
#print axioms visibleZero
end Elastic
