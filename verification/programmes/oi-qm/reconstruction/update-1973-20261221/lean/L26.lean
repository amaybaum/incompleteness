import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Calibrate a dark response and four unit rays in two complex modes.
   Compare finite mixtures with equal unnormalised second moments. -/
namespace TetrahedralDetector

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def within (x y e : R) := x ≤ y+e ∧ y ≤ x+e

def viable (t x y z : R) := 0 ≤ t ∧ t ≤ 1 ∧ x*x+y*y+z*z ≤ t*t

/-- Four signed tetrahedral coordinates, the other three obtained by
    changing two signs. r*r = 3. -/
def coord (r t x y z : R) := (t+r*(x+y+z))/4

def frame (r t x y z a b c d : R) : Prop :=
  a = coord r t x y z ∧ b = coord r t x (-y) (-z) ∧
  c = coord r t (-x) y (-z) ∧ d = coord r t (-x) (-y) z

theorem decode {r t x y z a b c d : R} (root : r*r = 3)
    (h : frame r t x y z a b c d) :
    a+b+c+d = t ∧ r*(a+b-c-d)/3 = x ∧
    r*(a-b+c-d)/3 = y ∧ r*(a-b-c+d)/3 = z ∧
    4*(a*a+b*b+c*c+d*d) = t*t+3*(x*x+y*y+z*z) := by
  unfold frame coord at h
  obtain ⟨rfl,rfl,rfl,rfl⟩ := h
  grind

/-- A subprobability distribution on a test point and four references.
    The remaining mass goes to vacuum. -/
def legal (s i j k l : R) : Prop :=
  0 ≤ s ∧ 0 ≤ i ∧ 0 ≤ j ∧ 0 ≤ k ∧ 0 ≤ l ∧ s+i+j+k+l ≤ 1

def rate (s i j k l f A B C D O : R) :=
  s*f+i*A+j*B+k*C+l*D+(1-s-i-j-k-l)*O

def same (a b c d s i j k l u p q m n : R) : Prop :=
  s*a+i = u*a+p ∧ s*b+j = u*b+q ∧ s*c+k = u*c+m ∧ s*d+l = u*d+n

theorem encode {r t x y z a b c d : R} (root : r*r = 3)
    (h : frame r t x y z a b c d) (s i j k l : R) :
    frame r (s*t+i+j+k+l) (s*x+r*(i+j-k-l)/3)
      (s*y+r*(i-j+k-l)/3) (s*z+r*(i-j-k+l)/3)
      (s*a+i) (s*b+j) (s*c+k) (s*d+l) := by
  unfold frame coord at *
  obtain ⟨rfl,rfl,rfl,rfl⟩ := h
  grind

/-- The four coordinate checks express equality of trace and all
    three unnormalised Stokes components. -/
theorem moments {r t x y z a b c d : R} (root : r*r = 3)
    (h : frame r t x y z a b c d) (s i j k l u p q m n : R) :
    same a b c d s i j k l u p q m n ↔
    (s*t+i+j+k+l = u*t+p+q+m+n ∧
     s*x+r*(i+j-k-l)/3 = u*x+r*(p+q-m-n)/3 ∧
     s*y+r*(i-j+k-l)/3 = u*y+r*(p-q+m-n)/3 ∧
     s*z+r*(i-j-k+l)/3 = u*z+r*(p-q-m+n)/3) := by
  constructor
  · intro eq
    obtain ⟨ht,hx,hy,hz,_⟩ := decode root h
    rw [← ht,← hx,← hy,← hz]
    obtain ⟨ea,eb,ec,ed⟩ := eq
    have pa : p = s*a+i-u*a := by grind
    have qb : q = s*b+j-u*b := by grind
    have mc : m = s*c+k-u*c := by grind
    have nd : n = s*d+l-u*d := by grind
    rw [pa,qb,mc,nd]
    grind
  · intro eq
    obtain ⟨et,ex,ey,ez⟩ := eq
    have left := encode root h s i j k l
    have right := encode root h u p q m n
    rw [et,ex,ey,ez] at left
    unfold same
    unfold frame at left right
    grind

def compares (a b c d f A B C D O e : R) : Prop :=
  ∀ s i j k l u p q m n : R, legal s i j k l → legal u p q m n →
    same a b c d s i j k l u p q m n →
    within (rate s i j k l f A B C D O) (rate u p q m n f A B C D O) e

def estimate (a b c d A B C D O : R) := a*A+b*B+c*C+d*D+(1-a-b-c-d)*O

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem normBound {a b c d t : R} (nt : 0 ≤ t)
    (h : a*a+b*b+c*c+d*d ≤ t*t) : a+b+c+d ≤ 2*t := by
  have f := square (a+b-c-d)
  have g := square (a-b+c-d)
  have j := square (a-b-c+d)
  by_cases ok : a+b+c+d ≤ 2*t
  · exact ok
  · have lt := mul_pos (show 0 < a+b+c+d-2*t by grind) (show 0 < a+b+c+d+2*t by grind)
    grind

