import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A row is one underlying state. The four masses x,y,u,v refer to
   the named preparations L+,L-,R+,R-. Guess L at rates a,b,c,d
   given respectively ++, +−, −+, −− names in fixed L,R order. -/
namespace NamedCandidates

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b c d e f g h i j r s t u v x y z : R}
  {P : (R × R × R × R) × (R × R × R × R)}
  {L : List ((R × R × R × R) × (R × R × R × R))}

def total {X : Type} (g : X → R) : List X → R
  | [] => 0
  | a::l => g a+total g l

def prob (x : R) := 0 ≤ x ∧ x ≤ 1
def allowed (P : (R × R × R × R) × (R × R × R × R)) :=
  0 ≤ P.1.1 ∧ 0 ≤ P.1.2.1 ∧ 0 ≤ P.1.2.2.1 ∧ 0 ≤ P.1.2.2.2 ∧
  prob P.2.1 ∧ prob P.2.2.1 ∧ prob P.2.2.2.1 ∧ prob P.2.2.2.2

def valid (L : List ((R × R × R × R) × (R × R × R × R))) :=
  (∀ P ∈ L, allowed P) ∧
  total (fun P => P.1.1) L=1 ∧ total (fun P => P.1.2.1) L=1 ∧
  total (fun P => P.1.2.2.1) L=1 ∧ total (fun P => P.1.2.2.2) L=1

def left (P : (R × R × R × R) × (R × R × R × R)) := (P.1.1+P.1.2.1)/2
def right (P : (R × R × R × R) × (R × R × R × R)) :=
  (16*P.1.2.2.1+9*P.1.2.2.2)/25
def equal (L : List ((R × R × R × R) × (R × R × R × R))) :=
  ∀ P ∈ L, left P=right P

def loss (x u a : R) := x*(1-a)+u*a
def pp (P : (R × R × R × R) × (R × R × R × R)) :=
  loss P.1.1 P.1.2.2.1 P.2.1
def pm (P : (R × R × R × R) × (R × R × R × R)) :=
  loss P.1.1 P.1.2.2.2 P.2.2.1
def mp (P : (R × R × R × R) × (R × R × R × R)) :=
  loss P.1.2.1 P.1.2.2.1 P.2.2.2.1
def mm (P : (R × R × R × R) × (R × R × R × R)) :=
  loss P.1.2.1 P.1.2.2.2 P.2.2.2.2

def scores (L : List ((R × R × R × R) × (R × R × R × R))) :=
  (1-total pp L/2,1-total pm L/2,1-total mp L/2,1-total mm L/2)
def pooled (L : List ((R × R × R × R) × (R × R × R × R))) :=
  8*(scores L).1/25 + 9*(scores L).2.1/50 +
  8*(scores L).2.2.1/25 + 9*(scores L).2.2.2/50
def targets (L : List ((R × R × R × R) × (R × R × R × R))) :=
  4/5 ≤ (scores L).1 ∧ 9/10 ≤ (scores L).2.1 ∧
  4/5 ≤ (scores L).2.2.1 ∧ 9/10 ≤ (scores L).2.2.2

variable [DecidableLE R]
def meet (x y : R) := if x ≤ y then x else y
def common (P : (R × R × R × R) × (R × R × R × R)) := meet (left P) (right P)
def separation (L : List ((R × R × R × R) × (R × R × R × R))) := 1-total common L

theorem bayes (k : prob a) : meet x u ≤ loss x u a := by
  unfold meet loss
  split
  · have m := mul_nonneg (show 0 ≤ u-x by grind) k.1
    grind
  · have m := mul_nonneg (show 0 ≤ x-u by grind) (show 0 ≤ 1-a by unfold prob at k; grind)
    grind

theorem couple (j : 0 ≤ x) (k : 0 ≤ y) (n : 0 ≤ u) (p : prob a) (q : prob b) :
    meet (x+y) u ≤ loss x u a + loss y u b := by
  have i := bayes (x:=x) (u:=u) p
  have l := bayes (x:=y) (u:=u) q
  unfold meet at *
  split <;> split at i <;> split at l <;> grind

/-- The first bound scores the four questions separately. The second
    charges a correction only on R-, yielding the sharp pooled bound. -/
