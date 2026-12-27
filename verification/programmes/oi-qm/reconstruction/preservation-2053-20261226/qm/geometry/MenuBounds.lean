import GainBounds

/- Criterion for a menu P. Both caps are maxima of sets of scalar
   cross-coefficients. The maximum hypotheses avoid any completeness
   assumption on the Lean scalar type. -/
namespace MenuBounds
open Lean.Grind BinaryRows GainBounds
variable {R : Type} [Field R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

def InUnit (x : R) : Prop := 0 ≤ x ∧ x ≤ 1

def Allows (P : R → R → Prop) (r : R) : Prop :=
  InUnit r ∧ ∀ a b, P a b → b + r*a ≤ 1

def Greatest (P : R → R → Prop) (r : R) : Prop :=
  Allows P r ∧ ∀ z, Allows P z → z ≤ r

def Swap (P : R → R → Prop) (a b : R) : Prop := P b a

def AtScore (p k : Table R) (a b u v : R) : Prop :=
  p.Valid ∧ p.Match ∧ p.A.left = a ∧ p.B.right = b ∧ (through p k).Hidden ∧
  (through p k).A.left = a*u ∧ (through p k).B.right = b*v

def Fits (P : R → R → Prop) (u v : R) : Prop :=
  ∃ k : Table R, k.Valid ∧ ∀ a b, P a b → ∃ p : Table R, AtScore p k a b u v

def Criterion (rx ry u v : R) : Prop :=
  ∃ t : R, InUnit t ∧ u ≤ t+(1-t)*ry ∧ v ≤ 1-t+t*rx

theorem proportion {x y : R} (hx : 0 ≤ x) (hy : x ≤ y) :
    ∃ z : R, InUnit z ∧ x = z*y := by
  by_cases h : y = 0
  · exact ⟨0, by unfold InUnit; grind, by grind⟩
  have hpos : 0 < y := by grind
  have e : x = x*y⁻¹*y := by
    have k := Field.inv_mul_cancel h
    grind
  refine ⟨x*y⁻¹, ⟨?_,?_⟩, e⟩
  · apply Classical.byContradiction
    intro f
    have k := OrderedRing.mul_pos (show 0 < -(x*y⁻¹) by grind) hpos
    grind
  · apply Classical.byContradiction
    intro f
    have k := OrderedRing.mul_pos (show 0 < x*y⁻¹-1 by grind) hpos
    grind

theorem clip {k : Table R} (h : k.Valid) (m : k.Hidden) :
    ∃ t : R, InUnit t ∧ k.A.left ≤ t ∧ k.B.right ≤ 1-t := by
  have d := diagonal h
  have e := m.2.2
  have c := cross h
  unfold Within at c
  by_cases l : 0 ≤ k.A.left
  · exact ⟨k.A.left, by unfold InUnit; grind⟩
  exact ⟨0, by unfold InUnit; grind⟩

theorem relax {u l t a b : R} (hu : InUnit u) (ht : InUnit t) (ha : 0 ≤ a)
    (h : a*u ≤ l*a+(1-l)*(1-b)) (e : l ≤ t) :
    a*u ≤ t*a+(1-t)*(1-b) := by
  unfold InUnit at *
  by_cases m : a+b ≤ 1
  · have h₁ := OrderedRing.mul_nonneg ha (show 0 ≤ 1-u by grind)
    have h₂ := OrderedRing.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ 1-a-b by grind)
    grind
  have g := OrderedRing.mul_nonneg (show 0 ≤ t-l by grind) (show 0 ≤ a+b-1 by grind)
  grind

theorem from_all {P : R → R → Prop} {u t r : R} (hu : InUnit u) (ht : InUnit t)
    (hr : Greatest P r) (h : ∀ a b, P a b → a*u ≤ t*a+(1-t)*(1-b)) :
    u ≤ t+(1-t)*r := by
  by_cases g : u ≤ t
  · have e := OrderedRing.mul_nonneg (show 0 ≤ 1-t by have := ht.2; grind) hr.1.1.1
    grind
  obtain ⟨z, hz, hzt⟩ := proportion (show 0 ≤ u-t by grind)
      (show u-t ≤ 1-t by have := hu.2; grind)
  have f : z ≤ r := by
    apply hr.2
    refine ⟨hz, ?_⟩
    intro a b hP
    have c := h a b hP
    have e : 0 < 1-t := by have := hu.2; grind
    apply Classical.byContradiction
    intro hbad
    have j : (u-t)*a = z*(1-t)*a := by rw [hzt]
    have d := OrderedRing.mul_pos e (show 0 < b+z*a-1 by grind)
    grind
  have e := OrderedRing.mul_nonneg (show 0 ≤ 1-t by have := ht.2; grind) (show 0 ≤ r-z by grind)
  grind

theorem necessary {P : R → R → Prop} {rx ry u v : R}
    (hrx : Greatest (Swap P) rx) (hry : Greatest P ry) (hu : InUnit u) (hv : InUnit v)
    (hP : ∀ a b, P a b → 0 ≤ a ∧ 0 ≤ b)
    (adv : ∃ a b, P a b ∧ 1 < a+b) (h : Fits P u v) : Criterion rx ry u v := by
  obtain ⟨k,hk,H⟩ := h
  obtain ⟨a,b,hab,hpos⟩ := adv
  obtain ⟨p,hp,mp,pa,pb,oh,_⟩ := H a b hab
  have kh := force_hidden hp mp (by rw [pa,pb]; exact hpos) oh
  obtain ⟨t,ht,lt,gt⟩ := clip hk kh
  have ht' : InUnit (1-t) := by unfold InUnit at *; grind
  refine ⟨t,ht,from_all hu ht hry ?_,?_⟩
  · intro x y pxy
    obtain ⟨s,hs,_,sx,sy,_,ex,_⟩ := H x y pxy
    have m := (estimates hs hk ⟨kh.1,kh.2.1⟩).1
    rw [sx,sy,ex] at m
    have nonneg : 0 ≤ x := (hP x y pxy).1
    exact relax hu ht nonneg m lt
  · have g : v ≤ 1-t+(1-(1-t))*rx := by
      apply from_all hv ht' hrx
      intro y x pxy
      obtain ⟨s,hs,_,sx,sy,_,_,ey⟩ := H x y pxy
      have m := (estimates hs hk ⟨kh.1,kh.2.1⟩).2
      rw [sx,sy,ey] at m
      have nonneg : 0 ≤ y := (hP x y pxy).2
      exact relax hv ht' nonneg m gt
    grind

end MenuBounds
