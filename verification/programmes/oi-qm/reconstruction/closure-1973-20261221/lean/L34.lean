import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- One subnormalized affine branch of a contact on the ball.
   A row (A,B,u,v) means its north and south pole values followed
   by the two horizontal slopes. All tests score the original input. -/
namespace ReturnFidelity

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {P X Y Z U : R × R × R × R}

def line (L : R × R × R × R) (x y z : R) :=
  (L.1*(1+z)+L.2.1*(1-z))/2+L.2.2.1*x+L.2.2.2*y

def score (P X Y Z : R × R × R × R) (x y z : R) :=
  (line P x y z+x*line X x y z+y*line Y x y z+z*line Z x y z)/2

def trine (s : R) (f : R → R → R → R) :=
  (f 1 0 0 + f (-1/2) (s/2) 0 + f (-1/2) (-s/2) 0)/3

def poles (f : R → R → R → R) := (f 0 0 1+f 0 0 (-1))/2

def fidelity (P X Y Z : R × R × R × R) :=
  (3*(P.1+P.2.1)+2*X.2.2.1+2*Y.2.2.2+Z.1-Z.2.1)/12

def linear (E : (R → R → R → R) → R) :=
  ∀ (f g : R → R → R → R) (c : R),
    E (fun x y z => f x y z+c*g x y z)=E f+c*E g

def isotropic (E : (R → R → R → R) → R) :=
  (∀ t, E (fun _ _ _ => t)=t) ∧
  E (fun x _ _ => x)=0 ∧ E (fun _ y _ => y)=0 ∧ E (fun _ _ z => z)=0 ∧
  E (fun x _ _ => x*x)=1/3 ∧ E (fun _ y _ => y*y)=1/3 ∧ E (fun _ _ z => z*z)=1/3 ∧
  E (fun x y _ => x*y)=0 ∧ E (fun x _ z => x*z)=0 ∧ E (fun _ y z => y*z)=0

theorem trineMean {s : R} (h : s*s=3) (P X Y Z : R × R × R × R) :
    trine s (score P X Y Z)=(P.1+P.2.1+X.2.2.1+Y.2.2.2)/4 := by
  have k := congrArg (fun t => t*Y.2.2.2) h
  unfold trine score line
  grind

theorem poleMean (P X Y Z : R × R × R × R) :
    poles (score P X Y Z)=(P.1+P.2.1+Z.1-Z.2.1)/4 := by
  unfold poles score line
  grind

/-- The mean identity needs linear averaging and the displayed moments,
    without any additional distributional assumptions. -/
theorem average {E : (R → R → R → R) → R} (add : linear E) (mom : isotropic E)
    (P X Y Z : R × R × R × R) : E (score P X Y Z)=fidelity P X Y Z := by
  obtain ⟨a,b,c,d,e,f,g,h,i,j⟩ := mom
  have expand : score P X Y Z = fun x y z =>
      (P.1+P.2.1)/4 +
      ((2*P.2.2.1+X.1+X.2.1)/4)*x + ((2*P.2.2.2+Y.1+Y.2.1)/4)*y +
      ((P.1-P.2.1+Z.1+Z.2.1)/4)*z +
      (X.2.2.1/2)*(x*x) + (Y.2.2.2/2)*(y*y) + ((Z.1-Z.2.1)/4)*(z*z) +
      ((X.2.2.2+Y.2.2.1)/2)*(x*y) +
      ((X.1-X.2.1+2*Z.2.2.1)/4)*(x*z) + ((Y.1-Y.2.1+2*Z.2.2.2)/4)*(y*z) := by
    funext x y z
    unfold score line
    grind
  rw [expand]
  unfold linear at add
  simp only [add,a,b,c,d,e,f,g,h,i,j]
  unfold fidelity
  grind

