import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A table (x,y,z) records the two plus marginals and the ++ cell.
   The four loads can use unrelated couplings. -/
namespace ColumnDisturbance

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {e f g h k l s t d x y : R} {a b c z u v r w : R} {A B N M P Q : R × R × R}

def pp (P : R × R × R) := P.2.2
def pm (P : R × R × R) := P.1 - pp P
def mp (P : R × R × R) := P.2.1 - pp P
def mm (P : R × R × R) := 1 - P.1 - P.2.1 + pp P
def agree (P : R × R × R) := pp P + mm P

def law (P : R × R × R) :=
  0 ≤ pp P ∧ 0 ≤ pm P ∧ 0 ≤ mp P ∧ 0 ≤ mm P

def fitted (e f x y : R) (P : R × R × R) :=
  law P ∧ x-e ≤ P.1 ∧ P.1 ≤ x+e ∧ y-f ≤ P.2.1 ∧ P.2.1 ≤ y+f

def mix (s : R) (P Q : R × R × R) :=
  (s*P.1+(1-s)*Q.1, s*P.2.1+(1-s)*Q.2.1, s*pp P+(1-s)*pp Q)
def mirror (A B : R × R × R) := mix (1/2) A B

def prob (x : R) := 0 ≤ x ∧ x ≤ 1

def score (P : R × R × R) (a b c d : R) :=
  a*pp P+b*pm P+c*mp P+d*mm P

/-- Every randomized test has signed advantage at most d.
    For normalized laws, complementing the test gives the reverse. -/
def tvLE (P Q : R × R × R) (d : R) :=
  ∀ a b c t, prob a → prob b → prob c → prob t →
    score Q a b c t-score P a b c t ≤ d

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

theorem zeroTV (h : tvLE P Q 0) : P=Q := by
  have u := events h
  have v := events (reverse h)
  have i := h 1 1 0 0 probOne probOne probZero probZero
  have j := h 1 0 1 0 probOne probZero probOne probZero
  have i' := reverse h 1 1 0 0 probOne probOne probZero probZero
  have j' := reverse h 1 0 1 0 probOne probZero probOne probZero
  unfold score pm mp pp at i i' j j'
  unfold pp at u v
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> exact le_antisymm (by grind) (by grind)

/-- Pairs of nominal columns are (x,y), (s,t), (a,b), (c,z).
    k is the nominal gap on each signed cell at the ordered endpoints. -/
def ordered (x y s t a b c z w k : R) :=
  prob w ∧ 0 ≤ k ∧
  0 ≤ y ∧ x ≤ 1 ∧ 2*k ≤ x-y ∧
  0 ≤ s ∧ t ≤ 1 ∧ 2*k ≤ t-s ∧
  a ≤ 1 ∧ b ≤ 1 ∧ 2*k ≤ a+b-1 ∧
  0 ≤ c ∧ 0 ≤ z ∧ 2*k ≤ 1-c-z ∧
  w*(a+b-1)-(y+s)/2=k ∧
  (1-w)*(1-c-z)-(2-x-t)/2=k ∧
  (x-y)/2-w*(1-b)-(1-w)*c=k ∧
  (t-s)/2-w*(1-a)-(1-w)*z=k

/-- Equal mean calibrations and column ordering imply all four signed gaps. -/
theorem oriented (p : prob w) (h : 0 ≤ k)
    (i : 0 ≤ y ∧ x ≤ 1 ∧ 2*k ≤ x-y) (j : 0 ≤ s ∧ t ≤ 1 ∧ 2*k ≤ t-s)
    (m : a ≤ 1 ∧ b ≤ 1 ∧ 2*k ≤ a+b-1) (n : 0 ≤ c ∧ 0 ≤ z ∧ 2*k ≤ 1-c-z)
    (first : (x+s)/2=w*a+(1-w)*c) (second : (y+t)/2=w*b+(1-w)*z)
    (gap : w*(a+b-1)-(y+s)/2=k) : ordered x y s t a b c z w k := by
  exact ⟨p,h,i.1,i.2.1,i.2.2,j.1,j.2.1,j.2.2,m.1,m.2.1,m.2.2,
    n.1,n.2.1,n.2.2,gap,by grind,by grind,by grind⟩

