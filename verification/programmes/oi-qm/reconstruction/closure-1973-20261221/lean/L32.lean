import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Two complex modes, real and imaginary quadratures.
   A finite mixture will mean an actual weighted list of unit waves. -/
namespace WaveBall

variable {R I : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def roots (R : Type) [Field R] [LE R] :=
  ∀ x : R, 0 ≤ x → ∃ y : R, 0 ≤ y ∧ y*y=x

def pair (a b : R) := a*a+b*b
def size (x y z : R) := x*x+y*y+z*z
def dot (x y z X Y Z : R) := x*X+y*Y+z*Z

def power (a b c d : R) := pair a b+pair c d
def sx (a b c d : R) := 2*(a*c+b*d)
def sy (a b c d : R) := 2*(a*d-b*c)
def sz (a b c d : R) := pair a b-pair c d

def represents (a b c d x y z : R) :=
  power a b c d=1 ∧ sx a b c d=x ∧ sy a b c d=y ∧ sz a b c d=z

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

theorem sizeLaw (x y z : R) :
    0 ≤ size x y z ∧ (size x y z=0 ↔ x=0 ∧ y=0 ∧ z=0) := by
  have a := square x
  have b := square y
  have c := square z
  unfold size
  refine ⟨by grind,?_,?_⟩
  · intro e
    exact ⟨zeroSquare (by grind),zeroSquare (by grind),zeroSquare (by grind)⟩
  · grind

theorem vacuum {a b c d : R} (h : power a b c d=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by
  have p := (sizeLaw a b c).1
  have q := square d
  unfold power pair at h
  unfold size at p
  have z := (sizeLaw a b c).2.mp (by unfold size; grind)
  exact ⟨z.1,z.2.1,z.2.2,zeroSquare (by grind)⟩

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem sphere (a b c d : R) :
    size (sx a b c d) (sy a b c d) (sz a b c d)=power a b c d*power a b c d := by
  unfold size sx sy sz power pair
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem unit {a b c d x y z : R} (h : represents a b c d x y z) : size x y z=1 := by
  obtain ⟨p,rfl,rfl,rfl⟩ := h
  rw [sphere,p,Semiring.one_mul]

theorem unitBound {x y z : R} (h : size x y z ≤ 1) : -1 ≤ z ∧ z ≤ 1 := by
  have a := square x
  have b := square y
  unfold size at h
  by_cases l : z < -1
  · have := mul_pos (show 0 < -1-z by grind) (show 0 < 1-z by grind)
    grind
  · by_cases g : 1 < z
    · have := mul_pos (show 0 < z-1 by grind) (show 0 < z+1 by grind)
      grind
    · grind

theorem liftPoint (rt : roots R) {x y z : R} (h : size x y z=1) :
    ∃ a c d, 0 ≤ a ∧ represents a 0 c d x y z := by
  have lo := (unitBound (x := x) (y := y) (z := z) (by grind)).1
  unfold size at h
  by_cases south : z= -1
  · have p := square x
    rw [south] at h
    have q := square y
    have r : x=0 := zeroSquare (by grind)
    have s : y=0 := zeroSquare (by grind)
    refine ⟨0,1,0,?_⟩
    unfold represents power sx sy sz pair
    grind
  · obtain ⟨a,na,ha⟩ := rt ((1+z)/2) (by grind)
    have nz : 2*a ≠ 0 := by
      intro e
      have f : a=0 := by grind
      rw [f] at ha
      grind
    let v := (2*a)⁻¹
    have inv : 2*a*v=1 := Field.mul_inv_cancel nz
    let c := x*v
    let d := y*v
    have h₁ : 2*a*c=x := by unfold c; rw [CommSemiring.mul_comm x,← Semiring.mul_assoc,inv,Semiring.one_mul]
    have h₂ : 2*a*d=y := by unfold d; rw [CommSemiring.mul_comm y,← Semiring.mul_assoc,inv,Semiring.one_mul]
    have e : 2*a*(2*a)*(c*c+d*d) = 2*a*(2*a)*((1-z)/2) := by
      rw [← h₁,← h₂] at h
      have g := congrArg (fun t => 2*t*(1-z)) ha
      grind
    have g := congrArg (fun t => t*(v*v)) e
    have m : 2*a*(2*a)*(v*v)=1 := by
      have t := congrArg (fun r => r*r) inv
      grind
    have t : c*c+d*d=(1-z)/2 := by
      calc
        _ = 2*a*(2*a)*(v*v)*(c*c+d*d) := by rw [m,Semiring.one_mul]
        _ = 2*a*(2*a)*(v*v)*((1-z)/2) := by grind
        _ = _ := by rw [m,Semiring.one_mul]
    refine ⟨a,c,d,na,?_⟩
    unfold represents power sx sy sz pair
    grind

def re (a b c d A B C D : R) := a*A+b*B+c*C+d*D
def im (a b c d A B C D : R) := a*B-b*A+c*D-d*C

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem overlap (a b c d A B C D : R) :
    2*pair (re a b c d A B C D) (im a b c d A B C D) =
      power a b c d*power A B C D +
      dot (sx a b c d) (sy a b c d) (sz a b c d) (sx A B C D) (sy A B C D) (sz A B C D) := by
  unfold re im dot power sx sy sz pair
  grind

def rotated (a b c d A B C D : R) :=
  ∃ r s, pair r s=1 ∧ A=r*a-s*b ∧ B=r*b+s*a ∧ C=r*c-s*d ∧ D=r*d+s*c

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem residual (a b c d A B C D r s : R) :
    power (A-(r*a-s*b)) (B-(r*b+s*a)) (C-(r*c-s*d)) (D-(r*d+s*c)) =
    power A B C D+pair r s*power a b c d -
      2*(r*re a b c d A B C D+s*im a b c d A B C D) := by
  unfold power re im pair
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem phasePreserves {a b c d A B C D : R} (h : rotated a b c d A B C D) :
    power A B C D=power a b c d ∧ sx A B C D=sx a b c d ∧
    sy A B C D=sy a b c d ∧ sz A B C D=sz a b c d := by
  obtain ⟨r,s,k,rfl,rfl,rfl,rfl⟩ := h
  have p := congrArg (fun t => t*power a b c d) k
  have x := congrArg (fun t => t*sx a b c d) k
  have y := congrArg (fun t => t*sy a b c d) k
  have z := congrArg (fun t => t*sz a b c d) k
  unfold power pair at p
  unfold sx pair at x
  unfold sy pair at y
  unfold sz pair at z
  unfold power sx sy sz pair
  grind

theorem fiber {a b c d A B C D : R} (p : power a b c d=1) (q : power A B C D=1) :
    (sx A B C D=sx a b c d ∧ sy A B C D=sy a b c d ∧ sz A B C D=sz a b c d) ↔
      rotated a b c d A B C D := by
  constructor
  · rintro ⟨x,y,z⟩
    let r := re a b c d A B C D
    let s := im a b c d A B C D
    have e := overlap a b c d A B C D
    rw [p,q,x,y,z] at e
    have v := sphere a b c d
    rw [p] at v
    unfold dot at e
    unfold size at v
    have k : pair r s=1 := by unfold r s; grind
    have g := residual a b c d A B C D r s
    rw [p,q,k] at g
    have bnd := vacuum (a := A-(r*a-s*b)) (b := B-(r*b+s*a))
      (c := C-(r*c-s*d)) (d := D-(r*d+s*c)) (by
        unfold pair r s at k
        unfold r s at g ⊢
        grind)
    exact ⟨r,s,k,by grind⟩
  · exact fun h => (phasePreserves h).2

def mean (p f : I → R) : List I → R
  | [] => 0
  | i :: is => p i*f i+mean p f is

def valid (is : List I) (p a b c d : I → R) :=
  mean p (fun _ => 1) is=1 ∧
  ∀ i ∈ is, 0 ≤ p i ∧ power (a i) (b i) (c i) (d i)=1

def moments (is : List I) (p a b c d : I → R) (x y z : R) :=
  mean p (fun i => sx (a i) (b i) (c i) (d i)) is=x ∧
  mean p (fun i => sy (a i) (b i) (c i) (d i)) is=y ∧
  mean p (fun i => sz (a i) (b i) (c i) (d i)) is=z

/-- Diagonal then real and imaginary part of the lower left entry. -/
def matrix (is : List I) (p a b c d : I → R) (u v r s : R) :=
  mean p (fun i => pair (a i) (b i)) is=u ∧
  mean p (fun i => pair (c i) (d i)) is=v ∧
  mean p (fun i => a i*c i+b i*d i) is=r ∧
  mean p (fun i => a i*d i-b i*c i) is=s

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem entries (is : List I) (p a b c d : I → R)
    (h : ∀ i ∈ is, power (a i) (b i) (c i) (d i)=1) :
    mean p (fun i => pair (a i) (b i)) is+mean p (fun i => pair (c i) (d i)) is =
      mean p (fun _ => 1) is ∧
    moments is p a b c d
      (2*mean p (fun i => a i*c i+b i*d i) is)
      (2*mean p (fun i => a i*d i-b i*c i) is)
      (mean p (fun i => pair (a i) (b i)) is - mean p (fun i => pair (c i) (d i)) is) := by
  unfold moments sx sy sz
  induction is with
  | nil => simp only [mean]; grind
  | cons i is ih =>
    have g := h i (by simp)
    have t := ih (fun j hj => h j (by simp [hj]))
    have e := congrArg (fun z => p i*z) g
    unfold power at e
    simp only [mean]
    grind

theorem reconstruct {is : List I} {p a b c d : I → R} (h : valid is p a b c d) (x y z : R) :
    moments is p a b c d x y z ↔ matrix is p a b c d ((1+z)/2) ((1-z)/2) (x/2) (y/2) := by
  obtain ⟨mass,ok⟩ := h
  obtain ⟨tr,eq⟩ := entries is p a b c d (fun i hi => (ok i hi).2)
  unfold matrix
  unfold moments at *
  grind

theorem variance (is : List I) (p x y z : I → R)
    (ok : ∀ i ∈ is, 0 ≤ p i ∧ size (x i) (y i) (z i)=1) (X Y Z : R) :
    2*dot X Y Z (mean p x is) (mean p y is) (mean p z is) ≤
      (1+size X Y Z)*mean p (fun _ => 1) is := by
  induction is with
  | nil => simp only [dot,mean]; grind
  | cons i is ih =>
    obtain ⟨w,g⟩ := ok i (by simp)
    have t := ih (fun j hj => ok j (by simp [hj]))
    have e := (sizeLaw (X-x i) (Y-y i) (Z-z i)).1
    have a : 0 ≤ 1+size X Y Z-2*dot X Y Z (x i) (y i) (z i) := by
      unfold size at *
      unfold dot
      grind
    have b := mul_nonneg w a
    simp only [mean]
    unfold dot at t b ⊢
    grind

theorem inside {is : List I} {p a b c d : I → R} {x y z : R}
    (h : valid is p a b c d) (v : moments is p a b c d x y z) : size x y z ≤ 1 := by
  obtain ⟨mass,ok⟩ := h
  have g := variance is p
    (fun i => sx (a i) (b i) (c i) (d i))
    (fun i => sy (a i) (b i) (c i) (d i))
    (fun i => sz (a i) (b i) (c i) (d i))
    (fun i hi => ⟨(ok i hi).1, by rw [sphere,(ok i hi).2,Semiring.one_mul]⟩) x y z
  rw [mass,v.1,v.2.1,v.2.2] at g
  unfold dot size at g
  unfold size
  grind

theorem radial (rt : roots R) {x y z : R} (h : size x y z ≤ 1) :
    ∃ r X Y Z, 0 ≤ r ∧ r ≤ 1 ∧ size X Y Z=1 ∧ r*X=x ∧ r*Y=y ∧ r*Z=z := by
  obtain ⟨r,lo,p⟩ := rt _ (sizeLaw x y z).1
  have hi : r ≤ 1 := by
    by_cases k : 1 < r
    · have := mul_pos (show 0 < r-1 by grind) (show 0 < r+1 by grind)
      grind
    · grind
  by_cases e : r=0
  · have u := (sizeLaw x y z).2.mp (by rw [← p,e,Semiring.zero_mul])
    refine ⟨0,1,0,0,?_⟩
    unfold size
    grind
  · let v := r⁻¹
    have inv : r*v=1 := Field.mul_inv_cancel e
    have k := congrArg (fun a => a*a) inv
    have g := congrArg (fun a => a*(v*v)) p
    refine ⟨r,v*x,v*y,v*z,lo,hi,?_,?_,?_,?_⟩
    · unfold size at g ⊢
      grind
    all_goals rw [← Semiring.mul_assoc,inv,Semiring.one_mul]

def pick (x y : R) (i : Bool) := if i then x else y

theorem antipodes (rt : roots R) {x y z : R} (h : size x y z ≤ 1) :
    ∃ p a b c d : Bool → R, valid [true,false] p a b c d ∧
      moments [true,false] p a b c d x y z := by
  obtain ⟨r,X,Y,Z,lo,hi,u,hx,hy,hz⟩ := radial rt h
  obtain ⟨a,c,d,_,p,s,t,w⟩ := liftPoint rt u
  have n : size (-X) (-Y) (-Z)=1 := by unfold size at *; grind
  obtain ⟨A,C,D,_,q,S,T,W⟩ := liftPoint rt n
  refine ⟨pick ((1+r)/2) ((1-r)/2),pick a A,pick 0 0,pick c C,pick d D,⟨?_,?_⟩,?_⟩
  · simp [mean,pick]
    grind
  · intro i _
    cases i <;> simp [pick] <;> grind
  · simp [moments,mean,pick,s,t,w,S,T,W]
    grind

theorem exactBall (rt : roots R) (x y z : R) :
    size x y z ≤ 1 ↔ ∃ p a b c d : Bool → R,
      valid [true,false] p a b c d ∧ moments [true,false] p a b c d x y z := by
  constructor
  · exact antipodes rt
  · rintro ⟨p,a,b,c,d,v,m⟩
    exact inside v m

theorem cauchy (a b c x y z : R) :
    dot a b c x y z*dot a b c x y z ≤ size a b c*size x y z := by
  have e := (sizeLaw (a*y-b*x) (b*z-c*y) (c*x-a*z)).1
  unfold size at e
  unfold dot size
  grind

theorem support (rt : roots R) (a b c m : R) :
    (∀ x y z, size x y z ≤ 1 → dot a b c x y z ≤ m) ↔ 0 ≤ m ∧ size a b c ≤ m*m := by
  constructor
  · intro cap
    have p := cap 0 0 0 (by unfold size; grind)
    unfold dot at p
    have low : 0 ≤ m := by grind
    refine ⟨low,?_⟩
    obtain ⟨r,lo,n⟩ := rt _ (sizeLaw a b c).1
    by_cases e : r=0
    · rw [← n,e,Semiring.zero_mul]
      exact square m
    · let v := r⁻¹
      have inv : r*v=1 := Field.mul_inv_cancel e
      have eq : size (v*a) (v*b) (v*c)=1 := by
        have t := congrArg (fun q => q*(v*v)) n
        have g := congrArg (fun q => q*q) inv
        unfold size at t ⊢
        grind
      have test := cap (v*a) (v*b) (v*c) (by grind)
      have meas : dot a b c (v*a) (v*b) (v*c)=r := by
        calc
          _ = v*size a b c := by unfold size dot; grind
          _ = _ := by rw [← n,← Semiring.mul_assoc,CommSemiring.mul_comm v,inv,Semiring.one_mul]
      rw [meas] at test
      have := mul_nonneg (show 0 ≤ m-r by grind) (show 0 ≤ m+r by grind)
      grind
  · rintro ⟨lo,n⟩ x y z u
    have h := cauchy a b c x y z
    have k := mul_le_mul_of_nonneg_left u (sizeLaw a b c).1
    by_cases e : m < dot a b c x y z
    · have := mul_pos (show 0 < dot a b c x y z-m by grind) (show 0 < dot a b c x y z+m by grind)
      grind
    · grind

def probability (t a b c : R) := ∀ x y z, size x y z ≤ 1 →
  0 ≤ t+dot a b c x y z ∧ t+dot a b c x y z ≤ 1

theorem effects (rt : roots R) (t a b c : R) :
    probability t a b c ↔
      0 ≤ t ∧ t ≤ 1 ∧ size a b c ≤ t*t ∧ size a b c ≤ (1-t)*(1-t) := by
  constructor
  · intro test
    have low := (support rt a b c t).mp (by
      intro x y z h
      have g := (test (-x) (-y) (-z) (by unfold size at *; grind)).1
      unfold dot at *
      grind)
    have high := (support rt a b c (1-t)).mp (by
      intro x y z h
      have g := (test x y z h).2
      grind)
    grind
  · rintro ⟨lo,hi,p,q⟩ x y z h
    have low := (support rt a b c t).mpr ⟨lo,p⟩ (-x) (-y) (-z) (by unfold size at *; grind)
    have high := (support rt a b c (1-t)).mpr ⟨by grind,q⟩ x y z h
    unfold dot at low high ⊢
    grind

theorem sharp (rt : roots R) {t a b c x y z : R} (h : probability t a b c)
    (u : size x y z=1) (yes : t+dot a b c x y z=1)
    (no : t+dot a b c (-x) (-y) (-z)=0) :
    t=1/2 ∧ a=x/2 ∧ b=y/2 ∧ c=z/2 := by
  unfold dot at yes no
  have e : t=1/2 := by grind
  have k := ((effects rt _ _ _ _).mp h).2.2.1
  rw [e] at k
  have z0 := (sizeLaw (2*a-x) (2*b-y) (2*c-z)).1
  have v := (sizeLaw (2*a-x) (2*b-y) (2*c-z)).2.mp (by
    unfold size at *
    grind)
  have halve (d w : R) (eq : 2*d-w=0) : d=w/2 := by grind
  exact ⟨e,halve a x v.1,halve b y v.2.1,halve c z v.2.2⟩

#check roots
#print axioms roots
#check pair
#print axioms pair
#check size
#print axioms size
#check dot
#print axioms dot
#check power
#print axioms power
#check sx
#print axioms sx
#check sy
#print axioms sy
#check sz
#print axioms sz
#check represents
#print axioms represents
#check square
#print axioms square
#check zeroSquare
#print axioms zeroSquare
#check sizeLaw
#print axioms sizeLaw
#check vacuum
#print axioms vacuum
#check sphere
#print axioms sphere
#check unit
#print axioms unit
#check unitBound
#print axioms unitBound
#check liftPoint
#print axioms liftPoint
#check re
#print axioms re
#check im
#print axioms im
#check overlap
#print axioms overlap
#check rotated
#print axioms rotated
#check residual
#print axioms residual
#check phasePreserves
#print axioms phasePreserves
#check fiber
#print axioms fiber
#check mean
#print axioms mean
#check valid
#print axioms valid
#check moments
#print axioms moments
#check matrix
#print axioms matrix
#check entries
#print axioms entries
#check reconstruct
#print axioms reconstruct
#check variance
#print axioms variance
#check inside
#print axioms inside
#check radial
#print axioms radial
#check pick
#print axioms pick
#check antipodes
#print axioms antipodes
#check exactBall
#print axioms exactBall
#check cauchy
#print axioms cauchy
#check support
#print axioms support
#check probability
#print axioms probability
#check effects
#print axioms effects
#check sharp
#print axioms sharp

end WaveBall
