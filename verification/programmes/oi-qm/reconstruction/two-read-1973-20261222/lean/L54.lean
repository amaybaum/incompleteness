import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Product response tables and the subsequent binary actuation task.
   A column ((a,b),(c,d)) lists one contact's plus probabilities on
   the two mirrors, the positive pole and the negative pole. -/
namespace CalibrationAction

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {e g t p q x y u v z a b c d : R}
  {A B : (R × R) × (R × R)} {P Q : R × R × R}

def prob (x : R) := 0 ≤ x ∧ x ≤ 1
def band (e x : R) := -e ≤ x ∧ x ≤ e

def mirrorFit (e x : R) := prob x ∧ band e (x-9/10)
def positiveFit (e x : R) := prob x ∧ band e (x-1)
def negativeFit (e x : R) := prob x ∧ band e x

def fitted (e : R) (A : (R × R) × (R × R)) :=
  mirrorFit e A.1.1 ∧ mirrorFit e A.1.2 ∧ positiveFit e A.2.1 ∧ negativeFit e A.2.2

def mean (A : (R × R) × (R × R)) := (A.1.1+A.1.2)/2
def odd (A : (R × R) × (R × R)) := (A.1.1-A.1.2)/2
def pole (A : (R × R) × (R × R)) := (9*A.2.1+A.2.2)/10

/- A law is recorded by its two plus marginals and the ++ cell. -/
def left (A B : (R × R) × (R × R)) :=
  (mean A,mean B,(A.1.1*B.1.1+A.1.2*B.1.2)/2)
def right (A B : (R × R) × (R × R)) :=
  (pole A,pole B,(9*A.2.1*B.2.1+A.2.2*B.2.2)/10)

def cov (P : R × R × R) := P.2.2-P.1*P.2.1
def score (P : R × R × R) (a b c d : R) :=
  a*P.2.2+b*(P.1-P.2.2)+c*(P.2.1-P.2.2)+d*(1-P.1-P.2.1+P.2.2)

def close (P Q : R × R × R) (t : R) :=
  ∀ a b c d, prob a → prob b → prob c → prob d →
    band t (score Q a b c d-score P a b c d)

def gap (e : R) := 4/5-3*e

theorem firstTwo (i : close P Q t) : band t (Q.1-P.1) ∧ band t (Q.2.1-P.2.1) := by
  have a : prob (0:R) := by unfold prob; grind
  have b : prob (1:R) := by unfold prob; grind
  have x := i 1 1 0 0 b b a a
  have y := i 1 0 1 0 b a b a
  unfold band score at *
  grind

theorem offset (i : prob x) (j : prob y) :
    ∃ u, prob (u+1-x-y) ∧ prob (u-y) ∧ prob (u-x) ∧ prob u := by
  unfold prob at *
  by_cases w : x ≤ y
  · exact ⟨y,by grind⟩
  exact ⟨x,by grind⟩

theorem midpoint (i : prob x) (j : prob y) : prob ((x+y)/2) := by unfold prob at *; grind

theorem covarianceTV (i : close P Q t)
    (a : prob P.1) (b : prob P.2.1) (c : prob Q.1) (d : prob Q.2.1) :
    band t (cov Q-cov P) := by
  obtain ⟨u,w,x,y,z⟩ := offset (midpoint a c) (midpoint b d)
  have v := i _ _ _ _ w x y z
  unfold band cov score at *
  grind

theorem marginals (i : fitted e A) : prob (mean A) ∧ prob (pole A) := by
  have a := i.1.1
  have b := i.2.1.1
  have c := i.2.2.1.1
  have d := i.2.2.2.1
  unfold prob mean pole at *
  grind

theorem covariances (A B : (R × R) × (R × R)) :
    cov (left A B)=odd A*odd B ∧
    9*cov (right A B)=(pole A-A.2.2)*(pole B-B.2.2) := by
  simp only [cov,left,right,mean,odd,pole]
  grind

