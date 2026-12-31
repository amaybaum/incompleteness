import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A table (x,y,z) records the two plus marginals and the ++ cell.
   The four loads can use unrelated couplings. -/
namespace RotatedPair

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {e f g h k l s t d x y : R} {A B N M P Q : R × R × R}

def pp (P : R × R × R) := P.2.2
def pm (P : R × R × R) := P.1 - pp P
def mp (P : R × R × R) := P.2.1 - pp P
def mm (P : R × R × R) := 1 - P.1 - P.2.1 + pp P
def agree (P : R × R × R) := pp P + mm P

def law (P : R × R × R) :=
  0 ≤ pp P ∧ 0 ≤ pm P ∧ 0 ≤ mp P ∧ 0 ≤ mm P

def fitted (e f x y : R) (P : R × R × R) :=
  law P ∧ x-e ≤ P.1 ∧ P.1 ≤ x+e ∧ y-f ≤ P.2.1 ∧ P.2.1 ≤ y+f

def calibrated (e f : R) (A B N M : R × R × R) :=
  fitted e f 1 (16/25) A ∧ fitted e f (16/25) 1 B ∧
  fitted e f (9/10) (9/10) N ∧ fitted e f (1/10) (1/10) M

def mix (s : R) (P Q : R × R × R) :=
  (s*P.1+(1-s)*Q.1, s*P.2.1+(1-s)*Q.2.1, s*pp P+(1-s)*pp Q)
def mirror (A B : R × R × R) := mix (1/2) A B
def poles (N M : R × R × R) := mix (9/10) N M

def prob (x : R) := 0 ≤ x ∧ x ≤ 1

def score (P : R × R × R) (a b c d : R) :=
  a*pp P+b*pm P+c*mp P+d*mm P

/-- Every randomized test has signed advantage at most d.
    For normalized laws, complementing the test gives the reverse. -/
def tvLE (P Q : R × R × R) (d : R) :=
  ∀ a b c t, prob a → prob b → prob c → prob t →
    score Q a b c t-score P a b c t ≤ d

def feasible (e f d : R) :=
  ∃ A B N M, calibrated e f A B N M ∧ tvLE (mirror A B) (poles N M) d

def limits (e f d : R) :=
  0 ≤ d ∧ 2/25-7*(e+f)/5 ≤ d ∧ 2/25-3*(e+f)/5 ≤ d ∧ 4/25-2*(e+f) ≤ d

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem normalization (P : R × R × R) : pp P+pm P+mp P+mm P=1 := by
  unfold pm mp mm
  grind

theorem probZero : prob (0:R) := by unfold prob; grind
theorem probOne : prob (1:R) := by unfold prob; grind

theorem events (q : tvLE P Q d) :
    0 ≤ d ∧ pp Q-pp P ≤ d ∧ mm Q-mm P ≤ d ∧ agree Q-agree P ≤ d := by
  have a := q 0 0 0 0 probZero probZero probZero probZero
  have b := q 1 0 0 0 probOne probZero probZero probZero
  have c := q 0 0 0 1 probZero probZero probZero probOne
  have t := q 1 0 0 1 probOne probZero probZero probOne
  unfold score at *
  unfold agree
  grind

theorem reverse (q : tvLE P Q d) : tvLE Q P d := by
  intro a b c t i j k u
  have comp : ∀ z : R, prob z → prob (1-z) := by unfold prob; grind
  have h := q _ _ _ _ (comp _ i) (comp _ j) (comp _ k) (comp _ u)
  have v := normalization P
  have w := normalization Q
  unfold score at *
  grind

theorem midpointCost {U : R × R × R} (a : tvLE U P d) (b : tvLE U Q d) :
    tvLE P Q (2*d) := by
  intro w x y z i j k l
  have h := reverse a w x y z i j k l
  have m := b w x y z i j k l
  grind

theorem diagonalTest (a : pp P ≤ pp Q) (b : mm P ≤ mm Q)
    (c : pm Q ≤ pm P) (t : mp Q ≤ mp P) (i : agree Q-agree P ≤ d) :
    tvLE P Q d := by
  intro u v w z j k l m
  have h₁ := mul_nonneg (show 0 ≤ 1-u by unfold prob at j; grind) (show 0 ≤ pp Q-pp P by grind)
  have h₂ := mul_nonneg (show 0 ≤ 1-z by unfold prob at m; grind) (show 0 ≤ mm Q-mm P by grind)
  have h₃ := mul_le_mul_of_nonneg_left c k.1
  have h₄ := mul_le_mul_of_nonneg_left t l.1
  unfold agree at i
  unfold score
  grind