theorem quadrature {E : (R → R → R → R) → R} (add : linear E) (mom : isotropic E)
    {s : R} (h : s*s=3) (P X Y Z : R × R × R × R) :
    E (score P X Y Z)=(2*trine s (score P X Y Z)+poles (score P X Y Z))/3 := by
  rw [average add mom,trineMean h,poleMean]
  unfold fidelity
  grind

def size (x y z : R) := x*x+y*y+z*z

def positive (P X Y Z : R × R × R × R) :=
  ∀ x y z, size x y z ≤ 1 → 0 ≤ line P x y z ∧
    size (line X x y z) (line Y x y z) (line Z x y z) ≤ line P x y z*line P x y z

def coordinate (P U : R × R × R × R) :=
  ∀ x y z, size x y z ≤ 1 → -line P x y z ≤ line U x y z ∧ line U x y z ≤ line P x y z

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem zeroSquare {x : R} (h : x*x=0) : x=0 := by
  by_cases p : 0 < x
  · have := mul_pos p p
    grind
  · by_cases n : x < 0
    · have := mul_pos (show 0 < -x by grind) (show 0 < -x by grind)
      grind
    · grind

theorem doubleZero {x y : R} (h : x*x+y*y ≤ 0) : x=0 ∧ y=0 := by
  have p := square x
  have q := square y
  exact ⟨zeroSquare (by grind),zeroSquare (by grind)⟩

theorem between {p x : R} (low : 0 ≤ p) (h : x*x ≤ p*p) :
    -p ≤ x ∧ x ≤ p := by
  by_cases l : x < -p
  · have := mul_pos (show 0 < -x-p by grind) (show 0 < -x+p by grind)
    grind
  · by_cases u : p < x
    · have := mul_pos (show 0 < x-p by grind) (show 0 < x+p by grind)
      grind
    · grind

theorem axes (h : positive P X Y Z) :
    coordinate P X ∧ coordinate P Y ∧ coordinate P Z := by
  refine ⟨?_,?_,?_⟩ <;> intro x y z b <;>
    obtain ⟨lo,hi⟩ := h x y z b <;> apply between lo <;>
    have i := square (line X x y z) <;> have j := square (line Y x y z) <;>
    have k := square (line Z x y z) <;> unfold size at hi <;> grind

/-- A nonnegative affine form on one meridian. -/
def arc (A B u : R) :=
  ∀ x z, x*x+z*z ≤ 1 → 0 ≤ (A*(1+z)+B*(1-z))/2+u*x

theorem binaryForm {A B u : R} (h : arc A B u) (t s : R) :
    0 ≤ A*t*t+B*s*s+2*u*t*s := by
  let d := t*t+s*s
  by_cases e : d=0
  · have z := doubleZero (x := t) (y := s) (by unfold d at e; grind)
    rw [z.1,z.2]
    grind
  · let v := d⁻¹
    have inv : d*v=1 := Field.mul_inv_cancel e
    let x := 2*t*s*v
    let z := (t*t-s*s)*v
    have unit : x*x+z*z=1 := by
      have k := congrArg (fun r => r*r) inv
      unfold d at k
      unfold x z
      grind
    have q := h x z (by grind)
    have big : 0 ≤ d := by
      have a := square t
      have b := square s
      unfold d
      grind
    have p := mul_nonneg big q
    have k : d*x=2*t*s := by
      unfold x
      rw [CommSemiring.mul_comm (2*t*s),← Semiring.mul_assoc,inv,Semiring.one_mul]
    have l : d*z=t*t-s*s := by
      unfold z
      rw [CommSemiring.mul_comm (t*t-s*s),← Semiring.mul_assoc,inv,Semiring.one_mul]
    have eq : d*((A*(1+z)+B*(1-z))/2+u*x) = A*t*t+B*s*s+2*u*t*s := by
      have m : d=t*t+s*s := rfl
      have i := congrArg (fun r => u*r) k
      have j := congrArg (fun r => (A-B)*r) l
      have w := congrArg (fun r => (A+B)*r) m
      grind
    rw [eq] at p
    exact p

