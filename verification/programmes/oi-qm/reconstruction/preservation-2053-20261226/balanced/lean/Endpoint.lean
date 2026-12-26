import Five
open Lean.Grind Std Lean.Grind.OrderedRing Five
namespace Endpoint
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- x,y are twice the moments of the modulus in the two halves.
theorem tangent (x y a b : R) (ha : b ≤ a) (hb : a ≤ 2*b) (hx : a ≤ x)
    (h : 2*b ≤ x+y) : 2*(b*b + (a-b)*(a-b)) ≤ x*x+y*y := by
  have j := sq_nonneg (a:=x-a)
  have k := sq_nonneg (a:=y-(2*b-a))
  have l := mul_nonneg (show 0 ≤ a-b by grind) (show 0 ≤ x-a by grind)
  have m := mul_nonneg (show 0 ≤ 2*b-a by grind) (show 0 ≤ x+y-2*b by grind)
  grind

-- a,b are multiplied by 5 in the imported conditioning equations.
theorem bound (t r : R) (h : 0 ≤ t) (hr : 11 < r) (rr : r*r = 122)
    (x y v : Ix → R) (agree : ∀ i, r*t ≤ 5*x i)
    (single : ∀ i, 22*t ≤ 5*(x i+y i))
    (square : ∀ i, x i*x i+y i*y i ≤ 2*v i) (cap : total v ≤ 5) :
    (121 + (r-11)*(r-11))*(t*t) ≤ 25 := by
  have lo : 11*t ≤ r*t := mul_le_mul_of_nonneg_right (by grind) h
  have hi : r*t ≤ 2*(11*t) := by
    have q : r ≤ 22 := by
      apply Classical.byContradiction
      intro hn
      have l : 22 < r := Std.not_le.mp hn
      have u := mul_pos (show 0 < r-22 by grind) (show 0 < r+22 by grind)
      grind
    have := mul_le_mul_of_nonneg_right q h
    grind
  have d (i : Ix) : (121 + (r-11)*(r-11))*(t*t) ≤ 25*v i := by
    have s := single i
    have e := tangent (5*x i) (5*y i) (r*t) (11*t) lo hi (agree i) (by grind)
    have k := square i
    grind
  have d0 := d 0
  have d1 := d 1
  have d2 := d 2
  have d3 := d 3
  have d4 := d 4
  unfold total at cap
  grind

theorem reject (t r : R) (hr : 11 < r) (c : 11*t=5)
    (h : (121+(r-11)*(r-11))*(t*t) ≤ 25) : False := by
  have y : 0 < r-11 := by grind
  have b : 0 < t := by grind
  have u := mul_pos (mul_pos y y) (mul_pos b b)
  have k := congrArg (fun z => z*z) c
  grind
end Endpoint
