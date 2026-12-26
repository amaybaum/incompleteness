import Weights
open Lean.Grind Std Lean.Grind.OrderedRing
namespace Port
variable {R : Type} [Field R]
def s (a b c d : R) := a*a+b*b+(c*c+d*d)
def z (a b c d : R) := a*a+b*b-(c*c+d*d)
def x (a b c d : R) := 2*(a*c+b*d)
def y (a b c d : R) := 2*(a*d-b*c)

theorem sphere (a b c d : R) :
    z a b c d * z a b c d + x a b c d * x a b c d + y a b c d * y a b c d =
    s a b c d * s a b c d := by unfold s z x y; grind

theorem phase (a b c d : R) :
    s a b (-d) c = s a b c d ∧ z a b (-d) c = z a b c d ∧
    x a b (-d) c = -y a b c d ∧ y a b (-d) c = x a b c d := by
  unfold s z x y
  grind

def act (a b c d k : R) (f : R → R → R → R → R) :=
    f (k*(a+c)) (k*(b+d)) (k*(a-c)) (k*(b-d))

theorem mixer (a b c d k : R) (hk : 2*(k*k)=1) :
    act a b c d k s = s a b c d ∧ act a b c d k z = x a b c d ∧
    act a b c d k x = z a b c d ∧ act a b c d k y = -y a b c d := by
  unfold act s z x y
  grind

theorem slot (a b c d k : R) (hk : 2*(k*k)=1) (Z X Y : R)
    (hz : s a b c d * Z = z a b c d) (hx : s a b c d * X = x a b c d)
    (hy : s a b c d * Y = y a b c d) (hs : s a b c d ≠ 0) :
    Z*Z+X*X+Y*Y=1 ∧
    s a b c d * (1+Z)=2*(a*a+b*b) ∧ s a b c d * (1-Z)=2*(c*c+d*d) ∧
    s a b c d * (1+X)=2*((k*(a+c))*(k*(a+c))+(k*(b+d))*(k*(b+d))) ∧
    s a b c d * (1-X)=2*((k*(a-c))*(k*(a-c))+(k*(b-d))*(k*(b-d))) := by
  have norm := sphere a b c d
  rw [← hz, ← hx, ← hy] at norm
  have h : Z*Z+X*X+Y*Y=1 := by
    have u : s a b c d * (s a b c d * (Z*Z+X*X+Y*Y-1)) = 0 := by grind
    grind
  refine ⟨h, ?_⟩
  clear norm hy hs h
  rw [show s a b c d * (1+Z) = s a b c d + z a b c d by grind,
      show s a b c d * (1-Z) = s a b c d - z a b c d by grind,
      show s a b c d * (1+X) = s a b c d + x a b c d by grind,
      show s a b c d * (1-X) = s a b c d - x a b c d by grind]
  clear hx hz
  unfold s x z
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
theorem sharedWeights (h : R) (hh : h+h=1) : RecordLaw.Tests (fun t : R => t) h :=
  RecordLaw.possible hh

-- A signed matrix with two active contributions per steered entry, a spectator
-- coordinate zero, and squared gain budget one. Applies when either gain is zero.
theorem pair (a b c d u v : R)
    (ha : 4*(a*a) ≤ 1) (hb : 4*(b*b) ≤ 1)
    (hc : 4*(c*c) ≤ 1) (hd : 4*(d*d) ≤ 1) (gain : u*u+v*v ≤ 1) :
    (a*u+b*v)*(a*u+b*v)+(c*u+d*v)*(c*u+d*v) ≤ 1 := by
  have j := sq_nonneg (a:=a*v-b*u)
  have k := sq_nonneg (a:=c*v-d*u)
  have l := sq_nonneg (a:=u)
  have m := sq_nonneg (a:=v)
  have r : a*a+b*b+c*c+d*d ≤ 1 := by grind
  have h := mul_le_mul_of_nonneg_left r (show 0 ≤ u*u+v*v by grind)
  grind
end Port
