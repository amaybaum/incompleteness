import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Adjacent transfer tests on a single event. Keep center and odd
   response separate. A minus load is a distinct preparation. -/
namespace TurnLottery

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b c d x y z u v e t : R} {X Z U V Y W : R × R}

def band (e x : R) := -e ≤ x ∧ x ≤ e
def plane (a b c d x y : R) := (a*x+b*y,c*x+d*y)
def det (a b c d : R) := a*d-b*c
def contrast (s t : R) (X : R × R) := s*X.1+t*X.2
def residual (x y z : R) := 5*z-8*y+5*x
def traceLaw (f : Nat → R) := ∀ n, residual (f n) (f (n+1)) (f (n+2))=0

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem characteristic (a b c d s t : R) (X : R × R)
    (m : U=plane a b c d X.1 X.2) (n : Y=plane a b c d U.1 U.2) :
    contrast s t Y-(a+d)*contrast s t U+det a b c d*contrast s t X=0 := by
  rw [n,m]
  simp only [contrast,plane,det]
  grind

theorem recurrence (f : Nat → R × R) (s t : R)
    (h : ∀ n, f (n+1)=plane a b c d (f n).1 (f n).2)
    (i : a+d=8/5) (j : det a b c d=1) :
    traceLaw (fun n => contrast s t (f n)) := by
  intro n
  have k := characteristic a b c d s t (f n) (h n) (h (n+1))
  rw [i,j] at k
  unfold residual
  grind

theorem nextValue (h : residual x y z=0) : z=8*y/5-x := by unfold residual at h; grind

theorem cosine (f : Nat → R) (h : traceLaw f) (a : f 0=1) (b : f 1=4/5) :
    f 2=7/25 ∧ f 3= -44/125 ∧ f 4= -527/625 := by
  have c : f 2=8*f 1/5-f 0 := nextValue (h 0)
  have d : f 3=8*f 2/5-f 1 := nextValue (h 1)
  have t : f 4=8*f 3/5-f 2 := nextValue (h 2)
  rw [c,d,t,c,d,c,b,a]
  clear a b c d t h
  refine ⟨?_,?_,?_⟩ <;> exact le_antisymm (by grind) (by grind)

theorem sine (f : Nat → R) (h : traceLaw f) (a : f 0=0) (b : f 1=3/5) :
    f 2=24/25 ∧ f 3=117/125 ∧ f 4=336/625 := by
  have c : f 2=8*f 1/5-f 0 := nextValue (h 0)
  have d : f 3=8*f 2/5-f 1 := nextValue (h 1)
  have t : f 4=8*f 3/5-f 2 := nextValue (h 2)
  rw [c,d,t,c,d,c,b,a]
  grind

theorem shifted (h : residual x y z=0) (b : R) :
    residual (x+b) (y+b) (z+b)=2*b := by unfold residual at *; grind

theorem perturb (i : band e (x-a)) (j : band e (y-b)) (k : band e (z-c)) :
    band (18*e) (residual x y z-residual a b c) := by
  unfold band residual at *
  grind

theorem privateMeans (h : residual x y z=0) : (x+z)/2=9*y/10+(-y)/10 := by
  unfold residual at h
  grind

def center (X : R × R) := (X.1+X.2)/2
def odd (X : R × R) := (X.1-X.2)/2

/-- The two scalar rows obtained by eliminating the weighted signs. -/
def step (u v : R) (X Z U V : R × R) :=
  center U=u*center X+(1-u)*center Z ∧
  center V=u*center Z+(1-u)*center X ∧
  odd U=u*odd X+v*odd Z ∧ odd V=u*odd Z-v*odd X

def left (X Y : R × R) := (X.1+Y.1)/2
def right (u : R) (U : R × R) := ((1+u)*U.1+(1-u)*U.2)/2
def defect (u : R) (X U Y : R × R) := left X Y-right u U

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem separate (u : R) (X U Y : R × R) :
    2*defect u X U Y=
      (center Y-2*center U+center X)+(odd Y-2*u*odd U+odd X) := by
  unfold defect left right center odd
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem evenChange (h : step u v X Z U V) (k : step u v U V Y W) :
    center Y-2*center U+center X=2*(1-u)*(1-u)*(center X-center Z) := by
  rw [k.1,h.1,h.2.1]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem oddChange (h : step u v X Z U V) (k : step u v U V Y W) :
    odd Y-2*u*odd U+odd X=(1-u*u-v*v)*odd X := by
  rw [k.2.2.1,h.2.2.1,h.2.2.2]
  grind

theorem lottery (h : step u v X Z U V) (k : step u v U V Y W) :
    defect u X U Y=(1-u)*(1-u)*(center X-center Z)+(1-u*u-v*v)*odd X/2 := by
  have r := separate u X U Y
  rw [evenChange h k,oddChange h k] at r
  grind