theorem ceilings (i : fitted e f 1 (16/25) A) (j : fitted e f (16/25) 1 B) :
    pp (mirror A B) ≤ 16/25+(e+f)/2 ∧ mm (mirror A B) ≤ (e+f)/2 := by
  simp only [fitted,law,mirror,mix,pm,mp,mm,pp] at *
  grind

theorem floors (i : fitted e f (9/10) (9/10) N) (j : fitted e f (1/10) (1/10) M) :
    18/25-9*(e+f)/10 ≤ pp (poles N M) ∧ 2/25-(e+f)/10 ≤ mm (poles N M) := by
  simp only [fitted,law,poles,mix,pm,mp,mm,pp] at *
  grind

theorem gaps (i : calibrated e f A B N M) :
    2/25-7*(e+f)/5 ≤ pp (poles N M)-pp (mirror A B) ∧
    2/25-3*(e+f)/5 ≤ mm (poles N M)-mm (mirror A B) ∧
    4/25-2*(e+f) ≤ agree (poles N M)-agree (mirror A B) := by
  obtain ⟨a,b,c,t⟩ := i
  have x := ceilings a b
  have y := floors c t
  unfold agree
  grind

theorem necessary (h : feasible e f d) : limits e f d := by
  obtain ⟨a,b,n,m,i,j⟩ := h
  have x := gaps i
  have y := events j
  unfold limits
  grind

theorem ideal (i : calibrated 0 0 A B N M) :
    mirror A B=(41/50,41/50,16/25) ∧
    (poles N M).1=41/50 ∧ (poles N M).2.1=41/50 ∧
    18/25 ≤ pp (poles N M) ∧ 2/25 ≤ mm (poles N M) := by
  obtain ⟨a,b,c,t⟩ := i
  have h := floors c t
  refine ⟨?_,?_,?_,by grind,by grind⟩
  · clear h c t
    simp only [fitted,law,mirror,mix,pm,mp,mm,pp] at *
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> exact le_antisymm (by grind) (by grind)
  · clear h a b
    simp only [fitted,poles,mix] at *
    exact le_antisymm (by grind) (by grind)
  · clear h a b
    simp only [fitted,poles,mix] at *
    exact le_antisymm (by grind) (by grind)

theorem decision (i : calibrated e f A B N M) :
    29/50-(e+f) ≤ (1-agree (mirror A B)+agree (poles N M))/2 := by
  have h := (gaps i).2.2
  grind

theorem coincidenceCost (i : calibrated e f A B N M)
    (v : mirror A B=poles N M) : 2/15 ≤ e+f := by
  have h := (gaps i).2.1
  rw [v] at h
  grind

theorem reproduction {U : R × R × R} (i : calibrated e f A B N M)
    (x : tvLE U (mirror A B) d) (y : tvLE U (poles N M) d) : limits e f (2*d) :=
  necessary ⟨A,B,N,M,i,midpointCost x y⟩

/-- Allocate t units between capacities e and f. -/
theorem allocate (i : 0 ≤ e) (j : 0 ≤ f) (m : 0 ≤ t) (n : t ≤ e+f) :
    ∃ k l, 0 ≤ k ∧ k ≤ e ∧ 0 ≤ l ∧ l ≤ f ∧ k+l=t := by
  by_cases z : t ≤ e
  · exact ⟨t,0,by grind⟩
  · exact ⟨e,t-e,by grind⟩

def aTable (e l : R) := (1-e,16/25+l,16/25+l)
def bTable (f k : R) := (16/25+k,1-f,16/25+k)
def nTable (e f k l : R) :=
  (9/10-(2*e+k)/3,9/10-(2*f+l)/3,4/5-(2*e+2*f+k+l)/3)
def mTable (e f : R) := (1/10+e,1/10+f,(0:R))

