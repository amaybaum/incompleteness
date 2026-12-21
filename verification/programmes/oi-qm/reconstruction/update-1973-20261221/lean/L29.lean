import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Balanced path measurement with finitely many unresolved environment
   rows. All powers and coincidences refer to the attempted input. -/
namespace PartialPath

variable {R I : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def total (f : I → R) : List I → R
  | [] => 0
  | i :: is => f i + total f is

def norm (x y : R) := x*x+y*y

def power (is : List I) (a b : I → R) := total (fun i => norm (a i) (b i)) is
def re (is : List I) (a b c d : I → R) := total (fun i => a i*c i+b i*d i) is
def im (is : List I) (a b c d : I → R) := total (fun i => a i*d i-b i*c i) is

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem zeroSquare {x : R} (h : x*x=0) : x=0 := by
  by_cases n : 0 < x
  · have := mul_pos n n
    grind
  · by_cases m : x < 0
    · have := mul_pos (show 0 < -x by grind) (show 0 < -x by grind)
      grind
    · grind

theorem normLaw (x y : R) : 0 ≤ norm x y ∧ (norm x y = 0 ↔ x=0 ∧ y=0) := by
  have h := square x
  have k := square y
  unfold norm
  refine ⟨by grind,?_,?_⟩
  · intro e
    exact ⟨zeroSquare (by grind),zeroSquare (by grind)⟩
  · grind

theorem nonnegative (is : List I) (a b : I → R) : 0 ≤ power is a b := by
  unfold power
  induction is with
  | nil => simp only [total]; grind
  | cons i is ih =>
    rw [total]
    have h := (normLaw (a i) (b i)).1
    grind

/-- No leakage from a basis input to a wrong output implies that
    every amplitude in that forbidden block vanishes. -/
theorem noLeak {is : List I} {a b : I → R} (zero : power is a b = 0) :
    ∀ i ∈ is, a i=0 ∧ b i=0 := by
  induction is with
  | nil => simp
  | cons i is ih =>
    have h := normLaw (a i) (b i)
    have k := nonnegative is a b
    have eq : norm (a i) (b i)+power is a b=0 := zero
    have head := h.2.mp (by grind)
    have tail := ih (by grind)
    intro j hj
    simp only [List.mem_cons] at hj
    rcases hj with rfl | hj
    · exact head
    · exact tail j hj

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- Sum the squared residuals |t(c+id)−(x+iy)(a+ib)|². -/
theorem residual (is : List I) (a b c d : I → R) (x y t : R) :
    power is (fun i => t*c i-x*a i+y*b i) (fun i => t*d i-x*b i-y*a i) =
      norm x y*power is a b + t*t*power is c d -
        2*t*(x*re is a b c d + y*im is a b c d) := by
  unfold power re im
  induction is with
  | nil => simp only [total]; grind
  | cons i is ih =>
    simp only [total]
    rw [ih]
    unfold norm
    grind

theorem emptyRow {is : List I} {a b : I → R} (zero : power is a b = 0) (c d : I → R) :
    re is a b c d = 0 ∧ im is a b c d = 0 := by
  have vanish := noLeak zero
  clear zero
  unfold re im
  induction is with
  | nil => simp only [total]; grind
  | cons i is ih =>
    obtain ⟨ha,hb⟩ := vanish i (by simp)
    obtain ⟨x,y⟩ := ih (fun j h => vanish j (by simp [h]))
    simp only [total,ha,hb,x,y]
    grind

theorem overlap (is : List I) (a b c d : I → R) :
    norm (re is a b c d) (im is a b c d) ≤ power is a b*power is c d := by
  have low := nonnegative is a b
  by_cases h : power is a b = 0
  · obtain ⟨x,y⟩ := emptyRow h c d
    rw [x,y,h]
    unfold norm
    grind
  · let x := re is a b c d
    let y := im is a b c d
    let p := power is a b
    have g := nonnegative is (fun i => p*c i-x*a i+y*b i) (fun i => p*d i-x*b i-y*a i)
    rw [residual] at g
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left (show 0 < p by unfold p; grind)).mp
    unfold x y p norm at g
    unfold norm p
    grind