theorem constraints (i : fitted e A) :
    9/10-e ≤ mean A ∧ band (mean A-e-gap e) (3*odd A) ∧ A.2.2 ≤ e ∧ 0 ≤ e := by
  unfold fitted mirrorFit positiveFit negativeFit band prob mean odd gap at *
  grind

theorem bandProduct (i : band x a) (j : band y b) : a*b ≤ x*y := by
  unfold band at *
  have h := mul_nonneg (show 0 ≤ x-a by grind) (show 0 ≤ y+b by grind)
  have k := mul_nonneg (show 0 ≤ x+a by grind) (show 0 ≤ y-b by grind)
  grind

theorem lowerProduct (i : 0 ≤ x) (j : x ≤ a) (k : 0 ≤ y) (l : y ≤ b) : x*y ≤ a*b := by
  have u := mul_le_mul_of_nonneg_left l i
  have v := mul_le_mul_of_nonneg_right j (show 0 ≤ b by grind)
  grind

theorem dataBounds (i : fitted e A) (k : band t (pole A-mean A)) (h : t ≤ gap e) :
    0 ≤ mean A-e-t ∧ mean A-e-t ≤ pole A-A.2.2 := by
  have q := constraints i
  unfold gap band at *
  grind

theorem comparison (i : fitted e A) (j : fitted e B) (k : close (left A B) (right A B) t)
    (p : t ≤ gap e) :
    (gap e-t)*(mean A+mean B-2*e-gap e-t) ≤ 9*t := by
  have f := marginals i
  have g := marginals j
  have c := (covarianceTV k f.1 g.1 f.2 g.2).2
  have h := dataBounds i (firstTwo k).1 p
  have l := dataBounds j (firstTwo k).2 p
  have x := lowerProduct h.1 h.2 l.1 l.2
  have y := bandProduct (constraints i).2.1 (constraints j).2.1
  have z := covariances A B
  grind

theorem finiteMargin (i : fitted e A) (j : fitted e B) (k : close (left A B) (right A B) t)
    (p : t ≤ gap e) : (gap e-t)*(1-e-t) ≤ 9*t := by
  have h := comparison i j k p
  have a := (constraints i).1
  have b := (constraints j).1
  have l : 1-e-t ≤ mean A+mean B-2*e-gap e-t := by unfold gap; grind
  have m := mul_le_mul_of_nonneg_left l (show 0 ≤ gap e-t by grind)
  grind

theorem margin (i : fitted e A) (j : fitted e B) (k : close (left A B) (right A B) t)
    (p : e ≤ 4/15) : gap e*(1-e) ≤ t*(10-e+gap e) := by
  by_cases h : t ≤ gap e
  · have m := finiteMargin i j k h
    have y : 0 ≤ t := by have := (firstTwo k).1; unfold band at *; grind
    have w := mul_nonneg y y
    grind
  have z : 0 ≤ gap e := by unfold gap; grind
  have l := lowerProduct z (show gap e ≤ t by grind) (show 0 ≤ 1-e by grind)
    (show 1-e ≤ 10-e+gap e by grind)
  exact l

theorem obstruction (i : fitted e A) (j : fitted e B) (k : left A B=right A B) :
    4/15 ≤ e := by
  apply Classical.byContradiction
  intro r
  have v : close (left A B) (right A B) 0 := by rw [k]; unfold close band; grind
  have h := margin i j v (by grind)
  have m := mul_pos (show 0 < gap e by unfold gap; grind) (show 0 < 1-e by grind)
  grind

def limitColumn (R : Type) [Field R] := (((1:R),(19/30:R)),((79/90:R),(4/15:R)))

theorem calibratedLimit (k : 4/15 ≤ e) : fitted e (limitColumn R) := by
  simp only [fitted,limitColumn,mirrorFit,positiveFit,negativeFit,prob,band]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem sameLimit : left (limitColumn R) (limitColumn R)=right (limitColumn R) (limitColumn R) := by
  simp only [left,right,limitColumn,mean,pole,Prod.mk.injEq]
  grind

