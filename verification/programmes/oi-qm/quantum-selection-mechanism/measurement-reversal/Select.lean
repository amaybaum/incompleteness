import Std

/- One label, two signs. ap+am = mass on the plus u pole,
   c = averaged selected mass at ±v, e = averaged joint error,
   h and k are the two late correct masses. d is a common
   path-TV upper bound. The comparison data are hypotheses. -/
namespace SelectiveReturn

theorem triangles (x y c e d l ap am h k cp cm : Rat)
    (hx : 0 ≤ x)
    (ref : cp+cm = c)
    (segment : 2*c-2*d ≤ ap+am+l)
    (correct : h+k = 2*(c-e))
    (pos : x*ap+y*h ≤ (1+x+y)*(cp+d))
    (neg : x*am+y*k ≤ (1+x+y)*(cm+d)) :
    x*(c-l)+y*(c-2*e) ≤ c+(2+4*x+2*y)*d := by
  have s := Rat.mul_le_mul_of_nonneg_left segment hx
  have t := congrArg (fun z => (1+x+y)*z) ref
  have u := congrArg (fun z => y*z) correct
  grind only

theorem finite (c e d l : Rat) (h :
    3*(c-l)+4*(c-2*e) ≤ 5*c+30*d) :
    2*c ≤ 3*l+8*e+30*d := by grind

/- Upper endpoint for any finite list of retained labels, after
   proving the selected mass per label constant across inputs. -/
structure Label where
  base : Rat
  slope : Rat
  kept : Rat
  low : kept ≤ base - slope
def sum (f : Label → Rat) : List Label → Rat
  | [] => 0
  | a::as => f a + sum f as

theorem overlap (a : List Label) :
    sum Label.kept a ≤ sum Label.base a - sum Label.slope a := by
  induction a with
  | nil => simp [sum] <;> grind
  | cons x xs ih =>
    have h := x.low
    simp only [sum]
    grind only

/- Composition in the mass and longitudinal coordinates.
   r,s are the recovery coefficients, clearing the determinant. -/
theorem filter (a b c d r s m z : Rat)
    (hr : r*(a*a-b*b) = c*a-d*b)
    (hs : s*(a*a-b*b) = a*d-b*c) :
    (r*(a*m+b*z)+s*(b*m+a*z))*(a*a-b*b) = (c*m+d*z)*(a*a-b*b) ∧
    (s*(a*m+b*z)+r*(b*m+a*z))*(a*a-b*b) = (d*m+c*z)*(a*a-b*b) := by
  have t := congrArg (fun x => x*(a*m+b*z)) hr
  have u := congrArg (fun x => x*(b*m+a*z)) hs
  have v := congrArg (fun x => x*(a*m+b*z)) hs
  have w := congrArg (fun x => x*(b*m+a*z)) hr
  constructor <;> grind only

#print axioms triangles
#print axioms finite
#print axioms overlap
#print axioms filter
end SelectiveReturn
