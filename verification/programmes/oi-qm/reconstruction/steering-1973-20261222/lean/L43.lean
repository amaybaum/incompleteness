import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- One complete local event at a time. The later sorting obstruction
   uses a different test, with two calibrated terminal choices. -/
namespace SteeringTransfer

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] {I : Type}
  {A B U V e f δ m : R}

def prob (p : R) := 0 ≤ p ∧ p ≤ 1
def close (x y e : R) := x-y ≤ e ∧ y-x ≤ e

def total (xs : List I) (f : I → R) : R :=
  match xs with
  | [] => 0
  | i :: tail => f i + total tail f

/-- l is a common part of the two label masses p,q. Zero overlap
    makes the conditional event comparison vacuous. -/
def matched (p q l x y e : R) :=
  0 ≤ l ∧ l ≤ p ∧ l ≤ q ∧ prob x ∧ prob y ∧ close (l*x) (l*y) (l*e)

theorem row {p q l x y : R} (k : matched p q l x y e) :
    p*x-q*y ≤ p-l+l*e ∧ q*y-p*x ≤ q-l+l*e := by
  obtain ⟨_,a,b,⟨i,j⟩,⟨s,t⟩,r⟩ := k
  have n : 0 ≤ p-l := by grind
  have h : 0 ≤ q-l := by grind
  have c := mul_nonneg n i
  have d := mul_nonneg h s
  have u := mul_le_mul_of_nonneg_left j n
  have v := mul_le_mul_of_nonneg_left t h
  unfold close at r
  grind

def charge (xs : List I) (l z : I → R) :=
  1-total xs l+total xs (fun i => l i*z i)

def side (I : Type) (A U e : R) :=
  ∃ (xs : List I) (p q l x y z : I → R),
    total xs p=1 ∧ total xs q=1 ∧ (∀ i, matched (p i) (q i) (l i) (x i) (y i) (z i)) ∧
    A=total xs (fun i => p i*x i) ∧ U=total xs (fun i => q i*y i) ∧ charge xs l z ≤ e

theorem addErrors (xs : List I) (p q l x y z : I → R)
    (k : ∀ i, matched (p i) (q i) (l i) (x i) (y i) (z i)) :
    let D := total xs (fun i => p i*x i)-total xs (fun i => q i*y i)
    D ≤ total xs p-total xs l+total xs (fun i => l i*z i) ∧
    -D ≤ total xs q-total xs l+total xs (fun i => l i*z i) := by
  dsimp only
  induction xs with
  | nil => simp only [total]; grind
  | cons i xs ih =>
    have t := row (k i)
    simp only [total]
    grind

theorem substitute (h : side I A U e) : close A U e := by
  obtain ⟨xs,p,q,l,x,y,z,i,j,k,r,s,b⟩ := h
  have t := addErrors xs p q l x y z k
  unfold charge at b
  unfold close
  rw [r,s]
  grind

theorem transfer {J : Type} (a : side I A U e) (b : side J B V f) (h : close U V δ) :
    close A B (δ+e+f) := by
  have i := substitute a
  have j := substitute b
  unfold close at i j h ⊢
  grind

/-- The ideal tilted lottery A is compared with the balanced
    lottery B on one wrong-sign event of a retained category. -/
theorem weighted {J : Type} {r d tilted near wrong far : R}
    (a : side I A U e) (b : side J B V f) (h : close U V δ)
    (n : 0 ≤ m) (i : m*A=r*tilted+(m-r)*near)
    (j : m*B=d*wrong+(m-d)*far) :
    r*tilted+(m-r)*near ≤ d*wrong+(m-d)*far+m*(δ+e+f) := by
  have k := mul_le_mul_of_nonneg_left (transfer a b h).1 n
  grind

/-- Applied separately to an event and its complement within
    a visible prefix. Use the larger mass as p, swapping names if needed. -/