/-- h+ik is the phase on path one. Two balanced mixers give a
    joint path-read outcome and bright click in each resolved cell. -/
def raw (a b c d h k : R) := norm (a+h*c-k*d) (b+h*d+k*c)/4

def joint (p q x y h k : R) := (p+q+2*(h*x-k*y))/4

theorem cell {h k : R} (unit : norm h k = 1) (a b c d : R) :
    raw a b c d h k = joint (norm a b) (norm c d) (a*c+b*d) (a*d-b*c) h k := by
  have temp : norm h k*norm c d = norm c d := by rw [unit,Semiring.one_mul]
  unfold raw joint
  unfold norm at *
  grind

theorem pathRead {h k : R} (unit : norm h k = 1) (is : List I) (a b c d : I → R) :
    total (fun i => raw (a i) (b i) (c i) (d i) h k) is =
    joint (power is a b) (power is c d) (re is a b c d) (im is a b c d) h k := by
  unfold power re im
  induction is with
  | nil => simp only [total,joint]; grind
  | cons i is ih =>
    simp only [total]
    rw [cell unit,ih]
    unfold joint
    grind

def weights (p q eta : R) := 0 ≤ q ∧ q ≤ p ∧ p+q=1 ∧ p-q=eta

def signal (X Y h k : R) := (1+h*X-k*Y)/2

theorem readout {p q eta : R} (law : weights p q eta) (x y u v h k : R) :
    joint p q x y h k + joint p q x y (-h) (-k) = 1/2 ∧
    joint q p u v h k + joint q p u v (-h) (-k) = 1/2 ∧
    joint p q x y h k + joint q p u v h k = signal (x+u) (y+v) h k ∧
    signal (x+u) (y+v) h k + signal (x+u) (y+v) (-h) (-k) = 1 := by
  unfold weights at law
  unfold joint signal
  grind

/-- Deficit in the individual squared overlap from saturation. -/
def loss (p q x y : R) := p*q-norm x y

theorem defect {p q eta : R} (law : weights p q eta) (x y u v : R) :
    1-eta*eta-norm (x+u) (y+v) =
    2*(loss p q x y+loss p q u v)+norm (x-u) (y-v) := by
  obtain ⟨_,_,sum,diff⟩ := law
  have one : (p+q)*(p+q) = 1 := by rw [sum,Semiring.one_mul]
  rw [← diff]
  unfold loss norm
  grind

theorem visibilityCap {p q eta x y u v : R} (law : weights p q eta)
    (plus : norm x y ≤ p*q) (minus : norm u v ≤ p*q) :
    norm (x+u) (y+v) ≤ 1-eta*eta ∧
    (norm (x+u) (y+v) = 1-eta*eta ↔
      norm x y=p*q ∧ norm u v=p*q ∧ x=u ∧ y=v) := by
  have eq := defect law x y u v
  have t := normLaw (x-u) (y-v)
  unfold loss at eq
  grind

theorem fringe {X Y V : R} (nv : 0 ≤ V) (mag : norm X Y = V*V) :
    (∀ h k, norm h k = 1 → (1-V)/2 ≤ signal X Y h k ∧ signal X Y h k ≤ (1+V)/2) ∧
    ∃ h k, norm h k=1 ∧ signal X Y h k=(1+V)/2 ∧ signal X Y (-h) (-k)=(1-V)/2 := by
  constructor
  · intro h k unit
    have dot : (h*X-k*Y)*(h*X-k*Y) ≤ V*V := by
      have eq : norm h k*norm X Y = V*V := by rw [unit,mag,Semiring.one_mul]
      have ss := square (h*Y+k*X)
      unfold norm at eq
      grind
    unfold signal
    by_cases p : V < h*X-k*Y
    · have := mul_pos (show 0 < h*X-k*Y-V by grind) (show 0 < h*X-k*Y+V by grind)
      grind
    · by_cases n : h*X-k*Y < -V
      · have := mul_pos (show 0 < -h*X+k*Y-V by grind) (show 0 < -h*X+k*Y+V by grind)
        grind
      · grind
  · by_cases z : V=0
    · have h := (normLaw X Y).2.mp (by rw [mag,z]; grind)
      refine ⟨1,0,?_⟩
      unfold norm signal
      grind
    · have inv : V*V⁻¹=1 := Field.mul_inv_cancel z
      have m : (X*X+Y*Y)*V⁻¹=V := by
        change norm X Y * V⁻¹ = V
        rw [mag,Semiring.mul_assoc,inv,Semiring.mul_one]
      have n := congrArg (fun t => t*V⁻¹) m
      refine ⟨X*V⁻¹,-Y*V⁻¹,?_⟩
      unfold norm signal
      grind

