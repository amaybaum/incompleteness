import Std

/- Signed responses (±1), two transverse coordinates per cell.
   b and c are the two opposite record probabilities, possibly unnormalized.
   The bounds below allow arbitrary finite lists and any positive tilt. -/
namespace Joint
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

theorem sq (x : R) : 0 ≤ x*x := by
  rcases Std.le_total (a := 0) (b := x) with h|h
  · exact OrderedRing.mul_nonneg h h
  · have hh : 0 ≤ -x := by grind
    have := OrderedRing.mul_nonneg hh hh
    grind

theorem lagrange {x y u v a d : R}
    (ha : x*x+y*y ≤ a) (hd : u*u+v*v ≤ d) :
    (x*u+y*v)*(x*u+y*v) ≤ a*d := by
  have hx := sq x
  have hy := sq y
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hd (show 0 ≤ x*x+y*y by grind)
  have hu := sq u
  have hv := sq v
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right ha (show 0 ≤ d by grind)
  have h3 := sq (x*v-y*u)
  grind

theorem tilt {b c z : R} (t : R) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hz : z*z ≤ 16*b*c) : t*z ≤ 2*(t*t*b+c) := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hz (sq t)
  have h2 := sq (t*t*b-c)
  have h3 := OrderedRing.mul_nonneg (sq t) hb
  have h4 : (t*z)*(t*z) ≤ (2*(t*t*b+c))*(2*(t*t*b+c)) := by grind
  apply Classical.byContradiction
  intro hn
  have h5 := OrderedRing.mul_pos (show 0 < t*z-2*(t*t*b+c) by grind)
    (show 0 < t*z+2*(t*t*b+c) by grind)
  grind

structure Part (R : Type) where
  w : R
  p : R
  q : R
  x : R
  y : R
  u : R
  v : R

def valid (r : Part R) : Prop :=
  0 ≤ r.w ∧ 0 ≤ r.p ∧ r.p ≤ 1 ∧ 0 ≤ r.q ∧ r.q ≤ 1 ∧
  r.x*r.x + r.y*r.y ≤ 4*r.p*(1-r.p) ∧
  r.u*r.u + r.v*r.v ≤ 4*r.q*(1-r.q)

def b (r : Part R) := (1-r.p)*r.q
def c (r : Part R) := r.p*(1-r.q)
def z (r : Part R) := r.x*r.u+r.y*r.v

theorem product (r : Part R) (hr : valid r) (t : R) :
    t*z r ≤ 2*(t*t*b r+c r) := by
  obtain ⟨_,hp,hP,hq,hQ,ha,hd⟩ := hr
  apply tilt
  · exact OrderedRing.mul_nonneg (show 0 ≤ 1-r.p by grind) hq
  · exact OrderedRing.mul_nonneg hp (show 0 ≤ 1-r.q by grind)
  · have := lagrange ha hd
    unfold z b c
    grind

def total (f : Part R → R) : List (Part R) → R
  | [] => 0
  | r::rs => r.w*f r + total f rs

theorem joint (xs : List (Part R)) (h : ∀ r ∈ xs, valid r) (t : R) :
    t*total z xs ≤ 2*(t*t*total b xs + total c xs) := by
  induction xs with
  | nil => simp [total]; grind
  | cons r rs ih =>
    have hr := h r (by simp)
    have hx := OrderedRing.mul_le_mul_of_nonneg_left (product r hr t) hr.1
    have ht := ih (fun s hs => h s (by simp [hs]))
    simp only [total]
    grind

/-- A single record setting costs 18e, even though two corner probabilities
    occur in the functional. The two constraints follow from total variation
    applied to the singleton and the union. -/
theorem transfer {Z B C z' b' c' e : R}
    (hj : 3*Z ≤ 2*(3*3*B+C))
    (hz : z' ≤ Z+4*e) (hb : B ≤ b'+e) (hu : B+C ≤ b'+c'+e) :
    3*z'-18*b'-2*c' ≤ 30*e := by grind

theorem distance (xs : List (Part R)) (h : ∀ r ∈ xs, valid r) {e : R}
    (hz : 2 ≤ 3*(total z xs+4*e)) (hb : total b xs ≤ e)
    (hu : 8*(total b xs+total c xs) ≤ 3+8*e) :
    1 ≤ 24*e := by
  have hx := joint xs h 3
  grind

/-- Scaled family z = 8g/9, b = 0, c = g/2, using the two event
    inequalities for the record distribution and the transverse errors. -/
theorem family (xs : List (Part R)) (h : ∀ r ∈ xs, valid r) {g e : R}
    (hz : 8*g ≤ 9*(total z xs+4*e)) (hb : total b xs ≤ e)
    (hu : 2*(total b xs+total c xs) ≤ g+2*e) :
    g ≤ 18*e := by
  have hx := joint xs h 3
  grind

/-- The extracted central subtable H with denominator 18 has entries
    3g,g,9g,3g, total mass 16g. Remainders na, nd occupy the poles. -/
theorem attaining {g : R} (hg : 0 ≤ g) (hs : 4*g ≤ 3) :
    ∃ na nd : R, 0 ≤ 16*g ∧ 0 ≤ na ∧ 0 ≤ nd ∧
      3*g+na = 9-g ∧ 3*g+nd = 9-9*g ∧
      (3*g)*(3*g) = g*(9*g) ∧
      16*g+na+nd = 18 ∧ 8*g-6*g=2*g := by
  exact ⟨9-4*g,9-12*g,by grind⟩

/-- Randomized linear score. x,y are success probabilities in the
    transverse settings, m the mean over assignment and outcomes. -/
theorem randomized {x y B C m e : R}
    (hm : 15*m = 3*x+3*y+9-9*B-C)
    (h : 3*((2*x-1)+(2*y-1))-18*B-2*C ≤ 30*e) :
    5*m ≤ 4+5*e := by grind

/-- A common record measurement with arbitrary pointer error g can
    conceal a nonzero input contrast in a product mixture. The observed
    P difference is 1/2 along Z and 0 along X. -/
theorem contrast {g d p : R} (hg : 0 < g) (hd : 9*d = g) (hp : 2*p = 1) :
    0 < p*d := by
  exact OrderedRing.mul_pos (by grind) (by grind)

end Joint
#print axioms Joint.lagrange
#print axioms Joint.tilt
#print axioms Joint.product
#print axioms Joint.joint
#print axioms Joint.transfer
#print axioms Joint.distance
#print axioms Joint.family
#print axioms Joint.attaining
#print axioms Joint.randomized
#print axioms Joint.contrast
