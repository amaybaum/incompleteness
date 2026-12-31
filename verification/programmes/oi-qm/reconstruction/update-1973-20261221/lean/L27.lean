import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Attempted records for a delayed x attenuator after the locked
   positive filter. Conditional survival may depend on received power. -/
namespace IsolatedAttenuator

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def near (x y e : R) := x ≤ y+e ∧ y ≤ x+e

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem cancel {a b c : R} (nz : c ≠ 0) (eq : c*a=c*b) : a=b := by
  have l := congrArg (fun x => c⁻¹*x) eq
  rw [← Semiring.mul_assoc,← Semiring.mul_assoc,Field.inv_mul_cancel nz,Semiring.one_mul,Semiring.one_mul] at l
  exact l

/-- Input (1,u+iv)/√5. The filter diag(2,1)/√5 gives (2,u+iv)/5.
    These are the two attempted x powers before attenuation. -/
def port (u v : R) := ((2+u)*(2+u)+v*v)/50

theorem filter (u v : R) (input : u*u+v*v = 4) :
    port u v+port (-u) (-v) = 8/25 ∧ port u v-port (-u) (-v) = 4*u/25 := by
  unfold port
  grind

theorem fourInputs (p : R) (lock : p = 8/25) :
    port (2:R) 0 = p ∧ port (-2:R) 0 = 0 ∧
    port (0:R) 2 = p/2 ∧ port (0:R) (-2) = p/2 := by
  unfold port
  grind

/-- u is the incident fraction on +x conditional on the locked E.
    T is transmitted power on -x. The dump is inaccessible until lockout. -/
def intensity (T u : R) := u+T*(1-u)

def positive (p T : R) (f : R → R) (u : R) := p*f (intensity T u)*u / intensity T u

def negative (p T : R) (f : R → R) (u : R) :=
  p*f (intensity T u)*(T*(1-u)) / intensity T u

def refused (p T : R) (f : R → R) (u : R) := p*(1-f (intensity T u))

theorem live {T u : R} (nt : 0 < T) (ut : T ≤ 1) (nu : 0 ≤ u) (uu : u ≤ 1) :
    T ≤ intensity T u ∧ 0 < intensity T u ∧ intensity T u ≤ 1 := by
  have a := mul_le_mul_of_nonneg_right ut nu
  have b := mul_le_mul_of_nonneg_right ut (show 0 ≤ 1-u by grind)
  unfold intensity
  grind

theorem records {p T u : R} {f : R → R} (np : 0 ≤ p) (up : p ≤ 1)
    (nt : 0 < T) (ut : T ≤ 1) (nu : 0 ≤ u) (uu : u ≤ 1)
    (law : ∀ z, 0 < z → z ≤ 1 → 0 ≤ f z ∧ f z ≤ 1) :
    0 ≤ positive p T f u ∧ 0 ≤ negative p T f u ∧ 0 ≤ refused p T f u ∧
    0 ≤ 1-p ∧ positive p T f u+negative p T f u+refused p T f u+(1-p) = 1 := by
  obtain ⟨_,nz,uz⟩ := live nt ut nu uu
  obtain ⟨a,b⟩ := law _ nz uz
  have ok := Preorder.ne_of_gt nz
  have nf := mul_nonneg np a
  have h := mul_nonneg nf nu
  have k := mul_nonneg nf (mul_nonneg (show 0 ≤ T by grind) (show 0 ≤ 1-u by grind))
  have r := mul_nonneg np (show 0 ≤ 1-f (intensity T u) by grind)
  have hp : positive p T f u*intensity T u = p*f (intensity T u)*u := Field.div_mul_cancel ok
  have hm : negative p T f u*intensity T u = p*f (intensity T u)*(T*(1-u)) := Field.div_mul_cancel ok
  have pos : 0 ≤ positive p T f u := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right nz).mp
    grind
  have neg : 0 ≤ negative p T f u := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right nz).mp
    grind
  have sum : positive p T f u+negative p T f u = p*f (intensity T u) := by
    apply cancel ok
    rw [CommSemiring.mul_comm (intensity T u),CommSemiring.mul_comm (intensity T u)]
    rw [Semiring.right_distrib,hp,hm]
    unfold intensity
    grind
  unfold refused
  grind