def distance (p q x y r : R) := norm (x-r/2) y+loss p q x y

/-- Both arm coherences and unresolved within-outcome loss are
    controlled by the shortfall at the calibrated reference phase. -/
theorem cost {p q r : R} (ideal : r*r=4*p*q) (x y u v : R) :
    distance p q x y r + distance p q u v r =
      2*r*((1+r)/2-signal (x+u) (y+v) 1 0) := by
  unfold distance loss norm signal
  grind

theorem costLaw {p q x y : R} (bound : norm x y ≤ p*q) (r : R) :
    0 ≤ distance p q x y r ∧ (distance p q x y r=0 →
      x=r/2 ∧ y=0 ∧ norm x y=p*q) := by
  have h := normLaw (x-r/2) y
  unfold distance loss
  grind

theorem calibrated {p q x y u v r : R} (ideal : r*r=4*p*q)
    (plus : norm x y ≤ p*q) (minus : norm u v ≤ p*q) :
    signal (x+u) (y+v) 1 0 = (1+r)/2 ↔ x=r/2 ∧ y=0 ∧ u=r/2 ∧ v=0 := by
  constructor
  · intro hit
    have c := cost ideal x y u v
    rw [hit] at c
    have a := costLaw plus r
    have b := costLaw minus r
    grind
  · unfold signal
    grind

/-- The positive diagonal square-root instrument uses one real
    mode per outcome, with swapped amplitudes in the other outcome. -/
theorem luders {a b : R} (na : 0 ≤ a) (nb : 0 ≤ b) (unit : a*a+b*b=1) :
    let r := 2*a*b
    let eta := a*a-b*b
    0 ≤ r ∧ r*r = 1-eta*eta ∧
    (∀ h k, norm h k = 1 →
      raw a 0 b 0 h k + raw b 0 a 0 h k = (1+r*h)/2) := by
  have h := mul_nonneg na nb
  have t : (a*a+b*b)*(a*a+b*b)=1 := by rw [unit,Semiring.one_mul]
  refine ⟨by grind,by grind,?_⟩
  intro u v phase
  rw [cell phase,cell phase]
  unfold joint norm
  grind

/-- Splitting each outcome into orthogonal environment rows
    keeps both direct powers but removes all interference. -/
theorem dephase {a b : R} (unit : a*a+b*b=1) (h k : R) (phase : norm h k=1) :
    raw a 0 0 0 h k + raw 0 0 b 0 h k + raw b 0 0 0 h k + raw 0 0 a 0 h k = 1/2 := by
  rw [cell phase,cell phase,cell phase,cell phase]
  unfold joint norm
  grind

theorem threeFifths {g : R} (scale : g*g=1/5) :
    (2*g)*(2*g)-g*g=3/5 ∧ 2*(2*g)*g=4/5 ∧
    raw (2*g) 0 g 0 1 0 + raw g 0 (2*g) 0 1 0 = 9/10 ∧
    raw (2*g) 0 0 0 1 0 + raw 0 0 g 0 1 0 + raw g 0 0 0 1 0 + raw 0 0 (2*g) 0 1 0 = 1/2 ∧
    raw (2*g) 0 (-g) 0 1 0 + raw g 0 (-(2*g)) 0 1 0 = 1/10 := by
  unfold raw norm
  grind

/- Stronger test suggested by the coordinator. Allow arbitrary finite
   two-by-two Kraus rows [[A,V],[U,B]], including path changes.
   A=(a,b), B=(c,d), U=(u,v), V=(w,z) are complex pairs. -/

