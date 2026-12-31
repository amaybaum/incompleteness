import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/-!
One covariance matrix for both normalized classical transfers.
Inputs are finite action moments. Feasibility of a covariance matrix
alone does not establish existence with given radial marginals.
-/
namespace CommonStock

variable {R : Type} [Field R]

/-- Diagonal action variances u,v,w and action covariances r,s,t
in the order 12,13,23. -/
def form (u v w r s t a b c : R) :=
  u*a^2 + v*b^2 + w*c^2 + 2*r*a*b + 2*s*a*c + 2*t*b*c

/-- x,y,z are means. The factor 2 at the first transfer accounts
for the repeated daughter. Both equations use the same moments. -/
def Transfers (x y z u r s t T₂ T₃ : R) : Prop :=
  2*T₂ = x^2+u - 4*(x*y+r) ∧
  T₃ = x*y+r - (x*z+s) - (y*z+t)

/-- Twice the corrected repeated residual, with the measured radial variance. -/
def repeated (x y u T₂ : R) := 2*T₂ - x^2 + 4*x*y - u
def distinct (x y z T₃ : R) := T₃ - x*y + z*(x+y)

theorem inferred (x y z u r s t T₂ T₃ : R) (h : Transfers x y z u r s t T₂ T₃) :
    repeated x y u T₂ = -4*r ∧ distinct x y z T₃ = r-s-t := by
  obtain ⟨h₂,h₃⟩ := h
  unfold repeated distinct
  constructor <;> grobner

theorem radial (x y u T₂ : R) :
    repeated x y u T₂ = 2*(T₂ - x^2 + 2*x*y) - (u - x^2) := by
  unfold repeated
  grobner

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def PSD (u v w r s t : R) : Prop := ∀ a b c, 0 ≤ form u v w r s t a b c

theorem two (u v r : R) (h : ∀ a b, 0 ≤ u*a^2 + v*b^2 + 2*r*a*b) :
    0 ≤ u ∧ 0 ≤ v ∧ r^2 ≤ u*v := by
  have l := h 1 0
  have k := h 0 1
  have p : 0 ≤ u := by grind
  have q : 0 ≤ v := by grind
  refine ⟨p,q,?_⟩
  by_cases a : 0 < u
  · have z := h (-r) u
    have eq : u*(-r)^2 + v*u^2 + 2*r*(-r)*u = u*(u*v-r^2) := by grobner
    rw [eq] at z
    have t : 0 ≤ u*v-r^2 := by
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left a).mp
      rw [Semiring.mul_zero]
      exact z
    grind
  by_cases b : 0 < v
  · have z := h v (-r)
    have eq : u*v^2 + v*(-r)^2 + 2*r*v*(-r) = v*(u*v-r^2) := by grobner
    rw [eq] at z
    have t : 0 ≤ u*v-r^2 := by
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left b).mp
      rw [Semiring.mul_zero]
      exact z
    grind
  have z := h 1 (-r)
  rw [show u = 0 by grind, show v = 0 by grind] at z ⊢
  grind

/-- Necessary constraints from (I₁,I₂) and (I₁+I₂,I₃). -/
theorem necessary (u v w r s t : R) (h : PSD u v w r s t) :
    (0 ≤ u ∧ 0 ≤ v ∧ r^2 ≤ u*v) ∧
    (0 ≤ u+v+2*r ∧ 0 ≤ w ∧ (s+t)^2 ≤ (u+v+2*r)*w) := by
  constructor
  · apply two
    intro a b
    have eq : u*a^2 + v*b^2 + 2*r*a*b = form u v w r s t a b 0 := by
      unfold form
      grobner
    rw [eq]
    exact h _ _ _
  · apply two
    intro a b
    have eq : (u+v+2*r)*a^2 + w*b^2 + 2*(s+t)*a*b = form u v w r s t a a b := by
      unfold form
      grobner
    rw [eq]
    exact h _ _ _