/-- Also valid at a zero pole mass. No limiting argument is needed. -/
theorem arcCap {A B u : R} (h : arc A B u) : u*u ≤ A*B := by
  have a := h 0 1 (by grind)
  have b := h 0 (-1) (by grind)
  by_cases k : A*B < u*u
  · by_cases p : 0 < A
    · have x := binaryForm h (-u) A
      have g := mul_pos p (show 0 < u*u-A*B by grind)
      grind
    · by_cases q : 0 < B
      · have x := binaryForm h B (-u)
        have g := mul_pos q (show 0 < u*u-A*B by grind)
        grind
      · have x := binaryForm h 1 (-u)
        have z : A=0 := by grind
        have w : B=0 := by grind
        rw [z,w] at x k
        grind
  · grind

theorem projected (h : coordinate P U) {a b : R} (disk : a*a+b*b ≤ 1) :
    (U.2.2.1*a+U.2.2.2*b)*(U.2.2.1*a+U.2.2.2*b) ≤ P.1*P.2.1 := by
  apply arcCap
  intro x z meridian
  have e := mul_le_mul_of_nonneg_right disk (square x)
  have plus := (h (a*x) (b*x) z (by unfold size; grind)).1
  have minus := (h (-(a*x)) (-(b*x)) z (by unfold size; grind)).2
  unfold line at plus minus
  grind

/-- A second meridian test on the coefficient pair obtains its
    squared norm without dividing by a possibly zero radius. -/
theorem rowCap (h : coordinate P U) {r : R} (lo : 0 ≤ r) (k : r*r=P.1*P.2.1) :
    U.2.2.1*U.2.2.1+U.2.2.2*U.2.2.2 ≤ r*r := by
  have a : arc (r-U.2.2.1) (r+U.2.2.1) (-U.2.2.2) := by
    intro x z meridian
    have b := projected h (a := z) (b := x) (by grind)
    rw [← k] at b
    have e := (between lo b).2
    grind
  have e := arcCap a
  grind

theorem slopeLoss (h : coordinate P Z) :
    P.2.2.1*P.2.2.1+Z.2.2.1*Z.2.2.1 ≤ P.1*P.2.1+Z.1*Z.2.1 ∧
    P.2.2.2*P.2.2.2+Z.2.2.2*Z.2.2.2 ≤ P.1*P.2.1+Z.1*Z.2.1 := by
  have a : arc (P.1-Z.1) (P.2.1-Z.2.1) (P.2.2.1-Z.2.2.1) := by
    intro x z u
    have k := (h x 0 z (by unfold size; grind)).2
    unfold line at k
    grind
  have b : arc (P.1+Z.1) (P.2.1+Z.2.1) (P.2.2.1+Z.2.2.1) := by
    intro x z u
    have k := (h x 0 z (by unfold size; grind)).1
    unfold line at k
    grind
  have c : arc (P.1-Z.1) (P.2.1-Z.2.1) (P.2.2.2-Z.2.2.2) := by
    intro y z u
    have k := (h 0 y z (by unfold size; grind)).2
    unfold line at k
    grind
  have d : arc (P.1+Z.1) (P.2.1+Z.2.1) (P.2.2.2+Z.2.2.2) := by
    intro y z u
    have k := (h 0 y z (by unfold size; grind)).1
    unfold line at k
    grind
  have i := arcCap a
  have j := arcCap b
  have k := arcCap c
  have l := arcCap d
  grind

theorem zeroEffects (h : coordinate P Z) (n : Z.1=P.1) (s : Z.2.1= -P.2.1) :
    P.2.2.1=0 ∧ P.2.2.2=0 ∧ Z.2.2.1=0 ∧ Z.2.2.2=0 := by
  obtain ⟨a,b⟩ := slopeLoss h
  rw [n,s] at a b
  have p := doubleZero (x := P.2.2.1) (y := Z.2.2.1) (by grind)
  have q := doubleZero (x := P.2.2.2) (y := Z.2.2.2) (by grind)
  exact ⟨p.1,q.1,p.2,q.2⟩

