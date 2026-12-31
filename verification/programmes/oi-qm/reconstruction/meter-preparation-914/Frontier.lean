import Meter

/-!
# A separating positive support after the physical reduction

K can be the reals. m is the transverse length at a *gain*, common to
the two rows. Supporting weights a,b have Euclidean norm one. These proofs
start after the analytical reductions to row data and moment expectations.
-/
namespace Readiness
open Std Lean.Grind TwoReads
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

/-- One reduced contact of a globally contained stock. -/
structure Row (m : K → K) (u p q l z : K) : Prop where
  gain : 0 ≤ u
  proj : 0 ≤ p
  budget : u*u + m u*m u ≤ 1
  axes : p*p+q*q ≤ 1
  own : l*l = m u*m u+(1-m u*m u)*p*p
  cross : z*z = m u*m u+(1-m u*m u)*q*q

theorem exposed {m : K → K} {x y r s u v p q i j l k z w a b d : K}
    (row0 : Row m u p q l z) (row1 : Row m v i j k w)
    (span : r*r+s*s = 1) (hr : 0 ≤ r) (hs : 0 ≤ s)
    (rt : d*d = 2) (hd : 0 < d)
    (norm : a*a+b*b = 1) (ha : 0 < a) (hb : 0 < b)
    (hx : x ≤ r*(u*p)+s*(v*i)) (hy : 2*y ≤ r*l+s*k+s*z+r*w) :
    a*x+2*b*y ≤ d+b*d ∧
    (a*x+2*b*y = d+b*d →
      u = a ∧ v = a ∧ p = 1 ∧ i = 1 ∧ m a*m a = b*b) := by
  obtain ⟨hl, left⟩ := tilted row0.budget row0.axes row0.own row0.cross
  obtain ⟨hk, right⟩ := tilted row1.budget row1.axes row1.own row1.cross
  constructor
  · exact supportCap span hr hs rt hd norm (Preorder.le_of_lt ha)
      (Preorder.le_of_lt hb) left right hl hk hx hy
  intro hit
  obtain ⟨_, lo, ko, t0, t1, z0, _⟩ := rigidRows span hr hs rt hd norm
    (Preorder.le_of_lt ha) hb left right hl hk hx hy hit
  obtain ⟨pp, _, uu, zz⟩ := aligned row0.budget row0.axes
    (by have eq := row0.own; rw [lo] at eq; grind) row0.cross ha row0.proj row0.gain t0
  obtain ⟨ii, _, vv, _⟩ := aligned row1.budget row1.axes
    (by have eq := row1.own; rw [ko] at eq; grind) row1.cross ha row1.proj row1.gain t1
  rw [uu, z0] at zz
  exact ⟨uu, vv, pp, ii, zz.symm⟩

/-- Strict failure at the half-gain tangent. The double-angle projection
is bounded by the upper-gain modulus, to which the stock budget applies.
No saturation assumption at a second support is needed. -/
theorem missingSupport {m : K → K} {x y r s u v p q i j l k z w a b d V W : K}
    (row0 : Row m u p q l z) (row1 : Row m v i j k w)
    (span : r*r+s*s = 1) (hr : 0 ≤ r) (hs : 0 ≤ s)
    (rt : d*d = 2) (hd : 0 < d)
    (norm : a*a+b*b = 1) (ha : 0 < a) (hb : 0 < b)
    (hx : x ≤ r*(u*p)+s*(v*i)) (hy : 2*y ≤ r*l+s*k+s*z+r*w)
    (half : 2*a = 1) (budget : 1+m 1*m 1 ≤ 1)
    (variance : 0 ≤ V-m a*m a) (angle : W = 2*V-1)
    (projection : W ≤ m 1) : a*x+2*b*y < d+b*d := by
  obtain ⟨le, eq⟩ := exposed row0 row1 span hr hs rt hd norm ha hb hx hy
  by_cases h : a*x+2*b*y = d+b*d
  · obtain ⟨_, _, _, _, sat⟩ := eq h
    have top := zeroOfSq (x := m 1) (by grind)
    have low := twoGains variance angle projection
    have one : (2*a)*(2*a) = 1 := by rw [half]; grind
    have := obstruction low (by grind)
    grind
  grind

/-- Scalar vertical slice. Both rows must use the whole first contrast.
Here t and v include the gain and the absolute projection. -/
theorem endRows {r s t v d : K}
    (span : r*r+s*s = 1) (hr : 0 ≤ r) (hs : 0 ≤ s)
    (rt : d*d = 2) (hd : 0 < d)
    (ht : t ≤ 1) (hv : v ≤ 1) (hit : d ≤ r*t+s*v) :
    r = s ∧ r+s = d ∧ t = 1 ∧ v = 1 := by
  have l := OrderedRing.mul_le_mul_of_nonneg_left ht hr
  have k := OrderedRing.mul_le_mul_of_nonneg_left hv hs
  have up : r+s ≤ d := by
    apply sqReflect (Preorder.le_of_lt hd)
    have := square (r-s)
    grind
  have h : r+s = d := by grind
  have e : (r+s)*(r+s) = 2 := by rw [h, rt]
  have rs := zeroOfSq (x := r-s) (by grind)
  have rt' : 0 < r := by grind
  have st' : 0 < s := by grind
  have tl : t = 1 := by
    by_cases bad : t < 1
    · have := OrderedRing.mul_lt_mul_of_pos_left bad rt'
      grind
    grind
  by_cases bad : v < 1
  · have := OrderedRing.mul_lt_mul_of_pos_left bad st'
    grind
  grind

end Readiness

#print axioms Readiness.exposed
#print axioms Readiness.missingSupport
#print axioms Readiness.endRows