theorem compare (k : 0 ≤ x) (n : 0 ≤ u) (m : 0 ≤ v)
    (p : meet x u ≤ a) (q : meet x v ≤ b)
    (h : z ≤ x/2) (l : z ≤ (16*u+9*v)/25) :
    z ≤ 16*a/25+b/2 ∧ z/2 ≤ 8*a/25+9*b/50+63*v/1250 ∧
    9*z/25 ≤ 8*a/25+9*b/50 := by
  unfold meet at p q
  split at p <;> split at q <;> grind

theorem localBounds (i : allowed P) :
    common P ≤ 16*(pp P+mp P)/25+(pm P+mm P)/2 ∧
    common P/2 ≤ 8*(pp P+mp P)/25+9*(pm P+mm P)/50+63*P.1.2.2.2/1250 ∧
    9*common P/25 ≤ 8*(pp P+mp P)/25+9*(pm P+mm P)/50 := by
  obtain ⟨x,y,u,v,a,b,c,d⟩ := i
  exact compare (by grind) u v (couple x y u a c) (couple x y v b d)
    (by unfold common left meet; split <;> grind)
    (by unfold common right meet; split <;> grind)

theorem globalBounds (i : ∀ P ∈ L, allowed P) :
    total common L ≤ 16*(total pp L+total mp L)/25+(total pm L+total mm L)/2 ∧
    total common L/2 ≤ 8*(total pp L+total mp L)/25+9*(total pm L+total mm L)/50+
      63*total (fun P => P.1.2.2.2) L/1250 ∧
    9*total common L/25 ≤ 8*(total pp L+total mp L)/25+9*(total pm L+total mm L)/50 := by
  induction L with
  | nil => simp only [total]; grind
  | cons a tail ih =>
    have m := localBounds (i a (by simp))
    have t := ih (by intro b h; exact i b (by simp [h]))
    simp only [total]
    grind

theorem separateScores (i : valid L) :
    1-separation L ≤ 32*((1-(scores L).1)+(1-(scores L).2.2.1))/25+
      (1-(scores L).2.1)+(1-(scores L).2.2.2) := by
  have p := (globalBounds i.1).1
  simp only [separation,scores]
  grind

theorem fourBound (i : valid L) (j : targets L) : 36/125 ≤ separation L := by
  have k := separateScores i
  unfold targets at j
  grind

theorem twoSlopes (i : valid L) :
    pooled L ≤ 969/1250+separation L/4 ∧ pooled L ≤ 41/50+9*separation L/50 := by
  have p := (globalBounds i.1).2
  rw [i.2.2.2.2] at p
  simp only [pooled,scores,separation]
  grind

theorem zeroRows (k : equal L) :
    total common L=(total (fun P => P.1.1) L+total (fun P => P.1.2.1) L)/2 := by
  induction L with
  | nil => simp only [total]; grind
  | cons a tail ih =>
    have t := ih (by intro b h; exact k b (by simp [h]))
    have m : common a=left a := by
      have u := k a (by simp)
      unfold common meet
      split <;> grind
    simp only [total,m,left,t]
    grind

theorem equalCap (i : valid L) (k : equal L) :
    separation L=0 ∧ pooled L ≤ 969/1250 := by
  have p := (twoSlopes i).1
  have m := zeroRows k
  rw [i.2.1,i.2.2.1] at m
  unfold separation at *
  grind

theorem pooledCost (i : valid L) (p : 209/250 ≤ pooled L) :
    152/625 ≤ separation L := by
  have h := (twoSlopes i).1
  grind

/-- Six states suffice for both constructions. Zero-weight rows are allowed. -/
def build (r s t : R) : List ((R × R × R × R) × (R × R × R × R)) :=
  [((r,0,s,0),(1,1,0,0)),((0,r,s,0),(0,0,1,1)),
   ((t,0,0,1/2),(1,0,0,0)),((0,t,0,1/2),(0,0,1,0)),
   ((1-r-t,1-r-t,0,0),(1,1,1,1)),((0,0,1-2*s,0),(0,0,0,0))]

def region (r s t : R) :=
  0 ≤ r ∧ 0 ≤ s ∧ 0 ≤ t ∧ r+t ≤ 1 ∧ 2*s ≤ 1 ∧ 25*r ≤ 32*s ∧ t ≤ 9/25

