import Std

/- Fixed q=8 integer displacement law on the entire cubic lattice.
   No periodic identification and arbitrary fields behind the advancing cut. -/
namespace Front

abbrev F := Int → Int → Int → Int
def norm (d : Int) : Int := (d+3)%8-3
def gate (u s : Int) := norm ((s+1)/3-u)
def horiz (m : Int → Int → Int) (x y : Int) :=
  m (x+1) y + m (x-1) y + m x (y+1) + m x (y-1)
def step (u v : F) : F := fun x y z =>
  gate (u x y z) (horiz (fun r s => v r s z) x y + v x y (z+1) + v x y (z-1))
theorem raw (u v : F) (x y z : Int) :
    step u v x y z + 3 =
    ((v (x+1) y z + 3 + (v (x-1) y z + 3) + (v x (y+1) z + 3) + (v x (y-1) z + 3)
     + (v x y (z+1)+3) + (v x y (z-1)+3) + 1) / 3 - (u x y z+3)) % 8 := by
  simp only [step, gate, norm, horiz]
  omega

def bit (x : Bool) : Int := if x then 1 else 0
def marks (r s : Bool) (x y : Int) :=
  if x = -2 ∧ y = 0 then bit r else if x = 0 ∧ y = -2 then bit s else 0
def rail (j : Bool) (x y : Int) :=
  if x = -1 ∧ y = 0 then bit (!j) else if x = 0 ∧ y = -1 then bit j else 0

theorem markBound (r s : Bool) (x y : Int) :
    0 ≤ marks r s x y ∧ marks r s x y ≤ 1 := by
  unfold marks bit
  repeat' first | omega | split

theorem railBound (j : Bool) (x y : Int) :
    0 ≤ rail j x y ∧ rail j x y ≤ 1 := by
  unfold rail bit
  repeat' first | omega | split

set_option maxHeartbeats 1000000 in
theorem horizontal (r s : Bool) (x y : Int) :
    0 ≤ horiz (marks r s) x y ∧ horiz (marks r s) x y ≤ 1 := by
  have m1 := markBound r s (x+1) y
  have m2 := markBound r s (x-1) y
  have m3 := markBound r s x (y+1)
  have m4 := markBound r s x (y-1)
  have M : ∀ i j, marks r s i j ≠ 0 → (i = -2 ∧ j = 0) ∨ (i = 0 ∧ j = -2) := by
    intro i j
    unfold marks
    split <;> simp_all
  have n1 := M (x+1) y
  have n2 := M (x-1) y
  have n3 := M x (y+1)
  have n4 := M x (y-1)
  unfold horiz
  omega

def frame (x y z : Int) (r s r' s' j : Bool) : Int :=
  if z = -1 then rail j x y else if z = 0 then marks r s x y
  else if z = 2 then -marks r' s' x y else 0

theorem quiet (u : Int) (h : -1 ≤ u ∧ u ≤ 1) : gate 0 u = 0 := by
  unfold gate norm
  omega

structure Ready (u v : F) (r s : Bool) (p k : Int) : Prop where
  old : ∀ x y z, 0 ≤ z → u x y z = 0
  oldC : u 0 0 (-1) = k
  new : ∀ x y z, -1 ≤ z → v x y z = if z = 0 then marks r s x y else 0
  pilot : v 0 0 (-2) = p

def load (v : F) (r' s' j : Bool) : F := fun x y z =>
  v x y z + (if z = -1 then rail j x y else if z = 2 then -marks r' s' x y else 0)

variable {u v : F} {r s : Bool} {p k : Int}
theorem loaded (h : Ready u v r s p k) (r' s' j : Bool) (x y z : Int) (hz : -1 ≤ z) :
    load v r' s' j x y z = frame x y z r s r' s' j := by
  unfold load frame
  rw [h.new x y z hz]
  by_cases e : z = -1
  · simp [e]
  by_cases f : z = 0
  · simp [f]
  simp [e,f]