/-- Return to the same equatorial state of phase h+ik. -/
def survived (a b c d u v w z h k : R) :=
  norm (a+c+h*u+k*v+h*w-k*z) (b+d+h*v-k*u+h*z+k*w)/4

def trine (a b c d u v w z r : R) :=
  (survived a b c d u v w z 1 0 + survived a b c d u v w z (-1/2) r +
    survived a b c d u v w z (-1/2) (-r))/3

theorem average (a b c d u v w z : R) {r : R} (phase : r*r=3/4) :
    4*trine a b c d u v w z r =
    norm a b+norm c d+norm u v+norm w z+2*(a*c+b*d) := by
  unfold trine survived norm
  grind

def kept (is : List I) (a b c d u v w z : I → R) (r : R) :=
  total (fun i => trine (a i) (b i) (c i) (d i) (u i) (v i) (w i) (z i) r) is

theorem threePhases (is : List I) (a b c d u v w z : I → R) {r : R} (phase : r*r=3/4) :
    4*kept is a b c d u v w z r =
      power is a b+power is c d+power is u v+power is w z+2*re is a b c d := by
  unfold kept power re
  induction is with
  | nil => simp only [total]; grind
  | cons i is ih =>
    simp only [total]
    rw [Semiring.left_distrib,average _ _ _ _ _ _ _ _ phase,ih]
    grind

/-- h,k are positive target amplitudes for this sign. Their order
    is reversed for the other sign. -/
def penalty (is : List I) (a b c d u v w z : I → R) (h k : R) :=
  power is (fun i => k*a i-h*c i) (fun i => k*b i-h*d i) +
  k*k*power is u v+h*h*power is w z

theorem expandedPenalty (is : List I) (a b c d u v w z : I → R) (h k : R) :
    penalty is a b c d u v w z h k =
      k*k*(power is a b+power is u v)+h*h*(power is c d+power is w z)-
      2*h*k*re is a b c d := by
  unfold penalty power re
  induction is with
  | nil => simp only [total]; grind
  | cons i is ih =>
    simp only [total]
    unfold norm at ih ⊢
    grind

def aligned (is : List I) (a b c d u v w z : I → R) (h k : R) : Prop :=
  ∀ i ∈ is, u i=0 ∧ v i=0 ∧ w i=0 ∧ z i=0 ∧ k*a i=h*c i ∧ k*b i=h*d i

theorem cancel {x y z : R} (nx : 0 < x) (eq : x*y=x*z) : y=z := by
  have a := (Field.IsOrdered.mul_le_mul_iff_of_pos_left nx (a := y) (b := z)).mp (by grind)
  have b := (Field.IsOrdered.mul_le_mul_iff_of_pos_left nx (a := z) (b := y)).mp (by grind)
  grind

theorem exactRows (is : List I) (a b c d u v w z : I → R) {h k : R}
    (nh : 0 < h) (nk : 0 < k) (zero : penalty is a b c d u v w z h k=0) :
    power is u v=0 ∧ power is w z=0 ∧ aligned is a b c d u v w z h k := by
  have l := nonnegative is (fun i => k*a i-h*c i) (fun i => k*b i-h*d i)
  have x := mul_pos nk nk
  have y := mul_pos nh nh
  have l₁ := mul_nonneg (show 0 ≤ k*k by grind) (nonnegative is u v)
  have l₂ := mul_nonneg (show 0 ≤ h*h by grind) (nonnegative is w z)
  unfold penalty at zero
  have haveU : power is u v=0 := cancel x (by grind)
  have haveV : power is w z=0 := cancel y (by grind)
  have h₀ : power is (fun i => k*a i-h*c i) (fun i => k*b i-h*d i)=0 := by grind
  refine ⟨haveU,haveV,?_⟩
  intro i hi
  have g := noLeak haveU i hi
  have f := noLeak haveV i hi
  have j := noLeak h₀ i hi
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem proportion {is : List I} {a b c d u v w z : I → R} {h k : R}
    (ok : aligned is a b c d u v w z h k) :
    k*k*power is a b=h*h*power is c d := by
  unfold power
  induction is with
  | nil => simp only [total]; grind
  | cons i is ih =>
    obtain ⟨_,_,_,_,e,f⟩ := ok i (by simp)
    have rest := ih (fun j hj => ok j (by simp [hj]))
    have t : norm (k*a i) (k*b i) = norm (h*c i) (h*d i) := by rw [e,f]
    rw [total,total,Semiring.left_distrib,Semiring.left_distrib,rest]
    unfold norm at t ⊢
    grind

