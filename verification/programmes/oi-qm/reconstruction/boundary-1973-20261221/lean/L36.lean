import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- F z x i j gives first sign i and later x sign j on a common
   complete binary service. The signs s,a index the lotteries. -/
namespace SignedTangent

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] {F : R → R → Bool → Bool → R}

def sign (R : Type) [Field R] (i : Bool) : R := if i then 1 else -1

def sum4 (f : Bool → Bool → R) :=
  f true true+f true false+f false true+f false false

def table (f : Bool → Bool → R) :=
  sum4 f=1 ∧ ∀ i j, 0 ≤ f i j

def mass (d g : R) := (1+d+g)/2

/-- Left minus right, multiplied by the common lottery denominator. -/
def diff (F : R → R → Bool → Bool → R) (d g : R) (s a i j : Bool) :=
  d*F 0 (sign R a) i j + (mass d g-d)*F (-(sign R s)) 0 i j -
    F (-g*sign R s) (d*sign R a) i j - (mass d g-1)*F (sign R s) 0 i j

def tv (f : Bool → Bool → R) (r : R) :=
  ∀ Q : Bool → Bool → R, (∀ i j, 0 ≤ Q i j ∧ Q i j ≤ 1) →
    let z := sum4 (fun i j => Q i j*f i j);
    -r ≤ z ∧ z ≤ r

def zProb (F : R → R → Bool → Bool → R) (z : R) (i : Bool) :=
  F z 0 i true + F z 0 i false

def xProb (F : R → R → Bool → Bool → R) (x : R) (j : Bool) :=
  F 0 x true j + F 0 x false j

def pole (F : R → R → Bool → Bool → R) := zProb F 1 true - zProb F (-1) true

def equator (F : R → R → Bool → Bool → R) := xProb F 1 true - xProb F (-1) true

def axes (F : R → R → Bool → Bool → R) :=
  (∀ i, table (F (sign R i) 0)) ∧ ∀ j, table (F 0 (sign R j))

def tests (F : R → R → Bool → Bool → R) (d g : R) :=
  axes F ∧ ∀ s a, table (F (-g*sign R s) (d*sign R a))

def guess (F : R → R → Bool → Bool → R) := (zProb F 1 true + zProb F (-1) false)/2

def keep (F : R → R → Bool → Bool → R) := (xProb F 1 true + xProb F (-1) false)/2

/-- The score signs p,q select an event in each of the same four comparisons. -/
def side (p s : Bool) := if s then p else !p

def cell (F : R → R → Bool → Bool → R) (d g : R) (p q s a : Bool) :=
  diff F d g s a (side p s) (side q (!a))

def tilted (F : R → R → Bool → Bool → R) (d g : R) (p q s a : Bool) :=
  F (-g*sign R s) (d*sign R a) (side p s) (side q (!a))

def support (F : R → R → Bool → Bool → R) (d g : R) (p q : Bool) :=
  d*(sign R q*equator F)+g*(sign R p*pole F)

theorem marginals (h : axes F) (i : Bool) :
    zProb F (sign R i) true + zProb F (sign R i) false = 1 ∧
    xProb F (sign R i) true + xProb F (sign R i) false = 1 := by
  have z := (h.1 i).1
  have x := (h.2 i).1
  unfold sum4 at z x
  unfold zProb xProb
  grind

theorem centered (h : axes F) :
    pole F=2*guess F-1 ∧ equator F=2*keep F-1 := by
  have r := marginals h false
  simp only [sign,Bool.false_eq_true,if_false] at r
  unfold pole equator guess keep
  grind

theorem probabilitySquare (h : axes F) :
    (-1 ≤ pole F ∧ pole F ≤ 1) ∧ (-1 ≤ equator F ∧ equator F ≤ 1) := by
  have ok (i : Bool) :
      0 ≤ zProb F (sign R i) true ∧ zProb F (sign R i) true ≤ 1 ∧
      0 ≤ xProb F (sign R i) true ∧ xProb F (sign R i) true ≤ 1 := by
    have v := marginals h i
    have p := (h.1 i).2
    have q := (h.2 i).2
    unfold zProb xProb at *
    grind
  have a := ok true
  have b := ok false
  simp only [sign,if_true,Bool.false_eq_true,if_false] at a b
  unfold pole equator
  grind