theorem conditional {p q x y : R} (h : q ≤ p) (u : prob y)
    (a : close (p*x) (q*y) δ) (b : close (p*(1-x)) (q*(1-y)) δ) :
    close (p*x) (p*y) δ := by
  have i := mul_le_mul_of_nonneg_right h u.1
  have j := mul_le_mul_of_nonneg_right h (show 0 ≤ 1-y by unfold prob at u; grind)
  unfold close at *
  grind

/- Binary setting tables and local sorting. The hidden law is a finite
   list of weight, A0, A1, B0, B1. Conditional means may be nonextreme. -/

def bounded (x : R) := -1 ≤ x ∧ x ≤ 1
def valid (xs : List (R × R × R × R × R)) :=
  ∀ r ∈ xs, 0 ≤ r.1 ∧ bounded r.2.1 ∧ bounded r.2.2.1 ∧
    bounded r.2.2.2.1 ∧ bounded r.2.2.2.2

def avg (xs : List (R × R × R × R × R)) (g : R → R → R → R → R) : R :=
  match xs with
  | [] => 0
  | r :: tail => r.1*g r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2+avg tail g

variable {xs : List (R × R × R × R × R)} {c q : R}

def sorting (xs : List (R × R × R × R × R)) :=
  valid xs ∧ avg xs (fun _ _ _ _ => 1)=1

def chsh (a b x y : R) := a*x+a*y+b*x-b*y

theorem projection {x : R} (k : bounded x) (z : R) :
    x*z ≤ z ∨ x*z ≤ -z := by
  by_cases h : 0 ≤ z
  · have := mul_le_mul_of_nonneg_right k.2 h
    grind
  · have := mul_le_mul_of_nonneg_right k.1 (show 0 ≤ -z by grind)
    grind

theorem pointwise {a b x y : R}
    (i : bounded a) (j : bounded b) (k : bounded x) (l : bounded y) :
    chsh a b x y ≤ 2 := by
  have r := projection i (x+y)
  have s := projection j (x-y)
  unfold bounded at k l
  unfold chsh
  grind

theorem commonLaw (h : valid xs) :
    avg xs (fun a _ x _ => a*x)+avg xs (fun a _ _ y => a*y)+
    avg xs (fun _ b x _ => b*x)-avg xs (fun _ b _ y => b*y) ≤
    2*avg xs (fun _ _ _ _ => 1) := by
  induction xs with
  | nil => simp only [avg]; grind
  | cons r xs ih =>
    have i := ih (fun s t => h s (List.mem_cons_of_mem _ t))
    obtain ⟨n,a,b,x,y⟩ := h r (by simp)
    have j := mul_le_mul_of_nonneg_left (pointwise a b x y) n
    unfold chsh at j
    simp only [avg]
    grind

/-- Joint binary cell with marginal means A,B and correlation C.
    s and t are the evaluated signs. -/
def cell (A B C s t : R) := (1+s*A+t*B+s*t*C)/4

def event (A B C w x y z : R) :=
  w*cell A B C 1 1+x*cell A B C 1 (-1)+
  y*cell A B C (-1) 1+z*cell A B C (-1) (-1)

def tv (A B C X Y Z e : R) :=
  ∀ w x y z, prob w → prob x → prob y → prob z →
    close (event A B C w x y z) (event X Y Z w x y z) e

theorem correlation {C X Y Z : R} (h : tv A B C X Y Z e) : close C Z (2*e) := by
  have k := h 1 0 0 1 (by unfold prob; grind) (by unfold prob; grind)
    (by unfold prob; grind) (by unfold prob; grind)
  unfold close event cell at *
  grind

theorem fixedMeans {C Z : R} (h : close C Z (2*e)) : tv A B C A B Z e := by
  intro w x y z i j k l
  have r : bounded ((w-x-y+z)/2) := by unfold bounded prob at *; grind
  have s := projection r (C-Z)
  have t := projection r (Z-C)
  unfold close event cell at *
  grind