omit [DecidableLE R] in
theorem buildValid (j : region r s t) : valid (build r s t) := by
  unfold region at j
  constructor
  · simp only [build,List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true]
    refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> simp only [allowed,prob] <;> grind
  · simp only [build,total]; grind

omit [DecidableLE R] in
theorem buildScores (r s t : R) :
    scores (build r s t)=(1-s/2,1-t/2,1-s/2,1-t/2) ∧
    pooled (build r s t)=1-8*s/25-9*t/50 := by
  simp only [pooled,scores,build,total,pp,pm,mp,mm,loss,Prod.mk.injEq]
  grind

theorem buildDistance (j : region r s t) : separation (build r s t)=1-r-t := by
  unfold region at j
  have a : meet ((r+0)/2) ((16*s+9*0)/25)=r/2 := by unfold meet; split <;> grind
  have b : meet ((0+r)/2) ((16*s+9*0)/25)=r/2 := by unfold meet; split <;> grind
  have c : meet ((t+0)/2) ((16*0+9*(1/2))/25)=t/2 := by unfold meet; split <;> grind
  have d : meet ((0+t)/2) ((16*0+9*(1/2))/25)=t/2 := by unfold meet; split <;> grind
  simp only [separation,total,common,left,right,build,a,b,c,d]
  unfold meet
  split <;> split <;> exact le_antisymm (by grind) (by grind)

theorem fourAttain :
    ∃ L, valid L ∧ targets L ∧ scores L=((4/5:R),9/10,4/5,9/10) ∧
    pooled L=209/250 ∧ separation L=36/125 := by
  have i : region (64/125:R) (2/5) (1/5) := by unfold region; grind
  have k := buildScores (64/125:R) (2/5) (1/5)
  refine ⟨_,buildValid i,?_,?_,?_,?_⟩
  · unfold targets
    rw [k.1]
    grind
  · rw [k.1]
    simp only [Prod.mk.injEq]
    grind
  · rw [k.2]; grind
  · rw [buildDistance i]; grind

omit [DecidableLE R] in
theorem equalAttain :
    ∃ L, valid L ∧ equal L ∧ pooled L=(969/1250:R) := by
  have i : region (16/25:R) (1/2) (9/25) := by unfold region; grind
  refine ⟨_,buildValid i,?_,?_⟩
  · simp [equal,build,left,right]
    grind
  · rw [(buildScores _ _ _).2]; grind

def attainable (d e : R) := ∃ L, valid L ∧ separation L=d ∧ e ≤ pooled L

theorem reachLow (k : 0 ≤ d) (j : d ≤ 16/25) (p : e ≤ 969/1250+d/4) :
    attainable d e := by
  have i : region (16/25-d) (25*(16/25-d)/32) (9/25) := by unfold region; grind
  refine ⟨_,buildValid i,?_,?_⟩
  · rw [buildDistance i]; grind
  · rw [(buildScores _ _ _).2]; grind

theorem reachHigh (k : 16/25 ≤ d) (j : d ≤ 1) (p : e ≤ 41/50+9*d/50) :
    attainable d e := by
  have i : region 0 0 (1-d) := by unfold region; grind
  refine ⟨_,buildValid i,?_,?_⟩
  · rw [buildDistance i]; grind
  · rw [(buildScores _ _ _).2]; grind

theorem envelope (k : prob d) :
    attainable d e ↔ e ≤ 969/1250+d/4 ∧ e ≤ 41/50+9*d/50 := by
  constructor
  · rintro ⟨L,i,j,n⟩
    have p := twoSlopes i
    rw [j] at p
    grind
  · rintro ⟨p,q⟩
    by_cases m : d ≤ 16/25
    · exact reachLow k.1 m p
    · exact reachHigh (by grind) k.2 q

theorem pooledThreshold (j : prob d) : attainable d (209/250) ↔ 152/625 ≤ d := by
  rw [envelope j]
  grind

/- Independent product preparations. The omitted response probability
   explicitly charges the shared region, even if no-clicks are allowed. -/
def readout (a : R × R × R × R) :=
  0 ≤ a.1 ∧ 0 ≤ a.2.1 ∧ 0 ≤ a.2.2.1 ∧ 0 ≤ a.2.2.2 ∧
  a.1+a.2.1+a.2.2.1+a.2.2.2 ≤ 1

