import Response

/-!
# Scalar obligations for a single recoil law

See LAW and RESULT for the probability, source, rotation and controller reductions.
All quantities here are real scalars, expressed over a linearly ordered ring.
-/

namespace Readiness
open Std Lean.Grind TwoReads
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

/-- After removing the lower mean phase, c and v are first and second
cosine moments and w is the real double-angle moment. H bounds its projection. -/
theorem twoGains {c v w H : K} (variance : 0 ≤ v - c*c)
    (doubleAngle : w = 2*v-1) (projection : w ≤ H) : 2*c*c-1 ≤ H := by
  grind

/-- Separate the two targets. No phase assumption on the upper gain. -/
theorem obstruction {c H : K} (necessary : 2*c*c-1 ≤ H) (lower : 4*c*c = 3) :
    1 ≤ 2*H := by
  grind

/-- A direct aligned square with the indicated scores forces a stock
constraint if that actual pair obeys the external curved upper bound.
The height above the offset is nonnegative on this square. -/
theorem squareTest {x y u h d : K} (root : d*d = 2)
    (first : x = d*u) (second : 2*y = d*(1+h))
    (bound : x*x+(2*y-d)*(2*y-d) ≤ 2) : u*u+h*h ≤ 1 := by
  rw [first, second] at bound
  have e : d*d*(u*u+h*h) = 2*(u*u+h*h) := by rw [root]
  grind

/-- The axial singular value is one. A tilted own response is a
contraction and the other transmitted direction shares a disk with
the acquired sensitivity. No assumption of coplanarity. -/
theorem tilted {p q u h l z : K}
    (budget : u*u+h*h ≤ 1) (axes : p*p+q*q ≤ 1)
    (own : l*l = h*h+(1-h*h)*p*p)
    (cross : z*z = h*h+(1-h*h)*q*q) :
    l ≤ 1 ∧ (u*p)*(u*p)+z*z ≤ 1 := by
  have hh : 0 ≤ 1-h*h := by have := square u; grind
  have val := OrderedRing.mul_le_mul_of_nonneg_left axes hh
  have cost := OrderedRing.mul_le_mul_of_nonneg_right budget (square p)
  have aux := OrderedRing.mul_le_mul_of_nonneg_left (square q) hh
  constructor
  · apply sqReflect (by grind)
    grind
  · grind

/-- An interior saturated row with no own-direction loss forces an axial
read at the exposed strength. p is the absolute projection. -/
theorem aligned {p q u h z a : K}
    (budget : u*u+h*h ≤ 1) (axes : p*p+q*q ≤ 1)
    (own : 1 = h*h+(1-h*h)*p*p)
    (cross : z*z = h*h+(1-h*h)*q*q)
    (pos : 0 < a) (p0 : 0 ≤ p) (u0 : 0 ≤ u)
    (hit : u*p = a) : p = 1 ∧ q = 0 ∧ u = a ∧ z*z = h*h := by
  have up : 0 < u := by by_cases he : u = 0 <;> grind
  have uu := OrderedRing.mul_lt_mul_of_pos_left up up
  have hh : 0 < 1-h*h := by grind
  have sq : p*p = 1 := by
    by_cases lt : p*p < 1
    · have := OrderedRing.mul_lt_mul_of_pos_left lt hh
      grind
    have := square q
    grind
  have left : 1 ≤ p := sqReflect p0 (by grind)
  have right : p ≤ 1 := sqReflect (by grind) (by grind)
  have q0 : q ≤ 0 := sqReflect (by grind) (by grind)
  have q1 : -q ≤ 0 := sqReflect (by grind) (by grind)
  have pe : p = 1 := by grind
  have qe : q = 0 := by grind
  rw [pe] at hit
  rw [qe] at cross
  grind

end Readiness

#print axioms Readiness.twoGains
#print axioms Readiness.obstruction
#print axioms Readiness.squareTest
#print axioms Readiness.tilted
#print axioms Readiness.aligned
