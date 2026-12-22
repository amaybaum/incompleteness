import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- The first axis is the first coordinate. Reflect the transverse coordinate
   if necessary so the second reader is (c,h), with h nonnegative. -/
namespace DiskEnvelope

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b c d h k m r s t u v x y : R}

def disk (x y : R) := x*x+y*y ≤ 1
def axis (c h : R) := 0 ≤ h ∧ c*c+h*h=1
def valid (p : R) := 0 ≤ p ∧ p ≤ 1
def band (d x : R) := -d ≤ x ∧ x ≤ d
def solo (c h x y : R) := (1+c*x+h*y)/2
def after (a b x : R) := a*((1+x)/2)+b*((1-x)/2)
def cost (a b c h d : R) :=
  ∀ x y, disk x y → band d (after a b x-solo c h x y)
def form (m k h d : R) :=
  ∀ x y, disk x y → band d (m+k*x-h*y)
def length (k h r : R) := 0 ≤ r ∧ r*r=k*k+h*h
def opt (a b c : R) := a=(1+c)/2 ∧ b=(1-c)/2

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem fromSquare (p : 0 ≤ r) (q : t*t ≤ r*r) : band r t := by
  unfold band
  constructor
  · by_cases z : 0 < -t-r
    · have f := mul_pos z (show 0 < -t+r by grind)
      grind
    · grind
  · by_cases z : 0 < t-r
    · have f := mul_pos z (show 0 < t+r by grind)
      grind
    · grind

theorem components (p : disk x y) : band 1 x ∧ band 1 y := by
  have f := square x
  have g := square y
  unfold disk at p
  exact ⟨fromSquare (by grind) (by grind),fromSquare (by grind) (by grind)⟩

theorem extremes (p : axis c h) : band 1 c ∧ band 1 h :=
  components (by unfold disk; exact le_of_eq p.2)

theorem feasible (p : axis c h) : valid ((1+c)/2) ∧ valid ((1-c)/2) := by
  have f := (extremes p).1
  unfold band at f
  unfold valid
  grind

theorem expansion : cost a b c h d ↔ form (a+b-1) (a-b-c) h (2*d) := by
  constructor <;> intro p x y z <;> have q := p x y z <;>
    simp only [band,after,solo] at q ⊢ <;> grind

theorem support (p : length k h r) (q : disk x y) : band r (k*x-h*y) := by
  have f := square (k*y+h*x)
  have g := mul_le_mul_of_nonneg_left q (square r)
  rw [p.2] at g
  apply fromSquare p.1
  rw [p.2]
  grind

theorem normalized (p : length k h r) (q : 0 < r) :
    disk (k/r) (-(h/r)) ∧ k*(k/r)-h*(-(h/r))=r := by
  have i : r*(k/r)=k := by grind
  have j : r*(h/r)=h := by grind
  have s : r*r=k*k+h*h := p.2
  have w : (r*(k/r))*(r*(k/r))+(r*(h/r))*(r*(h/r))=r*r := by rw [i,j,s]
  constructor
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left (mul_pos q q)).mp
    grind
  · have u : k*(r*(k/r))+h*(r*(h/r))=r*r := by rw [i,j,s]
    exact le_antisymm
      ((Field.IsOrdered.mul_le_mul_iff_of_pos_left q).mp (by grind))
      ((Field.IsOrdered.mul_le_mul_iff_of_pos_left q).mp (by grind))

theorem attains (p : length k h r) :
    ∃ x y, disk x y ∧ k*x-h*y=r := by
  by_cases q : 0 < r
  · exact ⟨_,_,normalized p q⟩
  · have w : r=0 := le_antisymm (by grind) p.1
    exact ⟨0,0,by unfold disk; grind,by grind⟩

theorem envelope (p : length k h r) : form m k h d ↔ band (d-r) m := by
  constructor
  · intro f
    obtain ⟨x,y,u,v⟩ := attains p
    have i := f x y u
    have j := f (-x) (-y) (by unfold disk at u ⊢; grind)
    unfold band at *
    grind
  · intro f x y z
    have i := support p z
    unfold band at *
    grind

theorem exactCost (p : length (a-b-c) h r) :
    cost a b c h d ↔ band (2*d-r) (a+b-1) := expansion.trans (envelope p)

theorem transverse (p : form m k h d) : band (d-h) m := by
  have i := p 0 1 (by unfold disk; grind)
  have j := p 0 (-1) (by unfold disk; grind)
  unfold band at *
  grind