/-- Converse at covariance level, including zero variance of I₁+I₂. -/
theorem completion (u v w r k : R) (pu : 0 ≤ u) (pv : 0 ≤ v) (pw : 0 ≤ w)
    (d : r^2 ≤ u*v) (f : k^2 ≤ (u+v+2*r)*w) :
    ∃ s t, s+t = k ∧ PSD u v w r s t := by
  let V := u+v+2*r
  have ge : 0 ≤ V := by
    have p : 0 ≤ (u-v)^2 := sq_nonneg
    have eq : (u+v)^2 - (2*r)^2 = (u-v)^2 + 4*(u*v-r^2) := by grobner
    by_cases neg : u+v+2*r < 0
    · have i := mul_pos (show 0 < -(u+v+2*r) by grind)
        (show 0 < u+v-2*r by grind)
      have e : -(u+v+2*r)*(u+v-2*r) = (2*r)^2-(u+v)^2 := by grobner
      rw [e] at i
      grind
    · exact show 0 ≤ u+v+2*r by grind
  by_cases zero : V = 0
  · have h : u+v+2*r = 0 := zero
    have nn : 0 ≤ k^2 := sq_nonneg
    rw [h,Semiring.zero_mul] at f
    have kk := Field.of_pow_eq_zero k 2 (show k^2 = 0 by grind)
    have eq : (u-v)^2 = 4*(r^2-u*v) := by grobner
    have sq : 0 ≤ (u-v)^2 := sq_nonneg
    rw [eq] at sq
    have same := Field.of_pow_eq_zero (u-v) 2 (show (u-v)^2 = 0 by rw [eq]; grind)
    have uv : v = u := by grind
    have ur : r = -u := by grind
    refine ⟨0,0,by grind,?_⟩
    intro a b c
    have id : form u v w r 0 0 a b c = u*(a-b)^2 + w*c^2 := by
      rw [uv,ur]
      unfold form
      grobner
    rw [id]
    have i := mul_nonneg pu (sq_nonneg (a := a-b))
    have j := mul_nonneg pw (sq_nonneg (a := c))
    grind
  have pos : 0 < V := by grind
  let s := k*(u+r)/V
  let t := k*(v+r)/V
  have inv := Field.mul_inv_cancel zero
  have es : V*s = k*(u+r) := by simp only [s,Field.div_eq_mul_inv]; grobner
  have et : V*t = k*(v+r) := by simp only [t,Field.div_eq_mul_inv]; grobner
  have hV : V = u+v+2*r := rfl
  have sum : V*(s+t-k) = 0 := by grobner
  have st := (Field.of_mul_eq_zero sum).resolve_left zero
  refine ⟨s,t,by grind,?_⟩
  intro a b c
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
  have id : V*form u v w r s t a b c =
      ((u+r)*a+(v+r)*b+k*c)^2 + (u*v-r^2)*(a-b)^2 + (V*w-k^2)*c^2 := by
    unfold form
    grobner
  rw [Semiring.mul_zero, id]
  have i : 0 ≤ ((u+r)*a+(v+r)*b+k*c)^2 := sq_nonneg
  have j := mul_nonneg (show 0 ≤ u*v-r^2 by grind) (sq_nonneg (a := a-b))
  have l := mul_nonneg (show 0 ≤ V*w-k^2 by grind) (sq_nonneg (a := c))
  grind

/-- Test in terms of the two measured transfers. -/
theorem obstruction (x y z u v w r s t T₂ T₃ : R)
    (h : Transfers x y z u r s t T₂ T₃) (p : PSD u v w r s t) :
    let U := repeated x y u T₂
    let D := distinct x y z T₃
    U^2 ≤ 16*u*v ∧ 0 ≤ 2*(u+v)-U ∧
      (4*D+U)^2 ≤ 8*(2*(u+v)-U)*w := by
  obtain ⟨i,j⟩ := inferred _ _ _ _ _ _ _ _ _ h
  obtain ⟨⟨_,_,m⟩,q,_,f⟩ := necessary _ _ _ _ _ _ p
  dsimp only
  rw [i,j]
  have eq : (4*(r-s-t) + -4*r)^2 = 16*(s+t)^2 := by grobner
  have rel : 8*(2*(u+v) - -4*r)*w = 16*((u+v+2*r)*w) := by grobner
  rw [eq,rel]
  have left : (-4*r)^2 = 16*r^2 := by grobner
  rw [left]
  grind

