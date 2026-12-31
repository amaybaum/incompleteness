import Std
open Lean.Grind Std
/- Quantitative repeated exposure. A bounded transcript tree certificate,
   two equal unit weights at the root. n sums both expected contact counts.
   Leak coefficient a, strength s, hazard s², arbitrary intact labels.
   The local inequality is an interface assumption verified separately. -/
namespace Exposure
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

structure Branch (R : Type) where
  u : R
  v : R
  err : R
  dmg : R
  cost : R

def total (bs : List (Branch R)) (f : Branch R → R) : R :=
  bs.foldr (fun w n => f w + n) 0

inductive Run (a : R) : R → R → R → R → R → Prop
  | yes (x y : R) : Run a x y (y*y) 0 0
  | no (x y : R) : Run a x y (x*x) 0 0
  | probe (x y s : R) (bs : List (Branch R))
      (hx : 0 ≤ x) (hy : 0 ≤ y) (hs : 0 ≤ s)
      (first : total bs (fun i => i.u*i.u) + s^2 = 1)
      (second : total bs (fun i => i.v*i.v) + s^2 = 1)
      (law : 2*(1-total bs (fun i => i.u*i.v)) ≤ 3*s^2 + 2*a*s)
      (next : ∀ i ∈ bs, Run a (x*i.u) (y*i.v) i.err i.dmg i.cost) :
      Run a x y (total bs Branch.err) ((x*x+y*y)*s^2 + total bs Branch.dmg)
        ((x*x+y*y) + total bs Branch.cost)

theorem step {x y s a t c : R} (ha : 0 ≤ a) (ht : 0 ≤ t) (h : 2*(1-c) ≤ 3*s^2+2*a*s)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hs : 0 ≤ s) :
    24*t*x*y*(1-c) ≤ (x*x+y*y)*((18*t+1)*s^2+36*t*t*a*a) := by
  have l := OrderedRing.mul_le_mul_of_nonneg_left h
    (OrderedRing.mul_nonneg (show 0 ≤ 12*t by grind) (OrderedRing.mul_nonneg hx hy))
  have v := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a:=x-y))
    (OrderedRing.mul_nonneg (show 0 ≤ 6*t by grind)
      (show 0 ≤ 3*s^2+2*a*s by
        have g := OrderedRing.mul_nonneg ha hs
        have r := OrderedRing.sq_nonneg (a:=s)
        grind))
  have k := OrderedRing.mul_nonneg
    (show 0 ≤ x*x+y*y by
      have g := OrderedRing.mul_nonneg hx hx
      have m := OrderedRing.mul_nonneg hy hy
      grind)
    (OrderedRing.sq_nonneg (a:=s-6*t*a))
  grind

theorem forest {x y t a : R} (bs : List (Branch R))
    (ih : ∀ i ∈ bs, 24*t*(x*i.u)*(y*i.v) ≤
      8*t*((x*i.u)*(x*i.u)+(y*i.v)*(y*i.v))+10*t*i.err+
      (10*t+1)*i.dmg+36*t*t*a*a*i.cost) :
    24*t*x*y*total bs (fun i => i.u*i.v) ≤
      8*t*(x*x*total bs (fun i => i.u*i.u)+y*y*total bs (fun i => i.v*i.v))
      + 10*t*total bs Branch.err+(10*t+1)*total bs Branch.dmg+
      36*t*t*a*a*total bs Branch.cost := by
  induction bs with
  | nil => simp [total]; grind
  | cons i l h =>
    have w := ih i (.head l)
    have v := h (fun j hj => ih j (.tail i hj))
    simp only [total, List.foldr_cons] at v ⊢
    grind

theorem potential {x y a t e d n : R} (ha : 0 ≤ a) (ht : 0 ≤ t) (run : Run a x y e d n) :
    24*t*x*y ≤ 8*t*(x*x+y*y)+10*t*e+(10*t+1)*d+36*t*t*a*a*n := by
  induction run with
  | yes x y =>
    have h := OrderedRing.mul_nonneg ht (OrderedRing.sq_nonneg (a:=2*x-3*y))
    grind
  | no x y =>
    have h := OrderedRing.mul_nonneg ht (OrderedRing.sq_nonneg (a:=2*y-3*x))
    grind
  | probe x y s bs hx hy hs f g law _ ih =>
    have w := forest (x:=x) (y:=y) (t:=t) (a:=a) bs ih
    have q := step ha ht law hx hy hs
    have m := congrArg (fun z => t*x*x*z) f
    have l := congrArg (fun z => t*y*y*z) g
    grind

theorem needed {a t e d n N : R} (ha : 0 ≤ a) (ht : 0 < t) (small : 5*t ≤ 1)
    (run : Run a 1 1 e d n) (cost : n=2*N) (he : 0 ≤ e) (good : e+d ≤ 2*t) :
    1 ≤ 36*t*a*a*N := by
  have v := potential (t:=t) ha (by grind) run
  have p := OrderedRing.mul_le_mul_of_nonneg_left small (show 0 ≤ t by grind)
  have q := OrderedRing.mul_le_mul_of_nonneg_left good (show 0 ≤ t by grind)
  apply Classical.byContradiction
  intro h
  have k := OrderedRing.mul_lt_mul_of_pos_left (show 36*t*a*a*N<1 by grind) ht
  have u := congrArg (fun z => t*t*a*a*z) cost
  grind

#print axioms step
#print axioms forest
#print axioms potential
#print axioms needed
end Exposure