theorem unitCriterion (h : step u v X Z U V) (k : step u v U V Y W)
    (i : u*u+v*v=1) (j : u ≠ 1) :
    left X Y=right u U ↔ center X=center Z := by
  have w : 1-u*u-v*v=0 := by grind
  have a := lottery h k
  rw [w] at a
  unfold defect at a
  have zero : ∀ x y : R, x*y=0 ↔ x=0 ∨ y=0 := by grind
  constructor
  · intro b
    have c : (1-u)*(1-u)*(center X-center Z)=0 := by grind
    rw [zero,zero] at c
    grind
  · intro b
    rw [b] at a
    grind

theorem contrastOnly (h : step (4/5) (3/5) X Z U V)
    (k : step (4/5) (3/5) U V Y W) :
    residual (odd X) (odd U) (odd Y)=0 := by
  have a := oddChange h k
  unfold residual
  grind

theorem transient (h : step (4/5) (3/5) X Z U V) :
    center U-center V=3*(center X-center Z)/5 := by
  rw [h.1,h.2.1]
  grind

def sequence (X Z : Nat → R × R) :=
  ∀ n, step (4/5) (3/5) (X n) (Z n) (X (n+1)) (Z (n+1))

theorem centerAt (X Z : Nat → R × R) (h : sequence X Z) (n : Nat) :
    center (X n)=center (Z n) ↔ center (X 0)=center (Z 0) := by
  induction n with
  | zero => exact Iff.rfl
  | succ n ih =>
    have t := transient (h n)
    rw [← ih]
    grind

theorem heldOut (X Z : Nat → R × R) (h : sequence X Z) (n : Nat) :
    left (X n) (X (n+2))=right (4/5) (X (n+1)) ↔ center (X 0)=center (Z 0) :=
  (unitCriterion (h n) (h (n+1)) (by grind) (by grind)).trans (centerAt X Z h n)

theorem onSequence (X Z : Nat → R × R) (h : sequence X Z) :
    traceLaw (fun n => odd (X n)) :=
  fun n => contrastOnly (h n) (h (n+1))

def flip (X : R × R) := (X.2,X.1)
def epsP (X Z U : R × R) := (5*U.1+Z.2-4*X.1-2*Z.1)/6
def epsM (X Z U : R × R) := (5*U.2+Z.1-4*X.2-2*Z.2)/6

def tickets (e : R) (X Z U V : R × R) :=
  band e (epsP X Z U) ∧ band e (epsM X Z U) ∧
  band e (epsP Z (flip X) V) ∧ band e (epsM Z (flip X) V)

def range (X : R × R) := 0 ≤ X.1 ∧ X.1 ≤ 1 ∧ 0 ≤ X.2 ∧ X.2 ≤ 1

theorem exactStep (i : tickets 0 X Z U V) : step (4/5) (3/5) X Z U V := by
  simp only [step,tickets,band,epsP,epsM,flip,center,odd] at *
  refine ⟨?_,?_,?_,?_⟩ <;> exact le_antisymm (by grind) (by grind)

theorem fromTickets (X Z : Nat → R × R)
    (h : ∀ n, tickets 0 (X n) (Z n) (X (n+1)) (Z (n+1))) :
    sequence X Z := fun n => exactStep (h n)

theorem fiveErrors (X Z U V Y : R × R) :
    defect (4/5) X U Y-(center X-center Z)/25 =
    3/5*(epsP U V Y-epsP X Z U-epsM X Z U/5+
      2*epsP Z (flip X) V/5-epsM Z (flip X) V/5) := by
  simp only [defect,left,right,epsP,epsM,flip,center]
  grind

theorem localBound (i : tickets e X Z U V) (j : band e (epsP U V Y)) :
    band (42*e/25) (defect (4/5) X U Y-(center X-center Z)/25) := by
  rw [fiveErrors X Z U V Y]
  unfold tickets band at i
  unfold band at *
  grind

theorem operational (i : tickets e X Z U V) (j : tickets e U V Y W)
    (m : band t (center X-center Z)) : band (t/25+42*e/25) (defect (4/5) X U Y) := by
  have k := localBound i j.1
  unfold band at *
  grind

theorem driftBound (i : tickets e X Z U V) (m : band t (center X-center Z)) :
    band (3*t/5+12*e/5) (center U-center V) := by
  simp only [tickets,band,epsP,epsM,flip,center] at *
  grind

theorem rangeGap (i : range X) (j : range Z) : band 1 (center X-center Z) := by
  simp only [range,band,center] at *
  grind

theorem exclusion (i : tickets e X Z U V) (j : tickets e U V Y W)
    (l : range X) (m : range Z) (g : 9/50 ≤ defect (4/5) X U Y ∨ defect (4/5) X U Y ≤ -9/50) :
    1/12 ≤ e ∧ (center X=center Z → 3/28 ≤ e) := by
  have a := operational i j (rangeGap l m)
  have b := localBound i j.1
  unfold band at *
  grind