theorem atPoles (h : positive P X Y Z) :
    (0 ≤ P.1 ∧ size X.1 Y.1 Z.1 ≤ P.1*P.1) ∧
    (0 ≤ P.2.1 ∧ size X.2.1 Y.2.1 Z.2.1 ≤ P.2.1*P.2.1) := by
  have north (L : R × R × R × R) : line L 0 0 1=L.1 := by unfold line; grind
  have south (L : R × R × R × R) : line L 0 0 (-1)=L.2.1 := by unfold line; grind
  constructor
  · have p := h 0 0 1 (by unfold size; grind)
    simpa only [north] using p
  · have p := h 0 0 (-1) (by unfold size; grind)
    simpa only [south] using p

theorem fourBounds (h : positive P X Y Z) {r : R} (lo : 0 ≤ r) (k : r*r=P.1*P.2.1) :
    X.2.2.1 ≤ r ∧ Y.2.2.2 ≤ r ∧ Z.1 ≤ P.1 ∧ -P.2.1 ≤ Z.2.1 := by
  obtain ⟨a,b,_⟩ := axes h
  obtain ⟨⟨np,n⟩,⟨sp,s⟩⟩ := atPoles h
  unfold size at n s
  have x := rowCap a lo k
  have y := rowCap b lo k
  refine ⟨(between lo ?_).2,(between lo ?_).2,(between np ?_).2,(between sp ?_).1⟩
  · have := square X.2.2.2; grind
  · have := square Y.2.2.1; grind
  · have := square X.1
    have := square Y.1
    grind
  · have := square X.2.1
    have := square Y.2.1
    grind

def aligned (P X Y Z : R × R × R × R) (r : R) :=
  P.2.2.1=0 ∧ P.2.2.2=0 ∧ X=(0,0,r,0) ∧ Y=(0,0,0,r) ∧ Z=(P.1,-P.2.1,0,0)

theorem rigid (h : positive P X Y Z) {r : R} (lo : 0 ≤ r) (k : r*r=P.1*P.2.1)
    (xx : X.2.2.1=r) (yy : Y.2.2.2=r) (n : Z.1=P.1) (s : Z.2.1= -P.2.1) :
    aligned P X Y Z r := by
  obtain ⟨a,b,c⟩ := axes h
  obtain ⟨p,q,u,v⟩ := zeroEffects c n s
  have x := rowCap a lo k
  have y := rowCap b lo k
  rw [xx] at x
  rw [yy] at y
  have off := doubleZero (x := X.2.2.2) (y := Y.2.2.1) (by grind)
  obtain ⟨⟨_,j⟩,⟨_,l⟩⟩ := atPoles h
  rw [n] at j
  rw [s] at l
  unfold size at j l
  have north := doubleZero (x := X.1) (y := Y.1) (by grind)
  have south := doubleZero (x := X.2.1) (y := Y.2.1) (by grind)
  refine ⟨p,q,?_,?_,?_⟩
  · exact Prod.ext north.1 (Prod.ext south.1 (Prod.ext xx off.1))
  · exact Prod.ext north.2 (Prod.ext south.2 (Prod.ext off.2 yy))
  · exact Prod.ext n (Prod.ext s (Prod.ext u v))

theorem optimal (h : positive P X Y Z) {r : R} (lo : 0 ≤ r) (k : r*r=P.1*P.2.1) :
    fidelity P X Y Z ≤ (P.1+P.2.1+r)/3 ∧
    (fidelity P X Y Z=(P.1+P.2.1+r)/3 ↔ aligned P X Y Z r) := by
  have caps := fourBounds h lo k
  unfold fidelity
  refine ⟨by grind,?_,?_⟩
  · intro eq
    exact rigid h lo k (by grind) (by grind) (by grind) (by grind)
  · rintro ⟨_,_,x,y,z⟩
    rw [x,y,z]
    dsimp only
    grind