theorem one (h : Ready u v r s p k) (r' s' j : Bool) (x y z : Int) (hz : 0 ≤ z) :
    step u (load v r' s' j) x y z =
      gate 0 (horiz (fun i l => frame i l z r s r' s' j) x y +
        frame x y (z+1) r s r' s' j + frame x y (z-1) r s r' s' j) := by
  simp only [step,horiz]
  rw [h.old x y z hz]
  repeat' rw [loaded h _ _ _ _ _ _ (by omega)]

theorem high (h : Ready u v r s p k) (r' s' j : Bool) (x y z : Int) (hz : 1 ≤ z) :
    step u (load v r' s' j) x y z = 0 := by
  rw [one h _ _ _ _ _ _ (by omega)]
  apply quiet
  have B := markBound r s x y
  have C := markBound r' s' x y
  rcases (show z=1 ∨ z=2 ∨ z=3 ∨ 4≤z by omega) with e|e|e|e
  · simp [e,horiz,frame]; omega
  · have D := horizontal r' s' x y
    unfold horiz at D
    simp [e,horiz,frame]
    omega
  · simp [e,horiz,frame]; omega
  · simp [horiz,frame,show z ≠ -1 by omega,show z ≠ 0 by omega, show z ≠ 2 by omega,
      show z+1 ≠ -1 by omega,show z+1 ≠ 0 by omega,show z+1 ≠ 2 by omega,
      show z-1 ≠ -1 by omega,show z-1 ≠ 0 by omega,show z-1 ≠ 2 by omega]

theorem mid (h : Ready u v r s p k) (r' s' j : Bool) (x y : Int) :
    step u (load v r' s' j) x y 0 = gate 0 (horiz (marks r s) x y + rail j x y) := by
  rw [one h _ _ _ _ _ _ (by decide)]
  simp [frame,horiz]

theorem back (h : Ready u v r s p k) (r' s' j : Bool) :
    step u (load v r' s' j) 0 0 (-1) = gate k (1 + p) := by
  simp only [step,horiz]
  rw [h.oldC]
  have e : load v r' s' j 0 0 (-1-1) = p := by
    change load v r' s' j 0 0 (-2) = p
    simp [load,h.pilot]
  rw [e]
  repeat' rw [loaded h _ _ _ _ _ _ (by decide)]
  congr 1
  cases j <;> simp [frame,rail,marks,bit]

def first (u v : F) (r' s' j : Bool) := step u (load v r' s' j)
def second (u v : F) (r' s' j : Bool) := step (load v r' s' j) (first u v r' s' j)
def shift (v : F) : F := fun x y z => v x y (z+2)
def output (r s j : Bool) (p k : Int) := gate 0 ((if j then bit s else bit r) + gate k (1+p))

theorem response (h : Ready u v r s p k) (r' s' j : Bool) :
    second u v r' s' j 0 0 0 = output r s j p k := by
  have e : load v r' s' j 0 0 0 = 0 := by
    rw [loaded h _ _ _ _ _ _ (by decide)]
    rfl
  unfold second
  rw [step, e]
  simp only [horiz, first, mid h, high h _ _ _ _ _ (0+1) (by decide), show (0:Int)-1 = -1 by decide, back h]
  unfold output
  congr 1
  cases r <;> cases s <;> cases j <;> simp [rail,marks,bit,gate,norm]

theorem forward (h : Ready u v r s p k) (r' s' j : Bool) (x y z : Int) (hz : 1 ≤ z) :
    second u v r' s' j x y z = if z = 2 then marks r' s' x y else 0 := by
  unfold second
  rw [step]
  simp only [horiz,first, high h r' s' j _ _ z hz, high h r' s' j _ _ (z+1) (by omega),
    loaded h _ _ _ x y z (by omega)]
  by_cases e : z = 1
  · subst z
    simp only [show (1:Int)-1 = 0 by decide,mid h]
    have b := horizontal r s x y
    have d := railBound j x y
    simp [frame,gate,norm]
    omega
  · rw [high h _ _ _ _ _ _ (by omega)]
    have f := markBound r' s' x y
    simp [frame,gate,norm,show z ≠ -1 by omega, show z ≠ 0 by omega]
    split <;> omega

