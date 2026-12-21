import Std

/-!
Entropy and covariance area on a fixed pair and its entire complement.
All quantities are finite in fixed units. Gaussian comparison, information
and entropy transport enter as explicit scalar identities.
-/
open Std Lean.Grind

namespace EntropyArea

structure Cut (R : Type) where
  area : R
  pair : R
  complement : R
  joint : R
  info : R
  gap : R

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/-- The offset is the entropy of a Gaussian pair of unit area in the chosen units. -/
def Accounts (L : R → R) (offset : R) (x : Cut R) : Prop :=
  x.joint = x.pair + x.complement - x.info ∧
  x.gap = offset + L x.area - x.pair

/-- Initial dependence and Gaussian deficit must both be retained. -/
theorem balance (L : R → R) (c : R) (x y : Cut R)
    (hx : Accounts L c x) (hy : Accounts L c y) (h : y.joint = x.joint) :
    L y.area - L x.area =
      (y.info - x.info) + (y.gap - x.gap) - (y.complement - x.complement) := by
  unfold Accounts at *
  grind

/-- An upper budget and nonnegative final information and deficit suffice.
Equality requires exhaustion of the budget and vanishing of both final terms. -/
theorem logBound (L : R → R) (c B : R) (x y : Cut R)
    (hx : Accounts L c x) (hy : Accounts L c y) (h : y.joint = x.joint)
    (hi : x.info = 0) (hg : x.gap = 0) (hi' : 0 ≤ y.info) (hg' : 0 ≤ y.gap)
    (hb : y.complement - x.complement ≤ B) :
    L x.area - B ≤ L y.area ∧
      (L x.area - B = L y.area ↔
       y.complement - x.complement = B ∧ y.info = 0 ∧ y.gap = 0) := by
  have hbal := balance L c x y hx hy h
  grind

/-- With log base two, the supplied factor w is 2^(-B). The only logarithm
facts required are the positive product law and strict monotonicity. -/
theorem areaBound (L : R → R) (c B w : R) (x y : Cut R)
    (prod : ∀ a b, 0 < a → 0 < b → L (a * b) = L a + L b)
    (inc : ∀ a b, 0 < a → 0 < b → a < b → L a < L b)
    (p : 0 < x.area) (q : 0 < y.area) (pw : 0 < w) (lw : L w = -B)
    (hx : Accounts L c x) (hy : Accounts L c y) (h : y.joint = x.joint)
    (hi : x.info = 0) (hg : x.gap = 0) (hi' : 0 ≤ y.info) (hg' : 0 ≤ y.gap)
    (hb : y.complement - x.complement ≤ B) :
    x.area * w ≤ y.area ∧
      (x.area * w = y.area ↔
       y.complement - x.complement = B ∧ y.info = 0 ∧ y.gap = 0) := by
  have bound := logBound L c B x y hx hy h hi hg hi' hg' hb
  have p' := OrderedRing.mul_pos p pw
  have law := prod _ _ p pw
  have lower := inc _ _ p' q
  have upper := inc _ _ q p'
  grind

/-- The data of two independent Gaussian pairs admit equality by exchanging
them. This constructs entropy accounts only. -/
theorem exchange (L : R → R) (c a b : R) :
    ∃ x y : Cut R, x.area = a ∧ y.area = b ∧ Accounts L c x ∧ Accounts L c y ∧
      y.joint = x.joint ∧ x.info = 0 ∧ y.info = 0 ∧ x.gap = 0 ∧ y.gap = 0 ∧
      y.complement - x.complement = L a - L b := by
  let s := c + L a
  let t := c + L b
  refine ⟨⟨a,s,t,s+t,0,0⟩, ⟨b,t,s,s+t,0,0⟩, ?_⟩
  simp only [Accounts, s, t]
  grind

#check balance
#print axioms balance
#check logBound
#print axioms logBound
#check areaBound
#print axioms areaBound
#check exchange
#print axioms exchange

end EntropyArea