theorem overlap :
    (∃ A B, fitted e A ∧ fitted e B ∧ left A B=right A B) ↔ 4/15 ≤ e := by
  constructor
  · rintro ⟨A,B,i,j,k⟩
    exact obstruction i j k
  intro p
  exact ⟨_,_,calibratedLimit p,calibratedLimit p,sameLimit⟩

/- Error bounds for the single event of opposite signs. -/
def opposite (p q : R) := p*(1-q)+(1-p)*q
def event (P : R × R × R) := P.1+P.2.1-2*P.2.2

theorem mirrorRate (i : mirrorFit e p) (j : mirrorFit e q) (k : e ≤ 1/10) :
    2*(9/10+e)*(1/10-e) ≤ opposite p q := by
  unfold mirrorFit prob band at *
  have a := mul_nonneg (show 0 ≤ 9/10+e-p by grind) (show 0 ≤ 2*q-1 by grind)
  have b := mul_nonneg (show 0 ≤ 9/10+e-q by grind) (show 0 ≤ 2*(9/10+e)-1 by grind)
  unfold opposite
  grind

theorem negativeRate (i : negativeFit e p) (j : negativeFit e q) (k : e ≤ 1/10) :
    opposite p q ≤ 2*e*(1-e) := by
  unfold negativeFit prob band at *
  have a := mul_nonneg (show 0 ≤ e-p by grind) (show 0 ≤ 1-2*q by grind)
  have b := mul_nonneg (show 0 ≤ e-q by grind) (show 0 ≤ 1-2*e by grind)
  unfold opposite
  grind

theorem positiveRate (i : positiveFit e p) (j : positiveFit e q) (k : e ≤ 1/10) :
    opposite p q ≤ 2*e*(1-e) := by
  have u : ∀ x, positiveFit e x → negativeFit e (1-x) := by
    unfold positiveFit negativeFit prob band
    grind
  have a := negativeRate (u _ i) (u _ j) k
  unfold opposite at *
  grind

theorem eventBounds (i : fitted e A) (j : fitted e B) (k : e ≤ 1/10) :
    2*(9/10+e)*(1/10-e) ≤ event (left A B) ∧ event (right A B) ≤ 2*e*(1-e) := by
  have a := mirrorRate i.1 j.1 k
  have b := mirrorRate i.2.1 j.2.1 k
  have c := positiveRate i.2.2.1 j.2.2.1 k
  have d := negativeRate i.2.2.2 j.2.2.2 k
  simp only [opposite,event,left,right,mean,pole] at *
  grind

theorem eventGap (i : fitted e A) (j : fitted e B) (k : e ≤ 1/10) :
    9/50-18*e/5 ≤ event (left A B)-event (right A B) := by
  have a := eventBounds i j k
  grind

def extreme (e : R) := ((9/10+e,9/10+e),(1-e,e))

theorem eventSharp (i : 0 ≤ e) (j : e ≤ 1/10) :
    fitted e (extreme e) ∧
    event (left (extreme e) (extreme e))-event (right (extreme e) (extreme e))=9/50-18*e/5 := by
  simp only [fitted,mirrorFit,positiveFit,negativeFit,band,prob,left,right,event,mean,pole,extreme]
  refine ⟨⟨?_,?_,?_,?_⟩,?_⟩ <;> grind

theorem eventOverlap :
    (∃ A B, fitted e A ∧ fitted e B ∧ event (left A B)=event (right A B)) ↔ 1/20 ≤ e := by
  constructor
  · rintro ⟨A,B,i,j,k⟩
    by_cases p : 1/10 < e
    · grind
    have h := eventGap i j (by grind)
    rw [k] at h
    grind
  intro h
  have f : fitted e (extreme (1/20)) := by
    simp only [fitted,mirrorFit,positiveFit,negativeFit,prob,band,extreme]
    refine ⟨?_,?_,?_,?_⟩ <;> grind
  have a := (eventSharp (e:=(1/20:R)) (by grind) (by grind)).2
  exact ⟨_,_,f,f,by grind⟩

