import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/-!
Spectral consistency in measured units at u, 2u, 3u, 4u.
In the sharp test one unrestricted additive bias is shared by all widths
and one unrestricted coefficient is shared by the three inferred values.
-/
namespace ActionFit

variable {R : Type} [Field R]

/-- A spectral coefficient inferred from means. -/
def estimate (x y z : R) := (x+y)*z - x*y

def third (x y z : R) := estimate x y z - estimate x x y
def fourth (x y w : R) := estimate y y w - estimate x x y
def invariant (x y z w : R) := (w-y)*third x y z - (z-y)*fourth x y w

/-- The transfer law has to be justified independently. -/
theorem currentDifference (x y z a t₂ t₃ : R)
    (h₂ : t₂ = x^2 - 2*x*y + a) (h₃ : t₃ = x*y - (x+y)*z + a) :
    t₂ - t₃ = third x y z ∧ a = t₃ + estimate x y z := by
  unfold third estimate
  constructor <;> grobner

theorem withheld (x y z prediction : R) (p : (x+y)*prediction = x*(3*y-x)) :
    third x y z = (x+y)*(z-prediction) := by
  unfold third estimate
  grobner

theorem affine (g d x y z : R) :
    estimate (g*x+d) (g*y+d) (g*z+d) = g^2*estimate x y z + 2*g*d*z + d^2 := by
  unfold estimate
  grobner

theorem scale (g d x y z w : R) :
    invariant (g*x+d) (g*y+d) (g*z+d) (g*w+d) = g^3*invariant x y z w := by
  unfold invariant third fourth estimate
  grobner

/-- Subtracting a common bias d from the data has this exact effect. -/
def corrected (d x y z : R) := estimate (x-d) (y-d) (z-d)

theorem shift (d x y z w : R) :
    corrected d x y z - corrected d x x y = third x y z - 2*(z-y)*d ∧
    corrected d y y w - corrected d x x y = fourth x y w - 2*(w-y)*d := by
  unfold corrected third fourth estimate
  constructor <;> grobner

theorem eliminate (d x y z w : R) :
    invariant x y z w = (z-w)*corrected d x x y - (y-w)*corrected d x y z +
      (y-z)*corrected d y y w := by
  unfold invariant corrected third fourth estimate
  grobner

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def Within (e a b : R) := a-e ≤ b ∧ b ≤ a+e

def Fit (x y z w e d a : R) : Prop :=
  Within e a (corrected d x x y) ∧ Within e a (corrected d x y z) ∧
    Within e a (corrected d y y w)

/-- Necessary for any common correction, regardless of its sign. -/
theorem necessary (x y z w e d a : R) (hw : w ≤ z) (hy : z ≤ y)
    (h : Fit x y z w e d a) :
    Within (2*e*(y-w)) 0 (invariant x y z w) := by
  obtain ⟨⟨l,r⟩,⟨s,t⟩,u,v⟩ := h
  have p : 0 ≤ z-w := by grind
  have q : 0 ≤ y-w := by grind
  have b : 0 ≤ y-z := by grind
  have h₁ := mul_le_mul_of_nonneg_left l p
  have h₂ := mul_le_mul_of_nonneg_left r p
  have h₃ := mul_le_mul_of_nonneg_left s q
  have h₄ := mul_le_mul_of_nonneg_left t q
  have h₅ := mul_le_mul_of_nonneg_left u b
  have h₆ := mul_le_mul_of_nonneg_left v b
  rw [eliminate d]
  unfold Within
  grind

theorem center (u v e : R) (h : Within (2*e) u v) :
    Within e ((u+v)/2) u ∧ Within e ((u+v)/2) v := by
  have inv := Field.mul_inv_cancel (show (2:R) ≠ 0 by grind)
  have m : 2*((u+v)/2) = u+v := by rw [Field.div_eq_mul_inv]; grobner
  unfold Within at *
  grind

/-- Match the endpoints by the unique offset they determine.
Then center the remaining discrepancy. No order on z is needed here. -/
theorem sufficient (x y z w e : R) (p : w < y)
    (h : Within (2*e*(y-w)) 0 (invariant x y z w)) :
    ∃ d a, Fit x y z w e d a := by
  let d := fourth x y w/(2*(w-y))
  have inv := Field.mul_inv_cancel (show 2*(w-y) ≠ 0 by grind)
  have t : 2*(w-y)*d = fourth x y w := by
    simp only [d, Field.div_eq_mul_inv]
    grobner
  have he := (shift d x y z w).2
  have eq : corrected d y y w = corrected d x x y := by grind
  have id := eliminate d x y z w
  rw [eq] at id
  have f : invariant x y z w =
      (y-w)*(corrected d x x y - corrected d x y z) := by grobner
  rw [f] at h
  have r : 0 < y-w := by grind
  have dist : Within (2*e) (corrected d x x y) (corrected d x y z) := by
    unfold Within at *
    constructor <;> apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left r).mp <;> grind
  obtain ⟨u,v⟩ := center _ _ _ dist
  exact ⟨d, _, u, v, by rw [eq]; exact u⟩

/-- When the three inferred coefficients coincide, recover the bias
from either nonflat parent contrast. -/
theorem identified (x y z w d a : R) (h : Fit x y z w 0 d a) :
    2*(z-y)*d = third x y z ∧ 2*(w-y)*d = fourth x y w ∧
    a = corrected d x x y := by
  have s := shift d x y z w
  unfold Fit Within at h
  grind