/-- X and Y retain each attempted record by averaging hidden signs. -/
def X (g : R → R) := (g 1+g 0)/2
def Y (g : R → R) := (g (1/2)+g (1/2))/2

def xp (p T : R) (f : R → R) := X (positive p T f)
def xm (p T : R) (f : R → R) := X (negative p T f)
def yp (p T : R) (f : R → R) := Y (positive p T f)
def ym (p T : R) (f : R → R) := Y (negative p T f)

theorem xRows {T : R} (nt : 0 < T) (p : R) (f : R → R) :
    xp p T f = p*f 1/2 ∧ xm p T f = p*f T/2 ∧
    X (refused p T f) = p*(1-(f 1+f T)/2) := by
  have full : intensity T 1 = 1 := by unfold intensity; grind
  have low : intensity T 0 = T := by unfold intensity; grind
  have nz := Preorder.ne_of_gt nt
  have c : (p*f T*T)/T = p*f T := by
    rw [Field.div_eq_mul_inv,Semiring.mul_assoc,Field.mul_inv_cancel nz,Semiring.mul_one]
  unfold xp xm X positive negative refused
  rw [full,low]
  grind

theorem yRows {T : R} (nt : 0 < T) (p : R) (f : R → R) :
    (1+T)*yp p T f = p*f ((1+T)/2) ∧ ym p T f = T*yp p T f ∧
    Y (refused p T f) = p*(1-f ((1+T)/2)) := by
  have half : intensity T (1/2) = (1+T)/2 := by unfold intensity; grind
  have nz := Preorder.ne_of_gt (show 0 < (1+T)/2 by grind)
  have c : (p*f ((1+T)/2)*(1/2))/((1+T)/2)*((1+T)/2) = p*f ((1+T)/2)*(1/2) :=
    Field.div_mul_cancel nz
  unfold yp ym Y positive negative refused
  rw [half]
  grind

/-- Eliminate the unknown midpoint response. -/
theorem contrast {T : R} (nt : 0 < T) (p : R) (f : R → R) :
    p*(f T-T*f 1)/2 = T*(yp p T f-xp p T f) - (ym p T f-xm p T f) := by
  obtain ⟨a,b,_⟩ := xRows nt p f
  obtain ⟨_,c,_⟩ := yRows nt p f
  rw [a,b,c]
  grind

theorem stability {p T e d : R} {f : R → R} (nt : 0 < T)
    (plus : near (yp p T f) (xp p T f) e)
    (minus : near (ym p T f) (xm p T f) d) :
    near (p*f T) (p*T*f 1) (2*(T*e+d)) := by
  have id := contrast nt p f
  have l := mul_le_mul_of_nonneg_left plus.1 (show 0 ≤ T by grind)
  have u := mul_le_mul_of_nonneg_left plus.2 (show 0 ≤ T by grind)
  unfold near at *
  grind

theorem linearRows {p T k : R} {f : R → R} (nt : 0 < T)
    (unit : f 1 = k) (low : f T = k*T) (mid : f ((1+T)/2) = k*((1+T)/2)) :
    xp p T f = p*k/2 ∧ yp p T f = p*k/2 ∧ xm p T f = p*k*T/2 ∧ ym p T f = p*k*T/2 ∧
    X (refused p T f) = Y (refused p T f) := by
  obtain ⟨a,b,c⟩ := xRows nt p f
  obtain ⟨d,e,g⟩ := yRows nt p f
  rw [unit] at a
  rw [low] at b
  rw [mid] at d g
  rw [unit,low] at c
  have eq : yp p T f = p*k/2 := by
    apply cancel (Preorder.ne_of_gt (show 0 < 1+T by grind))
    grind
  rw [a,b,c,eq,g,e,eq]
  grind