/-- Finite product-kernel model within e on each complete joint sign law. -/
def fits (xs : List (R × R × R × R × R)) (c q e : R) :=
  sorting xs ∧
  tv (1-2*c) q q
    (avg xs (fun a _ _ _ => a)) (avg xs (fun _ _ x _ => x))
    (avg xs (fun a _ x _ => a*x)) e ∧
  tv (1-2*c) (1-q) (1-q+2*c)
    (avg xs (fun a _ _ _ => a)) (avg xs (fun _ _ _ y => y))
    (avg xs (fun a _ _ y => a*y)) e ∧
  tv (2*q-1) q q
    (avg xs (fun _ b _ _ => b)) (avg xs (fun _ _ x _ => x))
    (avg xs (fun _ b x _ => b*x)) e ∧
  tv (2*q-1) (1-q) (q-1)
    (avg xs (fun _ b _ _ => b)) (avg xs (fun _ _ _ y => y))
    (avg xs (fun _ b _ y => b*y)) e

theorem lower (h : fits xs c q e) : c/4 ≤ e := by
  obtain ⟨⟨k,n⟩,a,b,x,y⟩ := h
  have u := commonLaw k
  rw [n] at u
  have i := (correlation a).1
  have j := (correlation b).1
  have l := (correlation x).1
  have r := (correlation y).2
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem products (xs : List (R × R × R × R × R))
    (g h : R → R → R → R → R) (s t : R) :
    avg xs (fun a b x y => (1+s*g a b x y)*(1+t*h a b x y)/4) =
    (avg xs (fun _ _ _ _ => 1)+s*avg xs g+t*avg xs h+
      s*t*avg xs (fun a b x y => g a b x y*h a b x y))/4 := by
  induction xs with
  | nil => simp only [avg]; grind
  | cons r xs ih =>
    simp only [avg]
    rw [ih]
    grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem table (k : sorting xs) (g h : R → R → R → R → R) (s t : R) :
    avg xs (fun a b x y => (1+s*g a b x y)*(1+t*h a b x y)/4) =
    cell (avg xs g) (avg xs h) (avg xs (fun a b x y => g a b x y*h a b x y)) s t := by
  rw [products,k.2]
  rfl

def admissible (c q : R) := 0 ≤ c ∧ 2*c ≤ q ∧ q ≤ 1-c

def proper (a b x : R) :=
  0 ≤ cell a b x 1 1 ∧ 0 ≤ cell a b x 1 (-1) ∧
  0 ≤ cell a b x (-1) 1 ∧ 0 ≤ cell a b x (-1) (-1) ∧
  event a b x 1 1 1 1=1

theorem targets (k : admissible c q) :
    proper (1-2*c) q q ∧ proper (1-2*c) (1-q) (1-q+2*c) ∧
    proper (2*q-1) q q ∧ proper (2*q-1) (1-q) (q-1) ∧
    q+(1-q+2*c)+q-(q-1)=2+2*c := by
  unfold admissible at k
  refine ⟨?_,?_,?_,?_,by grind⟩ <;> unfold proper event cell <;> grind

/-- w is the total mass of an instruction and its global sign reversal,
    l their mass difference. -/
def pair (w l a b x y : R) (xs : List (R × R × R × R × R)) :=
  ((w+l)/2,a,b,x,y) :: ((w-l)/2,-a,-b,-x,-y) :: xs

theorem addPair {w l a b x y : R} (n : -w ≤ l) (p : l ≤ w)
    (i : bounded a) (j : bounded b) (k : bounded x) (r : bounded y)
    (h : valid xs) : valid (pair w l a b x y xs) := by
  intro z m
  simp only [pair,List.mem_cons] at m
  unfold bounded at i j k r
  rcases m with u | u | u
  · rw [u]
    dsimp
    unfold bounded
    grind
  · rw [u]
    dsimp
    unfold bounded
    grind
  · exact h z u