theorem witnessLaws (i : 0 ≤ k) (j : k ≤ e) (m : 0 ≤ l) (n : l ≤ f)
    (p : e+f ≤ 2/15) (q : e ≤ g) (r : f ≤ h) :
    calibrated g h (aTable e l) (bTable f k) (nTable e f k l) (mTable e f) := by
  simp only [calibrated,fitted,law,pm,mp,mm,pp,aTable,bTable,nTable,mTable]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem witnessTV (i : 0 ≤ k) (m : 0 ≤ l)
    (u : 3*(e+f)/5 + 4*(k+l)/5 ≤ 2/25)
    (v : 4/25-6*(e+f)/5-4*(k+l)/5 ≤ d) :
    tvLE (mirror (aTable e l) (bTable f k)) (poles (nTable e f k l) (mTable e f)) d := by
  apply diagonalTest <;>
    simp only [agree,mirror,poles,mix,pm,mp,mm,pp,aTable,bTable,nTable,mTable] <;> grind

theorem exactThreshold (i : 0 ≤ e) (j : 0 ≤ f) :
    (∃ A B N M, calibrated e f A B N M ∧ mirror A B=poles N M) ↔ 2/15 ≤ e+f := by
  constructor
  · rintro ⟨a,b,n,m,u,v⟩
    exact coincidenceCost u v
  intro z
  obtain ⟨g,h,a,b,c,t,w⟩ := allocate i j (by grind) z
  refine ⟨_,_,_,_,witnessLaws (by grind) a (by grind) c (by grind) b t,?_⟩
  simp only [mirror,poles,mix,pp,aTable,bTable,nTable,mTable]
  apply Prod.ext
  · exact le_antisymm (by grind) (by grind)
  · apply Prod.ext <;> exact le_antisymm (by grind) (by grind)

theorem sufficient (i : 0 ≤ e) (j : 0 ≤ f) (u : limits e f d) : feasible e f d := by
  unfold limits at u
  by_cases p : e+f ≤ 2/35
  · exact ⟨_,_,_,_,witnessLaws (e:=e) (f:=f) i (by grind) j (by grind) (by grind) (by grind) (by grind),
      witnessTV i j (by grind) (by grind)⟩
  by_cases q : e+f ≤ 2/15
  · obtain ⟨k,l,a,b,c,t,w⟩ := allocate (t:=1/10-3*(e+f)/4) i j (by grind) (by grind)
    exact ⟨_,_,_,_,witnessLaws a b c t q (by grind) (by grind),
      witnessTV a c (by grind) (by grind)⟩
  obtain ⟨a,b,n,m,r,w⟩ := (exactThreshold i j).mpr (by grind)
  refine ⟨a,b,n,m,r,?_⟩
  rw [w]
  unfold tvLE
  grind

theorem envelope (i : 0 ≤ e) (j : 0 ≤ f) : feasible e f d ↔ limits e f d :=
  ⟨necessary,sufficient i j⟩

theorem positiveParts [DecidableLE R] (i : 0 ≤ e) (j : 0 ≤ f) :
    feasible e f d ↔
      (if 0 ≤ 2/25-7*(e+f)/5 then 2/25-7*(e+f)/5 else 0) +
      (if 0 ≤ 2/25-3*(e+f)/5 then 2/25-3*(e+f)/5 else 0) ≤ d := by
  rw [envelope i j]
  unfold limits
  split <;> split <;> grind

theorem idealMinimum : feasible (0:R) 0 d ↔ 4/25 ≤ d := by
  rw [envelope (by grind) (by grind)]
  unfold limits
  grind

theorem equalErrors (i : 0 ≤ e) : feasible e e 0 ↔ 1/15 ≤ e := by
  rw [envelope i i]
  unfold limits
  grind

theorem firstExact (i : 0 ≤ f) : feasible 0 f 0 ↔ 2/15 ≤ f := by
  rw [envelope (by grind) i]
  unfold limits
  grind

theorem extremal (i : calibrated 0 0 A B N M) :
    agree (poles N M)-agree (mirror A B)=4/25 ↔ pp N=4/5 ∧ pp M=0 := by
  obtain ⟨w,x,y,_,_⟩ := ideal i
  rw [w]
  obtain ⟨_,_,a,b⟩ := i
  simp only [agree,mm,pp,poles,mix,fitted,law,mp,pm] at *
  constructor
  · intro h
    constructor <;> exact le_antisymm (by grind) (by grind)
  · rintro ⟨u,v⟩
    rw [u,v]
    exact le_antisymm (by grind) (by grind)