/-- The two squared tests suffice for some covariance matrix at the
given scalar readings. No sign or distribution for the actions is built. -/
theorem matrixFromReadings (x y z u v w T₂ T₃ : R)
    (pu : 0 ≤ u) (pv : 0 ≤ v) (pw : 0 ≤ w)
    (a : (repeated x y u T₂)^2 ≤ 16*u*v)
    (d : (4*distinct x y z T₃ + repeated x y u T₂)^2 ≤
      8*(2*(u+v) - repeated x y u T₂)*w) :
    ∃ r s t, Transfers x y z u r s t T₂ T₃ ∧ PSD u v w r s t := by
  let r := -(repeated x y u T₂)/4
  let k := r - distinct x y z T₃
  have inv := Field.mul_inv_cancel (show (4:R) ≠ 0 by grind)
  have er : -4*r = repeated x y u T₂ := by
    simp only [r, Field.div_eq_mul_inv]
    grobner
  have ek : k = r - distinct x y z T₃ := rfl
  have h : r^2 ≤ u*v := by
    rw [show (repeated x y u T₂)^2 = 16*r^2 by grobner] at a
    grind
  have g : k^2 ≤ (u+v+2*r)*w := by
    rw [show (4*distinct x y z T₃ + repeated x y u T₂)^2 = 16*k^2 by grobner,
      show 8*(2*(u+v) - repeated x y u T₂)*w = 16*((u+v+2*r)*w) by grobner] at d
    grind
  obtain ⟨s,t,sum,p⟩ := completion u v w r k pu pv pw h g
  refine ⟨r,s,t,?_,p⟩
  unfold repeated at er
  unfold distinct at ek
  unfold Transfers
  constructor <;> grobner

/-- At equal variance p, both corrected residuals are at least f*p.
The resulting threshold is sharp at covariance level. -/
theorem plateauBound (p f r s t : R) (hp : 0 < p) (hf : 0 ≤ f)
    (h : PSD p p p r s t) (a : f*p ≤ -2*r) (b : f*p ≤ r-s-t) :
    9*f^2 + 4*f ≤ 8 := by
  have q := h 2 2 (3*f)
  have eq : form p p p r s t 2 2 (3*f) =
      8*p + 9*p*f^2 + 8*r + 12*f*(s+t) := by unfold form; grobner
  rw [eq] at q
  have u := mul_le_mul_of_nonneg_left a hf
  have v := mul_le_mul_of_nonneg_left b hf
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hp).mp
  grind

theorem plateauMatrix (p f : R) (hp : 0 < p) (hf : 0 ≤ f) (q : 9*f^2 + 4*f ≤ 8) :
    ∃ r s t, PSD p p p r s t ∧ -2*r = f*p ∧ r-s-t = f*p := by
  let r := -(f*p)/2
  let k := r-f*p
  have inv := Field.mul_inv_cancel (show (2:R) ≠ 0 by grind)
  have er : -2*r = f*p := by simp only [r, Field.div_eq_mul_inv]; grobner
  have ek : k = r-f*p := rfl
  have pp : 0 ≤ p^2 := sq_nonneg
  have d : r^2 ≤ p*p := by
    have e : 4*(p*p-r^2) = (4-f^2)*p^2 := by grobner
    have ge := mul_nonneg (show 0 ≤ 4-f^2 by grind) pp
    rw [← e] at ge
    grind
  have m : k^2 ≤ (p+p+2*r)*p := by
    have e : 4*((p+p+2*r)*p-k^2) = (8-4*f-9*f^2)*p^2 := by grobner
    have ge := mul_nonneg (show 0 ≤ 8-4*f-9*f^2 by grind) pp
    rw [← e] at ge
    grind
  have pos := Std.le_of_lt hp
  obtain ⟨s,t,sum,h⟩ := completion p p p r k pos pos pos d m
  exact ⟨r,s,t,h,er,by grobner⟩

