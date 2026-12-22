import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- One nonnegative mass and two alternative sign means per occupied label.
   For a CHSH row absorb Alice's sign and the column signs into those means. -/
namespace RefinedResponse

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b x y c d u v t : R} {P Q : List (R × R × R)} {f g : R → R → R}

def avg (P : List (R × R × R)) (f : R → R → R) : R :=
  match P with
  | [] => 0
  | r::rs => r.1*f r.2.1 r.2.2 + avg rs f

def mass (P : List (R × R × R)) := avg P (fun _ _ => 1)

def legal (P : List (R × R × R)) := ∀ r ∈ P, 0 ≤ r.1

def law (P : List (R × R × R)) := legal P ∧ mass P=1

def occupied (P : List (R × R × R)) (f : R → R → Prop) :=
  ∀ r ∈ P, 0 < r.1 → f r.2.1 r.2.2

def fstMean (P : List (R × R × R)) := avg P (fun x _ => x)
def sndMean (P : List (R × R × R)) := avg P (fun _ y => y)

def normSq (x y : R) := x*x+y*y

def gapSq (a b x y : R) := (x-a)*(x-a)+(y-b)*(y-b)

def fluctuation (P : List (R × R × R)) (a b : R) := avg P (gapSq a b)

def sharp (P : List (R × R × R)) (a b : R) :=
  occupied P (fun x y => x=a ∧ y=b)

def disk (P : List (R × R × R)) := occupied P (fun x y => normSq x y ≤ 1)

def charge (P : List (R × R × R)) (f : R → R → R) :=
  occupied P (fun x y => normSq x y-1 ≤ f x y)

def directionalLoss (P : List (R × R × R)) (a b : R) :=
  1-a*fstMean P-b*sndMean P

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem zeroProduct {x y : R} : x*y=0 ↔ x=0 ∨ y=0 := by grind

theorem distance (a b x y : R) :
    0 ≤ gapSq a b x y ∧ (gapSq a b x y=0 ↔ x=a ∧ y=b) := by
  have m := square (x-a)
  have n := square (y-b)
  have i : (x-a)*(x-a)=0 ↔ x-a=0 ∨ x-a=0 := zeroProduct
  have j : (y-b)*(y-b)=0 ↔ y-b=0 ∨ y-b=0 := zeroProduct
  unfold gapSq
  grind

theorem compare (m : legal P) (d : occupied P (fun x y => f x y ≤ g x y)) :
    avg P f ≤ avg P g := by
  induction P with
  | nil => simp only [avg]; grind
  | cons r P ih =>
    have h := m r (by simp)
    have k := ih (fun q e => m q (List.mem_cons_of_mem _ e))
      (fun q e => d q (List.mem_cons_of_mem _ e))
    simp only [avg]
    by_cases i : 0 < r.1
    · have j := mul_le_mul_of_nonneg_left (d r (by simp) i) h
      grind
    · have e : r.1=0 := by grind
      rw [e]
      grind

theorem spread (m : legal P) (a b : R) :
    0 ≤ fluctuation P a b ∧ (fluctuation P a b=0 ↔ sharp P a b) := by
  unfold fluctuation sharp occupied
  induction P with
  | nil => simp only [avg,List.not_mem_nil]; grind
  | cons r P ih =>
    have h := m r (by simp)
    have k := ih (fun q e => m q (List.mem_cons_of_mem _ e))
    have d := distance a b r.2.1 r.2.2
    have n := mul_nonneg h d.1
    have z : r.1*gapSq a b r.2.1 r.2.2=0 ↔
        r.1=0 ∨ gapSq a b r.2.1 r.2.2=0 := zeroProduct
    simp only [avg,List.mem_cons]
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem expansion (P : List (R × R × R)) (a b : R) :
    fluctuation P a b = avg P normSq + normSq a b*mass P -
      2*(a*fstMean P+b*sndMean P) := by
  unfold fluctuation mass fstMean sndMean
  induction P with
  | nil => simp only [avg]; grind
  | cons r P ih =>
    simp only [avg]
    rw [ih]
    unfold gapSq normSq
    grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem deviation (m : law P) (u : normSq a b=1) :
    fluctuation P a b=avg P normSq-1+2*directionalLoss P a b := by
  rw [expansion,m.2,u]
  unfold directionalLoss
  grind

theorem worstCase (m : law P) (u : normSq a b=1) (s : fstMean P=a) (t : sndMean P=b) :
    fluctuation P a b=avg P normSq-1 := by
  rw [deviation m u]
  unfold directionalLoss
  rw [s,t]
  unfold normSq at u
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem addOne (P : List (R × R × R)) (f : R → R → R) :
    avg P (fun x y => 1+f x y)=mass P+avg P f := by
  unfold mass
  induction P with
  | nil => simp only [avg]; grind
  | cons r P ih => simp only [avg]; rw [ih]; grind

