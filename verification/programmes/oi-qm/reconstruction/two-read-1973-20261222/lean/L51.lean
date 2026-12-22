import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Joint laws in order ((++,+-),(-+,--)). All probabilities per attempt. -/
namespace RepeatedAxis

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {p q u v x y t d a b c r : R} {P Q U W : (R × R) × (R × R)}

def prob (p : R) := 0 ≤ p ∧ p ≤ 1
def band (d x : R) := -d ≤ x ∧ x ≤ d

def law (P : (R × R) × (R × R)) :=
  0 ≤ P.1.1 ∧ 0 ≤ P.1.2 ∧ 0 ≤ P.2.1 ∧ 0 ≤ P.2.2 ∧
    P.1.1+P.1.2+P.2.1+P.2.2=1

def kernel (p u v : R) := ((p*u,p*(1-u)),((1-p)*v,(1-p)*(1-v)))
def fresh (p : R) := kernel p p p
def repeatSign (p : R) := kernel p 1 0
def gap (p : R) := p*(1-p)
def first (P : (R × R) × (R × R)) := P.1.1+P.1.2
def second (P : (R × R) × (R × R)) := P.1.1+P.2.1
def agreement (P : (R × R) × (R × R)) := P.1.1+P.2.2

def mix (p : R) (P Q : (R × R) × (R × R)) :=
  ((p*P.1.1+(1-p)*Q.1.1,p*P.1.2+(1-p)*Q.1.2),
   (p*P.2.1+(1-p)*Q.2.1,p*P.2.2+(1-p)*Q.2.2))

def test (W : (R × R) × (R × R)) :=
  prob W.1.1 ∧ prob W.1.2 ∧ prob W.2.1 ∧ prob W.2.2
def score (P W : (R × R) × (R × R)) :=
  P.1.1*W.1.1+P.1.2*W.1.2+P.2.1*W.2.1+P.2.2*W.2.2

def close (P Q : (R × R) × (R × R)) (d : R) :=
  ∀ W, test W → band d (score P W-score Q W)
def cells (P Q : (R × R) × (R × R)) (d : R) :=
  band d (P.1.1-Q.1.1) ∧ band d (P.1.2-Q.1.2) ∧
  band d (P.2.1-Q.2.1) ∧ band d (P.2.2-Q.2.2)

def disagree (R : Type) [Field R] := (((0:R),(1:R)),((1:R),(0:R)))
def correct (P Q W : (R × R) × (R × R)) := (1+score P W-score Q W)/2

theorem comp (h : prob p) : prob (1-p) := by unfold prob at *; grind

theorem kernelLaw (h : prob p) (i : prob u) (j : prob v) : law (kernel p u v) := by
  have a := mul_nonneg h.1 i.1
  have b := mul_nonneg h.1 (comp i).1
  have c := mul_nonneg (comp h).1 j.1
  have t := mul_nonneg (comp h).1 (comp j).1
  simp only [kernel,law]
  grind

theorem prices (h : prob p) : prob (gap p) ∧ p ≤ 1-gap p ∧ gap p ≤ p := by
  have a := mul_nonneg h.1 (comp h).1
  have b := mul_nonneg h.1 h.1
  have c := mul_nonneg (comp h).1 (comp h).1
  unfold prob gap at *
  grind

theorem freshLaw (h : prob p) : law (fresh p) := kernelLaw h h h
theorem repeatLaw (h : prob p) : law (repeatSign p) :=
  kernelLaw h (by unfold prob; grind) (by unfold prob; grind)

theorem sharpAlternatives (p : R) :
    mix p (fresh 1) (fresh 0)=repeatSign p ∧
    mix (1/2) (fresh p) (fresh p)=fresh p ∧
    mix p (repeatSign 1) (repeatSign 0)=repeatSign p ∧
    mix (1/2) (repeatSign p) (repeatSign p)=repeatSign p := by
  simp only [mix,fresh,repeatSign,kernel,Prod.mk.injEq]
  grind

theorem singles (p : R) :
    first (fresh p)=p ∧ second (fresh p)=p ∧
    first (repeatSign p)=p ∧ second (repeatSign p)=p ∧
    agreement (fresh p)=1-2*gap p ∧ agreement (repeatSign p)=1 := by
  simp only [first,second,agreement,fresh,repeatSign,kernel,gap]
  grind

