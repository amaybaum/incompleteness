import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace ReferenceRank

variable {R : Type} [Field R]

def combine (u v : R × R × R) (ab : R × R) : R × R × R :=
  (ab.1*u.1+ab.2*v.1, ab.1*u.2.1+ab.2*v.2.1, ab.1*u.2.2+ab.2*v.2.2)
def anchorMinor (u v : R × R × R) : R := u.1*v.2.1-u.2.1*v.1
def determinant (u v w : R × R × R) : R :=
  u.1*(v.2.1*w.2.2-v.2.2*w.2.1)-
  v.1*(u.2.1*w.2.2-u.2.2*w.2.1)+
  w.1*(u.2.1*v.2.2-u.2.2*v.2.1)
def shiftThird (w : R × R × R) (gap : R) : R × R × R := (w.1,w.2.1,w.2.2+gap)
def positivePort (contrast : R) : R := (1+contrast)/2
def predictedContrast (a b : R) : R := (3/5)*a+(4/5)*b

theorem two_columns_det_zero (u v : R × R × R) (a b c : R × R) :
    determinant (combine u v a) (combine u v b) (combine u v c)=0 := by
  unfold determinant combine
  grind

theorem one_component_minor_zero (x y : R × R × R) (a b : R) :
    anchorMinor (combine x y (a,0)) (combine x y (b,0))=0 := by
  unfold anchorMinor combine
  grind

theorem third_entry_effect (u v : R × R × R) (direction : R × R) (gap : R) :
    determinant u v (shiftThird (combine u v direction) gap)=gap*anchorMinor u v := by
  unfold determinant shiftThird anchorMinor combine
  grind

theorem port_reversal (contrast : R) (two_nonzero : (2:R)≠0) :
    positivePort contrast-positivePort (-contrast)=contrast ∧
    positivePort contrast+positivePort (-contrast)=1 := by
  unfold positivePort
  grind

def anchorOne : Rat × Rat × Rat := (3/10,-2/5,1/4)
def anchorTwo : Rat × Rat × Rat := (-2/5,-3/10,-1/4)
def withheld : Rat × Rat × Rat := combine anchorOne anchorTwo (3/5,4/5)

theorem finite_anchor_minor : anchorMinor anchorOne anchorTwo = -1/4 := by
  unfold anchorMinor anchorOne anchorTwo
  grind

theorem held_out_contrasts :
    withheld.1 = -7/50 ∧ withheld.2.1 = -12/25 ∧ withheld.2.2 = -1/20 := by
  unfold withheld combine anchorOne anchorTwo
  grind

theorem calibrated_and_rival_ranks :
    determinant anchorOne anchorTwo withheld = 0 ∧
    determinant anchorOne anchorTwo (shiftThird withheld (1/10)) = -1/40 := by
  constructor
  · unfold determinant withheld combine anchorOne anchorTwo
    grind
  · unfold withheld
    rw [third_entry_effect,finite_anchor_minor]
    grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def within (epsilon expected actual : R) : Prop :=
  -epsilon ≤ actual-expected ∧ actual-expected ≤ epsilon

theorem stated_tolerance {epsilon a b c observedA observedB observedC : R}
    (ea : within epsilon a observedA) (eb : within epsilon b observedB) (ec : within epsilon c observedC) :
    within ((12/5)*epsilon) (c-predictedContrast a b)
      (observedC-predictedContrast observedA observedB) := by
  unfold within at *
  unfold predictedContrast
  have pa := mul_nonneg (show (0:R)≤3/5 by grind) (show 0 ≤ epsilon-(observedA-a) by grind)
  have na := mul_nonneg (show (0:R)≤3/5 by grind) (show 0 ≤ epsilon+(observedA-a) by grind)
  have pb := mul_nonneg (show (0:R)≤4/5 by grind) (show 0 ≤ epsilon-(observedB-b) by grind)
  have nb := mul_nonneg (show (0:R)≤4/5 by grind) (show 0 ≤ epsilon+(observedB-b) by grind)
  grind

theorem rival_detected {a b c observedA observedB observedC : Rat}
    (rival : c-predictedContrast a b=1/10)
    (ea : within (1/50) a observedA) (eb : within (1/50) b observedB)
    (ec : within (1/50) c observedC) :
    6/125 < observedC-predictedContrast observedA observedB := by
  have h := stated_tolerance ea eb ec
  unfold within at h
  have errorSize : (12/5:Rat)*(1/50)=6/125 := by grind
  have lower := h.1
  rw [errorSize,rival] at lower
  unfold predictedContrast at lower ⊢
  grind

#check combine
#print axioms combine
#check anchorMinor
#print axioms anchorMinor
#check determinant
#print axioms determinant
#check shiftThird
#print axioms shiftThird
#check positivePort
#print axioms positivePort
#check predictedContrast
#print axioms predictedContrast
#check two_columns_det_zero
#print axioms two_columns_det_zero
#check one_component_minor_zero
#print axioms one_component_minor_zero
#check third_entry_effect
#print axioms third_entry_effect
#check port_reversal
#print axioms port_reversal
#check anchorOne
#print axioms anchorOne
#check anchorTwo
#print axioms anchorTwo
#check withheld
#print axioms withheld
#check finite_anchor_minor
#print axioms finite_anchor_minor
#check held_out_contrasts
#print axioms held_out_contrasts
#check calibrated_and_rival_ranks
#print axioms calibrated_and_rival_ranks
#check within
#print axioms within
#check stated_tolerance
#print axioms stated_tolerance
#check rival_detected
#print axioms rival_detected

end ReferenceRank
