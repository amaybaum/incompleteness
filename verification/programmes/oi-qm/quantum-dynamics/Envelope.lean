import Joint

/-!
# Three exact branches of the scalar channel-error optimization

For t in (0,1], a >= 0 and y in [a,1] obeying the weighted ellipse
obtained from the contraction argument in STABILITY, bound a+y.
-/
namespace Envelope
open Std Lean.Grind Sequential
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

theorem pos {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b := by
  have := OrderedRing.mul_le_mul_of_nonneg_left hb ha
  grind

structure Feasible (t a y : K) : Prop where
  t0 : 0 < t
  t1 : t ≤ 1
  a0 : 0 ≤ a
  ay : a ≤ y
  y1 : y ≤ 1
  edge : t*(a*a)+(1-t)*(y*y) ≤ 1-t*t

theorem low {t a y : K} (p : Feasible t a y) (ht : 2*t ≤ 1) :
    (a+y)*(a+y) ≤ 4*(1-t*t) := by
  obtain ⟨_,_,pa,ay,_,edge⟩ := p
  have u := pos (show 0 ≤ y-a by grind) (show 0 ≤ y+a by grind)
  have v := pos (show 0 ≤ y*y-a*a by grind) (show 0 ≤ 1-2*t by grind)
  have := sq (y-a)
  grind

theorem middle {t a y : K} (p : Feasible t a y) (ht : t < 1) :
    t*((a+y)*(a+y)) ≤ 1+t := by
  have h := p.edge
  have s := sq (t*a-(1-t)*y)
  by_cases bad : 1+t < t*((a+y)*(a+y))
  · have h' := OrderedRing.mul_lt_mul_of_pos_left bad (show 0 < 1-t by grind)
    grind
  grind

theorem high {t a y s : K} (p : Feasible t a y) (ht : 1-t ≤ t*t)
    (hs : 0 ≤ s) (sqS : s*s=1-t) :
    a+y ≤ 1+s := by
  obtain ⟨t0,t1,pa,ay,y1,edge⟩ := p
  have st : s ≤ t := reflect (by grind) (by grind)
  have sy := pos (show 0 ≤ 1-y by grind) (show 0 ≤ t-s by grind)
  have sk := OrderedRing.mul_le_mul_of_nonneg_left (sq (1-y)) (show 0 ≤ 1-t by grind)
  have sl := pos hs sy
  have sy2 := pos (show 0 ≤ t by grind) (sq (1-y))
  by_cases bad : 1+s < a+y
  · have lhs := OrderedRing.mul_lt_mul_of_pos_left
      (show s+(1-y) < a by grind) (show 0 < a+(s+(1-y)) by grind)
    have big := OrderedRing.mul_lt_mul_of_pos_left lhs t0
    have h1 : t*(s*s) = t*(1-t) := by rw [sqS]
    have h2 : s*s*(1-y) = (1-t)*(1-y) := by rw [sqS]
    grind
  grind

theorem branches {t a y H s : K} (p : Feasible t a y)
    (hs : 0 ≤ s) (eq : s*s=1-t) (ph : 0 ≤ H)
    (lo : 2*t ≤ 1 → H*H=4*(1-t*t))
    (mi : 1 ≤ 2*t → t*t ≤ 1-t → t*(H*H)=1+t)
    (hi : 1-t ≤ t*t → H=1+s) :
    a+y ≤ H := by
  by_cases hl : 2*t ≤ 1
  · apply reflect ph
    rw [lo hl]
    exact low p hl
  by_cases hh : 1-t ≤ t*t
  · rw [hi hh]
    exact high p hh hs eq
  have tt := p.t0
  have lt : t < 1 := by have := sq t; grind
  have h := middle p lt
  have h1 := mi (by grind) (by grind)
  apply reflect ph
  by_cases bad : H*H < (a+y)*(a+y)
  · have := OrderedRing.mul_lt_mul_of_pos_left bad tt
    grind
  grind

end Envelope
#print axioms Envelope.low
#print axioms Envelope.middle
#print axioms Envelope.high
#print axioms Envelope.branches