theorem benchmark :
    fresh (9/10:R)=((81/100,9/100),(9/100,1/100)) ∧
    repeatSign (9/10:R)=((9/10,0),(0,1/10)) ∧
    agreement (fresh (9/10:R))=41/50 ∧ agreement (repeatSign (9/10:R))=1 := by
  simp only [agreement,fresh,repeatSign,kernel,Prod.mk.injEq]
  grind

theorem witness : test (disagree R) := by
  simp only [test,prob,disagree]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem advantage (p : R) :
    score (fresh p) (disagree R)-score (repeatSign p) (disagree R)=2*gap p := by
  simp only [score,disagree,fresh,repeatSign,kernel,gap]
  grind

theorem upper (h : prob p) : close (fresh p) (repeatSign p) (2*gap p) := by
  intro W t
  have j : band 2 (W.1.2+W.2.1-W.1.1-W.2.2) := by unfold band test prob at *; grind
  have a := mul_le_mul_of_nonneg_left j.1 (prices h).1.1
  have b := mul_le_mul_of_nonneg_left j.2 (prices h).1.1
  simp only [band,score,fresh,repeatSign,kernel,gap] at *
  grind

theorem exactTV (h : prob p) : close (fresh p) (repeatSign p) d ↔ 2*gap p ≤ d := by
  constructor
  · intro t
    have j := (t _ witness).2
    rw [advantage] at j
    exact j
  · intro t W j
    have k := upper h W j
    unfold band at *
    grind

theorem best (h : prob p) (t : test W) : correct (fresh p) (repeatSign p) W ≤ 1/2+gap p := by
  have k := (upper h W t).2
  unfold correct
  grind

theorem achieved (p : R) :
    correct (fresh p) (repeatSign p) (disagree R)=1/2+gap p := by
  have i := advantage p
  unfold correct
  grind

theorem minimax (t : test W) (l : 1-score (fresh (9/10)) W ≤ d)
    (r : score (repeatSign (9/10)) W ≤ d) : 41/95 ≤ d := by
  simp only [test,prob,score,repeatSign,fresh,kernel] at *
  grind

theorem equalizer :
    test (((82/171:R),1),(1,0)) ∧
    1-score (fresh (9/10:R)) ((82/171,1),(1,0))=41/95 ∧
    score (repeatSign (9/10:R)) ((82/171,1),(1,0))=41/95 := by
  simp only [test,prob,score,repeatSign,fresh,kernel]
  grind

theorem midpointLaw (i : law P) (j : law Q) : law (mix (1/2) P Q) := by
  simp only [law,mix] at *
  refine ⟨by grind,by grind,by grind,by grind,?_⟩
  exact le_antisymm (by grind) (by grind)

theorem midpointClose (h : close P Q (2*d)) :
    close P (mix (1/2) P Q) d ∧ close Q (mix (1/2) P Q) d := by
  constructor <;> intro W t <;> have i := h W t <;>
    simp only [band,score,mix] at * <;> grind

theorem common (h : prob p) :
    (∃ U, law U ∧ close (fresh p) U d ∧ close (repeatSign p) U d) ↔ gap p ≤ d := by
  constructor
  · rintro ⟨U,_,x,y⟩
    have a := x _ witness
    have b := y _ witness
    have c := advantage p
    unfold band at *
    grind
  · intro r
    exact ⟨_,midpointLaw (freshLaw h) (repeatLaw h),
      midpointClose ((exactTV h).mpr (by grind))⟩

theorem commonCells (h : prob p) :
    (∃ U, law U ∧ cells (fresh p) U d ∧ cells (repeatSign p) U d) ↔ gap p/2 ≤ d := by
  constructor
  · rintro ⟨U,_,x,y⟩
    have a := x.1
    have b := y.1
    simp only [band,fresh,repeatSign,kernel,gap] at *
    grind
  · intro r
    refine ⟨_,midpointLaw (freshLaw h) (repeatLaw h),?_⟩
    have i := (prices h).1.1
    simp only [cells,band,mix,fresh,repeatSign,kernel,gap] at *
    constructor <;> grind

/-- With first signs fixed, u and v describe the mirror responses on the
    two branches. w and z describe the reachable pole responses. -/
def compatible (p u v w z : R) :=
  prob u ∧ prob v ∧ prob w ∧ prob z ∧ kernel p u v=mix p (kernel 1 w 0) (kernel 0 0 z)

def conditional (p d : R) :=
  ∃ u v w z, compatible p u v w z ∧ band d (u-p) ∧ band d (v-p) ∧
    band d (w-1) ∧ band d z