theorem characterization {p : R} (np : 0 < p) (f : R → R) :
    (∀ T, 0 < T → T ≤ 1 → xp p T f = yp p T f ∧ xm p T f = ym p T f) ↔
    ∀ T, 0 < T → T ≤ 1 → f T = f 1*T := by
  constructor
  · intro same T nt ut
    have h := contrast nt p f
    obtain ⟨plus,minus⟩ := same T nt ut
    rw [plus,minus] at h
    apply cancel (Preorder.ne_of_gt np)
    grind
  · intro line T nt ut
    obtain ⟨a,b,c,d,_⟩ := linearRows (p := p) nt rfl (line T nt ut)
      (line _ (by grind) (by grind))
    grind

/-- A plus-only test determines the midpoint response. -/
theorem plusOnly {p T : R} (np : 0 < p) (nt : 0 < T) (f : R → R) :
    xp p T f = yp p T f ↔ f ((1+T)/2) = f 1*((1+T)/2) := by
  have x := (xRows nt p f).1
  have y := (yRows nt p f).1
  constructor
  · intro eq
    apply cancel (Preorder.ne_of_gt np)
    rw [← eq,x] at y
    grind
  · intro eq
    apply cancel (Preorder.ne_of_gt (show 0 < 1+T by grind))
    rw [eq] at y
    rw [x,y]
    grind

def normalize (_ : R) := (1:R)

def gap (p T : R) := p/(1+T)-p/2

theorem normalized {p T : R} (nt : 0 < T) :
    xp p T normalize = p/2 ∧ yp p T normalize = p/(1+T) ∧
    xm p T normalize = p/2 ∧ ym p T normalize = p-p/(1+T) ∧
    X (refused p T normalize) = 0 ∧ Y (refused p T normalize) = 0 := by
  obtain ⟨a,b,c⟩ := xRows nt p normalize
  obtain ⟨d,e,g⟩ := yRows nt p normalize
  have nz := Preorder.ne_of_gt (show 0 < 1+T by grind)
  have mul : p/(1+T)*(1+T) = p := Field.div_mul_cancel nz
  have val : yp p T normalize = p/(1+T) := by
    apply cancel nz
    rw [d]
    unfold normalize
    grind
  have one : normalize (1:R) = 1 := rfl
  have t : normalize T = 1 := rfl
  have m : normalize ((1+T)/2) = 1 := rfl
  rw [one] at a
  rw [t] at b
  rw [one,t] at c
  rw [m] at g
  rw [a,b,c,e,g,val]
  grind

theorem sharpStability {p T : R} (np : 0 ≤ p) (nt : 0 < T) (ut : T ≤ 1) :
    0 ≤ gap p T ∧
    yp p T normalize-xp p T normalize = gap p T ∧
    xm p T normalize-ym p T normalize = gap p T ∧
    p*(normalize T-T*normalize 1) = 2*(1+T)*gap p T := by
  obtain ⟨a,b,c,d,_,_⟩ := normalized (p := p) nt
  rw [a,b,c,d]
  have nz := Preorder.ne_of_gt (show 0 < 1+T by grind)
  have mul : p/(1+T)*(1+T) = p := Field.div_mul_cancel nz
  unfold gap normalize
  refine ⟨?_,by grind,by grind,by grind⟩
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show 0 < 1+T by grind)).mp
  have h := mul_le_mul_of_nonneg_left ut np
  grind

/-- Exact attempted law for one nonzero transmission. -/
theorem quarter {p T : R} (lock : p = 8/25) (setting : T = 1/4) :
    xp p T normalize = 4/25 ∧ yp p T normalize = 32/125 ∧
    xm p T normalize = 4/25 ∧ ym p T normalize = 8/125 ∧
    gap p T = 12/125 ∧ xp p T id = 4/25 ∧ yp p T id = 4/25 ∧
    xm p T id = 1/25 ∧ ym p T id = 1/25 ∧
    X (refused p T id) = 3/25 ∧ Y (refused p T id) = 3/25 := by
  have nt : 0 < T := by rw [setting]; grind
  obtain ⟨a,b,c,d,_,_⟩ := normalized (p := p) nt
  have pow := linearRows (p := p) (f := id) (k := 1) nt rfl (by simp; grind) (by simp; grind)
  obtain ⟨e,g,h,j,m⟩ := pow
  have x := (xRows nt p id).2.2
  simp only [id] at x
  rw [a,b,c,d,e,g,h,j,← m,x]
  unfold gap
  rw [lock,setting]
  grind (splits := 16)