def excluded (p q u v : R) (a : R × R × R × R) :=
  p*a.1+q*a.2.1+u*a.2.2.1+v*a.2.2.2
def lost (a : R × R × R × R) := 1-a.1-a.2.1-a.2.2.1-a.2.2.2

omit [DecidableLE R] in
theorem commonMass {A : R × R × R × R}
    (k : readout A) (p : z ≤ x) (q : z ≤ y) (i : z ≤ u) (j : z ≤ v) :
    z ≤ excluded x y u v A+z*lost A := by
  have h := mul_le_mul_of_nonneg_right p k.1
  have m := mul_le_mul_of_nonneg_right q k.2.1
  have n := mul_le_mul_of_nonneg_right i k.2.2.1
  have r := mul_le_mul_of_nonneg_right j k.2.2.2.1
  unfold excluded lost
  grind

def burden (u v : R × R) (a : R × R × R × R) :=
  excluded (u.1*v.1) (u.1*v.2) (u.2*v.1) (u.2*v.2) a+
  meet u.1 u.2*meet v.1 v.2*lost a

theorem onePair {A : R × R × R × R} {p q : R × R}
    (h : 0 ≤ p.1 ∧ 0 ≤ p.2) (m : 0 ≤ q.1 ∧ 0 ≤ q.2) (i : readout A) :
    meet p.1 p.2*meet q.1 q.2 ≤ burden p q A := by
  have k : 0 ≤ meet p.1 p.2 := by unfold meet; split <;> grind
  have f : ∀ x y : R, meet p.1 p.2 ≤ x → 0 ≤ y → meet q.1 q.2 ≤ y →
      meet p.1 p.2*meet q.1 q.2 ≤ x*y := by
    intro x y n o l
    exact le_trans (mul_le_mul_of_nonneg_left l k) (mul_le_mul_of_nonneg_right n o)
  unfold burden
  apply commonMass i
  · exact f _ _ (by unfold meet; split <;> grind) m.1 (by unfold meet; split <;> grind)
  · exact f _ _ (by unfold meet; split <;> grind) m.2 (by unfold meet; split <;> grind)
  · exact f _ _ (by unfold meet; split <;> grind) m.1 (by unfold meet; split <;> grind)
  · exact f _ _ (by unfold meet; split <;> grind) m.2 (by unfold meet; split <;> grind)

def weight (p : R × R) := meet p.1 p.2

theorem independent {X Y : Type} (S : List X) (T : List Y)
    (p : X → R × R) (q : Y → R × R) (A : X → Y → R × R × R × R)
    (h : ∀ i, 0 ≤ (p i).1 ∧ 0 ≤ (p i).2)
    (k : ∀ j, 0 ≤ (q j).1 ∧ 0 ≤ (q j).2)
    (m : ∀ i j, readout (A i j)) :
    total (fun i => weight (p i)) S*total (fun j => weight (q j)) T ≤
      total (fun i => total (fun j => burden (p i) (q j) (A i j)) T) S := by
  have row : ∀ i, weight (p i)*total (fun j => weight (q j)) T ≤
      total (fun j => burden (p i) (q j) (A i j)) T := by
    intro i
    induction T with
    | nil => simp only [total]; grind
    | cons j tail ih =>
      have w := onePair (h i) (k j) (m i j)
      simp only [total,weight] at ih ⊢
      grind
  induction S with
  | nil => simp only [total]; grind
  | cons i tail ih =>
    have w := row i
    simp only [total]
    grind

theorem exclusion {X : Type} (S : List X) (p : X → R × R)
    (A : X → X → R × R × R × R)
    (h : ∀ i, 0 ≤ (p i).1 ∧ 0 ≤ (p i).2)
    (m : ∀ i j, readout (A i j)) (z : 0 < total (fun i => weight (p i)) S) :
    0 < total (fun i => total (fun j => burden (p i) (p j) (A i j)) S) S :=
  lt_of_lt_of_le (mul_pos z z) (independent S S p p A h h m)

/- Given the directional reduction for a measurement made before names,
   x,z are the absolute transverse and axial components. -/
def larger (x y : R) := if x ≤ y then y else x
def coefficient (x z : R) :=
  16*larger (24*x/25) (18*z/25)/25 + 9*larger (24*x/25) (32*z/25)/25

