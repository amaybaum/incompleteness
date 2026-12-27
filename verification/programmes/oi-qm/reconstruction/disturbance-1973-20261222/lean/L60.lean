import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Path i and marker j index the four slots, false for 0 and true for 1.
   Pair coordinates represent the real and imaginary parts of an amplitude.
   The common input factor 1/sqrt(2) is accounted for in the read weights. -/
namespace OccupiedMarker

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b x y s t u v : R} {ph : R × R}

def plus (z w : R × R) := (z.1+w.1,z.2+w.2)
def scale (t : R) (z : R × R) := (t*z.1,t*z.2)
def times (z w : R × R) := (z.1*w.1-z.2*w.2,z.1*w.2+z.2*w.1)
def norm (z : R × R) := z.1*z.1+z.2*z.2
def unit (ph : R × R) := norm ph=1
def marker (a b : R) := a*a+b*b=1
def sign (s : R) := s*s=1

def source (a b : R) (ph : R × R) (i j : Bool) :=
  scale (if j then b else a) (if i then ph else (1,0))

def mark (P : Bool → Bool → R × R) (i j : Bool) := P i (if i then !j else j)
def packet (a b : R) (ph : R × R) := mark (source a b ph)

def path (P : Bool → Bool → R × R) (t : R) (i : Bool) :=
  plus (P i false) (scale t (P i true))

def histories (P : Bool → Bool → R × R) (s t : R) :=
  plus (path P t false) (scale s (path P t true))

def complementary (P : Bool → Bool → R × R) (s t : R) :=
  norm (histories P s t)/8
def recorded (P : Bool → Bool → R × R) (s t : R) :=
  (norm (path P t false)+norm (scale s (path P t true)))/8

def direct (P : Bool → Bool → R × R) :=
  ((norm (P false false)/2,norm (P false true)/2),
   (norm (P true false)/2,norm (P true true)/2))
def table (F : R → R → R) :=
  ((F 1 1,F 1 (-1)),(F (-1) 1,F (-1) (-1)))
def law (T : (R × R) × (R × R)) :=
  0 ≤ T.1.1 ∧ 0 ≤ T.1.2 ∧ 0 ≤ T.2.1 ∧ 0 ≤ T.2.2 ∧
  T.1.1+T.1.2+T.2.1+T.2.2=1
def first (T : (R × R) × (R × R)) := T.1.1+T.1.2
def second (T : (R × R) × (R × R)) := T.1.1+T.2.1
def agree (T : (R × R) × (R × R)) := T.1.1+T.2.2

def fresh (T : (R × R) × (R × R)) :=
  ((first T*second T,first T*(1-second T)),
   ((1-first T)*second T,(1-first T)*(1-second T)))

def formula (c x s t : R) := (1+t*c)*(1+s*t*x)/4
def observed (a b : R) (ph : R × R) := table (complementary (packet a b ph))

