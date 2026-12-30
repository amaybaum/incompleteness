import Std

/- Scalar part of the conservative return obstruction, over rationals.
   The geometric derivation of the tangent budget is a paper proof. -/
namespace ReturnTest

theorem square (y : Rat) : 0 ≤ y*y := by
  by_cases hy : 0 ≤ y
  · exact Rat.mul_nonneg hy hy
  · have h : 0 ≤ -y := by grind
    have h2 := Rat.mul_nonneg h h
    grind only

theorem half (m r z p : Rat)
    (budget : 4*m*m + 4*r ≤ 1)
    (disk : z*z + p*p ≤ 1) :
    2 * (m*z + r*(1-p)) ≤ 1 := by
  let a := 1 - 2*r
  have mm : 0 ≤ m*m := square _
  have ha : 0 < a := by unfold a; grind
  have t1 : 0 ≤ (a*z-2*m)*(a*z-2*m) := square _
  have t2 : 0 ≤ (a*p+2*r)*(a*p+2*r) := square _
  have h := Rat.mul_le_mul_of_nonneg_left disk (square a)
  have eq : a*a*(1-z*z-p*p) + (a*z-2*m)*(a*z-2*m)
      + (a*p+2*r)*(a*p+2*r) + (1-4*m*m-4*r) =
      2*a*(1-2*(m*z+r*(1-p))) := by
    unfold a
    grind only
  have h1 : 0 ≤ 2*a*(1-2*(m*z+r*(1-p))) := by
    rw [← eq]
    grind only
  apply Classical.byContradiction
  intro bad
  have lt : 2*a*(1-2*(m*z+r*(1-p))) < 0 := by
    have hn : (1-2*(m*z+r*(1-p))) < 0 := by grind
    have pos : 0 < 2*a := by grind
    have lt := Rat.mul_lt_mul_of_pos_left hn pos
    grind only
  grind

structure Run where
  w : Rat
  d : Rat
  p : Rat
  z : Rat
  f : Rat
  weight : 0 ≤ w
  disk : z*z + p*p ≤ 1

def total (g : Run → Rat) : List Run → Rat
| [] => 0
| h::t => h.w*g h + total g t

theorem average (l m r : Rat)
    (budget : 4*m*m + 4*r ≤ 1)
    (L : List Run)
    (model : ∀ i ∈ L, i.f ≤ l*i.d + m*i.z + r*(1-i.p)) :
    2*total Run.f L ≤ total (fun _ => 1) L + 2*l*total Run.d L := by
  induction L with
  | nil => simp [total] <;> grind
  | cons h t ih =>
    have hh := model h (by simp)
    have step := ih (by intro i hi; exact model i (by simp [hi]))
    have bound := half m r h.z h.p budget h.disk
    have line : 2*h.f ≤ 1+2*l*h.d := by grind only
    have hw := Rat.mul_le_mul_of_nonneg_left line h.weight
    simp only [total]
    grind only

theorem exceptionMass (mass signal drift gap err : Rat)
    (proper : 2*signal ≤ mass + 2*drift)
    (contrast : 1 - err ≤ signal + (1-mass) + gap) :
    mass ≤ 2*(err+drift+gap) := by
  grind

#print axioms square
#print axioms half
#print axioms average
#print axioms exceptionMass
end ReturnTest
