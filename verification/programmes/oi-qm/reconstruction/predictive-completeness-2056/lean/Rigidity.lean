import Triples
open Lean.Grind Std Lean.Grind.OrderedRing
namespace Rigidity
open Triples
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
-- The orientation, permutation, and fixed-row reduction are explicit
-- hypotheses. No Hilbert space or original conditional S ceiling assumed.
theorem deterministic (a b c : R) (h : Cell a b c) :
    (a=1 → c=b) ∧ (a= -1 → c= -b) := by unfold Cell at h; grind

set_option maxHeartbeats 1600000 in
theorem aligned (u v b c d h k x y z w i j l m n o : R)
    (hx : Cell u b x) (hy : Cell v b y) (hz : Cell u c z) (hw : Cell v c w)
    (hi : Cell u d i) (hj : Cell v d j) (hl : Cell u h l) (hm : Cell v h m)
    (hn : Cell v k n) (ho : Cell u k o) (hh : h ≤ 1) (hk : k ≤ 1)
    (sat : 25 ≤ (b+2*x+2*y)+(c+2*z+2*w)+(d+2*i+2*j)+(6*h-3*l+2*m)+(6*k-3*n+2*o)) :
    u=1 ∧ v=1 ∧ b=1 ∧ c=1 ∧ d=1 ∧ h=1 ∧ k=1 := by
  have bd := same u v b c d h k x y z w i j l m n o hx hy hz hw hi hj hl hm hn ho hh hk
  unfold Cell at *
  grind

set_option maxHeartbeats 3500000 in
theorem split (u v b c d h k x y z w i j l m n o : R)
    (hx : Cell u b x) (hy : Cell v b y) (hz : Cell u c z) (hw : Cell v c w)
    (hi : Cell u d i) (hj : Cell v d j) (hl : Cell u h l) (hm : Cell v h m)
    (hn : Cell v k n) (ho : Cell u k o) (hd : d ≤ 1)
    (sat : 25 ≤ (-3*b+2*x+2*y)+(-3*c+2*z+2*w)+(7*d+2*i+2*j)+
              (2*h-3*l+2*m)+(2*k-3*n+2*o)) :
    x+y+o-n=4 ∧ route x y o n=29 ∧ u=0 ∧ v=0 ∧ b=0 ∧ c=0 ∧ d=1 ∧ h=0 ∧ k=0 ∧
    x=1 ∧ y=1 ∧ z=1 ∧ w=1 ∧ i=0 ∧ j=0 ∧ l= -1 ∧ m=1 ∧ n= -1 ∧ o=1 ∧
    b+c-d+l+n= -3 := by
  have a1 := plus u v b x y hx hy
  have a2 := plus u v c z w hz hw
  have a3 := minus u v d i j hi hj hd
  have a4 := other u v h l m hl hm
  have a5 := other v u k n o hn ho
  have h1 : 2*((-3*b+2*x+2*y)+(-3*c+2*z+2*w)+(7*d+2*i+2*j)+
              (2*h-3*l+2*m)+(2*k-3*n+2*o)) +
            ((1-x)+(1-y)+(1-z)+(1-w)+(1+l)+(1-m)+(1+n)+(1-o)) ≤ 50 := by grind
  unfold Cell at *
  unfold route
  grind (splits := 35)

#print axioms deterministic
#print axioms aligned
#print axioms split
end Rigidity