theorem quarter (b r s t T₂ T₃ : R) (hb : 0 < b)
    (h : Transfers b b b (b^2) r s t T₂ T₃)
    (a : -(b^2) ≤ 4*T₂) (d : -(b^2) ≤ 4*T₃) :
    ¬ PSD (b^2) (b^2) (b^2) r s t := by
  intro p
  have z := p 8 8 9
  have eq : form (b^2) (b^2) (b^2) r s t 8 8 9 = -71*b^2 - 136*T₂ - 144*T₃ := by
    obtain ⟨u,v⟩ := h
    unfold form
    grobner
  rw [eq] at z
  have pos : 0 < b^2 := by rw [Semiring.pow_two]; exact mul_pos hb hb
  grind

/-- An independent linear test from the variance of the total action.
D is the weighted departure from Gaussian radial variances. -/
def excess (x y z u v w : R) := 2*(u-x^2) + (v-y^2) + (w-z^2)

theorem total (x y z u v w r s t T₂ T₃ : R)
    (h : Transfers x y z u r s t T₂ T₃) (p : PSD u v w r s t) :
    2*(T₂+T₃) ≤ excess x y z u v w + x^2 + (x-y)^2 + (x-z)^2 - 2*y*z := by
  have eq : form u v w r s t 1 1 1 = excess x y z u v w + x^2 +
      (x-y)^2 + (x-z)^2 - 2*y*z - 2*(T₂+T₃) := by
    obtain ⟨a,b⟩ := h
    unfold form excess
    grobner
  have f := p 1 1 1
  rw [eq] at f
  grind

def Window (b d x : R) := b-d ≤ x ∧ x ≤ b+d

theorem window (x y z u v w r s t T₂ T₃ b d : R)
    (h : Transfers x y z u r s t T₂ T₃) (p : PSD u v w r s t)
    (lo : d ≤ b) (i : Window b d x) (j : Window b d y) (k : Window b d z) :
    2*(T₂+T₃) ≤ excess x y z u v w - b^2 + 6*b*d + 7*d^2 := by
  have t₀ := total _ _ _ _ _ _ _ _ _ _ _ h p
  have aux : ∀ l m : R, -m ≤ l → l ≤ m → l^2 ≤ m^2 := by
    intro l m a c
    have ne := mul_nonneg (show 0 ≤ m+l by grind) (show 0 ≤ m-l by grind)
    rw [show (m+l)*(m-l) = m^2-l^2 by grobner] at ne
    grind
  unfold Window at i j k
  have xx := aux x (b+d) (by grind) i.2
  have xy := aux (x-y) (2*d) (by grind) (by grind)
  have xz := aux (x-z) (2*d) (by grind) (by grind)
  have yz := mul_le_mul_of_nonneg_right j.1 (show 0 ≤ z by grind)
  have zz := mul_le_mul_of_nonneg_left k.1 (show 0 ≤ b-d by grind)
  have eq : (b+d)^2 + (2*d)^2 + (2*d)^2 - 2*((b-d)*(b-d)) =
      -b^2 + 6*b*d + 7*d^2 := by grobner
  have le : x^2 + (x-y)^2 + (x-z)^2 - 2*y*z ≤
      (b+d)^2 + (2*d)^2 + (2*d)^2 - 2*((b-d)*(b-d)) := by grind
  rw [eq] at le
  grind