theorem splitMass (x : R) :
    ∃ p i : R, 0 ≤ p ∧ 0 ≤ i ∧ p = x+i ∧ (p+i)*(p+i) = x*x := by
  by_cases h : 0 ≤ x
  · exact ⟨x,0,by grind⟩
  · exact ⟨0,-x,by grind⟩

/-- Build two actual probability distributions. The non-reference
    test point receives mass 2/3 on just one side. -/
theorem build {a b c d t : R} (nt : 0 ≤ t) (ut : t ≤ 1)
    (total : a+b+c+d = t) (h : a*a+b*b+c*c+d*d ≤ t*t) :
    ∃ i j k l p q m n : R, legal (2/3) i j k l ∧ legal 0 p q m n ∧
      same a b c d (2/3) i j k l 0 p q m n := by
  obtain ⟨p,i,pp,pi,di,ei⟩ := splitMass a
  obtain ⟨q,j,pq,pj,dj,ej⟩ := splitMass b
  obtain ⟨m,k,pm,pk,dk,ek⟩ := splitMass c
  obtain ⟨n,l,pn,pl,dl,el⟩ := splitMass d
  have norm := normBound (a := p+i) (b := q+j) (c := m+k) (d := n+l) nt
    (by rw [ei,ej,ek,el]; exact h)
  refine ⟨2*i/3,2*j/3,2*k/3,2*l/3,2*p/3,2*q/3,2*m/3,2*n/3,?_⟩
  unfold legal same
  refine ⟨?_,?_,?_⟩ <;> grind

theorem difference {a b c d s i j k l u p q m n : R}
    (eq : same a b c d s i j k l u p q m n) (f A B C D O : R) :
    rate s i j k l f A B C D O - rate u p q m n f A B C D O =
    (s-u)*(f-estimate a b c d A B C D O) := by
  obtain ⟨e₁,e₂,e₃,e₄⟩ := eq
  have p' : p = s*a+i-u*a := by grind
  have q' : q = s*b+j-u*b := by grind
  have m' : m = s*c+k-u*c := by grind
  have n' : n = s*d+l-u*d := by grind
  unfold rate estimate
  rw [p',q',m',n']
  grind

theorem stable {a b c d t f A B C D O e : R} (nt : 0 ≤ t) (ut : t ≤ 1)
    (total : a+b+c+d = t) (h : a*a+b*b+c*c+d*d ≤ t*t)
    (test : compares a b c d f A B C D O e) :
    within f (estimate a b c d A B C D O) (3*e/2) := by
  obtain ⟨i,j,k,l,p,q,m,n,left,right,matchup⟩ := build nt ut total h
  have eq := difference matchup f A B C D O
  have bound := test _ _ _ _ _ _ _ _ _ _ left right matchup
  unfold within at *
  grind

theorem converse {a b c d f A B C D O e : R} (ne : 0 ≤ e)
    (h : within f (estimate a b c d A B C D O) e) : compares a b c d f A B C D O e := by
  intro s i j k l u p q m n left right eq
  have diff := difference eq f A B C D O
  unfold legal at *
  unfold within at *
  by_cases pos : 0 ≤ s-u
  · have y := mul_le_mul_of_nonneg_left h.1 pos
    have z := mul_le_mul_of_nonneg_left h.2 pos
    have cap := mul_le_mul_of_nonneg_right (show s-u ≤ 1 by grind) ne
    grind
  · have y := mul_le_mul_of_nonneg_left h.1 (show 0 ≤ u-s by grind)
    have z := mul_le_mul_of_nonneg_left h.2 (show 0 ≤ u-s by grind)
    have cap := mul_le_mul_of_nonneg_right (show u-s ≤ 1 by grind) ne
    grind

/-- The references have direction vectors (±r/3, ±r/3, ±r/3).
    The candidate quadratic is affine in the Stokes components. -/
def predicted (r : R) (f : R → R → R → R → R) (t x y z : R) :=
  estimate (coord r t x y z) (coord r t x (-y) (-z))
    (coord r t (-x) y (-z)) (coord r t (-x) (-y) z)
    (f 1 (r/3) (r/3) (r/3)) (f 1 (r/3) (-r/3) (-r/3))
    (f 1 (-r/3) (r/3) (-r/3)) (f 1 (-r/3) (-r/3) (r/3)) (f 0 0 0 0)