/-- P,Q are branch probabilities on definite paths. C is this
    branch's contribution to return probability on the three phases. -/
def certificate (h k P Q C L : R) : Prop :=
  0 ≤ L ∧ L=k*k*P+h*h*Q-h*k*(4*C-P-Q) ∧ (L=0 → k*k*P=h*h*Q)

theorem certify (is : List I) (a b c d u v w z : I → R) {h k r : R}
    (nh : 0 < h) (nk : 0 < k) (phase : r*r=3/4) :
    certificate h k (power is a b+power is u v) (power is c d+power is w z)
      (kept is a b c d u v w z r) (penalty is a b c d u v w z h k) := by
  refine ⟨?_,?_,?_⟩
  · have l := nonnegative is (fun i => k*a i-h*c i) (fun i => k*b i-h*d i)
    have l₁ := mul_nonneg (square k) (nonnegative is u v)
    have l₂ := mul_nonneg (square h) (nonnegative is w z)
    unfold penalty
    grind
  · have e := threePhases is a b c d u v w z phase
    have b := congrArg (fun x => h*k*x) e
    rw [expandedPenalty]
    grind
  · intro zero
    obtain ⟨u₀,v₀,rows⟩ := exactRows is a b c d u v w z nh nk zero
    rw [u₀,v₀,Semiring.add_zero,Semiring.add_zero]
    exact proportion rows

def shortfall (eta d G C : R) := 1-eta*(2*G-1)-d*(2*C-1)

/-- Trace preservation on the two basis inputs and a complete two-sign
    split. G=(P+T)/2 and C=A+B are attempted probabilities. -/
theorem support {h k P Q S T A B L M : R}
    (unit : h*h+k*k=1) (first : P+S=1) (second : Q+T=1)
    (plus : certificate h k P Q A L) (minus : certificate k h S T B M) :
    shortfall (h*h-k*k) (2*h*k) ((P+T)/2) (A+B) = L+M ∧ 0 ≤ L+M := by
  refine ⟨?_,by have l := plus.1; have m := minus.1; grind⟩
  have s : S=1-P := by grind
  have q : Q=1-T := by grind
  unfold shortfall
  rw [plus.2.1,minus.2.1,s,q]
  clear plus minus first second s q
  grind

theorem rigid {h k P Q S T A B L M : R} (sep : k*k<h*h)
    (unit : h*h+k*k=1) (first : P+S=1) (second : Q+T=1)
    (plus : certificate h k P Q A L) (minus : certificate k h S T B M)
    (hit : shortfall (h*h-k*k) (2*h*k) ((P+T)/2) (A+B) = 0) :
    L=0 ∧ M=0 ∧ P=h*h ∧ Q=k*k ∧ S=k*k ∧ T=h*h := by
  have e := support unit first second plus minus
  have l : L=0 := by unfold certificate at *; grind
  have m : M=0 := by unfold certificate at *; grind
  have eq := plus.2.2 l
  have other := minus.2.2 m
  rw [show S=1-P by grind,show T=1-Q by grind] at other
  have pos : 0 < h*h-k*k := by grind
  have total : P+Q=1 := cancel pos (by grind)
  have diff : P-Q=h*h-k*k := by
    have t : (h*h+k*k)*(P-Q)=P-Q := by rw [unit,Semiring.one_mul]
    grind
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem scaled (is : List I) (a b : I → R) (h : R) :
    power is (fun i => h*a i) (fun i => h*b i) = h*h*power is a b := by
  unfold power norm
  induction is with
  | nil => simp only [total]; grind
  | cons i is ih =>
    simp only [total]
    rw [ih]
    grind