theorem centerControl :
    tickets (0:R) (1,1) (0,0) (4/5,4/5) (1/5,1/5) ∧
    tickets (0:R) (4/5,4/5) (1/5,1/5) (17/25,17/25) (8/25,8/25) ∧
    defect (4/5:R) (1,1) (4/5,4/5) (17/25,17/25)=1/25 ∧
    residual (odd ((1,1) : R × R)) (odd (4/5,4/5)) (odd (17/25,17/25))=0 := by
  simp only [tickets,band,epsP,epsM,flip,defect,left,right,residual,odd]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

/-- Both coefficients in the local bound can bind simultaneously. -/
theorem sharpLocal (i : 0 ≤ e) (j : 0 ≤ t) (k : t ≤ 1) (l : 3*t+12*e ≤ 5) :
    ∃ X Z U V Y W : R × R,
      range X ∧ range Z ∧ range U ∧ range V ∧ range Y ∧ range W ∧
      tickets e X Z U V ∧ tickets e U V Y W ∧
      center X-center Z=t ∧ defect (4/5) X U Y=t/25+42*e/25 := by
  refine ⟨(1/2+t/2,1/2+t/2),(1/2-t/2,1/2-t/2),
          (1/2+3*t/10-6*e/5,1/2+3*t/10-6*e/5),
          (1/2-3*t/10+6*e/5,1/2-3*t/10-6*e/5),
          (1/2+9*t/50+24*e/25,1/2+9*t/50-12*e/25),
          (1/2-9*t/50+18*e/25,1/2-9*t/50-6*e/5),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  all_goals simp only [range,tickets,band,epsP,epsM,flip,defect,left,right,center]
  all_goals grind

theorem exactPrice (i : 0 ≤ t) (j : t ≤ 1) :
    (∃ X Z U V Y W : R × R,
      range X ∧ range Z ∧ range U ∧ range V ∧ range Y ∧ range W ∧
      tickets e X Z U V ∧ tickets e U V Y W ∧ band t (center X-center Z) ∧
      9/50 ≤ defect (4/5) X U Y) ↔ (9-2*t)/84 ≤ e := by
  constructor
  · rintro ⟨_,_,_,_,_,_,_,_,_,_,_,_,m,n,k,p⟩
    have a := (operational m n k).2
    grind
  intro z
  obtain ⟨X,Z,U,V,Y,W,a,b,c,d,f,g,h,k,l,m⟩ :=
    sharpLocal (e:=(9-2*t)/84) (t:=t) (by grind) i j (by grind)
  have widen : ∀ A B C D : R × R,
      tickets ((9-2*t)/84) A B C D → tickets e A B C D := by
    intro A B C D w
    unfold tickets band at *
    grind
  exact ⟨X,Z,U,V,Y,W,a,b,c,d,f,g,widen _ _ _ _ h,widen _ _ _ _ k,
    by unfold band; grind,by grind⟩

#check band
#print axioms band
#check plane
#print axioms plane
#check det
#print axioms det
#check contrast
#print axioms contrast
#check residual
#print axioms residual
#check traceLaw
#print axioms traceLaw
#check characteristic
#print axioms characteristic
#check recurrence
#print axioms recurrence
#check nextValue
#print axioms nextValue
#check cosine
#print axioms cosine
#check sine
#print axioms sine
#check shifted
#print axioms shifted
#check perturb
#print axioms perturb
#check privateMeans
#print axioms privateMeans
#check center
#print axioms center
#check odd
#print axioms odd
#check step
#print axioms step
#check left
#print axioms left
#check right
#print axioms right
#check defect
#print axioms defect
#check separate
#print axioms separate
#check evenChange
#print axioms evenChange
#check oddChange
#print axioms oddChange
#check lottery
#print axioms lottery
#check unitCriterion
#print axioms unitCriterion
#check contrastOnly
#print axioms contrastOnly
#check transient
#print axioms transient
#check sequence
#print axioms sequence
#check centerAt
#print axioms centerAt
#check heldOut
#print axioms heldOut
#check onSequence
#print axioms onSequence
#check flip
#print axioms flip
#check epsP
#print axioms epsP
#check epsM
#print axioms epsM
#check tickets
#print axioms tickets
#check range
#print axioms range
#check exactStep
#print axioms exactStep
#check fromTickets
#print axioms fromTickets
#check fiveErrors
#print axioms fiveErrors
#check localBound
#print axioms localBound
#check operational
#print axioms operational
#check driftBound
#print axioms driftBound
#check rangeGap
#print axioms rangeGap
#check exclusion
#print axioms exclusion
#check centerControl
#print axioms centerControl
#check sharpLocal
#print axioms sharpLocal
#check exactPrice
#print axioms exactPrice

end TurnLottery
