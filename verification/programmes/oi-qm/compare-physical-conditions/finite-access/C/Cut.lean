import Std

/- Four output words, three complementary pairs of faces. The transfer
from arbitrary qubit instruments to this real certificate is analytical. -/
namespace SixFaces
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

/-- Data for one signed binary question derived from the output word.
    a is the bias, (x,y,z) is the Bloch vector, m its length.
    p and q are wrong-face probabilities on the two preparations. -/
structure Row (R : Type) where
  a : R
  x : R
  y : R
  z : R
  m : R
  p : R
  q : R

def fits (u : Row R) : Prop :=
  u.m*u.m = u.x*u.x + u.y*u.y + u.z*u.z ∧
  u.m + u.a ≤ 1 ∧ u.m - u.a ≤ 1 ∧
  1 - 2*u.p ≤ u.m + u.a ∧ 1 - 2*u.q ≤ u.m - u.a

def delta (u : Row R) := u.m*u.m - u.a*u.a
def fail (u : Row R) := u.p + u.q

/-- Sum of the four determinant inequalities after the binary transform.
    Each d is 16 times the determinant of one of the four effects.
    Signs represent the two bits and their product. -/
def d (u v w : Row R) (s t : R) :=
  let lin := fun (f : Row R → R) => s*f u + t*f v + s*t*f w
  (1 + lin Row.a)^2 - (lin Row.x)^2 - (lin Row.y)^2 - (lin Row.z)^2

def compatible (u v w : Row R) : Prop :=
  fits u ∧ fits v ∧ fits w ∧ 0 ≤ d u v w 1 1 ∧ 0 ≤ d u v w 1 (-1) ∧
  0 ≤ d u v w (-1) 1 ∧ 0 ≤ d u v w (-1) (-1)

theorem capacity {u v w : Row R} (h : compatible u v w) :
    delta u + delta v + delta w ≤ 1 := by
  obtain ⟨⟨hu,_⟩,⟨hv,_⟩,⟨hw,_⟩,h1,h2,h3,h4⟩ := h
  unfold delta
  unfold d at h1 h2 h3 h4
  grind

theorem onePair (u : Row R) (h : fits u) :
    1 - delta u ≤ 2*fail u := by
  obtain ⟨_,h1,h2,h3,h4⟩ := h
  have hi := OrderedRing.mul_nonneg (show 0 ≤ 1-u.m-u.a by grind)
    (show 0 ≤ 1-u.m+u.a by grind)
  unfold delta fail
  grind

/-- Linear bound preserved under any common mixture of strategies. -/
theorem shared {u v w : Row R} (h : compatible u v w) :
    1 ≤ fail u + fail v + fail w := by
  have hi := capacity h
  have h1 := onePair u h.1
  have h2 := onePair v h.2.1
  have h3 := onePair w h.2.2.1
  grind

theorem oneMax {u : Row R} (h : fits u) {s : R}
    (hs : 0 ≤ s) (hp : s ≤ 1-2*u.p) (hq : s ≤ 1-2*u.q) :
    s*s ≤ delta u := by
  obtain ⟨_,_,_,h1,h2⟩ := h
  have hi := OrderedRing.mul_nonneg (show 0 ≤ u.m+u.a-s by grind)
    (show 0 ≤ u.m-u.a-s by grind)
  have hj := OrderedRing.mul_nonneg (show 0 ≤ u.m-s by grind) hs
  unfold delta
  grind

def bounded (u : Row R) (e : R) := u.p ≤ e ∧ u.q ≤ e

/-- Worst input bound for a single fixed four-output qubit measurement. -/
theorem fixed {u v w : Row R} (h : compatible u v w) {e : R} (he : 2*e ≤ 1)
    (hu : bounded u e) (hv : bounded v e) (hw : bounded w e) :
    3*(1-2*e)*(1-2*e) ≤ 1 := by
  unfold bounded at *
  have hs : 0 ≤ 1-2*e := by grind
  have hi := capacity h
  have h1 := oneMax h.1 hs (by grind) (by grind)
  have h2 := oneMax h.2.1 hs (by grind) (by grind)
  have h3 := oneMax h.2.2.1 hs (by grind) (by grind)
  grind
end SixFaces
#print axioms SixFaces.shared
#print axioms SixFaces.fixed