theorem coldWindow (x y z u v w r s t T₂ T₃ b d : R)
    (hb : 0 < b) (hd : 50*d = b)
    (i : Window b d x) (j : Window b d y) (k : Window b d z)
    (h : Transfers x y z u r s t T₂ T₃)
    (a : -3*b^2 ≤ 20*T₂) (c : -3*b^2 ≤ 20*T₃)
    (rad : 4*excess x y z u v w ≤ b^2) :
    ¬ PSD u v w r s t := by
  intro p
  have t₀ := window _ _ _ _ _ _ _ _ _ _ _ _ _ h p (by grind) i j k
  have eq : 2500*(excess x y z u v w - b^2 + 6*b*d + 7*d^2) =
      2500*excess x y z u v w - 2193*b^2 := by grobner
  have pos : 0 < b^2 := by rw [Semiring.pow_two]; exact mul_pos hb hb
  have ge : 2500*(2*(T₂+T₃)) ≤ 2500*(excess x y z u v w - b^2 + 6*b*d + 7*d^2) :=
    mul_le_mul_of_nonneg_left t₀ (by grind)
  rw [eq] at ge
  grind

/-- Altered radial moments from the two-atom control.
The same transfers can both vanish without the radial bound. -/
theorem altered (b : R) :
    Transfers b b b (3*b^2) 0 (-b^2) 0 0 0 ∧
    PSD (3*b^2) 0 (b^2/3) 0 (-b^2) 0 := by
  constructor
  · unfold Transfers
    constructor <;> grobner
  · intro a d c
    have inv := Field.mul_inv_cancel (show (3:R) ≠ 0 by grind)
    have eq : 3*form (3*b^2) 0 (b^2/3) 0 (-b^2) 0 a d c = (3*b*a-b*c)^2 := by
      rw [form, Field.div_eq_mul_inv]
      grobner
    have nn : 0 ≤ (3*b*a-b*c)^2 := sq_nonneg
    rw [← eq] at nn
    grind

/-- Averages at the two raw action triples, before centering. -/
def sample (b : R) (g : R → R → R → R) :=
  (g (4*b) b 0 + 3*g 0 b (4*b/3))/4

theorem sampleCheck (b : R) :
    sample b (fun i _ _ => i) = b ∧ sample b (fun _ j _ => j) = b ∧
    sample b (fun _ _ k => k) = b ∧
    sample b (fun i j _ => i^2 - 4*i*j) = 0 ∧
    sample b (fun i j k => i*j - k*(i+j)) = 0 ∧
    sample b (fun i _ _ => (i-b)^2) = 3*b^2 ∧
    sample b (fun _ j _ => (j-b)^2) = 0 ∧
    3*sample b (fun _ _ k => (k-b)^2) = b^2 ∧
    sample b (fun i _ k => (i-b)*(k-b)) = -b^2 := by
  have i := Field.mul_inv_cancel (show (3:R) ≠ 0 by grind)
  have j := Field.mul_inv_cancel (show (4:R) ≠ 0 by grind)
  simp only [sample, Field.div_eq_mul_inv]
  repeat' first | constructor | grobner

#check form
#print axioms form
#check Transfers
#print axioms Transfers
#check repeated
#print axioms repeated
#check distinct
#print axioms distinct
#check inferred
#print axioms inferred
#check radial
#print axioms radial
#check PSD
#print axioms PSD
#check two
#print axioms two
#check necessary
#print axioms necessary
#check completion
#print axioms completion
#check obstruction
#print axioms obstruction
#check matrixFromReadings
#print axioms matrixFromReadings
#check plateauBound
#print axioms plateauBound
#check plateauMatrix
#print axioms plateauMatrix
#check quarter
#print axioms quarter
#check excess
#print axioms excess
#check total
#print axioms total
#check Window
#print axioms Window
#check window
#print axioms window
#check coldWindow
#print axioms coldWindow
#check altered
#print axioms altered
#check sample
#print axioms sample
#check sampleCheck
#print axioms sampleCheck

end CommonStock