def averaged (p d : R) :=
  ∃ u v w z a b, compatible p u v w z ∧ band a (u-p) ∧ band b (v-p) ∧
    p*a+(1-p)*b ≤ d ∧ band d (w-1) ∧ band d z

theorem commonKernel (i : prob u) (j : prob v) (p : R) : compatible p u v u v := by
  refine ⟨i,j,i,j,?_⟩
  simp only [kernel,mix,Prod.mk.injEq]
  grind

theorem pinned {w z : R} (h : compatible p u v w z) (a : 0 < p) (b : p < 1) :
    u=w ∧ v=z := by
  have i := h.2.2.2.2
  simp only [kernel,mix,Prod.mk.injEq] at i
  have l : p*(u-w)=0 := by grind
  have r : (1-p)*(v-z)=0 := by grind
  have zero : ∀ x y : R, x*y=0 ↔ x=0 ∨ y=0 := by grind
  rw [zero] at l r
  grind

theorem branchRadius (a : 0 < p) (b : p < 1) :
    conditional p d ↔ p/2 ≤ d ∧ (1-p)/2 ≤ d := by
  constructor
  · rintro ⟨u,v,w,z,h,r,s,t,i⟩
    obtain ⟨m,n⟩ := pinned h a b
    rw [← m] at t
    rw [← n] at i
    unfold band at *
    grind
  · intro h
    have i : prob ((1+p)/2) := by unfold prob; grind
    have j : prob (p/2) := by unfold prob; grind
    exact ⟨_,_,_,_,commonKernel i j p,by unfold band; grind⟩

theorem averageLower (a : 0 < p) (b : p < 1) (h : averaged p d) : gap p ≤ d := by
  obtain ⟨u,v,w,z,x,y,t,i,j,k,r,s⟩ := h
  obtain ⟨m,n⟩ := pinned t a b
  rw [← m] at r
  rw [← n] at s
  have e := mul_le_mul_of_nonneg_left i.2 (show 0 ≤ p by grind)
  have f := mul_le_mul_of_nonneg_left j.1 (show 0 ≤ 1-p by grind)
  have g := mul_le_mul_of_nonneg_left r.1 (show 0 ≤ p by grind)
  have l := mul_le_mul_of_nonneg_left s.2 (show 0 ≤ 1-p by grind)
  unfold gap
  grind

theorem averageUpper (h : prob p) (r : gap p ≤ d) : averaged p d := by
  obtain ⟨v,a,b⟩ := prices h
  refine ⟨_,_,_,_,1-gap p-p,p-gap p,commonKernel (comp v) v p,?_,?_,?_,?_,?_⟩
  · unfold band; grind
  · unfold band; grind
  · unfold gap at *; grind
  · unfold prob at v; unfold band; grind
  · unfold prob at v; unfold band; grind

theorem weightedRadius (a : 0 < p) (b : p < 1) : averaged p d ↔ gap p ≤ d :=
  ⟨averageLower a b,averageUpper (by unfold prob; grind)⟩

theorem nominal :
    (close (fresh (9/10:R)) (repeatSign (9/10)) d ↔ 9/50 ≤ d) ∧
    (conditional (9/10:R) d ↔ 9/20 ≤ d) ∧
    (averaged (9/10:R) d ↔ 9/100 ≤ d) ∧
    correct (fresh (9/10:R)) (repeatSign (9/10)) (disagree R)=59/100 := by
  rw [exactTV (by unfold prob; grind),branchRadius (by grind) (by grind),
    weightedRadius (by grind) (by grind),achieved]
  unfold gap
  grind

theorem matchedMixture (x y p : R) :
    mix (1/2) (kernel p x y) (kernel p u v)=kernel p ((x+u)/2) ((y+v)/2) := by
  simp only [kernel,mix,Prod.mk.injEq]
  grind

theorem worstToAverage (h : band d (x-p)) (i : band d (y-p)) :
    band d ((x+y)/2-p) := by unfold band at *; grind

theorem componentToAverage
    (a₁ : band a (x-p)) (b₁ : band b (y-p)) (c₁ : p*a+(1-p)*b ≤ d)
    (a₂ : band c (u-p)) (b₂ : band r (v-p)) (c₂ : p*c+(1-p)*r ≤ d) :
    band ((a+c)/2) ((x+u)/2-p) ∧ band ((b+r)/2) ((y+v)/2-p) ∧
    p*((a+c)/2)+(1-p)*((b+r)/2) ≤ d := by
  unfold band at *
  grind