theorem lower (p : cost a b c h d) : h/2 ≤ d := by
  have q := transverse (expansion.mp p)
  unfold band at q
  grind

/-- A tilted disk input eliminates an incorrect slope without a square root. -/
theorem tilt (u : h ≤ 1) (p : form 0 k h h) : k=0 := by
  have a := p 1 0 (by unfold disk; grind)
  have b := p (-1) 0 (by unfold disk; grind)
  unfold band at a b
  have w := square (k/2)
  have j : (k/2)*(k/2) ≤ 1 := by
    have e := mul_nonneg (show 0 ≤ 1-k/2 by grind) (show 0 ≤ 1+k/2 by grind)
    grind
  have n := mul_le_mul_of_nonneg_left j w
  have q := p (k/2) ((k/2)*(k/2)-1) (by unfold disk; grind)
  have f := mul_le_mul_of_nonneg_right u w
  unfold band at q
  have i : k*k=0 := le_antisymm (by grind) (square k)
  grind

theorem unique (u : h ≤ 1) (p : cost a b c h (h/2)) : opt a b c := by
  have f := expansion.mp p
  have w := transverse f
  unfold band at w
  have j : a+b-1=0 := le_antisymm (by grind) (by grind)
  rw [j,show 2*(h/2)=h by grind] at f
  have q := tilt u f
  unfold opt
  constructor <;> exact le_antisymm (by grind) (by grind)

theorem realize (u : 0 ≤ h) (p : opt a b c) : cost a b c h (h/2) := by
  unfold opt at p
  apply (exactCost (r:=h) (by unfold length; rw [p.1,p.2]; grind)).mpr
  unfold band
  grind

theorem minimum (p : axis c h) : cost a b c h (h/2) ↔ opt a b c :=
  ⟨unique (extremes p).2.2,realize p.1⟩

theorem sharp (p : axis c h) :
    (∃ a b, valid a ∧ valid b ∧ cost a b c h d) ↔ h/2 ≤ d := by
  constructor
  · rintro ⟨a,b,_,_,k⟩
    exact lower k
  · intro k
    obtain ⟨u,v⟩ := feasible p
    refine ⟨_,_,u,v,?_⟩
    have f := (minimum (a:=(1+c)/2) (b:=(1-c)/2) p).mpr ⟨rfl,rfl⟩
    intro x y z
    have t := f x y z
    unfold band at *
    grind

theorem rotated :
    cost a b (7/25) (24/25) (12/25) ↔ a=16/25 ∧ b=9/25 := by
  have p := minimum (a:=a) (b:=b) (c:=7/25) (h:=24/25) (by unfold axis; grind)
  rw [show (24/25:R)/2=12/25 by grind] at p
  unfold opt at p
  grind

theorem endpoints : cost (1:R) 0 1 0 0 ∧ cost (0:R) 1 (-1) 0 0 ∧
    cost (1/2:R) (1/2) 0 1 (1/2) := by
  have i := realize (h:=(0:R)) (c:=1) (a:=1) (b:=0) (by grind) (by unfold opt; grind)
  have j := realize (h:=(0:R)) (c:=-1) (a:=0) (b:=1) (by grind) (by unfold opt; grind)
  replace i : cost (1:R) 0 1 0 0 := by rw [show (0:R)/2=0 by grind] at i; exact i
  rw [show (0:R)/2=0 by grind] at j
  exact ⟨i,j,realize (by grind) (by unfold opt; grind)⟩

#check disk
#print axioms disk
#check axis
#print axioms axis
#check valid
#print axioms valid
#check band
#print axioms band
#check solo
#print axioms solo
#check after
#print axioms after
#check cost
#print axioms cost
#check form
#print axioms form
#check length
#print axioms length
#check opt
#print axioms opt
#check square
#print axioms square
#check fromSquare
#print axioms fromSquare
#check components
#print axioms components
#check extremes
#print axioms extremes
#check feasible
#print axioms feasible
#check expansion
#print axioms expansion
#check support
#print axioms support
#check normalized
#print axioms normalized
#check attains
#print axioms attains
#check envelope
#print axioms envelope
#check exactCost
#print axioms exactCost
#check transverse
#print axioms transverse
#check lower
#print axioms lower
#check tilt
#print axioms tilt
#check unique
#print axioms unique
#check realize
#print axioms realize
#check minimum
#print axioms minimum
#check sharp
#print axioms sharp
#check rotated
#print axioms rotated
#check endpoints
#print axioms endpoints

end DiskEnvelope