/-- With conditional errors, u and v are the two second plus probabilities. -/
def conditional (p u v : R) := p*(1-u)+(1-p)*v

theorem mirrorConditional (i : mirrorFit a p) (j : mirrorFit b u) (k : mirrorFit b v) :
    9/50-4*a/5-b ≤ conditional p u v := by
  unfold mirrorFit prob band at *
  have x := mul_le_mul_of_nonneg_left j.2.2 i.1.1
  have y := mul_le_mul_of_nonneg_left k.2.1 (show 0 ≤ 1-p by grind)
  unfold conditional
  grind

theorem poleConditional (i : positiveFit a p) (j : positiveFit b u) (k : prob v) (h : b ≤ 1) :
    conditional p u v ≤ a+(1-a)*b := by
  unfold positiveFit prob band at *
  have x := mul_le_mul_of_nonneg_left j.2.1 i.1.1
  have y := mul_le_mul_of_nonneg_left k.2 (show 0 ≤ 1-p by grind)
  have z := mul_nonneg (show 0 ≤ p-1+a by grind) (show 0 ≤ 1-b by grind)
  unfold conditional
  grind

theorem minusConditional (i : negativeFit a p) (j : prob u) (k : negativeFit b v) (l : b ≤ 1) :
    conditional p u v ≤ a+(1-a)*b := by
  have h : positiveFit a (1-p) := by unfold negativeFit positiveFit prob band at *; grind
  have w : positiveFit b (1-v) := by unfold negativeFit positiveFit prob band at *; grind
  have t := poleConditional h w (show prob (1-u) by unfold prob at *; grind) l
  unfold conditional at *
  grind

theorem conditionalSharp (p : 0 ≤ a) (q : a ≤ 1/10) (i : 0 ≤ b) (j : b ≤ 1/10) :
    mirrorFit a (9/10+a) ∧ mirrorFit b (9/10+b) ∧ mirrorFit b (9/10-b) ∧
    positiveFit a (1-a) ∧ positiveFit b (1-b) ∧
    negativeFit a a ∧ negativeFit b b ∧
    conditional (9/10+a) (9/10+b) (9/10-b)=9/50-4*a/5-b ∧
    conditional (1-a) (1-b) 1=a+(1-a)*b ∧ conditional a 0 b=a+(1-a)*b := by
  unfold mirrorFit positiveFit negativeFit prob band conditional
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> grind

/- Act on a bit computed in time. The same output event is measured
   in both populations, with the same target present. -/
def act (p x y : R) := (1-p)*x+p*y

def timely (launch delay gate : R) := launch+delay < gate
def output (launch delay gate alt p x y out : R) :=
  (timely launch delay gate ∧ out=act p x y) ∨
  (¬ timely launch delay gate ∧ out=alt)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem effect (p q x y : R) : act p x y-act q x y=(p-q)*(y-x) := by
  unfold act
  grind

theorem singleDrift (i : prob p) (j : band a (u-x)) (k : band a (v-y)) :
    band a (act p u v-act p x y) := by
  have w : 0 ≤ 1-p := by unfold prob at i; grind
  have m := mul_le_mul_of_nonneg_left j.1 w
  have n := mul_le_mul_of_nonneg_left j.2 w
  have h := mul_le_mul_of_nonneg_left k.1 i.1
  have t := mul_le_mul_of_nonneg_left k.2 i.1
  unfold band act
  grind

theorem drift (i : prob p) (j : prob q)
    (k : band a (u-x)) (l : band a (v-y)) (m : band b (c-x)) (n : band b (d-y)) :
    band (a+b) (act p u v-act q c d-(p-q)*(y-x)) := by
  have r := singleDrift i k l
  have s := singleDrift j m n
  rw [← effect]
  unfold band at *
  grind

