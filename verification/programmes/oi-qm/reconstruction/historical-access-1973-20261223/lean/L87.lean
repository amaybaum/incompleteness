import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace TiltAllowance

def deficit (t : Rat) : Rat := ((7/25:Rat)*t-1/25)/4
def firstCell (t r : Rat) : Rat := -deficit t+r
def secondCell (t r : Rat) : Rat := 1/50+deficit t-r
def thirdCell (t z : Rat) : Rat := (49/25-(7/25:Rat)*t)/4+z
def fourthCell (t z : Rat) : Rat := (49/25+(7/25:Rat)*t)/4-z
def contrast (t r z : Rat) : Rat := (7/25:Rat)*t-2*(r+z)
def variationAllowance (b : Rat) : Rat := (14/25:Rat)*b
def absolute (x : Rat) : Rat := if 0 ≤ x then x else -x
def variationBound (b r z : Rat) : Prop :=
  r+z ≤ variationAllowance b ∧ r-z ≤ variationAllowance b ∧
  -r+z ≤ variationAllowance b ∧ -r-z ≤ variationAllowance b
def permitted (b e t r z : Rat) : Prop :=
  0 ≤ e ∧ -1 ≤ t ∧ t ≤ 1 ∧ 1-2*e ≤ t ∧
  0 ≤ firstCell t r ∧ 0 ≤ secondCell t r ∧ 0 ≤ thirdCell t z ∧ 0 ≤ fourthCell t z ∧
  7/25-2*e ≤ contrast t r z ∧ contrast t r z ≤ 7/25+2*e ∧
  variationBound b r z
def poleCost (b : Rat) : Rat := 3/7-4*b
def tiltedCost (b : Rat) : Rat := 3/25-(14/25:Rat)*b
def larger (x y : Rat) : Rat := if x ≤ y then y else x
def leastError (b : Rat) : Rat := larger 0 (larger (poleCost b) (tiltedCost b))

theorem variation_exact (b r z : Rat) :
    variationBound b r z ↔ absolute r+absolute z ≤ variationAllowance b := by
  unfold variationBound absolute
  by_cases hr : 0 ≤ r <;> by_cases hz : 0 ≤ z <;> simp only [hr,hz,ite_true,ite_false] <;> grind

theorem table_marginals (t r z : Rat) :
    firstCell t r+secondCell t r=1/50 ∧ thirdCell t z+fourthCell t z=49/50 ∧
    firstCell t r+thirdCell t z=(1-contrast t r z)/2 := by
  unfold firstCell secondCell thirdCell fourthCell contrast deficit
  grind

theorem two_bounds {b e t r z : Rat} (allowed : permitted b e t r z) :
    0 ≤ e ∧ poleCost b ≤ e ∧ tiltedCost b ≤ e := by
  unfold permitted variationBound variationAllowance firstCell deficit contrast at allowed
  unfold poleCost tiltedCost
  grind

theorem exact_witness {b e : Rat} (nonnegative : 0 ≤ e) (initial : e ≤ 3/7)
    (pole : poleCost b ≤ e) (tilt : tiltedCost b ≤ e) :
    ∃ t r z, permitted b e t r z := by
  let t : Rat := 1-2*e
  let r := deficit t
  let z0 : Rat := ((7/25:Rat)*t-7/25+2*e)/2-r
  unfold poleCost at pole
  unfold tiltedCost at tilt
  by_cases lower : z0 ≤ 0
  · refine ⟨t,r,z0,?_⟩
    unfold permitted variationBound variationAllowance firstCell secondCell thirdCell fourthCell contrast
    dsimp only [z0,r,t] at lower ⊢
    unfold deficit at lower ⊢
    refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> grind
  · refine ⟨t,r,0,?_⟩
    unfold permitted variationBound variationAllowance firstCell secondCell thirdCell fourthCell contrast
    dsimp only [z0,r,t] at lower ⊢
    unfold deficit at lower ⊢
    refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> grind

theorem larger_bounds (x y : Rat) : x ≤ larger x y ∧ y ≤ larger x y := by
  unfold larger
  split <;> grind

theorem larger_le (x y u : Rat) : larger x y ≤ u ↔ x ≤ u ∧ y ≤ u := by
  unfold larger
  split <;> grind

theorem exact_minimax (b : Rat) (hb : 0 ≤ b) :
    (∃ t r z, permitted b (leastError b) t r z) ∧
    (∀ e t r z, permitted b e t r z → leastError b ≤ e) := by
  have p : poleCost b ≤ 3/7 := by unfold poleCost; grind
  have q : tiltedCost b ≤ 3/7 := by unfold tiltedCost; grind
  have i : larger (poleCost b) (tiltedCost b) ≤ 3/7 :=
    (larger_le _ _ _).mpr ⟨p,q⟩
  have c := larger_bounds (poleCost b) (tiltedCost b)
  have d := larger_bounds 0 (larger (poleCost b) (tiltedCost b))
  have h : leastError b ≤ 3/7 := by
    unfold leastError
    exact (larger_le _ _ _).mpr ⟨by grind,i⟩
  constructor
  · exact exact_witness d.1 h (le_trans c.1 d.2) (le_trans c.2 d.2)
  · intro e t r z fit
    have k := two_bounds fit
    unfold leastError
    exact (larger_le _ _ _).mpr ⟨k.1,(larger_le _ _ _).mpr k.2⟩

theorem zero_allowance : leastError 0 = 3/7 := by
  unfold leastError larger poleCost tiltedCost
  split <;> (try split) <;> grind

theorem tilted_control : poleCost (1/7) < 0 ∧ leastError (1/7) = 1/25 := by
  unfold leastError larger poleCost tiltedCost
  constructor
  · grind
  · split <;> (try split) <;> grind

theorem zero_error_threshold : leastError (3/14) = 0 := by
  unfold leastError larger poleCost tiltedCost
  split <;> (try split) <;> grind

#check deficit
#print axioms deficit
#check firstCell
#print axioms firstCell
#check secondCell
#print axioms secondCell
#check thirdCell
#print axioms thirdCell
#check fourthCell
#print axioms fourthCell
#check contrast
#print axioms contrast
#check variationAllowance
#print axioms variationAllowance
#check absolute
#print axioms absolute
#check variationBound
#print axioms variationBound
#check permitted
#print axioms permitted
#check poleCost
#print axioms poleCost
#check tiltedCost
#print axioms tiltedCost
#check larger
#print axioms larger
#check leastError
#print axioms leastError
#check variation_exact
#print axioms variation_exact
#check table_marginals
#print axioms table_marginals
#check two_bounds
#print axioms two_bounds
#check exact_witness
#print axioms exact_witness
#check larger_bounds
#print axioms larger_bounds
#check larger_le
#print axioms larger_le
#check exact_minimax
#print axioms exact_minimax
#check zero_allowance
#print axioms zero_allowance
#check tilted_control
#print axioms tilted_control
#check zero_error_threshold
#print axioms zero_error_threshold

end TiltAllowance