def localCheck (r : R) (f : R → R → R → R → R) (e t x y z : R) : Prop :=
    compares (coord r t x y z) (coord r t x (-y) (-z))
      (coord r t (-x) y (-z)) (coord r t (-x) (-y) z) (f t x y z)
      (f 1 (r/3) (r/3) (r/3)) (f 1 (r/3) (-r/3) (-r/3))
      (f 1 (-r/3) (r/3) (-r/3)) (f 1 (-r/3) (-r/3) (r/3)) (f 0 0 0 0) e

def mixtureTest (r : R) (f : R → R → R → R → R) (e : R) : Prop :=
  ∀ t x y z, viable t x y z → localCheck r f e t x y z

/-- Divide through a common locked weight only after controlling
    event errors on both attempted populations. -/
theorem attempted {p e k l x y X Y : R} (live : 0 < p)
    (left : within X (p*x) k) (right : within Y (p*y) l)
    (gap : within X Y e) : within x y ((e+k+l)/p) := by
  have ok : p ≠ 0 := Preorder.ne_of_gt live
  have eq : (e+k+l)/p*p = e+k+l := Field.div_mul_cancel ok
  unfold within at *
  constructor <;> apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right live).mp <;> grind

theorem localFit {r e t x y z : R} {f : R → R → R → R → R}
    (root : r*r = 3) (test : localCheck r f e t x y z) (h : viable t x y z) :
    within (f t x y z) (predicted r f t x y z) (3*e/2) := by
  have dec := decode root (t := t) (x := x) (y := y) (z := z)
    (a := coord r t x y z) (b := coord r t x (-y) (-z))
    (c := coord r t (-x) y (-z)) (d := coord r t (-x) (-y) z) ⟨rfl,rfl,rfl,rfl⟩
  exact stable h.1 h.2.1 dec.1 (by unfold viable at h; grind) test

theorem detector {r e : R} {f : R → R → R → R → R}
    (root : r*r = 3) (test : mixtureTest r f e) (t x y z : R)
    (h : viable t x y z) : within (f t x y z) (predicted r f t x y z) (3*e/2) := by
  exact localFit root (test t x y z h) h

theorem exactCharacterization {r : R} {f : R → R → R → R → R} (root : r*r = 3) :
    mixtureTest r f 0 ↔ ∀ t x y z, viable t x y z → f t x y z = predicted r f t x y z := by
  constructor
  · intro test t x y z h
    have := detector root test t x y z h
    unfold within at this
    grind
  · intro exactFit t x y z h
    apply converse (by grind)
    have := exactFit t x y z h
    unfold predicted at this
    unfold within
    grind

/-- One fixed set of four coefficients works throughout the ball. -/
theorem affineFit {r e : R} {f : R → R → R → R → R}
    (root : r*r = 3) (test : mixtureTest r f e) :
    ∃ h i j k : R, ∀ t x y z, viable t x y z →
      within (f t x y z) (f 0 0 0 0+h*t+i*x+j*y+k*z) (3*e/2) := by
  let A := f 1 (r/3) (r/3) (r/3)
  let B := f 1 (r/3) (-r/3) (-r/3)
  let C := f 1 (-r/3) (r/3) (-r/3)
  let D := f 1 (-r/3) (-r/3) (r/3)
  refine ⟨(A+B+C+D)/4-f 0 0 0 0,r*(A+B-C-D)/4,r*(A-B+C-D)/4,r*(A-B-C+D)/4,?_⟩
  intro t x y z h
  have err := detector root test t x y z h
  have form : predicted r f t x y z = f 0 0 0 0+((A+B+C+D)/4-f 0 0 0 0)*t+
      r*(A+B-C-D)/4*x+r*(A-B+C-D)/4*y+r*(A-B-C+D)/4*z := by
    unfold predicted estimate coord A B C D
    grind
  rw [form] at err
  exact err

theorem allAffine {r : R} (root : r*r = 3) (o h i j k : R) :
    mixtureTest r (fun t x y z => o+h*t+i*x+j*y+k*z) 0 := by
  apply (exactCharacterization root).mpr
  intro t x y z _
  unfold predicted estimate coord
  grind

/-- Amplitudes (a+ib,c+id). A common optical phase drops out of the
    inputs to f. The four coordinates are homogeneous quadratics. -/
theorem complexInput {r e : R} {f : R → R → R → R → R}
    (root : r*r = 3) (a b c d : R)
    (test : localCheck r f e (a*a+b*b+c*c+d*d)
      (2*(a*c+b*d)) (2*(a*d-b*c)) (a*a+b*b-c*c-d*d))
    (cap : a*a+b*b+c*c+d*d ≤ 1) :
    let t := a*a+b*b+c*c+d*d
    let x := 2*(a*c+b*d)
    let y := 2*(a*d-b*c)
    let z := a*a+b*b-c*c-d*d
    within (f t x y z) (predicted r f t x y z) (3*e/2) := by
  apply localFit root test
  have := square a
  have := square b
  have := square c
  have := square d
  unfold viable
  grind