theorem chargeBound (m : law P) (h : charge P f) : avg P normSq ≤ 1+avg P f := by
  have k : occupied P (fun x y => normSq x y ≤ 1+f x y) := by
    intro r d i
    have j := h r d i
    grind
  have w := compare (f:=normSq) (g:=fun x y => 1+f x y) m.1 k
  rw [addOne,m.2] at w
  exact w

theorem diskBound (m : law P) (h : disk P) : avg P normSq ≤ 1 := by
  have j := compare (f:=normSq) (g:=fun _ _ => 1) m.1 h
  exact le_trans j (le_of_eq m.2)

theorem fixedOnSupport (m : law P) (u : normSq a b=1) (s : fstMean P=a) (t : sndMean P=b)
    (h : avg P normSq ≤ 1) : sharp P a b := by
  obtain ⟨n,e⟩ := spread m.1 a b
  have w := worstCase m u s t
  exact e.mp (by grind)

theorem sharpDisk (u : normSq a b=1) (h : sharp P a b) : disk P := by
  intro r p q
  obtain ⟨i,j⟩ := h r p q
  rw [i,j,u]
  grind

theorem sharpTest (m : law P) (u : normSq a b=1) (s : fstMean P=a) (t : sndMean P=b) :
    disk P ↔ sharp P a b :=
  ⟨fun h => fixedOnSupport m u s t (diskBound m h),sharpDisk u⟩

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem scaled (P : List (R × R × R)) (t : R) (f : R → R → R) :
    avg P (fun x y => t*f x y)=t*avg P f := by
  induction P with
  | nil => simp only [avg]; grind
  | cons r P ih => simp only [avg]; rw [ih]; grind

theorem exposedMass (m : law P) (u : normSq a b=1) (o : charge P f)
    (h : occupied P (fun x y => t*t*g x y ≤ gapSq a b x y)) :
    t*t*avg P g ≤ avg P f+2*directionalLoss P a b := by
  have i := compare (f:=fun x y => t*t*g x y) (g:=gapSq a b) m.1 h
  rw [scaled] at i
  have j := deviation m u
  have k := chargeBound m o
  unfold fluctuation at j
  grind

theorem cauchy2 (k : normSq a b=1) (x y : R) :
    (a*x+b*y)*(a*x+b*y) ≤ normSq x y := by
  have h := square (a*y-b*x)
  have j : normSq x y=normSq a b*normSq x y := by rw [k]; grind
  unfold normSq at *
  grind

theorem drift (k : normSq a b=1)
    (h : normSq (fstMean P-a) (sndMean P-b) ≤ d*d) (n : 0 ≤ d) :
    directionalLoss P a b ≤ d := by
  have j := cauchy2 k (fstMean P-a) (sndMean P-b)
  have y : directionalLoss P a b= -(a*(fstMean P-a)+b*(sndMean P-b)) := by
    unfold directionalLoss
    unfold normSq at k
    grind
  have i : directionalLoss P a b*directionalLoss P a b ≤ d*d := by
    rw [y]
    grind
  by_cases z : directionalLoss P a b ≤ d
  · exact z
  have p := mul_pos (show 0 < directionalLoss P a b-d by grind)
    (show 0 < directionalLoss P a b+d by grind)
  grind

theorem stable (m : law P) (k : normSq a b=1) (o : charge P f)
    (h : normSq (fstMean P-a) (sndMean P-b) ≤ d*d) (n : 0 ≤ d) :
    fluctuation P a b ≤ avg P f+2*d := by
  have l := drift k h n
  have r := chargeBound m o
  rw [deviation m k]
  grind

def row (P : List (R × R × R)) := fstMean P+sndMean P

def score (P Q : List (R × R × R)) := row P+row Q

def diagonal (c : R) := 0 < c ∧ 2*c*c=1

theorem scoreCost (m : law P) (n : law Q) (w : diagonal c) :
    fluctuation P c c + fluctuation Q c c =
      avg P normSq+avg Q normSq-2+2*c*(4*c-score P Q) := by
  have d : normSq c c=1 := by unfold diagonal normSq at *; grind
  rw [deviation m d,deviation n d]
  unfold directionalLoss score row
  have i := w.2
  grind

theorem refinedScore (m : law P) (n : law Q) (w : diagonal c) (i : charge P f)
    (j : charge Q g) :
    fluctuation P c c + fluctuation Q c c ≤ avg P f+avg Q g+2*c*(4*c-score P Q) := by
  rw [scoreCost m n w]
  have d := chargeBound m i
  have e := chargeBound n j
  grind