def fits (x y s t a b c z e f : R) (A B N M : R × R × R) :=
  fitted e f x y A ∧ fitted e f s t B ∧ fitted e f a b N ∧ fitted e f c z M

def feasible (x y s t a b c z w e f d : R) :=
  ∃ A B N M, fits x y s t a b c z e f A B N M ∧ tvLE (mirror A B) (mix w N M) d

def limits (w k h d : R) :=
  0 ≤ d ∧ k-(1/2+w)*h ≤ d ∧ k-(3/2-w)*h ≤ d ∧ 2*k-2*h ≤ d

theorem ceilings (i : fitted e f x y A) (j : fitted e f s t B) :
    pp (mirror A B) ≤ (y+s+e+f)/2 ∧ mm (mirror A B) ≤ (2-x-t+e+f)/2 := by
  simp only [fitted,law,mirror,mix,pm,mp,mm,pp] at *
  grind

theorem floors (p : prob w) (i : fitted e f a b N) (j : fitted e f c z M) :
    w*(a+b-1-e-f) ≤ pp (mix w N M) ∧ (1-w)*(1-c-z-e-f) ≤ mm (mix w N M) := by
  have q : 0 ≤ 1-w := by unfold prob at p; grind
  have u := mul_le_mul_of_nonneg_left
    (show a+b-1-e-f ≤ pp N by unfold fitted law mm at i; grind) p.1
  have v := mul_le_mul_of_nonneg_left
    (show 1-c-z-e-f ≤ mm M by unfold fitted law mm at j; unfold mm; grind) q
  have m := mul_nonneg p.1 i.1.2.2.2
  have n := mul_nonneg q j.1.1
  simp only [mix,mm,pp] at *
  grind

theorem gaps (o : ordered x y s t a b c z w k) (i : fits x y s t a b c z e f A B N M) :
    k-(1/2+w)*(e+f) ≤ pp (mix w N M)-pp (mirror A B) ∧
    k-(3/2-w)*(e+f) ≤ mm (mix w N M)-mm (mirror A B) ∧
    2*k-2*(e+f) ≤ agree (mix w N M)-agree (mirror A B) := by
  obtain ⟨i,j,m,n⟩ := i
  have l := ceilings i j
  have g := floors o.1 m n
  unfold ordered at o
  unfold agree
  grind

theorem necessary (o : ordered x y s t a b c z w k)
    (h : feasible x y s t a b c z w e f d) : limits w k (e+f) d := by
  obtain ⟨A,B,N,M,i,j⟩ := h
  have p := gaps o i
  have q := events j
  unfold limits
  grind

