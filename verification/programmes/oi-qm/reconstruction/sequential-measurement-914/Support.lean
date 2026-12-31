import Response

/-!
# A tilt obstruction and a quantitative continuation test

The extrema, derivative test and momentum assumptions are translated
in RESULT.  Here all inequalities are over a linearly ordered ring.
-/

namespace TwoReads
open Std Lean.Grind
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

theorem nm {x y : K} (h : 0 ≤ x) (k : 0 ≤ y) : 0 ≤ x*y := by
  have := OrderedRing.mul_le_mul_of_nonneg_left k h
  grind

theorem slope {x A B : K} (hx : 0 ≤ x) (a : A ≤ 1) (b : 1 ≤ 2*B) :
    4*A*(x*x) ≤ 2*x*B*(2*x*x+3) := by
  have sq := square x
  have h1 := nm (show 0 ≤ 1-A by grind) sq
  have h2 := nm hx (show 0 ≤ 2*B-1 by grind)
  have h3 := nm h2 (show 0 ≤ 2*x*x+3 by grind)
  have h4 := nm hx (show 0 ≤ 2*((x-1)*(x-1))+1 by have := square (x-1); grind)
  grind

theorem constantTerm {x A B : K} (hx : 0 ≤ x) (x1 : x ≤ 1)
    (a0 : 0 ≤ A) (a : A ≤ 1) (b : 1 ≤ 2*B) :
    4*A*(x*x)*(1+B) < B*(2*x*x+3)*(2*A+1) := by
  have h := sqMono hx x1
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left h a0
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left b a0
  have h3 := nm (show 0 ≤ B by grind) (square x)
  grind

/-- At a maximizer r,s are proportional to their two coefficients.
A nonaxial maximizer with x>0 would also have nonnegative left derivative
in the direction of increasing actual strength at fixed axial signal x.
These two weakened conditions are already inconsistent. -/
theorem noTilt {r s p x A B : K}
    (hr : 0 < r) (hp : 0 ≤ p) (hx : 0 ≤ x) (xx : x ≤ 1)
    (lo : 0 ≤ A) (hi : A ≤ 1) (ret : 1 ≤ 2*B)
    (ratio : s*(2*p*x+2*A+1) ≤ 2*r*(p+1+B))
    (deriv : r*B*(2*x*x+3) ≤ 2*s*A*x*x) : False := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left (slope hx hi ret) hp
  have h2 := constantTerm hx xx lo hi ret
  have h3 : 4*A*(x*x)*(p+1+B) < B*(2*x*x+3)*(2*p*x+2*A+1) := by grind
  have h4 := OrderedRing.mul_lt_mul_of_pos_left h3 hr
  have q : 0 ≤ 2*p*x+2*A+1 := by have := nm hp hx; grind
  have h5 := OrderedRing.mul_le_mul_of_nonneg_right deriv q
  have h6 := OrderedRing.mul_le_mul_of_nonneg_left ratio (nm lo (square x))
  grind

/-- Reduce the derivative inequality. L is sin(d) - d cos(d) and
D is d^3 cos(d). These functions enter only through their signs and bounds. -/
theorem maximizeAxial {r s p x u v A B C E L D : K}
    (hr : 0 < r) (hs : 0 ≤ s) (hp : 0 ≤ p) (hx : 0 ≤ x)
    (xu : x ≤ u) (uu : u ≤ 1) (vv : v ≤ 1)
    (lo : 0 ≤ A) (hi : A ≤ 1) (ret : 1 ≤ 2*B)
    (c : 1 ≤ 2*C) (e : E ≤ 1)
    (ratio : s*(p*u + A + C) = r*(p*v + E + B))
    (ls : 0 < L) (lb : 3*L ≤ 2*D)
    (stationary : r*B*(D + x*x*L) ≤ s*A*x*x*L) : False := by
  have k1 : 2*p*x+2*A+1 ≤ 2*(p*u+A+C) := by
    have := OrderedRing.mul_le_mul_of_nonneg_left xu hp
    grind
  have k2 : p*v + E + B ≤ p+1+B := by
    have := OrderedRing.mul_le_mul_of_nonneg_left vv hp
    grind
  have k3 : s*(2*p*x+2*A+1) ≤ 2*r*(p+1+B) := by
    have := OrderedRing.mul_le_mul_of_nonneg_left k1 hs
    have := OrderedRing.mul_le_mul_of_nonneg_left k2 (Preorder.le_of_lt hr)
    grind
  apply noTilt hr hp hx (show x ≤ 1 by grind) lo hi ret k3
  have hh := OrderedRing.mul_le_mul_of_nonneg_left lb
    (nm (Preorder.le_of_lt hr) (show 0 ≤ B by grind))
  by_cases lt : 2*s*A*x*x < r*B*(2*x*x+3)
  · have := OrderedRing.mul_lt_mul_of_pos_left lt ls
    grind
  grind

/-- Projections of the two parity differences on the normalized sum
and difference axes. The extra term is witnessed by a repeat read. -/
theorem parityBound {u v a b qe qo qd score gap : K}
    (weights : a*a+b*b = 1)
    (even : u*u ≤ qe) (odd : v*v ≤ qd) (axes : qo+qd ≤ 1)
    (test : qe-qo ≤ 2*gap)
    (pos : 0 ≤ score) (comparison : score ≤ a*u+b*v) :
    score*score ≤ 1+2*gap := by
  have h1 := square (a*v-b*u)
  have h2 : (a*a+b*b)*(u*u+v*v) = u*u+v*v := by rw [weights];grind
  have h3 := sqMono pos comparison
  grind

/- The raw repeat event is the sum of its two equal-sign branches.
Mass one and the signed product yield the measured probability. -/
omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem repeatEvent {pp pn np nn m : K}
    (mass : pp+pn+np+nn=1) (corr : pp+nn-pn-np=m) :
    2*(pp+nn)=1+m := by grind

end TwoReads

#print axioms TwoReads.nm
#print axioms TwoReads.slope
#print axioms TwoReads.constantTerm
#print axioms TwoReads.noTilt
#print axioms TwoReads.maximizeAxial
#print axioms TwoReads.parityBound
#print axioms TwoReads.repeatEvent