theorem fixedMarginals (i : law P) (j : law Q) (a : first P=first Q)
    (b : second P=second Q) :
    P.1.2-Q.1.2= -(P.1.1-Q.1.1) ∧ P.2.1-Q.2.1= -(P.1.1-Q.1.1) ∧
    P.2.2-Q.2.2=P.1.1-Q.1.1 ∧ agreement P-agreement Q=2*(P.1.1-Q.1.1) := by
  unfold law first second agreement at *
  grind

theorem decoderIdentity (i : law P) (j : law Q) (a : first P=first Q)
    (b : second P=second Q) (W : (R × R) × (R × R)) :
    score P W-score Q W=(P.1.1-Q.1.1)*(W.1.1-W.1.2-W.2.1+W.2.2) := by
  obtain ⟨m,n,t,_⟩ := fixedMarginals i j a b
  have x := congrArg (fun r => r*W.1.2) m
  have y := congrArg (fun r => r*W.2.1) n
  have z := congrArg (fun r => r*W.2.2) t
  unfold score
  grind

theorem binaryTV (i : law P) (j : law Q) (a : first P=first Q)
    (b : second P=second Q) : close P Q d ↔ band d (agreement P-agreement Q) := by
  constructor
  · intro k
    have c := k _ witness
    simp only [disagree,band,law,score,agreement] at c i j ⊢
    grind
  intro h W t
  rw [decoderIdentity i j a b]
  have m := (fixedMarginals i j a b).2.2.2
  rw [m] at h
  have z : band 2 (W.1.1-W.1.2-W.2.1+W.2.2) := by unfold band test prob at *; grind
  by_cases u : 0 ≤ P.1.1-Q.1.1
  · have x := mul_le_mul_of_nonneg_left z.1 u
    have y := mul_le_mul_of_nonneg_left z.2 u
    unfold band at *
    grind
  · have v : 0 ≤ -(P.1.1-Q.1.1) := by grind
    have x := mul_le_mul_of_nonneg_left z.1 v
    have y := mul_le_mul_of_nonneg_left z.2 v
    unfold band at *
    grind

#check prob
#print axioms prob
#check band
#print axioms band
#check law
#print axioms law
#check kernel
#print axioms kernel
#check fresh
#print axioms fresh
#check repeatSign
#print axioms repeatSign
#check gap
#print axioms gap
#check first
#print axioms first
#check second
#print axioms second
#check agreement
#print axioms agreement
#check mix
#print axioms mix
#check test
#print axioms test
#check score
#print axioms score
#check close
#print axioms close
#check cells
#print axioms cells
#check disagree
#print axioms disagree
#check correct
#print axioms correct
#check comp
#print axioms comp
#check kernelLaw
#print axioms kernelLaw
#check prices
#print axioms prices
#check freshLaw
#print axioms freshLaw
#check repeatLaw
#print axioms repeatLaw
#check sharpAlternatives
#print axioms sharpAlternatives
#check singles
#print axioms singles
#check benchmark
#print axioms benchmark
#check witness
#print axioms witness
#check advantage
#print axioms advantage
#check upper
#print axioms upper
#check exactTV
#print axioms exactTV
#check best
#print axioms best
#check achieved
#print axioms achieved
#check minimax
#print axioms minimax
#check equalizer
#print axioms equalizer
#check midpointLaw
#print axioms midpointLaw
#check midpointClose
#print axioms midpointClose
#check common
#print axioms common
#check commonCells
#print axioms commonCells
#check compatible
#print axioms compatible
#check conditional
#print axioms conditional
#check averaged
#print axioms averaged
#check commonKernel
#print axioms commonKernel
#check pinned
#print axioms pinned
#check branchRadius
#print axioms branchRadius
#check averageLower
#print axioms averageLower
#check averageUpper
#print axioms averageUpper
#check weightedRadius
#print axioms weightedRadius
#check nominal
#print axioms nominal
#check matchedMixture
#print axioms matchedMixture
#check worstToAverage
#print axioms worstToAverage
#check componentToAverage
#print axioms componentToAverage
#check fixedMarginals
#print axioms fixedMarginals
#check decoderIdentity
#print axioms decoderIdentity
#check binaryTV
#print axioms binaryTV

end RepeatedAxis