theorem fraction (i : 0 ≤ e) (j : 0 ≤ f) :
    ∃ r, prob r ∧ r*(e+f)=e ∧ (1-r)*(e+f)=f := by
  by_cases n : e+f=0
  · exact ⟨0,by unfold prob; grind⟩
  have h : 0 < e+f := by grind
  let r := e/(e+f)
  have v : r*(e+f)=e := by unfold r; grind
  have a : 0 ≤ r := (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp (by grind)
  have b : r ≤ 1 := (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp (by grind)
  exact ⟨r,⟨a,b⟩,v,by grind⟩

def clipped (k a h u : R) :=
  0 ≤ u ∧ u ≤ h ∧ u ≤ 2*k ∧ 0 ≤ k-a*u ∧ (u=h ∨ k-a*u=0)

theorem cap (i : 0 ≤ k) (j : 1/2 ≤ a) (l : 0 ≤ h) : ∃ u, clipped k a h u := by
  have bound : ∀ x, 0 ≤ x → a*x ≤ k → x ≤ 2*k := by
    intro x h₁ h₂
    have g := mul_le_mul_of_nonneg_right j h₁
    grind
  by_cases p : a*h ≤ k
  · exact ⟨h,l,by grind,bound h l p,by grind⟩
  have m : 0 < a := by grind
  have r : a*(k/a)=k := by grind
  have n : 0 ≤ k/a := (Field.IsOrdered.mul_le_mul_iff_of_pos_left m).mp (by grind)
  have q : k/a ≤ h := (Field.IsOrdered.mul_le_mul_iff_of_pos_left m).mp (by grind)
  exact ⟨_,n,q,bound _ n (by grind),by grind⟩

theorem capSum (l : limits w k h d) (i : clipped k (1/2+w) h u)
    (j : clipped k (3/2-w) h v) : k-(1/2+w)*u+(k-(3/2-w)*v) ≤ d := by
  unfold limits clipped at *
  rcases i.2.2.2.2 with p|p <;> rcases j.2.2.2.2 with q|q <;> grind

def split (k e f r u : R) :=
  0 ≤ r*u ∧ r*u ≤ e ∧ 0 ≤ (1-r)*u ∧ (1-r)*u ≤ f ∧
  r*u ≤ r*(2*k) ∧ (1-r)*u ≤ (1-r)*(2*k)

theorem splitCap (p : prob r) (m : r*(e+f)=e) (n : (1-r)*(e+f)=f)
    (i : clipped k a (e+f) u) : split k e f r u := by
  have h : 0 ≤ 1-r := by unfold prob at p; grind
  exact ⟨mul_nonneg p.1 i.1,m ▸ mul_le_mul_of_nonneg_left i.2.1 p.1,
    mul_nonneg h i.1,n ▸ mul_le_mul_of_nonneg_left i.2.1 h,
    mul_le_mul_of_nonneg_left i.2.2.1 p.1,mul_le_mul_of_nonneg_left i.2.2.1 h⟩

def leftOne (x y r u v : R) := (x-r*v,y+(1-r)*u,y+(1-r)*u)
def leftTwo (s t r u v : R) := (s+r*u,t-(1-r)*v,s+r*u)
def north (a b r u : R) := (a-r*u,b-(1-r)*u,a+b-1-u)
def south (c z r v : R) := (c+r*v,z+(1-r)*v,(0:R))

theorem witnessLaws (o : ordered x y s t a b c z w k)
    (i : split k e f r u) (j : split k e f r v) :
    fits x y s t a b c z e f (leftOne x y r u v) (leftTwo s t r u v)
      (north a b r u) (south c z r v) := by
  simp only [fits,fitted,law,pp,pm,mp,mm,leftOne,leftTwo,north,south,ordered,split] at *
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem witnessTV (o : ordered x y s t a b c z w k) (p : prob r)
    (i : 0 ≤ k-(1/2+w)*u) (j : 0 ≤ k-(3/2-w)*v)
    (l : k-(1/2+w)*u+(k-(3/2-w)*v) ≤ d) :
    tvLE (mirror (leftOne x y r u v) (leftTwo s t r u v))
      (mix w (north a b r u) (south c z r v)) d := by
  have q : 0 ≤ 1-r := by unfold prob at p; grind
  have t₁ := mul_nonneg p.1 i
  have t₂ := mul_nonneg p.1 j
  have t₃ := mul_nonneg q i
  have t₄ := mul_nonneg q j
  unfold ordered at o
  apply diagonalTest <;>
    simp only [agree,mirror,mix,pm,mp,mm,pp,leftOne,leftTwo,north,south] <;> grind

theorem sufficient (o : ordered x y s t a b c z w k)
    (i : 0 ≤ e) (j : 0 ≤ f) (l : limits w k (e+f) d) :
    feasible x y s t a b c z w e f d := by
  obtain ⟨r,p,m,n⟩ := fraction i j
  have h := o.1
  unfold prob at h
  obtain ⟨u,U⟩ := cap (a:=1/2+w) (h:=e+f) o.2.1 (by grind) (by grind)
  obtain ⟨v,V⟩ := cap (a:=3/2-w) (h:=e+f) o.2.1 (by grind) (by grind)
  exact ⟨_,_,_,_,witnessLaws o (splitCap p m n U) (splitCap p m n V),
    witnessTV o p U.2.2.2.1 V.2.2.2.1 (capSum l U V)⟩

theorem envelope (o : ordered x y s t a b c z w k) (i : 0 ≤ e) (j : 0 ≤ f) :
    feasible x y s t a b c z w e f d ↔ limits w k (e+f) d :=
  ⟨necessary o,sufficient o i j⟩

theorem positiveParts [DecidableLE R] (o : ordered x y s t a b c z w k)
    (i : 0 ≤ e) (j : 0 ≤ f) :
    feasible x y s t a b c z w e f d ↔
    (if 0 ≤ k-(1/2+w)*(e+f) then k-(1/2+w)*(e+f) else 0) +
    (if 0 ≤ k-(3/2-w)*(e+f) then k-(3/2-w)*(e+f) else 0) ≤ d := by
  rw [envelope o i j]
  unfold limits
  split <;> split <;> grind

theorem identical :
    (∃ A B N M, fits x y s t a b c z e f A B N M ∧ mirror A B=mix w N M) ↔
    feasible x y s t a b c z w e f 0 := by
  constructor
  · rintro ⟨A,B,N,M,i,j⟩
    refine ⟨A,B,N,M,i,?_⟩
    rw [j]
    unfold tvLE
    grind
  · rintro ⟨A,B,N,M,i,j⟩
    exact ⟨A,B,N,M,i,zeroTV j⟩

def four (e f d : R) := feasible (9/10) (81/250) (81/250) (9/10)
  (9/10) (9/10) (1/10) (1/10) (16/25) e f d

theorem fourData :
    ordered (9/10:R) (81/250) (81/250) (9/10) (9/10) (9/10) (1/10) (1/10)
      (16/25) (47/250) := by
  apply oriented <;> (try unfold prob) <;> grind

theorem fourLimits (i : 0 ≤ e) (j : 0 ≤ f) :
    four e f d ↔ 0 ≤ d ∧ 47/250-57*(e+f)/50 ≤ d ∧
      47/250-43*(e+f)/50 ≤ d ∧ 47/125-2*(e+f) ≤ d := by
  unfold four
  rw [envelope fourData i j]
  unfold limits
  grind

theorem exact : four (0:R) 0 d ↔ 47/125 ≤ d := by
  rw [fourLimits (by grind) (by grind)]
  grind

theorem tenth : four (0:R) (1/10) d ↔ 22/125 ≤ d := by
  rw [fourLimits (by grind) (by grind)]
  grind

theorem threshold (i : 0 ≤ e) (j : 0 ≤ f) : four e f 0 ↔ 47/215 ≤ e+f := by
  rw [fourLimits i j]
  grind

theorem breakpoints (h : R) :
    (47/250-57*h/50 ≤ 0 ↔ 47/285 ≤ h) ∧ (47/250-43*h/50 ≤ 0 ↔ 47/215 ≤ h) := by
  grind

theorem decision (i : fits (9/10) (81/250) (81/250) (9/10)
    (9/10) (9/10) (1/10) (1/10) 0 0 A B N M) :
    86/125 ≤ (1+agree (mix (16/25) N M)-agree (mirror A B))/2 := by
  have h := (gaps fourData i).2.2
  grind

theorem previous (i : 0 ≤ e) (j : 0 ≤ f) :
    feasible 1 (16/25) (16/25) 1 (9/10) (9/10) (1/10) (1/10) (9/10) e f d ↔
      limits (9/10) (2/25) (e+f) d :=
  envelope (by apply oriented <;> (try unfold prob) <;> grind) i j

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
#check mix
#print axioms mix
#check mirror
#print axioms mirror
#check prob
#print axioms prob
#check score
#print axioms score
#check tvLE
#print axioms tvLE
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
#check diagonalTest
#print axioms diagonalTest
#check zeroTV
#print axioms zeroTV
#check ordered
#print axioms ordered
#check oriented
#print axioms oriented
#check fits
#print axioms fits
#check feasible
#print axioms feasible
#check limits
#print axioms limits
#check ceilings
#print axioms ceilings
#check floors
#print axioms floors
#check gaps
#print axioms gaps
#check necessary
#print axioms necessary
#check fraction
#print axioms fraction
#check clipped
#print axioms clipped
#check cap
#print axioms cap
#check capSum
#print axioms capSum
#check split
#print axioms split
#check splitCap
#print axioms splitCap
#check leftOne
#print axioms leftOne
#check leftTwo
#print axioms leftTwo
#check north
#print axioms north
#check south
#print axioms south
#check witnessLaws
#print axioms witnessLaws
#check witnessTV
#print axioms witnessTV
#check sufficient
#print axioms sufficient
#check envelope
#print axioms envelope
#check positiveParts
#print axioms positiveParts
#check identical
#print axioms identical
#check four
#print axioms four
#check fourData
#print axioms fourData
#check fourLimits
#print axioms fourLimits
#check exact
#print axioms exact
#check tenth
#print axioms tenth
#check threshold
#print axioms threshold
#check breakpoints
#print axioms breakpoints
#check decision
#print axioms decision
#check previous
#print axioms previous

end ColumnDisturbance