/-- The four pairs lose exactly one setting each, in order 00, 01, 10, 11. -/
def instructions (c q : R) :=
  pair ((2*(1-q)+c)/4) ((1-q-2*c)/2) 1 (-1) (-1) 1
    (pair ((2*q-3*c)/4) ((q-2*c)/2) 1 1 1 (-1)
      (pair ((2*(1-q)+c)/4) ((1-q)/2) 1 (-1) 1 1
        (pair ((2*q+c)/4) (q/2) 1 1 1 1 [])))

theorem instructionsValid (k : admissible c q) : sorting (instructions c q) := by
  have p : bounded (1:R) := by unfold bounded; grind
  have n : bounded (-1:R) := by unfold bounded; grind
  unfold admissible at k
  constructor
  · exact addPair (by grind) (by grind) p n n p
      (addPair (by grind) (by grind) p p p n
      (addPair (by grind) (by grind) p n p p
      (addPair (by grind) (by grind) p p p p (by unfold valid; simp))))
  · simp only [instructions,pair,avg]
    grind

theorem marginals (c q : R) :
    avg (instructions c q) (fun a _ _ _ => a)=1-2*c ∧
    avg (instructions c q) (fun _ b _ _ => b)=2*q-1 ∧
    avg (instructions c q) (fun _ _ x _ => x)=q ∧
    avg (instructions c q) (fun _ _ _ y => y)=1-q := by
  simp only [instructions,pair,avg]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem correlations (c q : R) :
    avg (instructions c q) (fun a _ x _ => a*x)=q-c/2 ∧
    avg (instructions c q) (fun a _ _ y => a*y)=1-q+2*c-c/2 ∧
    avg (instructions c q) (fun _ b x _ => b*x)=q-c/2 ∧
    avg (instructions c q) (fun _ b _ y => b*y)=q-1+c/2 := by
  simp only [instructions,pair,avg]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem upper (k : admissible c q) (n : c/4 ≤ e) :
    fits (instructions c q) c q e := by
  obtain ⟨a,b,x,y⟩ := marginals c q
  obtain ⟨i,j,r,s⟩ := correlations c q
  unfold fits
  rw [a,b,x,y,i,j,r,s]
  have t := k.1
  refine ⟨instructionsValid k,?_,?_,?_,?_⟩ <;> apply fixedMeans <;> unfold close <;> grind

theorem sharp (k : admissible c q) : (∃ xs, fits xs c q e) ↔ c/4 ≤ e := by
  constructor
  · rintro ⟨xs,h⟩
    exact lower h
  · intro h
    exact ⟨_,upper k h⟩

/-- Joint cells when the remote positive frequency is p and
    the conditional local means are i,j on its two branches. -/
def branches (p i j s t : R) :=
  (1+s)*p*(1+t*i)/4+(1-s)*(1-p)*(1+t*j)/4

theorem calibration {a b : R} (i : (1-c)*b=q) (j : (1-c)*a=1-q+c)
    (s t : R) :
    branches (1-c) b 0 s t=cell (1-2*c) q q s t ∧
    branches (1-c) a (-1) s t=cell (1-2*c) (1-q) (1-q+2*c) s t ∧
    branches q 1 0 s t=cell (2*q-1) q q s t ∧
    branches q 0 1 s t=cell (2*q-1) (1-q) (q-1) s t := by
  have u := congrArg (fun z => z*t) i
  have v := congrArg (fun z => z*s*t) i
  have w := congrArg (fun z => z*t) j
  have x := congrArg (fun z => z*s*t) j
  unfold branches cell
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem zeroProduct {x y : R} : x*y=0 ↔ x=0 ∨ y=0 := by
  grind

