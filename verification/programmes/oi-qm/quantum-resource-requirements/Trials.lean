import Std
open Lean.Grind
namespace Trials

/- Scalar consequences of the two-depth witness in the supplementary
   reviewer paper. Root represents sqrt(2 t (1-q)). -/
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

structure Test (t u q x : R) : Prop where
  leak : q ≤ 2*t
  sq : x^2 ≤ 2*t
  lower : 2*(1-2*u)^2 - 1 ≤ 2*x+q

theorem one {t u q x : R} (h : Test t u q x) (propagate : u ≤ 6*t) :
    1 < 70*t := by
  by_cases e : 1 < 70*t
  · exact e
  · obtain ⟨h1,h2,h3⟩ := h
    have a := OrderedRing.sq_nonneg (a:=100*x-17)
    have b := OrderedRing.sq_nonneg (a:=35*u-3)
    grind

theorem two {t u q x : R} (h : Test t u q x) :
    1 < 12*(t+u) := by
  obtain ⟨h1,h2,h3⟩ := h
  have a := OrderedRing.sq_nonneg (a:=3*x-1)
  have b := OrderedRing.sq_nonneg (a:=u)
  have c := OrderedRing.sq_nonneg (a:=4*x-1)
  have y : 1 ≤ 12*(t+u) := by grind
  by_cases e : 1 < 12*(t+u)
  · exact e
  · have z : u^2 ≤ 0 := by grind
    have j : u = 0 := by
      by_cases hz : 0 < u
      · have := OrderedRing.mul_lt_mul_of_pos_left hz hz
        grind
      · by_cases hn : u < 0
        · have := OrderedRing.mul_lt_mul_of_pos_left hn (show 0 < -u by grind)
          grind
        · grind
    have d := OrderedRing.sq_nonneg (a:=5*x-2)
    grind

#print axioms Trials.one
#print axioms Trials.two
end Trials
