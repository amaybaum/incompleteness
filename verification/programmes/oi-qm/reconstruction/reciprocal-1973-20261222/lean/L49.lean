import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A centered planar service and two separate coverage tests.
   A second application takes homogeneous branch moments on a supplied pair. -/
namespace AffineService

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b c d e x y z w k u v p q g s t η ℓ : R} {P Q M : R → R → Prop}

def disk (x y : R) := x*x+y*y ≤ 1

def polar (P : R → R → Prop) (a b : R) := ∀ x y, P x y → a*x+b*y ≤ 1

def symmetric (P : R → R → Prop) := ∀ x y, P x y → P (-x) (-y)

def included (P Q : R → R → Prop) := ∀ x y, P x y → Q x y

def event (w a b x y : R) := w*(1+a*x+b*y)

def positiveOn (P : R → R → Prop) (w a b : R) :=
  ∀ x y, P x y → 0 ≤ event w a b x y

def separated (P : R → R → Prop) :=
  ∀ x y, (∀ a b, polar P a b → a*x+b*y ≤ 1) → P x y

def projections (M : R → R → Prop) :=
  ∀ x y, M x y → ∀ a b, disk a b → a*x+b*y ≤ 1

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem support (v : disk a b) (q : disk x y) : a*x+b*y ≤ 1 := by
  have i := square (a-x)
  have j := square (b-y)
  unfold disk at *
  grind