omit [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem reversal (P : Bool → Bool → R × R) : mark (mark P)=P := by
  funext i j
  cases i <;> cases j <;> rfl

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem composition (z w : R × R) : norm (times z w)=norm z*norm w := by
  simp only [times,norm]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem weighted (t : R) (z : R × R) : norm (scale t z)=t*t*norm z := by
  simp only [scale,norm]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem cross (z w : R × R) :
    norm (plus z w)=norm z+norm w+2*(z.1*w.1+z.2*w.2) := by
  simp only [plus,norm]
  grind

theorem recordingCost (P : Bool → Bool → R × R) (s t : R) :
    complementary P s t-recorded P s t =
      s*((path P t false).1*(path P t true).1+(path P t false).2*(path P t true).2)/4 := by
  unfold complementary recorded histories
  rw [cross]
  simp only [scale]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem cut (P : Bool → Bool → R × R) (s t : R) :
    histories P s t =
    plus (plus (P false false) (scale s (P true false)))
         (scale t (plus (P false true) (scale s (P true true)))) := by
  simp only [histories,path,scale,plus,Prod.mk.injEq]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem branches (a b t : R) (ph : R × R) :
    path (packet a b ph) t false=(a+t*b,0) ∧
    path (packet a b ph) t true=scale (b+t*a) ph := by
  simp [packet,mark,source,path,scale,plus]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem factor (a b s : R) (ph : R × R) (h : sign t) :
    histories (packet a b ph) s t =
      times (a+t*b,0) (plus (1,0) (scale (s*t) ph)) := by
  unfold histories
  rw [(branches a b t ph).1,(branches a b t ph).2]
  have k : b+t*a=t*(a+t*b) := by
    have u := congrArg (fun z => z*b) h
    unfold sign at h
    grind
  rw [k]
  simp only [times,plus,scale,Prod.mk.injEq]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem markerTerm (k : marker a b) (h : sign t) :
    norm (a+t*b,(0:R))=1+t*(2*a*b) ∧ (b+t*a)*(b+t*a)=1+t*(2*a*b) := by
  unfold sign at h
  unfold marker at k
  have u := congrArg (fun z => z*b*b) h
  have v := congrArg (fun z => z*a*a) h
  simp only [norm]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem phaseTerm (k : unit ph) (h : sign s) :
    norm (plus (1,0) (scale s ph))=2*(1+s*ph.1) := by
  rw [cross,weighted]
  unfold sign at h
  unfold unit at k
  rw [k,h]
  simp only [norm,scale]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem combineSign (i : sign s) (j : sign t) : sign (s*t) := by
  unfold sign at *
  have h := congrArg (fun z => z*t*t) i
  grind

theorem joint (k : marker a b) (m : unit ph) (i : sign s) (j : sign t) :
    complementary (packet a b ph) s t=formula (2*a*b) ph.1 s t := by
  unfold complementary
  rw [factor a b s ph j,composition,(markerTerm k j).1,phaseTerm m (combineSign i j)]
  unfold formula
  grind

theorem pathRead (k : marker a b) (m : unit ph) (i : sign s) (j : sign t) :
    recorded (packet a b ph) s t=(1+t*(2*a*b))/4 := by
  unfold recorded
  rw [(branches a b t ph).1,(branches a b t ph).2,weighted,weighted]
  rw [(markerTerm k j).1,(markerTerm k j).2]
  unfold sign at i
  unfold unit at m
  rw [i,m]
  grind

theorem tableLaw (k : marker a b) (m : unit ph) :
    observed a b ph=table (formula (2*a*b) ph.1) := by
  have i : sign (1:R) := by unfold sign; grind
  have j : sign (-1:R) := by unfold sign; grind
  simp only [observed,table,joint k m i i,joint k m i j,joint k m j i,joint k m j j]

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem weightNonneg (P : Bool → Bool → R × R) (s t : R) :
    0 ≤ complementary P s t := by
  have i := square (histories P s t).1
  have j := square (histories P s t).2
  unfold complementary norm
  grind

theorem total (c x : R) :
    (table (formula c x)).1.1+(table (formula c x)).1.2+
    (table (formula c x)).2.1+(table (formula c x)).2.2=1 := by
  simp only [table,formula]
  grind

theorem normalized (k : marker a b) (m : unit ph) : law (observed a b ph) := by
  refine ⟨weightNonneg _ _ _,weightNonneg _ _ _,weightNonneg _ _ _,weightNonneg _ _ _,?_⟩
  rw [tableLaw k m]
  exact total _ _

theorem statistics (k : marker a b) (m : unit ph) :
    first (observed a b ph)=(1+2*a*b*ph.1)/2 ∧
    second (observed a b ph)=(1+2*a*b)/2 ∧ agree (observed a b ph)=(1+ph.1)/2 := by
  rw [tableLaw k m]
  simp only [first,second,agree,table,formula]
  grind

theorem sorted (c x s t : R) : formula c x s t=((1+t*c)/2)*((1+s*t*x)/2) := by
  unfold formula
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem directLaw (a b : R) (m : unit ph) :
    direct (packet a b ph)=((a*a/2,b*b/2),(b*b/2,a*a/2)) := by
  have i : packet a b ph true false=scale b ph := rfl
  have j : packet a b ph true true=scale a ph := rfl
  have h : packet a b ph false false=scale a (1,0) := rfl
  have g : packet a b ph false true=scale b (1,0) := rfl
  unfold direct
  unfold unit at m
  simp only [i,j,h,g,weighted,m,Prod.mk.injEq]
  simp only [norm]
  grind

theorem directCheck (k : marker a b) (m : unit ph) :
    law (direct (packet a b ph)) ∧ first (direct (packet a b ph))=1/2 ∧
    second (direct (packet a b ph))=1/2 ∧ agree (direct (packet a b ph))=a*a := by
  rw [directLaw a b m]
  have i := square a
  have j := square b
  unfold marker at k
  simp only [law,first,second,agree]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem contrast (k : marker a b) :
    (a*a-b*b)*(a*a-b*b)+(2*a*b)*(2*a*b)=1 := by
  unfold marker at k
  have i := congrArg (fun z => z*z) k
  grind

theorem blank (m : unit ph) :
    observed 1 0 ph=(((1+ph.1)/4,(1-ph.1)/4),((1-ph.1)/4,(1+ph.1)/4)) ∧
    first (observed 1 0 ph)=1/2 ∧ second (observed 1 0 ph)=1/2 ∧
    agree (direct (packet 1 0 ph))=1 := by
  have h : marker (1:R) 0 := by unfold marker; grind
  rw [tableLaw h m,directLaw 1 0 m]
  simp only [table,formula,first,second,agree,Prod.mk.injEq]
  grind

theorem exchanged (m : unit ph) :
    fresh (observed 1 0 ph)=((1/4,1/4),(1/4,1/4)) ∧
    agree (fresh (observed 1 0 ph))=1/2 := by
  have h := blank m
  simp only [fresh,agree,h.2.1,h.2.2.1,Prod.mk.injEq]
  grind

theorem blankRecorded (m : unit ph) :
    table (recorded (packet 1 0 ph))=((1/4,1/4),(1/4,1/4)) := by
  have k : marker (1:R) 0 := by unfold marker; grind
  have i : sign (1:R) := by unfold sign; grind
  have j : sign (-1:R) := by unfold sign; grind
  simp only [table,pathRead k m i i,pathRead k m i j,pathRead k m j i,pathRead k m j j,Prod.mk.injEq]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem bypassFactor (a b s t : R) (ph : R × R) :
    histories (source a b ph) s t=times (a+t*b,0) (plus (1,0) (scale s ph)) := by
  simp [histories,source,path,scale,plus,times]
  grind

theorem secondContact (k : marker a b) (m : unit ph) (i : sign s) (j : sign t) :
    complementary (mark (packet a b ph)) s t=(1+t*(2*a*b))*(1+s*ph.1)/4 := by
  unfold packet
  rw [reversal]
  unfold complementary
  rw [bypassFactor,composition,(markerTerm k j).1,phaseTerm m i]
  grind

theorem unsortedReturn (k : marker a b) (m : unit ph) :
    first (table (complementary (mark (packet a b ph))))=(1+ph.1)/2 := by
  have i : sign (1:R) := by unfold sign; grind
  have j : sign (-1:R) := by unfold sign; grind
  simp only [first,table,secondContact k m i i,secondContact k m i j]
  grind

theorem controls :
    agree (observed (1:R) 0 (1,0))=1 ∧ agree (observed (1:R) 0 (-1,0))=0 ∧
    agree (observed (1:R) 0 (3/5,4/5))=4/5 ∧
    first (observed (3/5:R) (4/5) (3/5,4/5))=197/250 ∧
    first (table (complementary (mark (packet (3/5:R) (4/5) (3/5,4/5)))))=4/5 := by
  have i : unit ((1:R),0) := by simp only [unit,norm]; grind
  have j : unit ((-1:R),0) := by simp only [unit,norm]; grind
  have k : unit ((3/5:R),4/5) := by simp only [unit,norm]; grind
  have u : marker (1:R) 0 := by unfold marker; grind
  have v : marker (3/5:R) (4/5) := by unfold marker; grind
  rw [(statistics u i).2.2,(statistics u j).2.2,(statistics u k).2.2,
    (statistics v k).1,unsortedReturn v k]
  grind

/-- A single local amplitude row, summing over both orthogonal slots
    of the partner. Exchanging path and marker exchanges the arguments. -/
def localWeight (P : Bool → Bool → R × R) (u v : R × R) :=
  (norm (plus (times u (P false false)) (times v (P true false)))+
   norm (plus (times u (P false true)) (times v (P true true))))/2

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem symmetric (ph : R × R) : (fun i j => packet 1 0 ph j i)=packet 1 0 ph := by
  funext i j
  cases i <;> cases j <;> simp [packet,mark,source,scale] <;> grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem localBoth (m : unit ph) (u v : R × R) :
    localWeight (packet 1 0 ph) u v=(norm u+norm v)/2 ∧
    localWeight (fun i j => packet 1 0 ph j i) u v=(norm u+norm v)/2 := by
  rw [symmetric]
  have h : norm (times v ph)=norm v := by
    rw [composition]
    unfold unit at m
    rw [m]
    grind
  simp [localWeight,packet,mark,source,times,norm,scale,plus] at h ⊢
  grind

def delay (z : R × R) (P : Bool → Bool → R × R) (i j : Bool) :=
  if i then times z (P i j) else P i j

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem phaseReturn (a b : R) (z ph : R × R) :
    mark (delay z (packet a b ph))=source a b (times z ph) := by
  funext i j
  cases i <;> cases j <;> simp [packet,delay,mark,source,scale,times] <;> grind

theorem composed {z : R × R} (k : marker a b) (m : unit ph) (n : unit z) :
    first (table (complementary (mark (delay z (packet a b ph)))))=
      (1+z.1*ph.1-z.2*ph.2)/2 := by
  have h : unit (times z ph) := by
    unfold unit at *
    rw [composition,m,n]
    grind
  have p := unsortedReturn k h
  unfold packet at p
  rw [reversal] at p
  rw [phaseReturn,p]
  simp only [times]
  grind

/-- Copy the current marker basis bit into an initially blank register.
    Fix the copy branch k and retain the original two bits. -/
def tagged (P : Bool → Bool → R × R) (k i j : Bool) :=
  if j=k then P i j else (0,0)

def copied (P : Bool → Bool → R × R) (s t : R) :=
  complementary (mark (tagged P false)) s t+complementary (mark (tagged P true)) s t

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem copyBranches (a b s t : R) (ph : R × R) :
    histories (mark (tagged (packet a b ph) false)) s t=plus (a,0) (scale (s*t*b) ph) ∧
    histories (mark (tagged (packet a b ph) true)) s t=plus (t*b,0) (scale (s*a) ph) := by
  simp [histories,tagged,path,mark,packet,source,scale,plus]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem timesSign (h : sign s) (x : R) : (s*x)*(s*x)=x*x := by
  unfold sign at h
  have t := congrArg (fun z => z*x*x) h
  grind

theorem copyLaw (k : marker a b) (m : unit ph) (i : sign s) (j : sign t) :
    copied (packet a b ph) s t=(1+s*t*(2*a*b)*ph.1)/4 := by
  unfold copied complementary
  rw [(copyBranches a b s t ph).1,(copyBranches a b s t ph).2,cross,cross,weighted,weighted]
  unfold unit at m
  rw [m,timesSign (combineSign i j),timesSign i]
  have h := timesSign j b
  unfold marker at k
  simp only [norm,scale]
  grind

theorem copyTotals (k : marker a b) (m : unit ph) :
    first (table (copied (packet a b ph)))=1/2 ∧
    second (table (copied (packet a b ph)))=1/2 ∧
    agree (table (copied (packet a b ph)))=(1+2*a*b*ph.1)/2 := by
  have i : sign (1:R) := by unfold sign; grind
  have j : sign (-1:R) := by unfold sign; grind
  simp only [first,second,agree,table,copyLaw k m i i,copyLaw k m i j,
    copyLaw k m j i,copyLaw k m j j]
  grind

#check plus
#print axioms plus
#check scale
#print axioms scale
#check times
#print axioms times
#check norm
#print axioms norm
#check unit
#print axioms unit
#check marker
#print axioms marker
#check sign
#print axioms sign
#check source
#print axioms source
#check mark
#print axioms mark
#check packet
#print axioms packet
#check path
#print axioms path
#check histories
#print axioms histories
#check complementary
#print axioms complementary
#check recorded
#print axioms recorded
#check direct
#print axioms direct
#check table
#print axioms table
#check law
#print axioms law
#check first
#print axioms first
#check second
#print axioms second
#check agree
#print axioms agree
#check fresh
#print axioms fresh
#check formula
#print axioms formula
#check observed
#print axioms observed
#check reversal
#print axioms reversal
#check composition
#print axioms composition
#check weighted
#print axioms weighted
#check cross
#print axioms cross
#check recordingCost
#print axioms recordingCost
#check cut
#print axioms cut
#check branches
#print axioms branches
#check factor
#print axioms factor
#check markerTerm
#print axioms markerTerm
#check phaseTerm
#print axioms phaseTerm
#check combineSign
#print axioms combineSign
#check joint
#print axioms joint
#check pathRead
#print axioms pathRead
#check tableLaw
#print axioms tableLaw
#check square
#print axioms square
#check weightNonneg
#print axioms weightNonneg
#check total
#print axioms total
#check normalized
#print axioms normalized
#check statistics
#print axioms statistics
#check sorted
#print axioms sorted
#check directLaw
#print axioms directLaw
#check directCheck
#print axioms directCheck
#check contrast
#print axioms contrast
#check blank
#print axioms blank
#check exchanged
#print axioms exchanged
#check blankRecorded
#print axioms blankRecorded
#check bypassFactor
#print axioms bypassFactor
#check secondContact
#print axioms secondContact
#check unsortedReturn
#print axioms unsortedReturn
#check controls
#print axioms controls
#check localWeight
#print axioms localWeight
#check symmetric
#print axioms symmetric
#check localBoth
#print axioms localBoth
#check delay
#print axioms delay
#check phaseReturn
#print axioms phaseReturn
#check composed
#print axioms composed
#check tagged
#print axioms tagged
#check copied
#print axioms copied
#check copyBranches
#print axioms copyBranches
#check timesSign
#print axioms timesSign
#check copyLaw
#print axioms copyLaw
#check copyTotals
#print axioms copyTotals

end OccupiedMarker