theorem relay (h : Ready u v r s p k) (r' s' j : Bool) :
    Ready (shift (first u v r' s' j)) (shift (second u v r' s' j)) r' s'
      (output r s j p k) 0 := by
  constructor
  · intro x y z hz
    exact high h _ _ _ _ _ _ (by omega)
  · exact high h _ _ _ _ _ _ (by decide)
  · intro x y z hz
    unfold shift
    rw [forward h _ _ _ _ _ _ (by omega)]
    split <;> split <;> first | rfl | omega
  · exact response h _ _ _

structure Command where
  askY : Bool
  nextX : Bool
  nextY : Bool

def read (x y j : Bool) := if j then y else x

theorem logical (r s j b : Bool) :
    output r s j (bit b) 0 = bit (b && read r s j) := by
  cases r <;> cases s <;> cases j <;> cases b <;> rfl

theorem corrected (r s j f : Bool) :
    output r s j (bit (!f)) (-(bit f)) = bit (read r s j) := by
  cases r <;> cases s <;> cases j <;> cases f <;> rfl

def live (u v : F) : List Command → List Int
  | [] => []
  | q :: qs =>
    let w := first u v q.nextX q.nextY q.askY
    let z := second u v q.nextX q.nextY q.askY
    z 0 0 0 :: live (shift w) (shift z) qs

def ideal (r s b : Bool) : List Command → List Int
  | [] => []
  | q :: qs =>
    let d := b && read r s q.askY
    bit d :: ideal q.nextX q.nextY d qs

theorem train (qs : List Command) (b : Bool) (h : Ready u v r s (bit b) 0) :
    live u v qs = ideal r s b qs := by
  induction qs generalizing u v r s b with
  | nil => rfl
  | cons q qs ih =>
    have hh := relay h q.nextX q.nextY q.askY
    rw [logical] at hh
    simp only [live, ideal, response h, logical, ih _ hh]

theorem calibrated (qs : List Command) (f : Bool)
    (h : Ready u v r s (bit (!f)) (-(bit f))) :
    live u v qs = ideal r s true qs := by
  cases qs with
  | nil => rfl
  | cons q qs =>
    have hh := relay h q.nextX q.nextY q.askY
    rw [corrected] at hh
    simp only [live, ideal, response h, corrected, Bool.true_and, train _ _ hh]

#print axioms raw
#print axioms response
#print axioms relay
#print axioms train
#print axioms calibrated

/- The two supplied slices, and the learned value at t = 0. -/
def point (i j z : Int) (v : Int) : F := fun x y k =>
  if x = i ∧ y = j ∧ k = z then v else 0

def seed (f : Bool) : F := fun i j z =>
  point 0 0 (-1) (bit f) i j z +
  (if (i = 1 ∨ i = -1) ∧ j = 0 ∧ z = -2 then -1 else 0)
def brake : F := point 0 0 (-4) 2
def written (f : Bool) : F := fun x y z =>
  point 0 0 (-2) (bit f - 1) x y z + point 0 0 (-4) (-2) x y z
def fed (f r s : Bool) : F := fun x y z =>
  written f x y z - (if z=0 then marks r s x y else 0)

theorem smallSeed (f : Bool) (x y z : Int) :
    -1 ≤ seed f x y z ∧ seed f x y z ≤ 1 ∧
    (seed f x y z < 0 → (x=1 ∨ x= -1) ∧ y=0 ∧ z= -2) ∧
    (seed f x y z > 0 → x=0 ∧ y=0 ∧ z= -1) := by
  unfold seed point bit
  repeat' first | omega | split