theorem weights {a b : R} (r : prob a) (s : prob b) (v : 1 ≤ a+b)
    (h : 2*m=1+a+b) (i : m*c=m-1) (j : m*q=b) :
    admissible c q ∧ (1-c)*b=q ∧ (1-c)*a=1-q+c := by
  have l : 0 < m := by grind
  unfold prob at r s
  have n : 0 ≤ c := (Field.IsOrdered.mul_le_mul_iff_of_pos_left l).mp (by grind)
  have p : 2*c ≤ q := (Field.IsOrdered.mul_le_mul_iff_of_pos_left l).mp (by grind)
  have d : q ≤ 1-c := (Field.IsOrdered.mul_le_mul_iff_of_pos_left l).mp (by grind)
  have u := congrArg (fun z => z*b) i
  have w := congrArg (fun z => z*a) i
  have x : m*((1-c)*b-q)=0 := by grind
  have y : m*((1-c)*a-(1-q+c))=0 := by grind
  rw [zeroProduct] at x y
  exact ⟨⟨n,p,d⟩,by grind,by grind⟩

theorem allTilts {a b : R} (x : 0 ≤ a) (y : 0 ≤ b) (k : a*a+b*b=1)
    (h : 2*m=1+a+b) :
    let c := (m-1)/m
    let q := b/m
    admissible c q ∧ (1-c)*b=q ∧ (1-c)*a=1-q+c ∧
      ((∃ xs, fits xs c q e) ↔ c/4 ≤ e) := by
  intro c q
  have n := mul_nonneg x y
  have u := mul_nonneg x x
  have v := mul_nonneg y y
  have p : prob a := by
    have i := square (1-a)
    unfold prob
    grind
  have r : prob b := by
    have i := square (1-b)
    unfold prob
    grind
  have z : 1 ≤ a+b := by
    by_cases t : a+b < 1
    · have i := mul_pos (show 0 < 1-a-b by grind) (show 0 < 1+a+b by grind)
      grind
    · grind
  have l : 0 < m := by grind
  have s : m*c=m-1 := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt l)
  have t : m*q=b := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt l)
  obtain ⟨d,i,j⟩ := weights p r z h s t
  exact ⟨d,i,j,sharp d⟩

theorem threeFourFive :
    (∃ xs, fits xs (1/6) (2/3) e) ↔ 1/24 ≤ e := by
  rw [sharp (by unfold admissible; grind)]
  grind

#check prob
#print axioms prob
#check close
#print axioms close
#check total
#print axioms total
#check matched
#print axioms matched
#check row
#print axioms row
#check charge
#print axioms charge
#check side
#print axioms side
#check addErrors
#print axioms addErrors
#check substitute
#print axioms substitute
#check transfer
#print axioms transfer
#check weighted
#print axioms weighted
#check conditional
#print axioms conditional
#check bounded
#print axioms bounded
#check valid
#print axioms valid
#check avg
#print axioms avg
#check sorting
#print axioms sorting
#check chsh
#print axioms chsh
#check projection
#print axioms projection
#check pointwise
#print axioms pointwise
#check commonLaw
#print axioms commonLaw
#check cell
#print axioms cell
#check event
#print axioms event
#check tv
#print axioms tv
#check correlation
#print axioms correlation
#check fixedMeans
#print axioms fixedMeans
#check fits
#print axioms fits
#check lower
#print axioms lower
#check products
#print axioms products
#check table
#print axioms table
#check admissible
#print axioms admissible
#check proper
#print axioms proper
#check targets
#print axioms targets
#check pair
#print axioms pair
#check addPair
#print axioms addPair
#check instructions
#print axioms instructions
#check instructionsValid
#print axioms instructionsValid
#check marginals
#print axioms marginals
#check correlations
#print axioms correlations
#check upper
#print axioms upper
#check sharp
#print axioms sharp
#check branches
#print axioms branches
#check calibration
#print axioms calibration
#check square
#print axioms square
#check zeroProduct
#print axioms zeroProduct
#check weights
#print axioms weights
#check allTilts
#print axioms allTilts
#check threeFourFive
#print axioms threeFourFive

end SteeringTransfer