theorem oriented (h : axes F) (p q : Bool) :
    zProb F (-1) p+zProb F 1 (!p)=1-sign R p*pole F ∧
    zProb F 1 p+zProb F (-1) (!p)=1+sign R p*pole F ∧
    xProb F 1 (!q)+xProb F (-1) q=1-sign R q*equator F := by
  have a := marginals h true
  have b := marginals h false
  simp only [sign,if_true,Bool.false_eq_true,if_false] at a b
  unfold pole equator
  refine ⟨?_,?_,?_⟩
  · cases p <;> simp [sign] <;> grind
  · cases p <;> simp [sign] <;> grind
  · cases q <;> simp [sign] <;> grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem paired (f : Bool → Bool → R) (i j : Bool) :
    f i j+f (!i) j=f true j+f false j ∧ f i j+f i (!j)=f i true+f i false := by
  constructor
  · cases i <;> simp <;> grind
  · cases j <;> simp <;> grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem collect (d g : R) (p q : Bool) (F : R → R → Bool → Bool → R) :
    sum4 (cell F d g p q) + sum4 (tilted F d g p q) =
    d*(xProb F 1 (!q)+xProb F (-1) q) +
    (mass d g-d)*(zProb F (-1) p+zProb F 1 (!p)) -
    (mass d g-1)*(zProb F 1 p+zProb F (-1) (!p)) := by
  unfold sum4 cell tilted diff xProb zProb
  rw [← (paired (F 0 1) p (!q)).1,← (paired (F 0 (-1)) p q).1,
      ← (paired (F (-1) 0) p q).2,← (paired (F 1 0) (!p) q).2,
      ← (paired (F 1 0) p q).2,← (paired (F (-1) 0) (!p) q).2]
  simp only [side,sign,if_true,Bool.false_eq_true,if_false,Bool.not_true,Bool.not_false,
    AddCommGroup.neg_neg]
  grind

theorem residual (h : axes F) (d g : R) (p q : Bool) :
    sum4 (cell F d g p q) + sum4 (tilted F d g p q) = 1-support F d g p q := by
  obtain ⟨a,b,c⟩ := oriented h p q
  rw [collect,c,a,b]
  unfold support mass
  grind

/-- e and w may vary with the lottery. w is a tilted-cell floor. -/
def slack (F : R → R → Bool → Bool → R) (d g : R) (p q : Bool)
    (e w : Bool → Bool → R) (s a : Bool) :=
  cell F d g p q s a + mass d g*e s a + (tilted F d g p q s a - w s a)

theorem account (h : axes F) (d g : R) (p q : Bool) (e w : Bool → Bool → R) :
    sum4 (slack F d g p q e w) =
    1+mass d g*sum4 e-sum4 w-support F d g p q := by
  have r := residual h d g p q
  unfold sum4 at *
  unfold slack
  grind

theorem sumBound {f : Bool → Bool → R} (lo : ∀ s a, 0 ≤ f s a) :
    0 ≤ sum4 f ∧ ∀ s a, f s a ≤ sum4 f := by
  have u := lo true true
  have v := lo true false
  have w := lo false true
  have x := lo false false
  unfold sum4
  refine ⟨by grind,?_⟩
  intro i j
  cases i <;> cases j <;> grind

variable {d g : R} {p q : Bool} {e w : Bool → Bool → R}

theorem stability (h : axes F)
    (k : ∀ s a, -(mass d g*e s a) ≤ cell F d g p q s a)
    (t : ∀ s a, w s a ≤ tilted F d g p q s a) :
    support F d g p q ≤ 1+mass d g*sum4 e-sum4 w ∧
    ∀ s a, slack F d g p q e w s a ≤ 1+mass d g*sum4 e-sum4 w-support F d g p q := by
  have r : ∀ s a, 0 ≤ slack F d g p q e w s a := by
    intro s a
    have a1 := k s a
    have a2 := t s a
    unfold slack
    grind
  have u := sumBound r
  rw [account h] at u
  exact ⟨by grind,u.2⟩