theorem attainable {A B r : R} (p : 0 ≤ A) (q : 0 ≤ B) (k : r*r=A*B) :
    positive (A,B,0,0) (0,0,r,0) (0,0,0,r) (A,-B,0,0) ∧
    aligned (A,B,0,0) (0,0,r,0) (0,0,0,r) (A,-B,0,0) r := by
  refine ⟨?_,rfl,rfl,rfl,rfl,rfl⟩
  intro x y z u
  have zz := between (p := (1:R)) (x := z) (by grind)
    (by have := square x; have := square y; unfold size at u; grind)
  have a := mul_nonneg p (show 0 ≤ 1+z by grind)
  have b := mul_nonneg q (show 0 ≤ 1-z by grind)
  have d := mul_nonneg (square r) (show 0 ≤ 1-size x y z by grind)
  have t := congrArg (fun w => w*(1-z*z)) k
  simp only [line,size]
  unfold size at d
  grind

theorem splitScore {f g A B C D r t : R} (n : A+C=1) (s : B+D=1)
    (a : f ≤ (A+B+r)/3) (b : g ≤ (C+D+t)/3) :
    f+g ≤ (2+r+t)/3 ∧ (f+g=(2+r+t)/3 ↔ f=(A+B+r)/3 ∧ g=(C+D+t)/3) := by
  have e : (2+r+t)/3=(A+B+r)/3+(C+D+t)/3 := by
    rw [show C=1-A by grind,show D=1-B by grind]
    grind
  rw [e]
  have sum (f g x y : R) (p : f ≤ x) (q : g ≤ y) :
      f+g ≤ x+y ∧ (f+g=x+y ↔ f=x ∧ g=y) := by grind
  exact sum f g _ _ a b

theorem both {Q U V W : R × R × R × R}
    (h : positive P X Y Z) (j : positive Q U V W)
    (n : P.1+Q.1=1) (s : P.2.1+Q.2.1=1)
    {r t : R} (lo : 0 ≤ r) (k : r*r=P.1*P.2.1) (low : 0 ≤ t) (l : t*t=Q.1*Q.2.1) :
    fidelity P X Y Z + fidelity Q U V W ≤ (2+r+t)/3 ∧
    (fidelity P X Y Z + fidelity Q U V W=(2+r+t)/3 ↔
      aligned P X Y Z r ∧ aligned Q U V W t) := by
  obtain ⟨a,b⟩ := optimal h lo k
  obtain ⟨c,d⟩ := optimal j low l
  rw [← b,← d]
  exact splitScore n s a c

theorem efficiency {A B r t d : R} (p : 0 ≤ A) (u : A ≤ 1) (q : 0 ≤ B) (v : B ≤ 1)
    (nr : 0 ≤ r) (nt : 0 ≤ t) (nd : 0 ≤ d)
    (a : r*r=A*B) (b : t*t=(1-A)*(1-B)) (k : d*d+(A-B)*(A-B)=1) :
    r+t ≤ d ∧ (r+t=d ↔ A=B ∨ A+B=1) := by
  let L := A*(1-A)+B*(1-B)
  let w := (A-B)*(1-A-B)
  have id : L*L-(2*r*t)*(2*r*t)=w*w := by
    have e : r*r*(t*t)=A*B*((1-A)*(1-B)) := by rw [a,b]
    unfold L w
    grind
  have pos : 0 ≤ L := by
    have x := mul_nonneg p (show 0 ≤ 1-A by grind)
    have y := mul_nonneg q (show 0 ≤ 1-B by grind)
    unfold L
    grind
  have bound := (between (x := 2*r*t) pos (by have := square w; grind)).2
  have defect : d*d-(r+t)*(r+t)=L-2*r*t := by unfold L; grind
  have hi := (between (x := r+t) nd (by grind)).2
  refine ⟨hi,?_,?_⟩
  · intro e
    have z : L=2*r*t := by rw [e] at defect; grind
    have g : w=0 := zeroSquare (by rw [z] at id; grind)
    unfold w at g
    grind
  · intro e
    have z : w=0 := by
      unfold w
      rcases e with e | e
      · rw [e]; grind
      · rw [show 1-A-B=0 by grind]; grind
    rw [z] at id
    have nonneg := mul_nonneg (show 0 ≤ 2*r by grind) nt
    have h := (between (x := L) nonneg (by grind)).2
    have g := (between (x := d) (show 0 ≤ r+t by grind) (by grind)).2
    grind