theorem tsirelson (m : law P) (n : law Q) (w : diagonal c)
    (h : avg P normSq+avg Q normSq ≤ 2) : score P Q ≤ 4*c := by
  have x := (spread m.1 c c).1
  have y := (spread n.1 c c).1
  have q := scoreCost m n w
  by_cases i : score P Q ≤ 4*c
  · exact i
  have l := mul_pos w.1 (show 0 < score P Q-4*c by grind)
  grind

theorem rigidity (m : law P) (n : law Q) (w : diagonal c)
    (h : avg P normSq+avg Q normSq ≤ 2) (s : score P Q=4*c) :
    sharp P c c ∧ sharp Q c c := by
  obtain ⟨x,y⟩ := spread m.1 c c
  obtain ⟨a,b⟩ := spread n.1 c c
  have q := scoreCost m n w
  rw [s] at q
  exact ⟨y.mp (by grind),b.mp (by grind)⟩

theorem sharpMeans (m : law P) (h : sharp P a b) : fstMean P=a ∧ sndMean P=b := by
  have k : fstMean P=a*mass P ∧ sndMean P=b*mass P := by
    unfold fstMean sndMean mass
    have l := m.1
    clear m
    induction P with
    | nil => simp only [avg]; grind
    | cons r P ih =>
      have s := ih (fun q e => h q (List.mem_cons_of_mem _ e))
        (fun q e => l q (List.mem_cons_of_mem _ e))
      have d := l r (by simp)
      simp only [avg]
      by_cases p : 0 < r.1
      · obtain ⟨i,j⟩ := h r (by simp) p
        rw [i,j]
        grind
      · have z : r.1=0 := by grind
        rw [z]
        grind
  rw [m.2] at k
  grind

theorem attains (m : law P) (n : law Q) (i : sharp P c c) (j : sharp Q c c) :
    score P Q=4*c := by
  have x := sharpMeans m i
  have y := sharpMeans n j
  unfold score row
  grind

/-- At thresholds -c and c the sign-corrected means are 1-2l and
    2(l+m)-1, where the three successive bin masses are l,m,r. -/
def bins (c l m r : R) := l=(1-c)/2 ∧ m=c ∧ r=(1-c)/2

theorem needBins (w : x+y+t=1) (l : 1-2*x=c) (r : 2*(x+y)-1=c) :
    bins c x y t := by
  unfold bins
  grind

theorem binsEnough (k : bins c x y t) :
    x+y+t=1 ∧ 1-2*x=c ∧ 2*(x+y)-1=c := by
  unfold bins at k
  grind

theorem protectedBins (m : law P) (w : diagonal c) (s : fstMean P=c) (t : sndMean P=c)
    (d : disk P) {p l j r : R} (q : (p,1-2*l,2*(l+j)-1) ∈ P) (k : 0 < p)
    (h : l+j+r=1) : bins c l j r := by
  have u : normSq c c=1 := by unfold diagonal normSq at *; grind
  have i := (sharpTest m u s t).mp d _ q k
  exact needBins h i.1 i.2

def interval (x : R) := -1 ≤ x ∧ x ≤ 1

/-- z is the unflagged mean, x the center mean, y the outer mean. -/
def split (z x y : R) :=
  (z ≤ -1/2 ∧ x= -1 ∨ -1/2 ≤ z ∧ z ≤ 1/2 ∧ x=2*z ∨ 1/2 ≤ z ∧ x=1) ∧
    y=2*z-x

theorem partition (h : interval t) (k : split t x y) :
    interval x ∧ interval y ∧ (x+y)/2=t ∧ split (-t) (-x) (-y) := by
  unfold interval split at *
  rcases k.1 with m|m|m <;> grind

theorem calibration :
    split (0:R) 0 0 ∧ split (1:R) 1 1 ∧ split (-1:R) (-1) (-1) ∧
    split (1/2:R) 1 0 := by
  unfold split
  grind

theorem diagonalFlag (w : diagonal c) :
    1/2 < c ∧ c < 1 ∧ split c 1 (2*c-1) ∧
    interval (2*c-1) ∧ 2*c-1 < c := by
  have i := w.1
  have j := w.2
  have k := square (1-c)
  have l : 1/2 < c := by
    by_cases h : 1/2 < c
    · exact h
    have y := mul_nonneg (show 0 ≤ 1-2*c by grind) (show 0 ≤ c by grind)
    grind
  unfold split interval
  grind

def flagged (c : R) : List (R × R × R) :=
  [(1/2,1,1),(1/2,2*c-1,2*c-1)]

def fixedRow (z : R) : List (R × R × R) := [(1,z,z)]