theorem equalityForces (h : axes F)
    (k : ∀ s a, -(mass d g*e s a) ≤ cell F d g p q s a)
    (t : ∀ s a, w s a ≤ tilted F d g p q s a)
    (eq : support F d g p q = 1+mass d g*sum4 e-sum4 w) :
    ∀ s a, cell F d g p q s a = -(mass d g*e s a) ∧ tilted F d g p q s a=w s a := by
  intro s a
  have r := (stability h k t).2 s a
  have i := k s a
  have j := t s a
  unfold slack at r
  grind

theorem equalityFrom (h : axes F)
    (eq : ∀ s a, cell F d g p q s a = -(mass d g*e s a) ∧ tilted F d g p q s a=w s a) :
    support F d g p q = 1+mass d g*sum4 e-sum4 w := by
  have zero (s a : Bool) : slack F d g p q e w s a=0 := by
    unfold slack
    rw [(eq s a).1,(eq s a).2]
    grind
  have r := account h d g p q e w
  unfold sum4 at r ⊢
  rw [zero,zero,zero,zero] at r
  grind

theorem eventBound {r : R} (h : tests F d g)
    (k : ∀ s a, -(mass d g*r) ≤ cell F d g p q s a) :
    support F d g p q ≤ 1+4*mass d g*r := by
  have t (s a : Bool) : 0 ≤ tilted F d g p q s a := (h.2 s a).2 _ _
  have u := (stability h.1 (e := fun _ _ => r) (w := fun _ _ => 0) k t).1
  unfold sum4 at u
  grind

theorem singleton {f : Bool → Bool → R} {r : R} (k : tv f r) (i j : Bool) :
    -r ≤ f i j ∧ f i j ≤ r := by
  let Q := fun x y : Bool => if x=i ∧ y=j then (1:R) else 0
  have t := k Q (by intro x y; unfold Q; split <;> grind)
  dsimp only at t
  cases i <;> cases j <;> simp [Q,sum4] at t <;> grind

theorem signedBound {r : R} (h : tests F d g)
    (k : ∀ s a, tv (diff F d g s a) (mass d g*r)) (p q : Bool) :
    support F d g p q ≤ 1+4*mass d g*r :=
  eventBound h (fun s a => (singleton (k s a) (side p s) (side q (!a))).1)

theorem rawScores {r : R} (h : tests F d g)
    (k : ∀ s a, -(mass d g*r) ≤ cell F d g true true s a) :
    d*keep F+g*guess F ≤ mass d g*(1+2*r) := by
  have t := eventBound h k
  unfold support at t
  rw [(centered h.1).1,(centered h.1).2] at t
  simp only [sign,if_true] at t
  unfold mass at *
  grind

theorem threeFifths {r : R} (h : tests F (4/5) (3/5))
    (k : ∀ s a, -(mass (4/5) (3/5)*r) ≤ cell F (4/5) (3/5) true true s a) :
    4*keep F+3*guess F ≤ 6+12*r := by
  have t := rawScores h k
  unfold mass at t
  grind

theorem fourFifths {r : R} (h : tests F (3/5) (4/5))
    (k : ∀ s a, -(mass (3/5) (4/5)*r) ≤ cell F (3/5) (4/5) true true s a) :
    3*keep F+4*guess F ≤ 6+12*r := by
  have t := rawScores h k
  unfold mass at t
  grind

theorem fiveThirteenths {r : R} (h : tests F (12/13) (5/13))
    (k : ∀ s a, -(mass (12/13) (5/13)*r) ≤ cell F (12/13) (5/13) true true s a) :
    12*keep F+5*guess F ≤ 15+30*r := by
  have t := rawScores h k
  unfold mass at t
  grind

