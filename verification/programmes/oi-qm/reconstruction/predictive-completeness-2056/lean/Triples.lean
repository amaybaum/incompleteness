import Std
open Lean.Grind Std Lean.Grind.OrderedRing
namespace Triples
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Necessary binary probability inequalities for one product on a cell.
-- u,v are the means of the two other rows, b the common column mean.
def Cell (a b c : R) : Prop :=
  c ≤ 1-a+b ∧ c ≤ 1+a-b ∧ -c ≤ 1-a-b ∧ -c ≤ 1+a+b

-- First three rows have been replaced by their committed signs.
-- A column under the fixed +,+,+ pattern, among the first three columns.
theorem common (u v b x y : R) (hx : Cell u b x) (hy : Cell v b y) :
    2*(b+2*x+2*y) ≤ 8+u+v := by
  unfold Cell at *
  grind

-- For excess fixed weight the maximum is at b=1.
theorem side (u v b x y : R) (hx : Cell u b x) (hy : Cell v b y) (_hb : b ≤ 1) :
    6*b-3*x+2*y ≤ 6-3*u+2*v := by
  unfold Cell at *
  grind

theorem same (u v b c d h k x y z w i j l m n o : R)
    (hx : Cell u b x) (hy : Cell v b y) (hz : Cell u c z) (hw : Cell v c w)
    (hi : Cell u d i) (hj : Cell v d j) (hl : Cell u h l) (hm : Cell v h m)
    (hn : Cell v k n) (ho : Cell u k o) (hh : h ≤ 1) (hk : k ≤ 1) :
    2*((b+2*x+2*y)+(c+2*z+2*w)+(d+2*i+2*j)+(6*h-3*l+2*m)+(6*k-3*n+2*o))
       ≤ 48+u+v := by
  have a1 := common u v b x y hx hy
  have a2 := common u v c z w hz hw
  have a3 := common u v d i j hi hj
  have a4 := side u v h l m hl hm hh
  have a5 := side v u k n o hn ho hk
  grind

-- Fixed +,+,-. Price the losses needed by the 2 by 2 rerouting.
theorem plus (u v b x y : R) (hx : Cell u b x) (hy : Cell v b y) :
    2*(-3*b+2*x+2*y) + (1-x)+(1-y) ≤ 8-3*(u+v) := by
  unfold Cell at *
  grind

theorem minus (u v b x y : R) (hx : Cell u b x) (hy : Cell v b y) (_hb : b ≤ 1) :
    7*b+2*x+2*y ≤ 7+2*(u+v) := by
  unfold Cell at *
  grind

theorem other (u v b x y : R) (hx : Cell u b x) (hy : Cell v b y) :
    2*(2*b-3*x+2*y) + (1+x)+(1-y) ≤ 10-u+3*v := by
  unfold Cell at *
  grind

-- Rows four and five, columns one and five. x,y are products
-- on column one, o,n on column five in that row order.
def route (x y o n : R) := 3*x+12*y+12*o-2*n

theorem mixed (u v b c d h k x y z w i j l m n o : R)
    (hx : Cell u b x) (hy : Cell v b y) (hz : Cell u c z) (hw : Cell v c w)
    (hi : Cell u d i) (hj : Cell v d j) (hl : Cell u h l) (hm : Cell v h m)
    (hn : Cell v k n) (ho : Cell u k o) (hd : d ≤ 1) :
    let T := (-3*b+2*x+2*y)+(-3*c+2*z+2*w)+(7*d+2*i+2*j)+
              (2*h-3*l+2*m)+(2*k-3*n+2*o)
    T ≤ 25 ∧ 29 - route x y o n ≤ 24*(25-T) := by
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
  grind

-- Exact or inexact marks. Aggregated masses and errors need not
-- arise from a finite record alphabet. The probability bridge is written.
theorem pooled (p r d dh E H B G M : R)
    (he : 0 ≤ E) (hb : 0 ≤ B)
    (loss : 50*((p-r)-dh) ≤ 33*B+10*E)
    (diag : dh ≤ d) (control : 4*r+23*B ≤ M+23*G+528*H+506*E) :
    4*(p-d) ≤ M+23*G+528*(H+E) := by grind

theorem exact (r B G M : R) (hr : 0 ≤ r) (hb : 0 ≤ B)
    (c : 4*r+23*B ≤ M+23*G) (hg : G ≤ 0) (hm : M ≤ 0) :
    r=0 ∧ B=0 := by grind

#print axioms common
#print axioms side
#print axioms same
#print axioms plus
#print axioms minus
#print axioms other
#print axioms mixed
#print axioms pooled
#print axioms exact
end Triples

namespace Triples
open Lean.Grind Std Lean.Grind.OrderedRing
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
-- S is the original score within one marked branch, T the score
-- with the first three rows repaired, E the sum of their error rates.
theorem aligned_loss (S T E u v da db D : R)
    (_err : 0 ≤ E) (bud : S-T ≤ 22*E) (hi : u ≤ 1) (hj : v ≤ 1)
    (align : 2*T ≤ 48+u+v)
    (row : da = 2*E+2-u-v) (col : 5*db ≤ 25-S+11*da)
    (couple : 10*(1-D) ≤ da+db) :
    0 ≤ 25-S+22*E ∧ 50*(1-D) ≤ 33*(25-S+22*E)+10*E := by grind

theorem mark_gain (S T E V : R)
    (bud : S-T ≤ 22*E) (h : 29-V ≤ 24*(25-T)) :
    4 ≤ (V-S)+23*(25-S)+528*E := by grind

theorem rare (t d h η : R) (ht : d ≤ (1-t)/2)
    (test : 4*(h-d) ≤ 53*η) (hz : 11*t=5) :
    44*h ≤ 12+583*η := by grind

theorem error_free (K s d : R)
    (k : K ≤ 2 + 3*s) (h : s ≤ d) (hr : 11*d = 3) :
    11*K ≤ 31 := by grind

-- The high score does not force K=5. Exact witness with three fixed,
-- source rows (+,+,-), then two fair, column means (0,0,1,0,0).
theorem exception (R : Type) [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R] :
    Cell (0:R) 0 1 ∧ Cell (0:R) 0 (-1) ∧ Cell (0:R) 1 0 ∧
    (2*(1+1)+2*(1+1)+7+(3+2)+(3+2) : R) = 25 ∧
    route (1:R) 1 1 (-1) = 29 := by unfold Cell route; grind

#print axioms aligned_loss
#print axioms mark_gain
#print axioms rare
#print axioms error_free
#print axioms exception
end Triples

namespace Triples
open Lean.Grind Std Lean.Grind.OrderedRing
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Localized post-processing ceilings imply a shorter finite-error bound.
theorem marked (S D E : R) (hd : 0 ≤ D) (he : 0 ≤ E) (hs : S ≤ 25)
    (test : 50*(1-D) ≤ 33*(25-S+22*E)+10*E ∨
      ∃ V, V ≤ 25 ∧ 4 ≤ V-S+23*(25-S)+528*E) :
    1 ≤ D + 6*(25-S) + 132*E := by
  rcases test with h | ⟨v,h,h'⟩ <;> grind

theorem guess (g m : R) (h : 10*g ≤ 7+3*m) (hm : 11*m=3) : 55*g ≤ 43 := by grind
theorem separate (t : R) (_q : 3 < 7*t) (r : 11*t < 5) :
    1-t < 2*(13-28*t) := by grind

#print axioms marked
#print axioms guess
#print axioms separate
end Triples
