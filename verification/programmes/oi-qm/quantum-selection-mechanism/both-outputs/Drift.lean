import Std

/- Rational reduction of the return bound with imperfect neutrality. -/
namespace DriftTest

theorem sq (a : Rat) : 0 ≤ a*a := by
  by_cases ha : 0 ≤ a
  · exact Rat.mul_nonneg ha ha
  · have h : 0 ≤ -a := by grind
    have t := Rat.mul_nonneg h h
    grind only

def envelope (l r s d : Rat) : Rat :=
  l*d + r*(1+d*d) + s*(1-d*d)

theorem cap (l r s z : Rat) (hs : r ≤ s)
    (budget : l*l + 4*(s*s-r*r) + 4*r ≤ 1) :
    2*envelope l r s z ≤ 1+z*z := by
  let q := 1-2*r+2*s
  have qp : 0 < q := by unfold q; grind
  have ht := sq (q*z-l)
  have eq : q*((1+z*z)-2*envelope l r s z) =
      (q*z-l)*(q*z-l) + (1-l*l-4*(s*s-r*r)-4*r) := by
    unfold envelope q
    grind only
  apply Classical.byContradiction
  intro bad
  have neg : 1+z*z-2*envelope l r s z < 0 := by grind
  have t := Rat.mul_lt_mul_of_pos_left neg qp
  grind only

structure Term where
  w : Rat
  d : Rat
  y : Rat
  weight : 0 ≤ w

def total (g : Term → Rat) : List Term → Rat
| [] => 0
| h::t => h.w*g h + total g t

theorem tangent (l r s z : Rat) (hs : r ≤ s) (L : List Term)
    (model : ∀ i ∈ L, i.y ≤ envelope l r s i.d) :
    total Term.y L ≤ total (fun _ => 1) L * envelope l r s z +
    (l+2*(r-s)*z)*(total Term.d L-z*total (fun _ => 1) L) := by
  induction L with
  | nil => simp [total] <;> grind
  | cons h t ih =>
    have hh := model h (by simp)
    have step := ih (by intro i hi; exact model i (by simp [hi]))
    have rd : 0 ≤ s-r := by grind
    have hp := Rat.mul_nonneg rd (sq (h.d-z))
    have bound : h.y ≤ envelope l r s z + (l+2*(r-s)*z)*(h.d-z) := by
      unfold envelope at *
      grind only
    have hw := Rat.mul_le_mul_of_nonneg_left bound h.weight
    simp only [total]
    grind only

theorem biasedReturn (l r s : Rat) (hs : r ≤ s)
    (budget : l*l + 4*(s*s-r*r) + 4*r ≤ 1)
    (L : List Term) (mass : total (fun _ => 1) L = 1)
    (model : ∀ i ∈ L, i.y ≤ envelope l r s i.d) :
    2*total Term.y L ≤ 1 + total Term.d L * total Term.d L := by
  have h := tangent l r s (total Term.d L) hs L model
  rw [mass] at h
  have b := cap l r s (total Term.d L) hs budget
  grind only

#print axioms sq
#print axioms cap
#print axioms tangent
#print axioms biasedReturn
end DriftTest
