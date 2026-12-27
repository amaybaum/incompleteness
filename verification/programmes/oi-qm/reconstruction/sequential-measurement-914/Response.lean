import Std

/-!
# A two-reader bound from directional contractions

The data are scaled: first and second biases are four times the excess
over chance.  A positive support weight is not a measured sharpness.
See RESULT for the geometry, physical and external instrument hypotheses.
-/

namespace TwoReads
open Std Lean.Grind
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

theorem sqMono {a b : K} (ha : 0 ≤ a) (hab : a ≤ b) : a*a ≤ b*b := by
  have hb : 0 ≤ b := by grind
  have l := OrderedRing.mul_le_mul_of_nonneg_right hab ha
  have r := OrderedRing.mul_le_mul_of_nonneg_left hab hb
  grind

theorem sqReflect {a b : K} (hb : 0 ≤ b) (h : a*a ≤ b*b) : a ≤ b := by
  by_cases e : b < a
  · have ha : 0 < a := by grind
    have l := OrderedRing.mul_le_mul_of_nonneg_right (Preorder.le_of_lt e) hb
    have r := OrderedRing.mul_lt_mul_of_pos_left e ha
    grind
  grind

theorem square (a : K) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · have t := OrderedRing.mul_le_mul_of_nonneg_left h h
    grind
  have h' : 0 ≤ -a := by grind
  have t := OrderedRing.mul_le_mul_of_nonneg_left h' h'
  grind

/-- Euclidean disk bound, including opposing signs and asymmetric outcomes. -/
theorem diskDot {p q u v a b : K} (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hu : u*u + a*a ≤ p*p) (hv : v*v + b*b ≤ q*q) :
    u*v + a*b ≤ p*q := by
  apply sqReflect (by have t := OrderedRing.mul_le_mul_of_nonneg_left hq hp; grind)
  have h0 : 0 ≤ u*u + a*a := by have := square u; have := square a; grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hv h0
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hu (square q)
  have h3 := square (u*b - a*v)
  grind

/-- Sum the two bounds on branch trace norms before discarding the sign.
The unequal radii allow a biased binary effect. -/
theorem branches {m n t p q z : K} (hp : 0 ≤ p) (hq : 0 ≤ q)
    (h : p + q = 2) (l : m*m + t*t ≤ p*p) (r : n*n + t*t ≤ q*q)
    (e : 2*z = m + n) : t*t + z*z ≤ 1 := by
  have hh := diskDot hp hq l r
  have k : (m+n)*(m+n) + 4*(t*t) ≤ (p+q)*(p+q) := by grind
  rw [← e, h] at k
  grind

/-- Conditional support from two contractions. The two complementary
directions can have different lengths and different contractions. -/
theorem support {x y r s t v z w a b g d : K}
    (span : r*r + s*s = 1) (e : d*d = 2) (ed : 0 ≤ d)
    (ag : g*g = 2*(a*a+b*b)) (pg : 0 < g)
    (pa : 0 ≤ a) (pb : 0 ≤ b)
    (l : t*t+z*z ≤ 1) (k : v*v+w*w ≤ 1)
    (first : x ≤ r*t+s*v)
    (second : 2*y ≤ r+s + s*z+r*w) :
    a*x+2*b*y ≤ g+b*d := by
  have rs : r+s ≤ d := by
    apply sqReflect ed
    have hh := square (r-s)
    grind
  have h1 := square (2*a*r-g*t)
  have h2 := square (2*b*s-g*z)
  have h3 := square (2*a*s-g*v)
  have h4 := square (2*b*r-g*w)
  have s1 := OrderedRing.mul_le_mul_of_nonneg_left l (square g)
  have s2 := OrderedRing.mul_le_mul_of_nonneg_left k (square g)
  have s3 : (a*a+b*b)*(r*r+s*s) = a*a+b*b := by rw [span];grind
  have core : a*(r*t+s*v)+b*(s*z+r*w) ≤ g := by
    by_cases bad : g < a*(r*t+s*v)+b*(s*z+r*w)
    · have big := OrderedRing.mul_lt_mul_of_pos_left bad pg
      grind
    grind
  have l1 := OrderedRing.mul_le_mul_of_nonneg_left first pa
  have l2 := OrderedRing.mul_le_mul_of_nonneg_left second pb
  have l3 := OrderedRing.mul_le_mul_of_nonneg_left rs pb
  grind

end TwoReads

#print axioms TwoReads.sqMono
#print axioms TwoReads.sqReflect
#print axioms TwoReads.square
#print axioms TwoReads.diskDot
#print axioms TwoReads.branches
#print axioms TwoReads.support