/-- Every comparison on a common complete input must respect its
    event mismatch allowance. k,l charge separate attempted defects. -/
theorem robust {x y a b k l d e : R}
    (cx : near x (4/25) k) (cy : near y (32/125) l)
    (common : near a b d) (left : near x a e) (right : near y b e) (ne : 0 ≤ e) :
    0 ≤ e ∧ (12/125-k-l-d)/2 ≤ e := by
  unfold near at *
  grind

theorem sharpPrice {d : R} (nd : 0 ≤ d) (ud : d ≤ 12/125) :
    let e := (12/125-d)/2
    let a := 4/25+e
    let b := 32/125-e
    0 ≤ a ∧ b ≤ 8/25 ∧ a ≤ b ∧ b-a = d ∧
    near (4/25) a e ∧ near (32/125) b e := by
  unfold near
  grind

theorem commonPrice {a b e : R} (eq : a=b)
    (left : near (4/25) a e) (right : near (32/125) b e) : 6/125 ≤ e := by
  unfold near at *
  grind

theorem midpoint (a : R) (fixed : a = 26/125) :
    near (4/25) a (6/125) ∧ near (32/125) a (6/125) ∧
    near (4/25) (8/25-a) (6/125) ∧ near (8/125) (8/25-a) (6/125) := by
  unfold near
  grind

variable [DecidableLE R]

def threshold (z : R) := if 1/2 ≤ z then z else 0

theorem missingMinus {p : R} (np : 0 < p) :
    (∀ z : R, 0 < z → z ≤ 1 → 0 ≤ threshold z ∧ threshold z ≤ 1) ∧
    (∀ T : R, 0 < T → xp p T threshold = yp p T threshold) ∧
    xm p (1/4) threshold = 0 ∧ ym p (1/4) threshold = p/8 ∧ 0 < p/8 := by
  have one : threshold (1:R) = 1 := by unfold threshold; split <;> grind
  have low : threshold (1/4:R) = 0 := by unfold threshold; split <;> grind
  have plus : ∀ T : R, 0 < T → xp p T threshold = yp p T threshold := by
    intro T nt
    apply (plusOnly np nt _).mpr
    rw [one]
    unfold threshold
    split <;> grind
  refine ⟨?_,plus,?_⟩
  · intro z nz uz
    unfold threshold
    split <;> grind
  · have nt : (0:R) < 1/4 := by grind
    obtain ⟨a,b,_⟩ := xRows nt p threshold
    have h := (yRows nt p threshold).2.1
    rw [b,h,← plus _ nt,a,one,low]
    grind

#check near
#print axioms near
#check cancel
#print axioms cancel
#check port
#print axioms port
#check filter
#print axioms filter
#check fourInputs
#print axioms fourInputs
#check intensity
#print axioms intensity
#check positive
#print axioms positive
#check negative
#print axioms negative
#check refused
#print axioms refused
#check live
#print axioms live
#check records
#print axioms records
#check X
#print axioms X
#check Y
#print axioms Y
#check xp
#print axioms xp
#check xm
#print axioms xm
#check yp
#print axioms yp
#check ym
#print axioms ym
#check xRows
#print axioms xRows
#check yRows
#print axioms yRows
#check contrast
#print axioms contrast
#check stability
#print axioms stability
#check linearRows
#print axioms linearRows
#check characterization
#print axioms characterization
#check plusOnly
#print axioms plusOnly
#check normalize
#print axioms normalize
#check gap
#print axioms gap
#check normalized
#print axioms normalized
#check sharpStability
#print axioms sharpStability
#check quarter
#print axioms quarter
#check robust
#print axioms robust
#check sharpPrice
#print axioms sharpPrice
#check commonPrice
#print axioms commonPrice
#check midpoint
#print axioms midpoint
#check threshold
#print axioms threshold
#check missingMinus
#print axioms missingMinus

end IsolatedAttenuator
