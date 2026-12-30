import Std

/- Finite witness for a reader that retains a binary record and can
   subsequently perform an echo. The indices refer to the four *outcomes*.
   Each row is a different three-leg source. The diagonal entries satisfy
   lower bounds because the third leg has nonnegative mass. -/

namespace FourContours
structure Row where
  pp : Rat
  pm : Rat
  mp : Rat
  mm : Rat

def near (d : Rat) (x y : Row) : Prop :=
  x.pp ≤ y.pp + d ∧ x.pm ≤ y.pm + d ∧ x.mp ≤ y.mp + d ∧ x.mm ≤ y.mm + d

def weight (x : Row) := x.pp + x.pm + x.mp + x.mm
def diag (a b c e : Row) := a.pp + b.pm + c.mp + e.mm
def first (x y : Row) := x.pp + x.pm + y.mp + y.mm - 1
def second (x y : Row) := x.pp + x.mp + y.pm + y.mm - 1

theorem diagonal (a b c e : Row) (d : Rat)
    (norm : weight a = 1) (hb : near d b a) (hc : near d c a)
    (he : near d e a) : diag a b c e ≤ 1 + 3*d := by
  unfold diag
  unfold weight at norm
  unfold near at hb hc he
  grind

theorem trade (u v d : Rat) (xp xm yp ym a b c e : Row)
    (hn : 0 ≤ 1 + u + v)
    (norm : weight a = 1) (hb : near d b a) (hc : near d c a)
    (he : near d e a)
    (pp : u*xp.pp + v*yp.pp ≤ (1+u+v)*a.pp)
    (pm : u*xp.pm + v*ym.pm ≤ (1+u+v)*b.pm)
    (mp : u*xm.mp + v*yp.mp ≤ (1+u+v)*c.mp)
    (mm : u*xm.mm + v*ym.mm ≤ (1+u+v)*e.mm) :
    u * first xp xm + v * second yp ym ≤ 1 + 3*(1+u+v)*d := by
  have bound := Rat.mul_le_mul_of_nonneg_left (diagonal a b c e d norm hb hc he) hn
  unfold diag at bound
  unfold first second
  grind only

theorem leak (g v d : Rat)
    (access : (1:Rat)/2 ≤ g) (echo : 1 ≤ v)
    (cert : 3*g+4*v ≤ 5+36*d) : (1:Rat)/72 ≤ d := by
  grind

#print axioms diagonal
#print axioms trade
#print axioms leak
end FourContours