omit [DecidableLE R] in
theorem unitUpper (h : x*x ≤ 1) : x ≤ 1 := by
  by_cases j : x ≤ 1
  · exact j
  have k := mul_pos (show 0 < x-1 by grind) (show 0 < x+1 by grind)
  grind

omit [DecidableLE R] in
theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem directional (h : x*x+z*z ≤ 1) : coefficient x z ≤ 24/25 := by
  have a := square x
  have b := square z
  have c := square (3*x-4*z)
  have u := unitUpper (x:=x) (by grind)
  have v := unitUpper (x:=z) (by grind)
  have w := unitUpper (x:=(4*x+3*z)/5) (by grind)
  unfold coefficient larger
  split <;> split <;> grind

def contribution (a : R × R × R) := a.1*coefficient a.2.1 a.2.2
def reduced (S : List (R × R × R)) := 1/2+total contribution S/4

theorem earlySum {S : List (R × R × R)}
    (n : ∀ a ∈ S, 0 ≤ a.1 ∧ a.2.1*a.2.1+a.2.2*a.2.2 ≤ 1) :
    total contribution S ≤ 24*total Prod.fst S/25 := by
  induction S with
  | nil => simp only [total]; grind
  | cons a tail ih =>
    have p := n a (by simp)
    have t := ih (by intro b h; exact n b (by simp [h]))
    have u := mul_le_mul_of_nonneg_left (directional p.2) p.1
    rw [total,total]
    unfold contribution at *
    grind

theorem beforeNames {S : List (R × R × R)}
    (n : ∀ a ∈ S, 0 ≤ a.1 ∧ a.2.1*a.2.1+a.2.2*a.2.2 ≤ 1)
    (k : total Prod.fst S=1) : reduced S ≤ 37/50 := by
  have m := earlySum n
  rw [k] at m
  unfold reduced
  grind

theorem axes :
    reduced [((1/2:R),1,0),(1/2,1,0)]=37/50 ∧
    reduced [((1/2:R),0,1),(1/2,0,1)]=913/1250 := by
  simp only [reduced,total,contribution,coefficient,larger]
  grind

#check total
#print axioms total
#check prob
#print axioms prob
#check allowed
#print axioms allowed
#check valid
#print axioms valid
#check left
#print axioms left
#check right
#print axioms right
#check equal
#print axioms equal
#check loss
#print axioms loss
#check pp
#print axioms pp
#check pm
#print axioms pm
#check mp
#print axioms mp
#check mm
#print axioms mm
#check scores
#print axioms scores
#check pooled
#print axioms pooled
#check targets
#print axioms targets
#check meet
#print axioms meet
#check common
#print axioms common
#check separation
#print axioms separation
#check bayes
#print axioms bayes
#check couple
#print axioms couple
#check compare
#print axioms compare
#check localBounds
#print axioms localBounds
#check globalBounds
#print axioms globalBounds
#check separateScores
#print axioms separateScores
#check fourBound
#print axioms fourBound
#check twoSlopes
#print axioms twoSlopes
#check zeroRows
#print axioms zeroRows
#check equalCap
#print axioms equalCap
#check pooledCost
#print axioms pooledCost
#check build
#print axioms build
#check region
#print axioms region
#check buildValid
#print axioms buildValid
#check buildScores
#print axioms buildScores
#check buildDistance
#print axioms buildDistance
#check fourAttain
#print axioms fourAttain
#check equalAttain
#print axioms equalAttain
#check attainable
#print axioms attainable
#check reachLow
#print axioms reachLow
#check reachHigh
#print axioms reachHigh
#check envelope
#print axioms envelope
#check pooledThreshold
#print axioms pooledThreshold
#check readout
#print axioms readout
#check excluded
#print axioms excluded
#check lost
#print axioms lost
#check commonMass
#print axioms commonMass
#check burden
#print axioms burden
#check onePair
#print axioms onePair
#check weight
#print axioms weight
#check independent
#print axioms independent
#check exclusion
#print axioms exclusion
#check larger
#print axioms larger
#check coefficient
#print axioms coefficient
#check unitUpper
#print axioms unitUpper
#check square
#print axioms square
#check directional
#print axioms directional
#check contribution
#print axioms contribution
#check reduced
#print axioms reduced
#check earlySum
#print axioms earlySum
#check beforeNames
#print axioms beforeNames
#check axes
#print axioms axes

end NamedCandidates