theorem mixLaw (p : law P) (q : law Q) (i : prob s) : law (mix s P Q) := by
  have h : ∀ x y : R, 0 ≤ x → 0 ≤ y → 0 ≤ s*x+(1-s)*y := by
    intro x y a b
    have c := mul_nonneg i.1 a
    have t := mul_nonneg (show 0 ≤ 1-s by unfold prob at i; grind) b
    grind
  have a := h _ _ p.1 q.1
  have b := h _ _ p.2.1 q.2.1
  have c := h _ _ p.2.2.1 q.2.2.1
  have t := h _ _ p.2.2.2 q.2.2.2
  simp only [law,mix,mm,pm,mp,pp] at *
  grind

theorem midpoint (a : tvLE P Q (2*d)) : tvLE (mirror P Q) Q d := by
  intro w x y z i j k l
  have h := a w x y z i j k l
  simp only [score,mirror,mix,mm,pm,mp,pp] at *
  grind

theorem radius (i : 0 ≤ e) (j : 0 ≤ f) :
    (∃ A B N M U, calibrated e f A B N M ∧ law U ∧
      tvLE U (mirror A B) d ∧ tvLE U (poles N M) d) ↔ limits e f (2*d) := by
  constructor
  · rintro ⟨a,b,n,m,_,u,_,v,w⟩
    exact reproduction u v w
  intro r
  obtain ⟨a,b,n,m,cal,test⟩ := sufficient i j r
  have p : law (mirror a b) := mixLaw cal.1.1 cal.2.1.1 (by unfold prob; grind)
  have q : law (poles n m) := mixLaw cal.2.2.1.1 cal.2.2.2.1 (by unfold prob; grind)
  refine ⟨a,b,n,m,mirror (mirror a b) (poles n m),cal,
    mixLaw p q (by unfold prob; grind),?_,midpoint test⟩
  have w := midpoint (reverse test)
  have swap : ∀ P Q : R × R × R, mirror P Q=mirror Q P := by
    intro P Q
    simp only [mirror,mix]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> grind
  rw [swap]
  exact w

#check pp
#print axioms pp
#check pm
#print axioms pm
#check mp
#print axioms mp
#check mm
#print axioms mm
#check agree
#print axioms agree
#check law
#print axioms law
#check fitted
#print axioms fitted
#check calibrated
#print axioms calibrated
#check mix
#print axioms mix
#check mirror
#print axioms mirror
#check poles
#print axioms poles
#check prob
#print axioms prob
#check score
#print axioms score
#check tvLE
#print axioms tvLE
#check feasible
#print axioms feasible
#check limits
#print axioms limits
#check normalization
#print axioms normalization
#check probZero
#print axioms probZero
#check probOne
#print axioms probOne
#check events
#print axioms events
#check reverse
#print axioms reverse
#check midpointCost
#print axioms midpointCost
#check diagonalTest
#print axioms diagonalTest
#check ceilings
#print axioms ceilings
#check floors
#print axioms floors
#check gaps
#print axioms gaps
#check necessary
#print axioms necessary
#check ideal
#print axioms ideal
#check decision
#print axioms decision
#check coincidenceCost
#print axioms coincidenceCost
#check reproduction
#print axioms reproduction
#check allocate
#print axioms allocate
#check aTable
#print axioms aTable
#check bTable
#print axioms bTable
#check nTable
#print axioms nTable
#check mTable
#print axioms mTable
#check witnessLaws
#print axioms witnessLaws
#check witnessTV
#print axioms witnessTV
#check exactThreshold
#print axioms exactThreshold
#check sufficient
#print axioms sufficient
#check envelope
#print axioms envelope
#check positiveParts
#print axioms positiveParts
#check idealMinimum
#print axioms idealMinimum
#check equalErrors
#print axioms equalErrors
#check firstExact
#print axioms firstExact
#check extremal
#print axioms extremal
#check mixLaw
#print axioms mixLaw
#check midpoint
#print axioms midpoint
#check radius
#print axioms radius

end RotatedPair