theorem twelveThirteenths {r : R} (h : tests F (5/13) (12/13))
    (k : ∀ s a, -(mass (5/13) (12/13)*r) ≤ cell F (5/13) (12/13) true true s a) :
    5*keep F+12*guess F ≤ 15+30*r := by
  have t := rawScores h k
  unfold mass at t
  grind

def size [DecidableLE R] (x : R) := if 0 ≤ x then x else -x

variable [DecidableLE R]

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem orientation (x : R) : ∃ i : Bool, sign R i*x=size x := by
  unfold size
  split
  · exact ⟨true,by simp [sign]; grind⟩
  · exact ⟨false,by simp [sign]; grind⟩

theorem absoluteBound {r : R} (h : tests F d g)
    (k : ∀ s a, tv (diff F d g s a) (mass d g*r)) :
    d*size (equator F)+g*size (pole F) ≤ 1+2*(1+d+g)*r := by
  obtain ⟨p,hp⟩ := orientation (pole F)
  obtain ⟨q,hq⟩ := orientation (equator F)
  have t := signedBound h k p q
  unfold support mass at t
  rw [hp,hq] at t
  grind

/-- One-sided control of score drift from this comparison to the common scores C,B. -/
theorem drift {r C B u v : R} (h : tests F d g)
    (k : ∀ s a, tv (diff F d g s a) (mass d g*r)) (nd : 0 ≤ d) (ng : 0 ≤ g)
    (x : size C ≤ size (equator F)+u) (z : size B ≤ size (pole F)+v) :
    d*size C+g*size B ≤ 1+2*(1+d+g)*r+d*u+g*v := by
  have a := absoluteBound h k
  have b := mul_le_mul_of_nonneg_left x nd
  have c := mul_le_mul_of_nonneg_left z ng
  grind

/-- The service may depend on the tested direction when only the scores are shared. -/
theorem commonScores (menu : R → R → Prop) (r : R → R → R) (C B : R)
    (feasible : ∀ d g, menu d g → ∃ F : R → R → Bool → Bool → R,
      tests F d g ∧ equator F=C ∧ pole F=B ∧
      ∀ s a, tv (diff F d g s a) (mass d g*r d g)) :
    ∀ d g, menu d g → d*size C+g*size B ≤ 1+2*(1+d+g)*r d g := by
  intro d g j
  obtain ⟨F,h,x,z,v⟩ := feasible d g j
  rw [← x,← z]
  exact absoluteBound h v

#check sign
#print axioms sign
#check sum4
#print axioms sum4
#check table
#print axioms table
#check mass
#print axioms mass
#check diff
#print axioms diff
#check tv
#print axioms tv
#check zProb
#print axioms zProb
#check xProb
#print axioms xProb
#check pole
#print axioms pole
#check equator
#print axioms equator
#check axes
#print axioms axes
#check tests
#print axioms tests
#check guess
#print axioms guess
#check keep
#print axioms keep
#check side
#print axioms side
#check cell
#print axioms cell
#check tilted
#print axioms tilted
#check support
#print axioms support
#check marginals
#print axioms marginals
#check centered
#print axioms centered
#check probabilitySquare
#print axioms probabilitySquare
#check oriented
#print axioms oriented
#check paired
#print axioms paired
#check collect
#print axioms collect
#check residual
#print axioms residual
#check slack
#print axioms slack
#check account
#print axioms account
#check sumBound
#print axioms sumBound
#check stability
#print axioms stability
#check equalityForces
#print axioms equalityForces
#check equalityFrom
#print axioms equalityFrom
#check eventBound
#print axioms eventBound
#check singleton
#print axioms singleton
#check signedBound
#print axioms signedBound
#check rawScores
#print axioms rawScores
#check threeFifths
#print axioms threeFifths
#check fourFifths
#print axioms fourFifths
#check fiveThirteenths
#print axioms fiveThirteenths
#check twelveThirteenths
#print axioms twelveThirteenths
#check size
#print axioms size
#check orientation
#print axioms orientation
#check absoluteBound
#print axioms absoluteBound
#check drift
#print axioms drift
#check commonScores
#print axioms commonScores

end SignedTangent