theorem guessLimit {A B r t d f : R} (p : 0 ≤ A) (u : A ≤ 1) (q : 0 ≤ B) (v : B ≤ 1)
    (nr : 0 ≤ r) (nt : 0 ≤ t) (nd : 0 ≤ d)
    (a : r*r=A*B) (b : t*t=(1-A)*(1-B)) (k : d*d+(A-B)*(A-B)=1)
    (cap : f ≤ (2+r+t)/3) :
    f ≤ (2+d)/3 ∧ (f=(2+d)/3 ↔ f=(2+r+t)/3 ∧ (A=B ∨ A+B=1)) := by
  obtain ⟨hi,eq⟩ := efficiency p u q v nr nt nd a b k
  rw [← eq]
  grind

/-- Reflection in the equatorial plane preserves the local positive
    cone. These branches have the same probabilities and trine score. -/
theorem reflected {A B r : R} (p : 0 ≤ A) (q : 0 ≤ B) (k : r*r=A*B)
    {s : R} (tri : s*s=3) :
    positive (A,B,0,0) (0,0,r,0) (0,0,0,r) (-A,B,0,0) ∧
    trine s (score (A,B,0,0) (0,0,r,0) (0,0,0,r) (-A,B,0,0))=(A+B+2*r)/4 ∧
    trine s (score (A,B,0,0) (0,0,r,0) (0,0,0,r) (A,-B,0,0))=(A+B+2*r)/4 ∧
    poles (score (A,B,0,0) (0,0,r,0) (0,0,0,r) (-A,B,0,0))=0 ∧
    poles (score (A,B,0,0) (0,0,r,0) (0,0,0,r) (A,-B,0,0))=(A+B)/2 := by
  constructor
  · intro x y z h
    have good := (attainable p q k).1 x y z h
    have e : line (-A,B,0,0) x y z= -line (A,-B,0,0) x y z := by
      simp only [line]
      grind
    rw [e]
    unfold size at good ⊢
    grind
  · rw [trineMean tri,trineMean tri,poleMean,poleMean]
    dsimp only
    grind

theorem benchmark {A B r t : R} (north : A=4/5) (south : B=1/5)
    (nr : 0 ≤ r) (nt : 0 ≤ t) (a : r*r=A*B) (b : t*t=(1-A)*(1-B)) :
    (1+A-B)/2=4/5 ∧ (1+r+t)/2=9/10 ∧ (2+r+t)/3=14/15 ∧ (1+r+t)/3=3/5 := by
  rw [north,south] at a b
  have i := (between (x := r) (p := 2/5) (by grind) (by grind)).2
  have j := (between (x := t) (p := 2/5) (by grind) (by grind)).2
  have l := (between (x := 2/5) nr (by grind)).2
  have m := (between (x := 2/5) nt (by grind)).2
  rw [north,south,show r=2/5 by grind,show t=2/5 by grind]
  grind