theorem robustActuation (i : prob p) (j : prob q)
    (k : band a (u-x)) (l : band a (v-y)) (m : band b (c-x)) (n : band b (d-y))
    (z : g ≤ p-q) (r : x ≤ y) : g*(y-x)-a-b ≤ act p u v-act q c d := by
  have h := (drift i j k l m n).1
  have t := mul_le_mul_of_nonneg_right z (show 0 ≤ y-x by grind)
  grind

variable {launch delay gate alt outL outR : R}

omit [LE R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem live (i : timely launch delay gate)
    (j : output launch delay gate alt p x y outL)
    (k : output launch delay gate alt q x y outR) :
    outL-outR=(p-q)*(y-x) := by
  unfold output at *
  have h := effect p q x y
  grind

theorem locked (i : gate ≤ launch+delay)
    (j : output launch delay gate alt p x y outL)
    (k : output launch delay gate alt q u v outR) :
    outL=alt ∧ outR=alt := by
  unfold output timely at *
  grind

theorem storage {extra : R} (i : gate ≤ launch+delay) (j : launch+delay < gate+extra)
    {oldL oldR : R}
    (m : output launch delay gate alt p x y oldL)
    (n : output launch delay gate alt q x y oldR)
    (h : output launch delay (gate+extra) alt p x y outL)
    (k : output launch delay (gate+extra) alt q x y outR) :
    oldL=oldR ∧ outL-outR=(p-q)*(y-x) := by
  obtain ⟨l,r⟩ := locked i m n
  exact ⟨l.trans r.symm,live j h k⟩

theorem binaryRouting (i : output launch delay gate alt (9/50) 0 1 outL)
    (j : output launch delay gate alt 0 0 1 outR) :
    (timely launch delay gate → (1+outL-outR)/2=59/100) ∧
    (¬timely launch delay gate → (1+outL-outR)/2=1/2) := by
  constructor
  · intro k
    have m := live k i j
    grind
  · intro k
    unfold timely at k
    have m := locked (show gate ≤ launch+delay by grind) i j
    grind

theorem schedule (t : R) (i : 0 < t) :
    timely (7*t/2) (2*t) (6*t) ∧ ¬timely (11*t/2) (2*t) (6*t) ∧
    timely (11*t/2) (2*t) (9*t) ∧ ¬timely (4*t) (2*t) (6*t) := by
  unfold timely
  grind

/- Nonnegative cells and transfer through bounded recording errors. -/
def law (P : R × R × R) :=
  0 ≤ P.2.2 ∧ 0 ≤ P.1-P.2.2 ∧ 0 ≤ P.2.1-P.2.2 ∧ 0 ≤ 1-P.1-P.2.1+P.2.2

theorem productBounds (i : prob p) (j : prob q) :
    0 ≤ p*q ∧ p*q ≤ p ∧ p*q ≤ q ∧ p+q-1 ≤ p*q := by
  have a := mul_nonneg i.1 j.1
  have b := mul_le_mul_of_nonneg_left j.2 i.1
  have c := mul_le_mul_of_nonneg_right i.2 j.1
  have l := mul_nonneg (show 0 ≤ 1-p by unfold prob at i; grind)
    (show 0 ≤ 1-q by unfold prob at j; grind)
  grind

theorem productLaws (i : fitted e A) (j : fitted e B) :
    law (left A B) ∧ law (right A B) := by
  have x := productBounds i.1.1 j.1.1
  have y := productBounds i.2.1.1 j.2.1.1
  have z := productBounds i.2.2.1.1 j.2.2.1.1
  have w := productBounds i.2.2.2.1 j.2.2.2.1
  simp only [law,left,right,mean,pole]
  constructor <;> grind

theorem eventProbability (i : law P) : prob (event P) := by
  unfold law prob event at *
  grind

theorem eventError (i : close P Q a) : band a (event Q-event P) := by
  have m : prob (0:R) := by unfold prob; grind
  have n : prob (1:R) := by unfold prob; grind
  have h := i _ _ _ _ m n n m
  unfold score event band at *
  grind

theorem recordedEvent (i : fitted e A) (j : fitted e B) (k : e ≤ 1/10)
    (m : close (left A B) P a) (n : close (right A B) Q b) :
    9/50-18*e/5-a-b ≤ event P-event Q := by
  have h := eventGap i j k
  have x := (eventError m).1
  have y := (eventError n).2
  grind

theorem transfer (i : fitted e A) (j : fitted e B) (k : e ≤ 1/10)
    (m : close (left A B) P a) (n : close (right A B) Q b)
    (l : law P) (r : law Q) (s : x ≤ y)
    {α β : R} (w : band α (u-x)) (z : band α (v-y)) (g : band β (c-x)) (o : band β (d-y)) :
    (9/50-18*e/5-a-b)*(y-x)-α-β ≤ act (event P) u v-act (event Q) c d :=
  robustActuation (eventProbability l) (eventProbability r)
    w z g o (recordedEvent i j k m n) s

#check prob
#print axioms prob
#check band
#print axioms band
#check mirrorFit
#print axioms mirrorFit
#check positiveFit
#print axioms positiveFit
#check negativeFit
#print axioms negativeFit
#check fitted
#print axioms fitted
#check mean
#print axioms mean
#check odd
#print axioms odd
#check pole
#print axioms pole
#check left
#print axioms left
#check right
#print axioms right
#check cov
#print axioms cov
#check score
#print axioms score
#check close
#print axioms close
#check gap
#print axioms gap
#check firstTwo
#print axioms firstTwo
#check offset
#print axioms offset
#check midpoint
#print axioms midpoint
#check covarianceTV
#print axioms covarianceTV
#check marginals
#print axioms marginals
#check covariances
#print axioms covariances
#check constraints
#print axioms constraints
#check bandProduct
#print axioms bandProduct
#check lowerProduct
#print axioms lowerProduct
#check dataBounds
#print axioms dataBounds
#check comparison
#print axioms comparison
#check finiteMargin
#print axioms finiteMargin
#check margin
#print axioms margin
#check obstruction
#print axioms obstruction
#check limitColumn
#print axioms limitColumn
#check calibratedLimit
#print axioms calibratedLimit
#check sameLimit
#print axioms sameLimit
#check overlap
#print axioms overlap
#check opposite
#print axioms opposite
#check event
#print axioms event
#check mirrorRate
#print axioms mirrorRate
#check negativeRate
#print axioms negativeRate
#check positiveRate
#print axioms positiveRate
#check eventBounds
#print axioms eventBounds
#check eventGap
#print axioms eventGap
#check extreme
#print axioms extreme
#check eventSharp
#print axioms eventSharp
#check eventOverlap
#print axioms eventOverlap
#check conditional
#print axioms conditional
#check mirrorConditional
#print axioms mirrorConditional
#check poleConditional
#print axioms poleConditional
#check minusConditional
#print axioms minusConditional
#check conditionalSharp
#print axioms conditionalSharp
#check act
#print axioms act
#check timely
#print axioms timely
#check output
#print axioms output
#check effect
#print axioms effect
#check singleDrift
#print axioms singleDrift
#check drift
#print axioms drift
#check robustActuation
#print axioms robustActuation
#check live
#print axioms live
#check locked
#print axioms locked
#check storage
#print axioms storage
#check binaryRouting
#print axioms binaryRouting
#check schedule
#print axioms schedule
#check law
#print axioms law
#check productBounds
#print axioms productBounds
#check productLaws
#print axioms productLaws
#check eventProbability
#print axioms eventProbability
#check eventError
#print axioms eventError
#check recordedEvent
#print axioms recordedEvent
#check transfer
#print axioms transfer

end CalibrationAction
