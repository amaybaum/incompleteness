import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A parity witness for two equal-mean ensembles, followed by a
   distinct tagged-mixture test for a clue and a continuation. -/
namespace JointAccess

variable {R X : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/-- u and v are the two conditional sign means. w is a parity mean. -/
def Compatible (u v w : R) : Prop :=
  u+v ≤ 1+w ∧ -u-v ≤ 1+w ∧ u-v ≤ 1-w ∧ -u+v ≤ 1-w

/-- The entries are the masses of ++, +−, −+, −− respectively. -/
def Joint (a b c d : R) : Prop :=
  0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ 0 ≤ d ∧ a+b+c+d = 1

theorem feasible (u v w : R) :
    Compatible u v w ↔ ∃ a b c d, Joint a b c d ∧
      u = a+b-c-d ∧ v = a-b+c-d ∧ w = a-b-c+d := by
  constructor
  · intro h
    obtain ⟨i,j,k,l⟩ := h
    refine ⟨(1+u+v+w)/4,(1+u-v-w)/4,(1-u+v-w)/4,(1-u-v+w)/4,?_⟩
    unfold Joint
    grind
  · rintro ⟨a,b,c,d,⟨p,q,r,s,m⟩,h,i,j⟩
    unfold Compatible
    grind

/-- A mathematical coupling for separate continuation kernels. -/
theorem product {u v : R} (lo : -1 ≤ u) (hi : u ≤ 1)
    (low : -1 ≤ v) (high : v ≤ 1) : Compatible u v (u*v) := by
  have a := mul_nonneg (show 0 ≤ 1-u by grind) (show 0 ≤ 1-v by grind)
  have b := mul_nonneg (show 0 ≤ 1+u by grind) (show 0 ≤ 1+v by grind)
  have c := mul_nonneg (show 0 ≤ 1-u by grind) (show 0 ≤ 1+v by grind)
  have d := mul_nonneg (show 0 ≤ 1+u by grind) (show 0 ≤ 1-v by grind)
  unfold Compatible
  grind

theorem bounded {u v w : R} (h : Compatible u v w) : -1 ≤ w ∧ w ≤ 1 := by
  obtain ⟨a,b,c,d⟩ := h
  grind

/-- Four prefix densities in the order x+,x−,y+,y−. -/
def wins (a b c d u v : R) :=
  a*(2+u+v)+b*(2-u-v)+c*(2+u-v)+d*(2-u+v)

def witness (a b c d w : R) := w*(a+b-c-d)

/-- Sixteen times the average correct mass minus twelve times
    the average prefix mass is bounded by four times the parity gap. -/
theorem point {a b c d u v w : R}
    (p : 0 ≤ a) (q : 0 ≤ b) (r : 0 ≤ c) (s : 0 ≤ d) (h : Compatible u v w) :
    wins a b c d u v - 3*(a+b+c+d) ≤ witness a b c d w := by
  obtain ⟨i,j,k,l⟩ := h
  have x := mul_le_mul_of_nonneg_left i p
  have y := mul_le_mul_of_nonneg_left j q
  have z := mul_le_mul_of_nonneg_left k r
  have t := mul_le_mul_of_nonneg_left l s
  unfold wins witness
  grind

theorem dominated {u v w x e : R} (h : Compatible u v w) (a : x ≤ e) (b : -x ≤ e) :
    w*x ≤ e := by
  obtain ⟨l,r⟩ := bounded h
  by_cases n : 0 ≤ x
  · have := mul_le_mul_of_nonneg_right r n
    grind
  · have := mul_le_mul_of_nonneg_right l (show 0 ≤ -x by grind)
    grind

def Integral (A : (X → R) → Prop) (I : (X → R) → R) : Prop :=
  ∀ f g, A f → A g →
    ((∀ x, f x ≤ g x) → I f ≤ I g) ∧
    ∀ a b : R, A (fun x => a*f x+b*g x) ∧
      I (fun x => a*f x+b*g x) = a*I f+b*I g

/-- The same four prefix densities and the same response functions
    are used for every continuation. Missing answers may be filled for
    an upper bound on the original correct score. -/
def Cut (A : (X → R) → Prop) (I : (X → R) → R)
    (a b c d u v w : X → R) (C m G : R) : Prop :=
  (∀ x, 0 ≤ a x ∧ 0 ≤ b x ∧ 0 ≤ c x ∧ 0 ≤ d x ∧ Compatible (u x) (v x) (w x)) ∧
  A (fun x => wins (a x) (b x) (c x) (d x) (u x) (v x)) ∧
  A (fun x => a x+b x+c x+d x) ∧
  A (fun x => witness (a x) (b x) (c x) (d x) (w x)) ∧
  16*C ≤ I (fun x => wins (a x) (b x) (c x) (d x) (u x) (v x)) ∧
  4*m = I (fun x => a x+b x+c x+d x) ∧
  4*G = I (fun x => witness (a x) (b x) (c x) (d x) (w x))

theorem parity {A : (X → R) → Prop} {I : (X → R) → R}
    {a b c d u v w : X → R} {C m G : R}
    (i : Integral A I) (h : Cut A I a b c d u v w C m G) : 4*C-3*m ≤ G := by
  obtain ⟨ok,hw,hm,hp,f,g,t⟩ := h
  obtain ⟨z,l⟩ := (i _ _ hw hm).2 1 (-3)
  have bound := (i _ _ z hp).1 (by
    intro x
    obtain ⟨n,p,q,r,s⟩ := ok x
    have := point n p q r s
    grind)
  rw [l] at bound
  grind

/-- Half variation of the two subprobability mixtures.
    No equality between their total masses is required. -/
theorem hidden {A : (X → R) → Prop} {I : (X → R) → R}
    {a b c d u v w e : X → R} {C m G D : R}
    (i : Integral A I) (h : Cut A I a b c d u v w C m G)
    (ae : A e) (positive : ∀ x, a x+b x-c x-d x ≤ e x)
    (negative : ∀ x, -(a x+b x-c x-d x) ≤ e x)
    (size : I e ≤ 4*D) : 4*C-3*m ≤ G ∧ G ≤ D := by
  refine ⟨parity i h,?_⟩
  obtain ⟨ok,_,_,hp,_,_,t⟩ := h
  have bnd := (i _ _ hp ae).1 (by
    intro x
    exact dominated (ok x).2.2.2.2 (positive x) (negative x))
  grind

/-- Correct and incorrect prefix masses, both unconditional. -/
def Accurate (p q e C m : R) : Prop :=
  p*q ≤ C+e ∧ m-C ≤ p*(1-q)+e

theorem robust {p q e C m : R} (h : Accurate p q e C m) :
    p*(4*q-3) ≤ 4*C-3*m+4*e := by
  obtain ⟨a,b⟩ := h
  grind

theorem unequal {p q e f C D m : R} (h : Accurate p q e C m)
    (k : Accurate p q f D m) :
    p*(4*q-3) ≤ 4*((C+D)/2)-3*m+2*e+2*f := by
  have := robust h
  have := robust k
  grind

/-- Agreement on the prefix has mass x, disagreement mass y on the
    first mixture. The second mixture uses z,t. Outside the prefix
    the parity statistic is zero. -/
theorem read {x y z t G d : R} (id : 2*G = (x-y)-(z-t))
    (agree : x ≤ z+d) (disagree : t ≤ y+d) : G ≤ d := by grind

theorem equalMass {x y z t G : R} (id : 2*G = (x-y)-(z-t))
    (eq : x+y = z+t) : G = x-z := by grind

/-- The observed parity gap, under common ideal event masses a,b. -/
theorem affine {x y z t G a b r s : R} (id : 2*G = (x-y)-(z-t))
    (x₁ : x ≤ a+r) (x₂ : b ≤ y+r)
    (y₁ : a ≤ z+s) (y₂ : t ≤ b+s) : G ≤ r+s := by
  exact read id (by grind) (by grind)

/-- Unequal marginal errors, allowing one disturbed read. -/
theorem disturbance {p q e k C D m G z : R} (first : Accurate p q e C m)
    (second : Accurate p q (e+k) D m)
    (joint : 4*((C+D)/2)-3*m ≤ G) (calibrated : G ≤ 2*z) :
    p*(4*q-3) ≤ 4*e+2*k+2*z := by
  have := unequal first second
  grind

theorem calibratedGap {a q : R} (positive : 0 ≤ a) (two : a*a = 2)
    (answer : 4*q = 2+a) : 13/100 < (8/25)*(4*q-3) := by
  by_cases h : a ≤ 45/32
  · have := mul_nonneg (show 0 ≤ 45/32-a by grind) (show 0 ≤ 45/32+a by grind)
    grind
  · grind

/-- In the target-coded ordering (both correct, only first,
    only second, neither), compare with the symmetric row
    (p/2,p/4,p/4,0). The outside-prefix mass is unchanged. -/
def Row (p q e z a b c d : R) : Prop :=
  0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ 0 ≤ d ∧ a+b+c+d = p ∧
  p*q ≤ a+b+e ∧ a+b ≤ p*q+e ∧ p*q ≤ a+c+e ∧ a+c ≤ p*q+e ∧
  ∀ x y t u : R, 0 ≤ x → x ≤ 1 → 0 ≤ y → y ≤ 1 → 0 ≤ t → t ≤ 1 → 0 ≤ u → u ≤ 1 →
    let delta := (a-p/2)*x + (b-p/4)*y + (c-p/4)*t + d*u
    delta ≤ z ∧ -delta ≤ z

/-- This table interpolates between the symmetric reference and
    a preparation-informed pair of perfect answers. -/
theorem build {p q e z r : R} (he : 0 ≤ e) (nr : 0 ≤ r) (ur : r ≤ p)
    (lower : p*(4*q-3) ≤ r+4*e) (upper : r ≤ p*(4*q-3)) (tv : r ≤ 2*z) :
    Row p q e z ((p+r)/2) ((p-r)/4) ((p-r)/4) 0 := by
  unfold Row
  refine ⟨by grind,by grind,by grind,by grind,by grind,by grind,by grind,by grind,by grind,?_⟩
  intro x y t u nx ux ny uy nt ut _ _
  have a := mul_nonneg nr nx
  have b := mul_nonneg nr ny
  have c := mul_nonneg nr nt
  have d := mul_le_mul_of_nonneg_left ux nr
  have f := mul_le_mul_of_nonneg_left uy nr
  have g := mul_le_mul_of_nonneg_left ut nr
  grind

/-- Exact compatibility frontier for the symmetric finite reference,
    for targets ranging from the common score to perfect answers. -/
theorem frontier {p q e z : R} (hp : 0 ≤ p) (hq : 3 ≤ 4*q) (uq : q ≤ 1)
    (he : 0 ≤ e) (hz : 0 ≤ z) :
    (∃ a b c d, Row p q e z a b c d) ↔ p*(4*q-3) ≤ 4*e+2*z := by
  constructor
  · rintro ⟨a,b,c,d,ha,hb,hc,hd,sum,lo,_,hi,_,close⟩
    have t := close 1 0 0 0 (by grind) (by grind) (by grind) (by grind)
      (by grind) (by grind) (by grind) (by grind)
    grind
  · intro cap
    have n := mul_nonneg hp (show 0 ≤ 4*q-3 by grind)
    have u := mul_le_mul_of_nonneg_left (show 4*q-3 ≤ 1 by grind) hp
    by_cases enough : p*(4*q-3) ≤ 4*e
    · exact ⟨_,_,_,_,build he (r := 0) (by grind) hp (by grind) n (by grind)⟩
    · exact ⟨_,_,_,_,build he (r := p*(4*q-3)-4*e) (by grind) (by grind)
        (by grind) (by grind) (by grind)⟩

/-- Averaging the two opposite signs exchanges the two pairs of
    agreement and disagreement cells on changing axis. -/
theorem reference (p r : R) :
    ((p+r)/2 + 0)/2 = (p+r)/4 ∧ ((p-r)/4+(p-r)/4)/2 = (p-r)/4 ∧
    2*((p+r)/4-(p-r)/4) = r := by grind

/-- Four full-trial events from the same two-sign read. -/
def Recorded (A : (X → R) → Prop) (I : (X → R) → R)
    (a b c d w : X → R) (x y z t : R) : Prop :=
  A (fun j => (a j+b j)*(1+w j)) ∧ A (fun j => (a j+b j)*(1-w j)) ∧
  A (fun j => (c j+d j)*(1+w j)) ∧ A (fun j => (c j+d j)*(1-w j)) ∧
  4*x = I (fun j => (a j+b j)*(1+w j)) ∧ 4*y = I (fun j => (a j+b j)*(1-w j)) ∧
  4*z = I (fun j => (c j+d j)*(1+w j)) ∧ 4*t = I (fun j => (c j+d j)*(1-w j))

theorem observed {A : (X → R) → Prop} {I : (X → R) → R}
    {a b c d w : X → R} {x y z t G : R} (i : Integral A I)
    (g : 4*G = I (fun j => witness (a j) (b j) (c j) (d j) (w j)))
    (r : Recorded A I a b c d w x y z t) :
    2*G = (x-y)-(z-t) := by
  obtain ⟨ax,ay,az,at₁,hx,hy,hz,ht⟩ := r
  obtain ⟨u,m⟩ := (i _ _ ax ay).2 1 (-1)
  obtain ⟨v,n⟩ := (i _ _ az at₁).2 1 (-1)
  have eq := ((i _ _ u v).2 (1/2) (-1/2)).2
  rw [m,n,←hx,←hy,←hz,←ht] at eq
  have id : (fun j => witness (a j) (b j) (c j) (d j) (w j)) =
      fun j => (1/2)*(1*((a j+b j)*(1+w j))+(-1)*((a j+b j)*(1-w j)))+
        (-1/2)*(1*((c j+d j)*(1+w j))+(-1)*((c j+d j)*(1-w j))) := by
    funext j
    unfold witness
    grind
  rw [id,eq] at g
  grind

/-- Full compatibility condition for a joint read. No equality of
    realized prefix masses or independence of the answers is assumed. -/
theorem twoPorts {A : (X → R) → Prop} {I : (X → R) → R}
    {a b c d u v w : X → R} {C D m G p q e k r x y z t i₀ i₁ : R}
    (i : Integral A I) (h : Cut A I a b c d u v w ((C+D)/2) m G)
    (rec : Recorded A I a b c d w x y z t)
    (first : Accurate p q e C m) (second : Accurate p q (e+k) D m)
    (x₁ : x ≤ i₀+r) (x₂ : i₁ ≤ y+r) (y₁ : i₀ ≤ z+r) (y₂ : t ≤ i₁+r) :
    p*(4*q-3) ≤ 4*e+2*k+2*r := by
  have id := observed i h.2.2.2.2.2.2 rec
  have bound := affine id x₁ x₂ y₁ y₂
  exact disturbance first second (parity i h) (by grind)

section Tagged

/-- Tagged comparison for a locked binary clue and a final answer.
    First argument of each table is the answer, second is the clue. -/
def cells (f : Bool → Bool → R) :=
  f true true + f true false + f false true + f false false

def onX (p n : Bool → Bool → R) :=
  p true true + p false true + n true false + n false false

def onY (p n : Bool → Bool → R) :=
  p true true + p true false + n false true + n false false

def clue (p n : Bool → Bool → R) := (onX p n - onX n p)/2

def early (p n : Bool → Bool → R) := (cells p + cells n)/2

def mistakes (p n : Bool → Bool → R) := onY n p / 2

def leftTag (xp xm v : Bool → Bool → R) := (10*cells v + 3*onX xp xm)/52

def rightTag (xp xm yp ym : Bool → Bool → R) :=
  (onY yp ym + 9*onY ym yp + 3*onX xm xp)/52

/-- Each answer-clue tag hides two recipes with the same affine mean. -/
theorem matched (d i a b c : R) :
    let f := fun x y => a+b*x+c*y
    (10*f (-3*i/5) (-4*d/5) + 3*f i 0)/13 =
      (f 0 d + 9*f 0 (-d) + 3*f (-i) 0)/13 := by
  dsimp only
  grind

/-- v d i is the probability of the tagged cell on the corresponding
    diagonal preparation. No assumption of equal mixture responses. -/
theorem identity (xp xm yp ym v : Bool → Bool → R) :
    26*(leftTag xp xm v - rightTag xp xm yp ym) =
      3*clue xp xm - early yp ym - 8*mistakes yp ym + 5*cells v := by
  unfold leftTag rightTag clue early mistakes onX onY cells
  grind

theorem clueCost (xp xm yp ym v : Bool → Bool → R)
    (ok : ∀ d i, 0 ≤ v d i) {g m r : R}
    (lo : g ≤ clue xp xm) (hi : early yp ym ≤ m)
    (tol : leftTag xp xm v - rightTag xp xm yp ym ≤ r) :
    3*g-m-26*r ≤ 8*mistakes yp ym := by
  have z := identity xp xm yp ym v
  have t : 0 ≤ cells v := by
    unfold cells
    have := ok true true
    have := ok true false
    have := ok false true
    have := ok false false
    grind
  grind

def sign (i : Bool) : R := if i then 1 else -1

def nominal (p x y : R) (d i : Bool) :=
  (p/4)*(1+(3/5)*sign i*x+(4/5)*sign d*y)

def rival (p x y : R) (d i : Bool) :=
  (p/4)*(1+(3/5)*sign i*x)*(1+sign d*y)

def diagonal (f : R → R → Bool → Bool → R) (d i : Bool) :=
  f (-3*sign i/5) (-4*sign d/5) d i

/-- The reference table saturates the clue versus disturbance bound. -/
theorem referenceTable (p : R) :
    let xp := nominal p 1 0
    let xm := nominal p (-1) 0
    let yp := nominal p 0 1
    let ym := nominal p 0 (-1)
    let v := diagonal (nominal p)
    clue xp xm = 3*p/5 ∧ early yp ym = p ∧ mistakes yp ym = p/10 ∧
    cells v = 0 ∧ leftTag xp xm v = rightTag xp xm yp ym := by
  simp only [clue,early,mistakes,leftTag,rightTag,onX,onY,cells,diagonal,nominal,
    sign,Bool.false_eq_true,↓reduceIte]
  grind

/-- The rival keeps the clue and sets the coded error to zero,
    at a strictly positive mixture gap whenever p is positive. -/
theorem rivalTable (p : R) :
    let xp := rival p 1 0
    let xm := rival p (-1) 0
    let yp := rival p 0 1
    let ym := rival p 0 (-1)
    let v := diagonal (rival p)
    clue xp xm = 3*p/5 ∧ early yp ym = p ∧ mistakes yp ym = 0 ∧
    cells v = 16*p/125 ∧ 26*(leftTag xp xm v-rightTag xp xm yp ym) = 36*p/25 := by
  simp only [clue,early,mistakes,leftTag,rightTag,onX,onY,cells,diagonal,rival,
    sign,Bool.false_eq_true,↓reduceIte]
  grind

end Tagged

#check Compatible
#print axioms Compatible
#check Joint
#print axioms Joint
#check feasible
#print axioms feasible
#check product
#print axioms product
#check bounded
#print axioms bounded
#check wins
#print axioms wins
#check witness
#print axioms witness
#check point
#print axioms point
#check dominated
#print axioms dominated
#check Integral
#print axioms Integral
#check Cut
#print axioms Cut
#check parity
#print axioms parity
#check hidden
#print axioms hidden
#check Accurate
#print axioms Accurate
#check robust
#print axioms robust
#check unequal
#print axioms unequal
#check read
#print axioms read
#check equalMass
#print axioms equalMass
#check affine
#print axioms affine
#check disturbance
#print axioms disturbance
#check calibratedGap
#print axioms calibratedGap
#check Row
#print axioms Row
#check build
#print axioms build
#check frontier
#print axioms frontier
#check reference
#print axioms reference
#check Recorded
#print axioms Recorded
#check observed
#print axioms observed
#check twoPorts
#print axioms twoPorts
#check cells
#print axioms cells
#check onX
#print axioms onX
#check onY
#print axioms onY
#check clue
#print axioms clue
#check early
#print axioms early
#check mistakes
#print axioms mistakes
#check leftTag
#print axioms leftTag
#check rightTag
#print axioms rightTag
#check matched
#print axioms matched
#check identity
#print axioms identity
#check clueCost
#print axioms clueCost
#check sign
#print axioms sign
#check nominal
#print axioms nominal
#check rival
#print axioms rival
#check diagonal
#print axioms diagonal
#check referenceTable
#print axioms referenceTable
#check rivalTable
#print axioms rivalTable

end JointAccess