/-- Squared coefficient error in the stated two-pole row convention. -/
def deviation (P X Y Z : R × R × R × R) (r : R) :=
  size X.1 Y.1 (Z.1-P.1) + size X.2.1 Y.2.1 (Z.2.1+P.2.1) +
  (X.2.2.1-r)*(X.2.2.1-r)+X.2.2.2*X.2.2.2+Y.2.2.1*Y.2.2.1+(Y.2.2.2-r)*(Y.2.2.2-r) +
  P.2.2.1*P.2.2.1+Z.2.2.1*Z.2.2.1+P.2.2.2*P.2.2.2+Z.2.2.2*Z.2.2.2

theorem stability (h : positive P X Y Z) {r : R} (lo : 0 ≤ r) (k : r*r=P.1*P.2.1) :
    deviation P X Y Z r ≤ 24*(P.1+P.2.1)*((P.1+P.2.1+r)/3-fidelity P X Y Z) := by
  obtain ⟨a,b,c⟩ := axes h
  obtain ⟨⟨np,n⟩,⟨sp,s⟩⟩ := atPoles h
  obtain ⟨xx,yy,zn,zs⟩ := fourBounds h lo k
  have p := mul_nonneg (show 0 ≤ P.1-Z.1 by grind) (show 0 ≤ P.2.1+Z.2.1 by grind)
  have cap : deviation P X Y Z r ≤
      2*(P.1+P.2.1)*(P.1-Z.1+P.2.1+Z.2.1) + 2*r*(2*r-X.2.2.1-Y.2.2.2) := by
    have u := rowCap a lo k
    have v := rowCap b lo k
    have w := slopeLoss c
    unfold size at n s
    unfold deviation size
    grind
  have limit := (between (x := r) (p := P.1+P.2.1) (by grind)
    (by have := square (P.1-P.2.1); have := square r; grind)).2
  have slack := mul_nonneg (show 0 ≤ 2*(P.1+P.2.1)-r by grind)
    (show 0 ≤ 2*r-X.2.2.1-Y.2.2.2 by grind)
  have e : 24*(P.1+P.2.1)*((P.1+P.2.1+r)/3-fidelity P X Y Z) =
      2*(P.1+P.2.1)*(P.1-Z.1+P.2.1+Z.2.1+2*(2*r-X.2.2.1-Y.2.2.2)) := by
    unfold fidelity
    grind
  rw [e]
  grind

#check line
#print axioms line
#check score
#print axioms score
#check trine
#print axioms trine
#check poles
#print axioms poles
#check fidelity
#print axioms fidelity
#check linear
#print axioms linear
#check isotropic
#print axioms isotropic
#check trineMean
#print axioms trineMean
#check poleMean
#print axioms poleMean
#check average
#print axioms average
#check quadrature
#print axioms quadrature
#check size
#print axioms size
#check positive
#print axioms positive
#check coordinate
#print axioms coordinate
#check square
#print axioms square
#check zeroSquare
#print axioms zeroSquare
#check doubleZero
#print axioms doubleZero
#check between
#print axioms between
#check axes
#print axioms axes
#check arc
#print axioms arc
#check binaryForm
#print axioms binaryForm
#check arcCap
#print axioms arcCap
#check projected
#print axioms projected
#check rowCap
#print axioms rowCap
#check slopeLoss
#print axioms slopeLoss
#check zeroEffects
#print axioms zeroEffects
#check atPoles
#print axioms atPoles
#check fourBounds
#print axioms fourBounds
#check aligned
#print axioms aligned
#check rigid
#print axioms rigid
#check optimal
#print axioms optimal
#check attainable
#print axioms attainable
#check splitScore
#print axioms splitScore
#check both
#print axioms both
#check efficiency
#print axioms efficiency
#check guessLimit
#print axioms guessLimit
#check reflected
#print axioms reflected
#check benchmark
#print axioms benchmark
#check deviation
#print axioms deviation
#check stability
#print axioms stability

end ReturnFidelity
