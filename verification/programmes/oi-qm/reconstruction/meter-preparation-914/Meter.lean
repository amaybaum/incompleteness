import Readiness

/-!
# Equality in the two-row relaxation

The supports here are normalized by a²+b²=1. Weights on the two scaled
biases are a, 2b. Nothing below assumes a pair of identical contacts.
-/
namespace Readiness
open Std Lean.Grind TwoReads
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

theorem zeroOfSq {x : K} (h : x*x ≤ 0) : x = 0 := by
  have l : x ≤ 0 := sqReflect (by grind) (by grind)
  have r : -x ≤ 0 := sqReflect (by grind) (by grind)
  grind

/-- Keep the own-direction losses in the relaxation until tightness. -/
theorem supportCap {x y r s t v l m z w a b d : K}
    (span : r*r+s*s = 1) (hr : 0 ≤ r) (hs : 0 ≤ s)
    (rt : d*d = 2) (hd : 0 < d)
    (norm : a*a+b*b = 1) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (left : t*t+z*z ≤ 1) (right : v*v+w*w ≤ 1)
    (hl : l ≤ 1) (hm : m ≤ 1)
    (hx : x ≤ r*t+s*v) (hy : 2*y ≤ r*l+s*m+s*z+r*w) :
    a*x+2*b*y ≤ d+b*d := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hl hr
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hm hs
  exact support span rt (by grind) (by rw [norm]; grind) hd ha hb left right hx (by grind)

/-- Quadratic loss left after the own terms. Equality forces every residual
to vanish. The two rows can initially have different lengths. -/
theorem coreCap {r s t v z w a b d : K}
    (span : r*r+s*s = 1) (rt : d*d = 2) (hd : 0 < d)
    (norm : a*a+b*b = 1) (left : t*t+z*z ≤ 1) (right : v*v+w*w ≤ 1) :
    a*(r*t+s*v)+b*(s*z+r*w) ≤ d ∧
    (a*(r*t+s*v)+b*(s*z+r*w) = d →
      d*a*r=t ∧ d*a*s=v ∧ d*b*s=z ∧ d*b*r=w) := by
  have h1 := square (d*a*r-t)
  have h2 := square (d*a*s-v)
  have h3 := square (d*b*s-z)
  have h4 := square (d*b*r-w)
  have h5 : d*d*((a*a+b*b)*(r*r+s*s)) = 2 := by rw [span, norm, rt]; grind
  have h6 : d*(a*(r*t+s*v)+b*(s*z+r*w)) ≤ d*d := by grind
  constructor
  · by_cases bad : d < a*(r*t+s*v)+b*(s*z+r*w)
    · have := OrderedRing.mul_lt_mul_of_pos_left bad hd
      grind
    grind
  · intro eq
    have sat : d*(a*(r*t+s*v)+b*(s*z+r*w)) = d*d := by rw [eq]
    have e1 := zeroOfSq (x := d*a*r-t) (by grind)
    have e2 := zeroOfSq (x := d*a*s-v) (by grind)
    have e3 := zeroOfSq (x := d*b*s-z) (by grind)
    have e4 := zeroOfSq (x := d*b*r-w) (by grind)
    grind

theorem rigidRows {x y r s t v l m z w a b d : K}
    (span : r*r+s*s = 1) (hr : 0 ≤ r) (hs : 0 ≤ s)
    (rt : d*d = 2) (hd : 0 < d)
    (norm : a*a+b*b = 1) (ha : 0 ≤ a) (hb : 0 < b)
    (left : t*t+z*z ≤ 1) (right : v*v+w*w ≤ 1)
    (hl : l ≤ 1) (hm : m ≤ 1)
    (hx : x ≤ r*t+s*v) (hy : 2*y ≤ r*l+s*m+s*z+r*w)
    (sat : a*x+2*b*y = d+b*d) :
    r = s ∧ l = 1 ∧ m = 1 ∧ t = a ∧ v = a ∧ z = b ∧ w = b := by
  obtain ⟨cap, eq⟩ := coreCap span rt hd norm left right
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hl hr
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hm hs
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left hx ha
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left hy (Preorder.le_of_lt hb)
  have h5 : r+s ≤ d := by
    apply sqReflect (by grind)
    have := square (r-s)
    grind
  have h6 : r*l+s*m = d := by
    by_cases bad : r*l+s*m < d
    · have := OrderedRing.mul_lt_mul_of_pos_left bad hb
      grind
    grind
  have h7 : b*(r*l+s*m) = b*d := by rw [h6]
  have ed : r+s = d := by grind
  have e2 : (r+s)*(r+s) = 2 := by rw [ed, rt]
  obtain ⟨tr, vs, zs, wr⟩ := eq (by grind)
  have rs := zeroOfSq (x := r-s) (by grind)
  have rp : 0 < r := by grind
  have sp : 0 < s := by grind
  have el : l = 1 := by
    by_cases bad : l < 1
    · have := OrderedRing.mul_lt_mul_of_pos_left bad rp
      grind
    grind
  have em : m = 1 := by
    by_cases bad : m < 1
    · have := OrderedRing.mul_lt_mul_of_pos_left bad sp
      grind
    grind
  have dr : d*r = 1 := by
    have er : d = r+r := by grind
    have e : d*d = d*(r+r) := by rw [← er]
    grind
  have ds : d*s = 1 := by grind
  have ar : (d*r)*a = a := by rw [dr]; grind
  have bs : (d*s)*b = b := by rw [ds]; grind
  have as' : (d*s)*a = a := by rw [ds]; grind
  have br : (d*r)*b = b := by rw [dr]; grind
  grind

end Readiness

#print axioms Readiness.zeroOfSq
#print axioms Readiness.supportCap
#print axioms Readiness.coreCap
#print axioms Readiness.rigidRows