set_option maxHeartbeats 1200000 in
theorem measure (f : Bool) : step brake (seed f) = written f := by
  funext x y z
  by_cases d : x = 0 ∧ y = 0 ∧ z = -2
  · rcases d with ⟨rfl,rfl,rfl⟩
    cases f <;> rfl
  by_cases e : x = 0 ∧ y = 0 ∧ z = -4
  · rcases e with ⟨rfl,rfl,rfl⟩
    cases f <;> rfl
  have A := smallSeed f (x+1) y z
  have B := smallSeed f (x-1) y z
  have C := smallSeed f x (y+1) z
  have D := smallSeed f x (y-1) z
  have E := smallSeed f x y (z+1)
  have F1 := smallSeed f x y (z-1)
  simp only [step,horiz,brake,written,point,if_neg e,if_neg d,Int.add_zero]
  apply quiet
  omega

theorem smallFed (f r s : Bool) (x y z : Int) (hz : -3 ≤ z) :
    -1 ≤ fed f r s x y z ∧ fed f r s x y z ≤ 0 ∧
    (fed f r s x y z < 0 →
        (x=0 ∧ y=0 ∧ z= -2) ∨ (x= -2 ∧ y=0 ∧ z=0) ∨ (x=0 ∧ y= -2 ∧ z=0)) := by
  unfold fed written point marks bit
  repeat' first | omega | split

def mid1 (f r s : Bool) := step (seed f) (fed f r s)
def mid2 (f r s : Bool) := step (fed f r s) (mid1 f r s)

set_option maxHeartbeats 1200000 in
theorem beforeAsk (f r s : Bool) (x y z : Int) (hz : -2 ≤ z) :
    mid1 f r s x y z = -seed f x y z := by
  have A := smallFed f r s (x+1) y z (by omega)
  have B := smallFed f r s (x-1) y z (by omega)
  have C := smallFed f r s x (y+1) z (by omega)
  have D := smallFed f r s x (y-1) z (by omega)
  have E := smallFed f r s x y (z+1) (by omega)
  have F1 := smallFed f r s x y (z-1) (by omega)
  have G := smallSeed f x y z
  simp only [mid1,step,horiz,gate,norm]
  omega

set_option maxHeartbeats 1500000 in
theorem atAsk (f r s : Bool) (x y z : Int) (hz : -1 ≤ z) :
    mid2 f r s x y z = if z = 0 then marks r s x y else 0 := by
  have A := smallSeed f (x+1) y z
  have B := smallSeed f (x-1) y z
  have C := smallSeed f x (y+1) z
  have D := smallSeed f x (y-1) z
  have E := smallSeed f x y (z+1)
  have F1 := smallSeed f x y (z-1)
  have G := markBound r s x y
  have F2 : fed f r s x y z = -(if z = 0 then marks r s x y else 0) := by
    simp [fed,written,point,show z ≠ -2 by omega,show z ≠ -4 by omega]
  simp only [mid2,step,horiz,F2,gate,norm]
  repeat' rw [beforeAsk f r s _ _ _ (by omega)]
  split <;> omega

theorem build (f r s : Bool) :
    Ready (mid1 f r s) (mid2 f r s) r s (bit (!f)) (-bit f) := by
  constructor
  · intro x y z hz
    rw [beforeAsk _ _ _ _ _ _ (by omega)]
    simp [seed,point,show z ≠ -1 by omega,show z ≠ -2 by omega]
  · rw [beforeAsk _ _ _ _ _ _ (by decide)]
    simp [seed,point]
  · exact atAsk f r s
  · have ee : mid1 f r s 0 0 (-3) = -1 := by cases f <;> rfl
    simp only [mid2,step,horiz,show (-2:Int)-1 = -3 by decide,ee]
    repeat' rw [beforeAsk _ _ _ _ _ _ (by decide)]
    cases f <;> rfl

def writeData (v : F) (r s : Bool) : F := fun x y z =>
  v x y z - (if z=0 then marks r s x y else 0)

theorem fromLaunch (f r s : Bool) (qs : List Command) :
    let m := step brake (seed f)
    let d := writeData m r s
    let u := step (seed f) d
    let v := step d u
    live u v qs = ideal r s true qs := by
  rw [measure]
  exact calibrated qs f (build f r s)

#print axioms measure
#print axioms build
#print axioms fromLaunch

end Front