theorem range {s i j k l f A B C D O e : R} (law : legal s i j k l)
    (hf : 0 ≤ f ∧ f ≤ e) (ha : 0 ≤ A ∧ A ≤ e) (hb : 0 ≤ B ∧ B ≤ e)
    (hc : 0 ≤ C ∧ C ≤ e) (hd : 0 ≤ D ∧ D ≤ e) (ho : 0 ≤ O ∧ O ≤ e) :
    0 ≤ rate s i j k l f A B C D O ∧ rate s i j k l f A B C D O ≤ e := by
  obtain ⟨ns,ni,nj,nk,nl,tot⟩ := law
  have nv : 0 ≤ 1-s-i-j-k-l := by grind
  have lo₁ := mul_nonneg ns hf.1
  have lo₂ := mul_nonneg ni ha.1
  have lo₃ := mul_nonneg nj hb.1
  have lo₄ := mul_nonneg nk hc.1
  have lo₅ := mul_nonneg nl hd.1
  have lo₆ := mul_nonneg nv ho.1
  have hi₁ := mul_le_mul_of_nonneg_left hf.2 ns
  have hi₂ := mul_le_mul_of_nonneg_left ha.2 ni
  have hi₃ := mul_le_mul_of_nonneg_left hb.2 nj
  have hi₄ := mul_le_mul_of_nonneg_left hc.2 nk
  have hi₅ := mul_le_mul_of_nonneg_left hd.2 nl
  have hi₆ := mul_le_mul_of_nonneg_left ho.2 nv
  unfold rate
  grind

theorem narrow {f : R → R → R → R → R} (r : R) {e : R}
    (cap : ∀ t x y z, 0 ≤ f t x y z ∧ f t x y z ≤ e) : mixtureTest r f e := by
  intro t x y z _ s i j k l u p q m n left right _
  have a := cap 1 (r/3) (r/3) (r/3)
  have b := cap 1 (r/3) (-r/3) (-r/3)
  have c := cap 1 (-r/3) (r/3) (-r/3)
  have d := cap 1 (-r/3) (-r/3) (r/3)
  have leftBound := range left (cap t x y z) a b c d (cap 0 0 0 0)
  have rightBound := range right (cap t x y z) a b c d (cap 0 0 0 0)
  unfold within
  grind

variable [DecidableEq R]

def spike (e t x y z : R) := if t = 1 ∧ x = y ∧ y = z then e else 0

/-- Sharpness is for the fixed interpolation from these five readings. -/
theorem sharp {r e : R} (root : r*r = 3) (ne : 0 ≤ e) (ue : e ≤ 1) :
    mixtureTest r (spike e) e ∧ (∀ t x y z, 0 ≤ spike e t x y z ∧ spike e t x y z ≤ 1) ∧
    viable 1 (-r/3) (-r/3) (-r/3) ∧
    spike e 1 (-r/3) (-r/3) (-r/3) - predicted r (spike e) 1 (-r/3) (-r/3) (-r/3) = 3*e/2 := by
  refine ⟨narrow _ ?_,?_,?_,?_⟩
  · intro t x y z
    unfold spike
    split <;> grind
  · intro t x y z
    unfold spike
    split <;> grind
  · unfold viable
    grind
  · have distinct : r/3 ≠ -r/3 := by grind
    unfold predicted estimate coord spike
    grind

#check within
#print axioms within
#check viable
#print axioms viable
#check coord
#print axioms coord
#check frame
#print axioms frame
#check decode
#print axioms decode
#check legal
#print axioms legal
#check rate
#print axioms rate
#check same
#print axioms same
#check encode
#print axioms encode
#check moments
#print axioms moments
#check compares
#print axioms compares
#check estimate
#print axioms estimate
#check square
#print axioms square
#check normBound
#print axioms normBound
#check splitMass
#print axioms splitMass
#check build
#print axioms build
#check difference
#print axioms difference
#check stable
#print axioms stable
#check converse
#print axioms converse
#check predicted
#print axioms predicted
#check localCheck
#print axioms localCheck
#check mixtureTest
#print axioms mixtureTest
#check attempted
#print axioms attempted
#check localFit
#print axioms localFit
#check detector
#print axioms detector
#check exactCharacterization
#print axioms exactCharacterization
#check affineFit
#print axioms affineFit
#check allAffine
#print axioms allAffine
#check complexInput
#print axioms complexInput
#check range
#print axioms range
#check narrow
#print axioms narrow
#check spike
#print axioms spike
#check sharp
#print axioms sharp

end TetrahedralDetector
