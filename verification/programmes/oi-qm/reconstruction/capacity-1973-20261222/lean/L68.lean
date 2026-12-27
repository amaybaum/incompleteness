import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- The guide is locked after training. The evaluation stock consists of
   the two signed poles and T, with one sign and one trial cost. -/
namespace TrialWork

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b c e k m p q r s t u v w x y z : R}

def disk (x y : R) := x*x+y*y ≤ 1
def force (w x y : R) := w*(3/5)*x+(1-w)*(4/5)*y
def selected (w x y : R) :=
  disk x y ∧ ∀ u v, disk u v →
    force w u v ≤ force w x y ∧ (force w u v = force w x y → u=x ∧ v=y)

theorem square (x : R) : 0 ≤ x*x := by
  by_cases z : 0 ≤ x
  · exact mul_nonneg z z
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem zeroSquare (h : x*x ≤ 0) : x=0 := by
  by_cases z : 0 < x
  · have a := mul_pos z z
    grind
  · by_cases y : x < 0
    · have p : 0 < -x := by grind
      have a := mul_pos p p
      grind
    · grind

/-- Input scatter is diagonal (w,1-w) and the supplied cost decreases
    with the average projection. -/
theorem alignment (h : x*x+y*y=1) (p : 0 < r)
    (g : w*(3/5) = r*x) (j : (1-w)*(4/5) = r*y) : selected w x y := by
  refine ⟨le_of_eq h,?_⟩
  intro u v huv
  unfold disk at huv
  have ax := square (u-x)
  have ay := square (v-y)
  have t : x*u+y*v ≤ 1 := by grind
  have b := mul_le_mul_of_nonneg_left t (show 0 ≤ r by grind)
  have c : force w u v = r*(x*u+y*v) := by unfold force; rw [g,j]; grind
  have d : force w x y = r := by
    unfold force
    rw [g,j,show r*x*x+r*y*y = r*(x*x+y*y) by grind,h]
    grind
  rw [c,d]
  constructor
  · grind
  · intro eq
    have l : 1 ≤ x*u+y*v :=
      (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp (by grind)
    have a := zeroSquare (x:=u-x) (by grind)
    have b := zeroSquare (x:=v-y) (by grind)
    grind

def guide (x y a b : R) :=
  x*x+y*y=1 ∧ (3*x+4*y)/5=a ∧ (4*x-3*y)/5=b
def cost (x y s u v : R) := 1-s*(x*u+y*v)
def repeatRate (x y : R) := (1+(3*x+4*y)/5)/2

theorem poles : selected (1/2:R) (3/5) (4/5) ∧ guide (3/5:R) (4/5) 1 0 := by
  constructor
  · apply alignment (r:=1/2) <;> grind
  · unfold guide
    grind

/-- The positive scale k is 1/(5 sqrt(97)) whenever that root exists. -/
theorem tilt (hr : 0 < r) (hw : r*r=97) (hk : k=1/(5*r)) :
    0 < k ∧ selected (3/4:R) (45*k) (20*k) ∧ guide (45*k) (20*k) (43*k) (24*k) := by
  have u : 5*r*k=1 := by grind
  have v : (5*r*k)*(5*r*k)=(25*(r*r))*(k*k) := by grind
  rw [u,hw] at v
  have pos : 0 < k := by
    by_cases c : k ≤ 0
    · have m := mul_nonneg (show 0 ≤ 5*r by grind) (show 0 ≤ -k by grind)
      grind
    · grind
  refine ⟨pos,?_,?_⟩
  · apply alignment (r:=r/20) <;> grind
  · unfold guide
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem trials (g : guide x y a b) :
    cost x y 1 (3/5) (4/5) = 1-a ∧
    cost x y (-1) (-3/5) (-4/5) = 1-a ∧
    cost x y 1 (4/5) (-3/5) = 1-b ∧
    cost x y (-1) (4/5) (-3/5) = 1+b ∧
    repeatRate x y = (1+a)/2 := by
  unfold guide at g
  unfold cost repeatRate
  grind

def near (e x z : R) := x-e ≤ z ∧ z ≤ x+e
def safe (a b e m : R) :=
  (∀ z, near e (1-a) z → z < m) ∧
  (∀ z, near e (1-b) z ∨ near e (1+b) z → m < z)

theorem midpoint (h : 0 ≤ b) (k : 2*e < a-b) : safe a b e (1-(a+b)/2) := by
  unfold safe near
  grind

/-- At or beyond the threshold a positive pole and the transverse
    positive branch can yield exactly the same sign and meter value. -/
theorem collision (h : b ≤ a) (k : a-b ≤ 2*e) :
    near e (1-a) (1-(a+b)/2) ∧ near e (1-b) (1-(a+b)/2) := by
  unfold near
  grind

theorem threshold (u : 0 ≤ b) (v : b ≤ a) :
    (∃ m, safe a b e m) ↔ 2*e < a-b := by
  constructor
  · rintro ⟨m,h,j⟩
    by_cases i : a-b ≤ 2*e
    · obtain ⟨l,r⟩ := collision v i
      have lo := h _ l
      have hi := j _ (Or.inl r)
      grind
    · grind
  · intro h
    exact ⟨_,midpoint u h⟩

theorem poleMargin (h : e < 1/2) : safe 1 0 e (1/2) := by
  have w := midpoint (b:=(0:R)) (a:=1) (e:=e) (by grind) (by grind)
  rw [show (1-(1+0)/2:R)=1/2 by grind] at w
  exact w

theorem tiltMargin (p : 0 < k) (h : e < 19*k/2) :
    safe (43*k) (24*k) e (1-67*k/2) := by
  have w := midpoint (b:=24*k) (a:=43*k) (e:=e) (by grind) (by grind)
  rw [show 43*k+24*k=67*k by grind] at w
  exact w

def guess [DecidableLT R] (s z m : R) := if z < m then s else 0

theorem success [DecidableLT R] (h : safe a b e m) (s : R)
    (p : near e (1-a) u) (q : near e (1-b) v ∨ near e (1+b) v) :
    guess s u m=s ∧ guess s v m=0 := by
  have l := h.1 u p
  have r := h.2 v q
  unfold guess
  split <;> split <;> grind

/-- With only the transverse mean constrained, a positive pulse of size
    1/q on mass q has mean one and misses the zero-cost remainder. -/
theorem meanOnly (h : 0 < q) (j : q < 1) :
    q*(1/q)+(1-q)*0 = 1 ∧
    (1/2:R) < 1/q ∧ (2+q)/3 < 1 := by
  have m : q*(1/q)=1 := by grind
  have p : 1 ≤ 1/q := (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp (by grind)
  grind

#check disk
#print axioms disk
#check force
#print axioms force
#check selected
#print axioms selected
#check square
#print axioms square
#check zeroSquare
#print axioms zeroSquare
#check alignment
#print axioms alignment
#check guide
#print axioms guide
#check cost
#print axioms cost
#check repeatRate
#print axioms repeatRate
#check poles
#print axioms poles
#check tilt
#print axioms tilt
#check trials
#print axioms trials
#check near
#print axioms near
#check safe
#print axioms safe
#check midpoint
#print axioms midpoint
#check collision
#print axioms collision
#check threshold
#print axioms threshold
#check poleMargin
#print axioms poleMargin
#check tiltMargin
#print axioms tiltMargin
#check guess
#print axioms guess
#check success
#print axioms success
#check meanOnly
#print axioms meanOnly

end TrialWork