theorem flagLegal (c : R) : law (flagged c) ∧
    fstMean (flagged c)=c ∧ sndMean (flagged c)=c := by
  simp only [flagged,law,legal,mass,avg,fstMean,sndMean,List.mem_cons,List.not_mem_nil]
  grind

theorem flagBreaks (c : R) : ¬ disk (flagged c) := by
  intro d
  have i := d (1/2,1,1) (by simp [flagged]) (by dsimp; grind)
  simp only [normSq] at i
  grind

theorem exactOvershoot (w : diagonal c) :
    score (flagged c) (flagged c)=4*c ∧
    avg (flagged c) normSq-1=2*(1-c)*(1-c) ∧
    1 < avg (flagged c) normSq := by
  have z := (diagonalFlag w).2.1
  have p := mul_pos (show 0 < 1-c by grind) (show 0 < 1-c by grind)
  have k := w.2
  simp only [score,flagged,row,fstMean,sndMean,avg,normSq]
  grind

theorem sortedScores (w : diagonal c) :
    score (fixedRow (1:R)) (fixedRow 1)=4 ∧
    4*c < score (fixedRow (1:R)) (fixedRow 1) ∧
    score (fixedRow (2*c-1)) (fixedRow (2*c-1))=4*(2*c-1) ∧
    score (fixedRow (2*c-1)) (fixedRow (2*c-1)) < 4*c := by
  have h := (diagonalFlag w).2.1
  simp only [score,fixedRow,row,fstMean,sndMean,avg]
  grind

/-- Joint cell for two fair marginals with signed correlation k. -/
def cell (k s t : R) := (1+k*s*t)/4

def sign (x : R) := x=1 ∨ x= -1

theorem fairCells (k : interval x) (a : sign u) (b : sign v) :
    0 ≤ cell x u v ∧ cell x u v+cell x (-u) v=1/2 ∧
    cell x u v+cell x u (-v)=1/2 := by
  unfold interval at k
  unfold cell
  rcases a with i|i <;> rcases b with j|j <;> rw [i,j] <;> grind

theorem mixedCells (k : split t x y) (a b : R) :
    (cell x a b+cell y a b)/2=cell t a b := by
  unfold cell
  rw [k.2]
  grind

#check avg
#print axioms avg
#check mass
#print axioms mass
#check legal
#print axioms legal
#check law
#print axioms law
#check occupied
#print axioms occupied
#check fstMean
#print axioms fstMean
#check sndMean
#print axioms sndMean
#check normSq
#print axioms normSq
#check gapSq
#print axioms gapSq
#check fluctuation
#print axioms fluctuation
#check sharp
#print axioms sharp
#check disk
#print axioms disk
#check charge
#print axioms charge
#check directionalLoss
#print axioms directionalLoss
#check square
#print axioms square
#check zeroProduct
#print axioms zeroProduct
#check distance
#print axioms distance
#check compare
#print axioms compare
#check spread
#print axioms spread
#check expansion
#print axioms expansion
#check deviation
#print axioms deviation
#check worstCase
#print axioms worstCase
#check addOne
#print axioms addOne
#check chargeBound
#print axioms chargeBound
#check diskBound
#print axioms diskBound
#check fixedOnSupport
#print axioms fixedOnSupport
#check sharpDisk
#print axioms sharpDisk
#check sharpTest
#print axioms sharpTest
#check scaled
#print axioms scaled
#check exposedMass
#print axioms exposedMass
#check cauchy2
#print axioms cauchy2
#check drift
#print axioms drift
#check stable
#print axioms stable
#check row
#print axioms row
#check score
#print axioms score
#check diagonal
#print axioms diagonal
#check scoreCost
#print axioms scoreCost
#check refinedScore
#print axioms refinedScore
#check tsirelson
#print axioms tsirelson
#check rigidity
#print axioms rigidity
#check sharpMeans
#print axioms sharpMeans
#check attains
#print axioms attains
#check bins
#print axioms bins
#check needBins
#print axioms needBins
#check binsEnough
#print axioms binsEnough
#check protectedBins
#print axioms protectedBins
#check interval
#print axioms interval
#check split
#print axioms split
#check partition
#print axioms partition
#check calibration
#print axioms calibration
#check diagonalFlag
#print axioms diagonalFlag
#check flagged
#print axioms flagged
#check fixedRow
#print axioms fixedRow
#check flagLegal
#print axioms flagLegal
#check flagBreaks
#print axioms flagBreaks
#check exactOvershoot
#print axioms exactOvershoot
#check sortedScores
#print axioms sortedScores
#check cell
#print axioms cell
#check sign
#print axioms sign
#check fairCells
#print axioms fairCells
#check mixedCells
#print axioms mixedCells

end RefinedResponse
