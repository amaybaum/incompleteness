import Joint

/-!
# Sharp two-error estimate, from the spectral decomposition onwards

Mass is finite addition of scalar terms in the independent Rayleigh proof
in UPDATE. The decomposition and its budget inequalities remain analytical.
-/

namespace Disturbance
open Std Lean.Grind Sequential
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

theorem mul {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b := by
  have := OrderedRing.mul_le_mul_of_nonneg_left hb ha
  grind

theorem ray {a c d r x y w z : K}
    (unit : x*x+y*y=1) (cross : r*r ≤ a*c)
    (diag : z ≤ d*(x*x)+c*(y*y)+2*r*x*y)
    (hc : 0 ≤ c) (hd : 0 ≤ d) (da : d ≤ a)
    (hw : 0 ≤ w) (eq : w*w=c*c+4*(a-d)*c) :
    2*z ≤ 2*d+c+w := by
  have ct := mul (b:=c) (a:=a-d) (by grind) hc
  have cw : c ≤ w := reflect hw (by grind)
  have dc := OrderedRing.mul_le_mul_of_nonneg_left cw hd
  have ub : (d-c)*(d-c)+(2*r)*(2*r) ≤ (w+d)*(w+d) := by grind
  have p : (x*x-y*y)*(x*x-y*y)+(2*x*y)*(2*x*y)=1 := by
    have h : (x*x+y*y)*(x*x+y*y)=1 := by rw [unit]; grind
    grind
  let f := (d-c)*(x*x-y*y)+2*r*(2*x*y)
  have s := sq ((d-c)*(2*x*y)-2*r*(x*x-y*y))
  have id : ((d-c)*(d-c)+(2*r)*(2*r))*
      ((x*x-y*y)*(x*x-y*y)+(2*x*y)*(2*x*y))=(d-c)*(d-c)+(2*r)*(2*r) := by
    rw [p]; grind
  have hf : f ≤ w+d := by
    apply reflect (by grind)
    unfold f
    grind
  have g : (d+c)*(x*x+y*y)=d+c := by rw [unit]; grind
  unfold f at hf
  grind

inductive Mass (K : Type) [CommRing K] [LE K] : K → K → K → K → Prop
  | empty : Mass K 0 0 0 0
  | term (a c d z w r x y : K)
      (unit : x*x+y*y=1) (cross : r*r ≤ a*c)
      (diag : z ≤ d*(x*x)+c*(y*y)+2*r*x*y)
      (hc : 0 ≤ c) (hd : 0 ≤ d) (da : d ≤ a)
      (hw : 0 ≤ w) (eq : w*w=c*c+4*(a-d)*c) : Mass K a c d z
  | add {a c d z A C D Z : K} (l : Mass K a c d z) (r : Mass K A C D Z) :
      Mass K (a+A) (c+C) (d+D) (z+Z)

theorem zeroLeak {a c d z : K} (m : Mass K a c d z) :
    0 ≤ c ∧ (c=0 → z ≤ d) := by
  induction m with
  | empty => grind
  | term a c d z w r x y unit cross diag hc hd da hw eq =>
    have k := ray unit cross diag hc hd da hw eq
    refine ⟨hc, fun h => ?_⟩
    rw [h] at eq
    have q : w ≤ 0 := reflect (by grind) (by grind)
    grind
  | add _ _ ih jh => grind

theorem tangent {c a d l u h w : K}
    (hc : 0 ≤ c) (da : d ≤ a) (hl : 0 ≤ l) (hu : 0 ≤ u)
    (eq : w*w=c*c+4*(a-d)*c) (he : h*h=l*l+4*u*l) :
    2*h*w ≤ l*(c+4*(a-d))+(l+4*u)*c := by
  have pa := mul (a:=l) (b:=c+4*(a-d)) hl (by grind)
  have pb := mul (a:=l+4*u) (b:=c) (by grind) hc
  apply reflect (by grind)
  have s := sq (l*(c+4*(a-d))-(l+4*u)*c)
  have hh : (h*h)*(w*w)=(l*l+4*u*l)*(c*c+4*(a-d)*c) := by rw [he,eq]
  grind

theorem summed {a c d z l u h : K} (m : Mass K a c d z)
    (hl : 0 ≤ l) (hu : 0 ≤ u) (hh : 0 ≤ h) (he : h*h=l*l+4*u*l) :
    4*h*z ≤ (4*h-4*l)*d+4*l*a+(2*h+2*l+4*u)*c := by
  induction m with
  | empty => grind
  | term a c d z w r x y unit cross diag hc hd da hw eq =>
    have p := ray unit cross diag hc hd da hw eq
    have q := tangent hc da hl hu eq he
    have := OrderedRing.mul_le_mul_of_nonneg_left p hh
    grind
  | add _ _ ih jh => grind

theorem sharp {a c d z l e h : K} (m : Mass K a c d z)
    (hl : 0 ≤ l) (budget : 0 ≤ 1-e-l) (hh : 0 ≤ h)
    (he : h*h=l*l+4*(1-e-l)*l) (ha : a ≤ 1-l) (hc : c ≤ l) (hd : d ≤ e) :
    2*z ≤ 2*e+l+h := by
  have p := summed m hl budget hh he
  have := mul budget hl
  have lh : l ≤ h := reflect hh (by grind)
  by_cases hp : 0 < h
  · have p1 := OrderedRing.mul_le_mul_of_nonneg_left ha hl
    have p2 := OrderedRing.mul_le_mul_of_nonneg_left hc
      (show 0 ≤ 2*h+2*l+4*(1-e-l) by grind)
    have p3 := OrderedRing.mul_le_mul_of_nonneg_left hd (show 0 ≤ h-l by grind)
    by_cases bad : 2*e+l+h < 2*z
    · have := OrderedRing.mul_lt_mul_of_pos_left bad hp
      grind
    grind
  have t := zeroLeak m
  grind

end Disturbance

#print axioms Disturbance.ray
#print axioms Disturbance.zeroLeak
#print axioms Disturbance.tangent
#print axioms Disturbance.summed
#print axioms Disturbance.sharp