theorem uniqueBias (x y z w d a k c : R) (n : z ≠ y ∨ w ≠ y)
    (h : Fit x y z w 0 d a) (g : Fit x y z w 0 k c) : d = k ∧ a = c := by
  obtain ⟨i,j,m⟩ := identified _ _ _ _ _ _ h
  obtain ⟨u,v,r⟩ := identified _ _ _ _ _ _ g
  have dk : d = k := by
    rcases n with nz | nw
    · have ne : 2*(z-y) ≠ 0 := by grind
      have eq : 2*(z-y)*(d-k) = 0 := by grobner
      have := (Field.of_mul_eq_zero eq).resolve_left ne
      grind
    · have ne : 2*(w-y) ≠ 0 := by grind
      have eq : 2*(w-y)*(d-k) = 0 := by grobner
      have := (Field.of_mul_eq_zero eq).resolve_left ne
      grind
  exact ⟨dk, by rw [m, r, dk]⟩

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem flat (x y d : R) :
    invariant x y y y = 0 ∧
    corrected d x y y - corrected d x x y = (x-y)^2 ∧
    corrected d y y y = corrected d x y y := by
  unfold invariant third fourth corrected estimate
  exact ⟨by grobner, by grobner, by grobner⟩

theorem flatNecessary (x y e d a : R) (h : Fit x y y y e d a) :
    (x-y)^2 ≤ 2*e := by
  rw [← (flat x y d).2.1]
  unfold Fit Within at h
  grind

theorem flatSufficient (x y e d : R) (h : (x-y)^2 ≤ 2*e) :
    ∃ a, Fit x y y y e d a := by
  obtain ⟨_,u,v⟩ := flat x y d
  have nn : 0 ≤ (x-y)^2 := sq_nonneg
  rw [← u] at h nn
  have dist : Within (2*e) (corrected d x x y) (corrected d x y y) := by
    unfold Within
    grind
  obtain ⟨l,r⟩ := center _ _ _ dist
  exact ⟨_,l,r, by rw [v]; exact r⟩

/-- Additional conditions for a fit with positive corrected widths and
nonnegative coefficient. For ordered data d < w suffices for positivity. -/
theorem geometry (x y z w d a : R) (h : Fit x y z w 0 d a) :
    (x-y)^2 = 2*(y-w)*(y-d) ∧ a = (x-d)*((y-d)-(x-y)) := by
  obtain ⟨_,j,k⟩ := identified _ _ _ _ _ _ h
  unfold fourth estimate at j
  unfold corrected estimate at k
  constructor <;> grobner

theorem physicalNecessary (x y z w d a : R) (px : y < x) (pw : w < y)
    (h : Fit x y z w 0 d a) (pd : d < w) (pa : 0 ≤ a) :
    2*(y-w) ≤ x-y := by
  obtain ⟨u,v⟩ := geometry _ _ _ _ _ _ h
  have r : 0 < x-d := by grind
  have ge : 0 ≤ (y-d)-(x-y) := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left r).mp
    rw [Semiring.mul_zero, ← v]
    exact pa
  have f := mul_le_mul_of_nonneg_left (show x-y ≤ y-d by grind)
    (show 0 ≤ 2*(y-w) by grind)
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show 0 < x-y by grind)).mp
  rw [← Semiring.pow_two, u]
  exact f

theorem physicalSufficient (x y z w : R) (pw : w < y) (c : invariant x y z w = 0)
    (gap : 2*(y-w) ≤ x-y) : ∃ d a, Fit x y z w 0 d a ∧ d < w ∧ 0 ≤ a := by
  have lo := sufficient x y z w 0 pw (by rw [c]; unfold Within; grind)
  obtain ⟨d,a,h⟩ := lo
  obtain ⟨u,v⟩ := geometry _ _ _ _ _ _ h
  have pos : 0 < 2*(y-w) := by grind
  have f := mul_le_mul_of_nonneg_right gap (show 0 ≤ x-y by grind)
  have diff : x-y ≤ y-d := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
    rw [← u, Semiring.pow_two]
    exact f
  refine ⟨d,a,h, by grind, ?_⟩
  rw [v]
  exact mul_nonneg (by grind) (by grind)

#check estimate
#print axioms estimate
#check third
#print axioms third
#check fourth
#print axioms fourth
#check invariant
#print axioms invariant
#check currentDifference
#print axioms currentDifference
#check withheld
#print axioms withheld
#check affine
#print axioms affine
#check scale
#print axioms scale
#check corrected
#print axioms corrected
#check shift
#print axioms shift
#check eliminate
#print axioms eliminate
#check Within
#print axioms Within
#check Fit
#print axioms Fit
#check necessary
#print axioms necessary
#check center
#print axioms center
#check sufficient
#print axioms sufficient
#check identified
#print axioms identified
#check uniqueBias
#print axioms uniqueBias
#check flat
#print axioms flat
#check flatNecessary
#print axioms flatNecessary
#check flatSufficient
#print axioms flatSufficient
#check geometry
#print axioms geometry
#check physicalNecessary
#print axioms physicalNecessary
#check physicalSufficient
#print axioms physicalSufficient

end ActionFit
