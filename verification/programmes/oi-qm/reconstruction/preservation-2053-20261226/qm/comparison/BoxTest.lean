import Box
open Lean.Grind Std Lean.Grind.OrderedRing Forecast Wiring PairChecks Box Box.Pair
namespace BoxTest

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Gains on both sides of an arbitrary two-by-two submatrix of H/2.
theorem admissible {u v r s a b c d : R}
    (A : disk u v) (B : disk r s) (L : a*a+b*b+c*c+d*d ≤ 1) (j : Pair) :
    legal (axis (u*a*r) (u*b*s) j) (axis (v*c*r) (v*d*s) j) := by
  have J {i k : R} (z : disk i k) : legal (u*i) (v*k) := by
    unfold legal
    have h₁ := PairChecks.positive z A
    have h₂ := PairChecks.positive z (show disk u (-v) by unfold disk at *; grind)
    have h₃ := PairChecks.positive z (show disk (-u) v by unfold disk at *; grind)
    have h₄ := PairChecks.positive z (show disk (-u) (-v) by unfold disk at *; grind)
    grind
  have lift {x y : R} (h : disk x y) :
      legal (u*a*x + u*b*y) (v*c*x+v*d*y) := by
    rw [show u*a*x+u*b*y = u*(a*x+b*y) by grind,
        show v*c*x+v*d*y = v*(c*x+d*y) by grind]
    exact J (project h L)
  cases j with
  | pp => exact lift B
  | pm =>
    have b₀ := lift (show disk r (-s) by unfold disk at *; grind)
    simp only [axis]
    unfold legal at *
    grind
  | mp =>
    have b₀ := lift (show disk (-r) s by unfold disk at *; grind)
    simp only [axis]
    unfold legal at *
    grind
  | mm =>
    have b₀ := lift (show disk (-r) (-s) by unfold disk at *; grind)
    simp only [axis]
    unfold legal at *
    grind

theorem primitive {u v r s a b c d h t : R} (H : 4*h=1) (half : 2*t=1)
    (A : disk u v) (B : disk r s) (L : a*a+b*b+c*c+d*d ≤ 1)
    (pa : 2*(a*a) ≤ 1) (pb : 2*(b*b) ≤ 1)
    (pc : 2*(c*c) ≤ 1) (pd : 2*(d*d) ≤ 1) :
    Single (flat H).toAvg t (flat H)
      (fun j => avg H (axis (u*a*r) (u*b*s) j) (axis (v*c*r) (v*d*s) j)
        (admissible A B L j)) := by
  apply simple
  · have := gain_bound A B pa pb pc pd
    grind
  · grind

-- A nonconstant query and a genuinely changed posterior.
theorem exercised {h t : R} (H : 4*h=1) (half : 2*t=1) :
    ∃ (q : Avg Pair R) (x : T Pair R) (w : Pair → T Pair R) (z : R),
      fresh x ∧ Update q t x w ∧ Run Pair t x z ∧ mean x = 0 ∧
      mean (w pp) = t ∧ mean (w mm) = -t ∧ z=t*t := by
  have l : ∀ j, legal (axis t 0 j) (axis 0 0 j) := by
    intro j
    cases j <;> simp only [legal,axis] <;> grind
  let k := fun j => avg H (axis t 0 j) (axis 0 0 j) (l j)
  let q := (flat H).toAvg
  let f := fun a : Pair => Tree.leaf (I:=Pair) (axis 1 0 a : R)
  let x := Tree.ask (flat H) true f
  let w := fun j => Tree.ask (k j) false f
  have e : Single q t (flat H) k := simple H l (by have z := mul_le_mul_of_nonneg_left (show t ≤ 1 by grind) (show 0 ≤ t by grind); grind) (by grind)
  have step : Update q t x w := .hit e
  have law (j : Pair) : mean (w j) = axis t 0 j := by
    simp only [w,k,mean,f,avg,val,prob,axis]
    grind
  refine ⟨q,x,w,q.E (fun j => mean (w j)*mean (w j)),?_,step,
     .query step (fun _ => .stop _),?_,?_,?_,?_⟩
  · simp only [x,f,fresh,true_and,implies_true]
  · simp only [x,f,flat,avg,mean,val,prob,axis]
    grind
  · rw [law,axis]
    grind
  · rw [law,axis]
    grind
  · have eq : (fun j => mean (w j)*mean (w j)) = fun _ => t*t := by
      funext j
      rw [law]
      cases j <;> simp only [axis] <;> grind
    rw [eq,q.cst]

end BoxTest
