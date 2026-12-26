import Std
open Lean.Grind Std Lean.Grind.OrderedRing
namespace Carrier
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
def q (x y : R) := x*x+y*y

-- Two observations on the same menu suffice for this estimate.
theorem sum_bound (a b c d x y : R) (pos : 0 < q x y)
    (u : q (a*x+b*y) (c*x+d*y) ≤ q x y)
    (v : q (a*(-y)+b*x) (c*(-y)+d*x) ≤ q x y) :
    q a c+q b d≤2 := by
  apply Classical.byContradiction
  intro k
  have h := mul_lt_mul_of_pos_right (Std.not_le.mp k) pos
  unfold q at *
  grind

theorem exact_map (a b c d i j k l : R) (fw : q a c+q b d ≤ 2) (bw : q i k+q j l ≤ 2)
    (p : a*i+b*k=1) (t : c*j+d*l=1) :
    i=a ∧ k=b ∧ j=c ∧ l=d := by
  have zero (f : R) (h : f*f ≤ 0) : f=0 := by
    by_cases e : 0<f
    · have := mul_pos e e
      grind
    · by_cases e' : f<0
      · have z : 0 < -f := by grind
        have := mul_pos z z
        grind
      · grind
  have na := sq_nonneg (a:=i-a)
  have nb := sq_nonneg (a:=k-b)
  have nc := sq_nonneg (a:=j-c)
  have nd := sq_nonneg (a:=l-d)
  unfold q at *
  have e : i-a=0 := zero _ (by grind)
  have f : k-b=0 := zero _ (by grind)
  have g : j-c=0 := zero _ (by grind)
  have h : l-d=0 := zero _ (by grind)
  grind

structure Frame (P : R → R → Prop) (x y : R) : Prop where
  nonzero : 0 < q x y
  largest : ∀ u v, P u v → q u v ≤ q x y
  mark : P x y
  quarter : P (-y) x

theorem rigid (P : R → R → Prop) (x y : R) (f : Frame P x y)
    (a b c d i j k l : R)
    (go : ∀ u v, P u v → P (a*u+b*v) (c*u+d*v))
    (back : ∀ u v, P u v → P (i*u+j*v) (k*u+l*v))
    (inv : a*i+b*k=1 ∧ c*j+d*l=1 ∧ a*j+b*l=0 ∧ i*a+j*c=1 ∧ k*b+l*d=1 ∧ i*b+j*d=0)
    (u v : R) : q (a*u+b*v) (c*u+d*v) = q u v := by
  have fw := sum_bound a b c d x y f.nonzero (f.largest _ _ (go _ _ f.mark))
    (f.largest _ _ (go _ _ f.quarter))
  have bw := sum_bound i j k l x y f.nonzero (f.largest _ _ (back _ _ f.mark))
    (f.largest _ _ (back _ _ f.quarter))
  obtain ⟨rfl,rfl,rfl,rfl⟩ := exact_map a b c d i j k l fw bw inv.1 inv.2.1
  obtain ⟨_,_,_,p,t,e⟩ := inv
  have u1 := congrArg (fun z => z*(u*u)) p
  have v1 := congrArg (fun z => z*(v*v)) t
  have uv := congrArg (fun z => z*(u*v)) e
  unfold q
  grind
end Carrier