theorem radial (h : 1 < d) : ∃ t : R, t*t*d ≤ 1 ∧ 1 < t*d := by
  have p : 0 < 1+d := by grind
  let t := 2/(1+d)
  have v : (1+d)*t=2 := by unfold t; grind
  have j := square (1-t)
  have w := congrArg (fun x => t*x) v
  have f := congrArg (fun x => d*x) v
  have r : ¬ t*d ≤ 1 := by
    intro q
    have m := (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mpr q
    grind
  exact ⟨t,by grind,by grind⟩

theorem fromSupport (m : polar disk a b) : disk a b := by
  unfold disk
  apply Classical.byContradiction
  intro h
  obtain ⟨t,w,q⟩ := radial (show 1 < a*a+b*b by grind)
  have i := m (t*a) (t*b) (by unfold disk; grind)
  grind

theorem requirePolar (j : symmetric P) (r : 0 < w) (h : positiveOn P w a b) :
    polar P a b := by
  intro x y u
  have i := h (-x) (-y) (j x y u)
  unfold event at i
  have n := (Field.IsOrdered.mul_le_mul_iff_of_pos_left r).mp
    (show w*0 ≤ w*(1+a*(-x)+b*(-y)) by grind)
  grind

theorem positiveRow (j : symmetric P) (r : 0 ≤ w) (h : polar P a b) :
    positiveOn P w a b := by
  intro x y u
  have i := h (-x) (-y) (j x y u)
  exact mul_nonneg r (by grind)

theorem nullRow (P : R → R → Prop) (a b : R) : positiveOn P 0 a b := by
  intro x y _
  unfold event
  grind

theorem pathBound (i : included disk P) : included (polar P) disk :=
  fun _ _ k => fromSupport (fun x y j => k x y (i x y j))

theorem pathNeeds (s : separated P) (coverage : included (polar P) Q)
    (tested : included Q disk) : included disk P :=
  fun x y j => s x y (fun a b h => support (tested a b (coverage a b h)) j)

theorem conditionalBound (h : projections M) : included M disk := by
  intro x y v
  apply fromSupport
  intro a b u
  have i := h x y v a b u
  grind

theorem conditionalSupports (h : included M disk) : projections M :=
  fun _ _ i _ _ j => support j (h _ _ i)

theorem jointShape (s : separated P) (coverage : included (polar P) Q)
    (tested : included Q disk) (delivery : included P M) (j : projections M) :
    P = disk := by
  funext x y
  exact propext ⟨fun u => conditionalBound j x y (delivery x y u),
    pathNeeds s coverage tested x y⟩

/-- At each of the two axes take p,q as the joint masses with the two
    remote signs. The row's unconditional center mass is w. -/
def matched (w a p q : R) :=
  p=w*(1+a)/2 ∧ q=w*(1-a)/2

def moments (w x p q : R) := p+q=w ∧ p-q=w*x

theorem recoverMoments (m : matched w a p q) : moments w a p q := by
  unfold matched moments at *
  grind

theorem recoverCells (m : moments w a p q) : matched w a p q := by
  unfold matched moments at *
  grind

theorem transfer (j : 0 < w) (m : matched w a p q) (n : moments w x p q) : x=a := by
  have h := (recoverMoments m).2
  have l := n.2
  have u : w*(x-a)=0 := by grind
  have k : w=0 ∨ x-a=0 := by grind
  grind

theorem sharedSigns (u : -1 ≤ x ∧ x ≤ 1) (v : -1 ≤ y ∧ y ≤ 1)
    (m : a=1 ∨ a= -1) (n : b=1 ∨ b= -1) :
    -2 ≤ a*(x+y)+b*(x-y) ∧ a*(x+y)+b*(x-y) ≤ 2 := by
  rcases m with l|l <;> rcases n with r|r <;> rw [l,r] <;> grind

/-- The first argument of a branch is its center mass. The four linear
    and four bilinear coefficients are expressed in path, transverse axes. -/
def block (α l h b d k o m c x y u v : R) :=
  (α+x*l+y*h+u*b+v*d+x*u*k+x*v*o+y*u*m+y*v*c)/4

def twirl (F : R → R → R → R → R) (g x y u v : R) :=
  (F (g*x) (g*y) (g*u) (g*v)+F (g*x) (-g*y) (g*u) (-g*v))/2

def reduced (α ℓ η k c x y u v : R) :=
  (α+x*ℓ+u*η+x*u*k+y*v*c)/4

theorem feedback (α l h b d k o m c x y u v : R) (j : g=1 ∨ g= -1) :
    twirl (block α l h b d k o m c) g x y u v =
    reduced α (g*l) (g*b) k c x y u v := by
  unfold twirl block reduced
  rcases j with r|r <;> rw [r] <;> grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem addBranches (a b h i j l m n k c x y u v : R) (q : a+b=1) :
    reduced a h i j l x y u v+reduced b m n k c x y u v =
      reduced 1 (h+m) (i+n) (j+k) (l+c) x y u v := by
  unfold reduced
  grind

def along (w x y : R) := (2*x+y)*w
def across (w x y : R) := (-x+2*y)*w

def corr (w k c x y u v : R) :=
  along w x y*along w u v*k + across w x y*across w u v*c

def cell (A B C s t : R) := (1+s*A+t*B+s*t*C)/4

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem transmitted (w ℓ η k c x y u v s t : R) :
    reduced 1 ℓ η k c (s*along w x y) (s*across w x y)
      (t*along w u v) (t*across w u v) =
    cell (along w x y*ℓ) (along w u v*η) (corr w k c x y u v) s t := by
  unfold reduced cell corr
  grind

def wire (w k c : R) :=
    corr w k c (3/5) (4/5) 1 0 + corr w k c (3/5) (4/5) 0 1 +
    corr w k c (4/5) (-3/5) 1 0 - corr w k c (4/5) (-3/5) 0 1

theorem wiring (unit : 5*w*w=1) (k c : R) :
    wire w k c=7*(k+c)/5 := by
  have i := congrArg (fun z => z*k) unit
  have j := congrArg (fun z => z*c) unit
  unfold wire corr along across
  grind

theorem threshold (unit : 5*w*w=1) :
    2 < wire w k c ↔ 10/7 < k+c := by
  rw [wiring unit]
  grind

theorem controls (unit : 5*w*w=1) :
    wire w 1 (2/3)=7/3 ∧ wire w 0 (2/3)=14/15 ∧ wire w 1 0=7/5 := by
  rw [wiring unit,wiring unit,wiring unit]
  grind

theorem targetCorr (unit : 5*w*w=1) :
    corr w 1 (2/3) (3/5) (4/5) 1 0=2/3 ∧
    corr w 1 (2/3) (3/5) (4/5) 0 1=2/3 ∧
    corr w 1 (2/3) (4/5) (-3/5) 1 0=2/3 ∧
    corr w 1 (2/3) (4/5) (-3/5) 0 1= -1/3 := by
  unfold corr along across
  grind

theorem targetMeans (a : w*ℓ=1/3) (b : w*η=1/3) :
    along w (3/5) (4/5)*ℓ=2/3 ∧ along w (4/5) (-3/5)*ℓ=1/3 ∧
    along w 1 0*η=2/3 ∧ along w 0 1*η=1/3 := by
  unfold along
  grind

def delivers (A B C p x y : R) :=
  ∀ t : R, cell A B C 1 t=p*(1+t*x)/2 ∧ cell A B C (-1) t=(1-p)*(1+t*y)/2

theorem targetDeliveries :
    delivers (2/3:R) (2/3) (2/3) (5/6) (4/5) 0 ∧
    delivers (2/3:R) (1/3) (2/3) (5/6) (3/5) (-1) ∧
    delivers (1/3:R) (2/3) (2/3) (2/3) 1 0 ∧
    delivers (1/3:R) (1/3) (-1/3) (2/3) 0 1 := by
  unfold delivers cell
  refine ⟨?_,?_,?_,?_⟩ <;> intro t <;> grind

def cone (t z x : R) := 0 ≤ t ∧ z*z+x*x ≤ t*t
def outMass (η g t z : R) := (t+g*η*z)/2
def outPath (η g t z : R) := (z+g*η*t)/2
def outReturn (d x : R) := d*x/2

theorem invariant (a : η*η+d*d=1) (b : g=1 ∨ g= -1) (t z x : R) :
    4*(outMass η g t z*outMass η g t z-outPath η g t z*outPath η g t z-
      outReturn d x*outReturn d x) = d*d*(t*t-z*z-x*x) := by
  have i := congrArg (fun r => r*t*t) a
  have j := congrArg (fun r => r*z*z) a
  unfold outMass outPath outReturn
  rcases b with h|h <;> rw [h] <;> grind

theorem massPositive (a : η*η+d*d=1) (b : g=1 ∨ g= -1) (h : cone t z x) :
    0 ≤ outMass η g t z := by
  have m := square x
  have v := square (d*z)
  have j := congrArg (fun r => r*z*z) a
  unfold cone at h
  have i : 0 ≤ t+g*η*z := by
    by_cases p : 0 ≤ t+g*η*z
    · exact p
    have s := mul_pos (show 0 < -g*η*z-t by grind) (show 0 < -g*η*z+t by grind)
    rcases b with u|u <;> rw [u] at s <;> grind
  unfold outMass
  grind

theorem retained (a : η*η+d*d=1) (b : g=1 ∨ g= -1) (h : cone t z x) :
    cone (outMass η g t z) (outPath η g t z) (outReturn d x) := by
  have m := invariant a b t z x
  have q := mul_nonneg (square d) (show 0 ≤ t*t-z*z-x*x by unfold cone at h; grind)
  exact ⟨massPositive a b h,by grind⟩

def toggle (k : R) := k=0 ∨ k=1

theorem discard (p : toggle k) (q : toggle c) (h : cone t z x) :
    cone t (k*z) (c*x) := by
  have i := square z
  have j := square x
  unfold cone at *
  rcases p with a|a <;> rcases q with b|b <;> rw [a,b] <;> grind

theorem finiteCell (a : disk u v) (h : cone t z x) : 0 ≤ (t+u*z+v*x)/2 := by
  have i := square (t*u+z)
  have j := square (t*v+x)
  have n := mul_le_mul_of_nonneg_left a (square t)
  unfold cone at h
  by_cases p : 0 < t
  · have w : 0 ≤ t+u*z+v*x := (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp (by grind)
    grind
  have r : t=0 := by grind
  have k := square z
  have l := square x
  rw [r] at h
  have b : z*z=0 := by grind
  have c : x*x=0 := by grind
  have q : z=0 := by grind
  have m : x=0 := by grind
  rw [r,q,m]
  grind

/-- A single center-pair branch, with independent retention toggles
    k for the path output and c for the transverse output. -/
def exampleBranch (η d g k c : R) :=
  block (1/2) (k*g*η/2) 0 (g*η/2) 0 (k/2) 0 0 (c*d/2)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem asOutput (η d g k c x y u v : R) :
    exampleBranch η d g k c x y u v =
    (outMass η g 1 u+x*(k*outPath η g 1 u)+y*(c*outReturn d v))/4 := by
  unfold exampleBranch block outMass outPath outReturn
  grind

theorem pairPositive (a : η*η+d*d=1) (b : g=1 ∨ g= -1)
    (p : toggle k) (q : toggle c) (l : disk x y) (m : disk u v) :
    0 ≤ exampleBranch η d g k c x y u v := by
  have i := retained a b (show cone 1 u v by unfold cone disk at *; grind)
  have j := finiteCell l (discard p q i)
  rw [asOutput]
  grind

theorem exampleFeedback (η d k c x y u v : R) :
    twirl (exampleBranch η d 1 k c) 1 x y u v+
    twirl (exampleBranch η d (-1) k c) (-1) x y u v =
      reduced 1 (k*η) η k (c*d) x y u v := by
  unfold exampleBranch twirl block reduced
  grind

theorem measurements (η d k c : R) :
    ((outMass η 1 1 1-outMass η (-1) 1 1)-
      (outMass η 1 1 (-1)-outMass η (-1) 1 (-1)))/2=η ∧
    k*((outPath η 1 1 1+outPath η (-1) 1 1)-
      (outPath η 1 1 (-1)+outPath η (-1) 1 (-1)))/2=k ∧
    c*((outReturn d 1+outReturn d 1)-(outReturn d (-1)+outReturn d (-1)))/2=c*d ∧
    k*((outPath η 1 1 1-outPath η (-1) 1 1)+
      (outPath η 1 1 (-1)-outPath η (-1) 1 (-1)))/2=k*η := by
  unfold outMass outPath outReturn
  grind

/-- For measured signs g,s,t consider the four cells of (g*s,s*t).
    Their means are η,k and their product has mean ℓ. -/
def calibration (η k ℓ : R) :=
  ∃ a b c d : R, 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ 0 ≤ d ∧ a+b+c+d=1 ∧
    a+b-c-d=η ∧ a-b+c-d=k ∧ a-b-c+d=ℓ

def band (r z : R) := -r ≤ z ∧ z ≤ r

theorem calibrationBound (h : calibration η k ℓ) :
    band (1-k) (ℓ-η) ∧ band (1+k) (ℓ+η) := by
  obtain ⟨a,b,c,d,j⟩ := h
  unfold band
  grind

theorem calibrationCells (p : band (1-k) (ℓ-η)) (q : band (1+k) (ℓ+η)) :
    calibration η k ℓ := by
  unfold band at p q
  refine ⟨(1+η+k+ℓ)/4,(1+η-k-ℓ)/4,(1-η+k-ℓ)/4,(1-η-k+ℓ)/4,?_⟩
  grind

theorem exactRetention (h : calibration η 1 ℓ) : ℓ=η := by
  have i := (calibrationBound h).1
  unfold band at i
  exact le_antisymm (by grind) (by grind)

/-- Four measured correlation errors, with ρ in TV units. -/
def closeWiring (w k c a b x y ρ : R) :=
  band (2*ρ) (a-corr w k c (3/5) (4/5) 1 0) ∧
  band (2*ρ) (b-corr w k c (3/5) (4/5) 0 1) ∧
  band (2*ρ) (x-corr w k c (4/5) (-3/5) 1 0) ∧
  band (2*ρ) (y-corr w k c (4/5) (-3/5) 0 1)

theorem scoreGuard {ρ : R} (unit : 5*w*w=1) (r : k ≤ 1) (j : band u (c-2/3))
    (i : closeWiring w k c a b x y ρ) :
    band (7*((1-k)+u)/5+8*ρ) (a+b+x-y-7/3) := by
  have n := wiring unit k c
  unfold wire at n
  unfold closeWiring band at *
  grind

theorem robustGap {ρ : R} (unit : 5*w*w=1) (r : k ≤ 1) (j : band u (c-2/3))
    (i : closeWiring w k c a b x y ρ) (h : 7*((1-k)+u)/5+8*ρ < 1/3) :
    2 < a+b+x-y := by
  have q := (scoreGuard unit r j i).1
  grind

/-- With the path retained and both means fixed, the maximal absolute
    correlation change is 4/5 of the transverse contrast change. -/
theorem transverseError (unit : 5*w*w=1) (c : R) :
    corr w 1 c (3/5) (4/5) 1 0-2/3= -(c-2/3)/5 ∧
    corr w 1 c (3/5) (4/5) 0 1-2/3= 2*(c-2/3)/5 ∧
    corr w 1 c (4/5) (-3/5) 1 0-2/3= 2*(c-2/3)/5 ∧
    corr w 1 c (4/5) (-3/5) 0 1+1/3= -4*(c-2/3)/5 := by
  have i := congrArg (fun z => z*c) unit
  unfold corr along across
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem fixedMeans (A B c d s t : R) :
    cell A B c s t-cell A B d s t=s*t*(c-d)/4 := by
  unfold cell
  grind

#check disk
#print axioms disk
#check polar
#print axioms polar
#check symmetric
#print axioms symmetric
#check included
#print axioms included
#check event
#print axioms event
#check positiveOn
#print axioms positiveOn
#check separated
#print axioms separated
#check projections
#print axioms projections
#check square
#print axioms square
#check support
#print axioms support
#check radial
#print axioms radial
#check fromSupport
#print axioms fromSupport
#check requirePolar
#print axioms requirePolar
#check positiveRow
#print axioms positiveRow
#check nullRow
#print axioms nullRow
#check pathBound
#print axioms pathBound
#check pathNeeds
#print axioms pathNeeds
#check conditionalBound
#print axioms conditionalBound
#check conditionalSupports
#print axioms conditionalSupports
#check jointShape
#print axioms jointShape
#check matched
#print axioms matched
#check moments
#print axioms moments
#check recoverMoments
#print axioms recoverMoments
#check recoverCells
#print axioms recoverCells
#check transfer
#print axioms transfer
#check sharedSigns
#print axioms sharedSigns
#check block
#print axioms block
#check twirl
#print axioms twirl
#check reduced
#print axioms reduced
#check feedback
#print axioms feedback
#check addBranches
#print axioms addBranches
#check along
#print axioms along
#check across
#print axioms across
#check corr
#print axioms corr
#check cell
#print axioms cell
#check transmitted
#print axioms transmitted
#check wire
#print axioms wire
#check wiring
#print axioms wiring
#check threshold
#print axioms threshold
#check controls
#print axioms controls
#check targetCorr
#print axioms targetCorr
#check targetMeans
#print axioms targetMeans
#check delivers
#print axioms delivers
#check targetDeliveries
#print axioms targetDeliveries
#check cone
#print axioms cone
#check outMass
#print axioms outMass
#check outPath
#print axioms outPath
#check outReturn
#print axioms outReturn
#check invariant
#print axioms invariant
#check massPositive
#print axioms massPositive
#check retained
#print axioms retained
#check toggle
#print axioms toggle
#check discard
#print axioms discard
#check finiteCell
#print axioms finiteCell
#check exampleBranch
#print axioms exampleBranch
#check asOutput
#print axioms asOutput
#check pairPositive
#print axioms pairPositive
#check exampleFeedback
#print axioms exampleFeedback
#check measurements
#print axioms measurements
#check calibration
#print axioms calibration
#check band
#print axioms band
#check calibrationBound
#print axioms calibrationBound
#check calibrationCells
#print axioms calibrationCells
#check exactRetention
#print axioms exactRetention
#check closeWiring
#print axioms closeWiring
#check scoreGuard
#print axioms scoreGuard
#check robustGap
#print axioms robustGap
#check transverseError
#print axioms transverseError
#check fixedMeans
#print axioms fixedMeans

end AffineService