/-- At the supporting equality each resolved row is one complex
    multiple of the same positive diagonal target. The multiples
    have unit total squared norm, leaving the reduced update fixed. -/
theorem factor (is : List I) (a b c d u v w z : I → R) {h k : R}
    (nh : 0 < h) (nk : 0 < k) (zero : penalty is a b c d u v w z h k=0)
    (mass : power is a b+power is u v=h*h) :
    ∃ x y : I → R, power is x y=1 ∧
      ∀ i ∈ is, u i=0 ∧ v i=0 ∧ w i=0 ∧ z i=0 ∧
        a i=h*x i ∧ b i=h*y i ∧ c i=k*x i ∧ d i=k*y i := by
  obtain ⟨nu,_,rows⟩ := exactRows is a b c d u v w z nh nk zero
  have inv : h*h⁻¹=1 := Field.mul_inv_cancel (Preorder.ne_of_gt nh)
  have ma : power is a b=h*h := by grind
  refine ⟨fun i => h⁻¹*a i,fun i => h⁻¹*b i,?_,?_⟩
  · rw [scaled,ma]
    have t : (h*h⁻¹)*(h*h⁻¹)=1 := by rw [inv,Semiring.one_mul]
    grind
  · intro i hi
    obtain ⟨x,y,f,g,e,j⟩ := rows i hi
    refine ⟨x,y,f,g,?_,?_,?_,?_⟩
    · rw [← Semiring.mul_assoc,inv,Semiring.one_mul]
    · rw [← Semiring.mul_assoc,inv,Semiring.one_mul]
    · apply cancel nh
      rw [← e]
      grind
    · apply cancel nh
      rw [← j]
      grind

/-- A positive interior separation turns the residual into a
    quantitative bound on summed wrong-path power. -/
theorem leakage (is : List I) (a b c d u v w z : I → R) {m h k : R}
    (mh : m ≤ h*h) (mk : m ≤ k*k) :
    m*(power is u v+power is w z) ≤ penalty is a b c d u v w z h k := by
  have t := nonnegative is (fun i => k*a i-h*c i) (fun i => k*b i-h*d i)
  have l := mul_le_mul_of_nonneg_right mk (nonnegative is u v)
  have r := mul_le_mul_of_nonneg_right mh (nonnegative is w z)
  unfold penalty
  grind

#check total
#print axioms total
#check norm
#print axioms norm
#check power
#print axioms power
#check re
#print axioms re
#check im
#print axioms im
#check square
#print axioms square
#check zeroSquare
#print axioms zeroSquare
#check normLaw
#print axioms normLaw
#check nonnegative
#print axioms nonnegative
#check noLeak
#print axioms noLeak
#check residual
#print axioms residual
#check emptyRow
#print axioms emptyRow
#check overlap
#print axioms overlap
#check raw
#print axioms raw
#check joint
#print axioms joint
#check cell
#print axioms cell
#check pathRead
#print axioms pathRead
#check weights
#print axioms weights
#check signal
#print axioms signal
#check readout
#print axioms readout
#check loss
#print axioms loss
#check defect
#print axioms defect
#check visibilityCap
#print axioms visibilityCap
#check fringe
#print axioms fringe
#check distance
#print axioms distance
#check cost
#print axioms cost
#check costLaw
#print axioms costLaw
#check calibrated
#print axioms calibrated
#check luders
#print axioms luders
#check dephase
#print axioms dephase
#check threeFifths
#print axioms threeFifths
#check survived
#print axioms survived
#check trine
#print axioms trine
#check average
#print axioms average
#check kept
#print axioms kept
#check threePhases
#print axioms threePhases
#check penalty
#print axioms penalty
#check expandedPenalty
#print axioms expandedPenalty
#check aligned
#print axioms aligned
#check cancel
#print axioms cancel
#check exactRows
#print axioms exactRows
#check proportion
#print axioms proportion
#check certificate
#print axioms certificate
#check certify
#print axioms certify
#check shortfall
#print axioms shortfall
#check support
#print axioms support
#check rigid
#print axioms rigid
#check scaled
#print axioms scaled
#check factor
#print axioms factor
#check leakage
#print axioms leakage

end PartialPath
