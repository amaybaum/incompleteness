import Std
open Lean.Grind Std Lean.Grind.OrderedRing
namespace PairChecks
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem square (x : R) : 0 ≤ x*x := by
  have := sq_nonneg (a := x)
  grind

def disk (x y : R) := x*x+y*y ≤ 1

theorem cs (x y a b : R) :
    (x*a+y*b)*(x*a+y*b) ≤ (x*x+y*y)*(a*a+b*b) := by
  have h := square (x*b-y*a)
  grind

theorem project {x y a b c d : R} (h : disk x y)
    (p : a*a+b*b+c*c+d*d ≤ 1) :
    disk (a*x+b*y) (c*x+d*y) := by
  have e := cs x y a b
  have f := cs x y c d
  have v := mul_le_mul_of_nonneg_right p (show 0 ≤ x*x+y*y by
    have := square x
    have := square y
    grind)
  unfold disk at *
  grind

theorem positive {x y s t : R} (p : disk x y) (r : disk s t) :
    0 ≤ 1+s*x+t*y := by
  have a := square (x+s)
  have b := square (y+t)
  unfold disk at *
  grind

theorem self {x y : R} : (∀ s t, disk s t → 0 ≤ 1+s*x+t*y) → disk x y
    -- This rational certificate needs no roots.
    := by
  intro h
  by_cases r : disk x y
  · exact r
  let q := x*x+y*y
  have e : 1 < q := by unfold disk at r; unfold q; grind
  have q0 : 0 < 1+q := by grind
  have z : 1+q ≠ 0 := by grind
  let t := 2/(1+q)
  have f : t*(1+q) = 2 := by
    unfold t
    rw [Field.div_eq_mul_inv,Semiring.mul_assoc,Field.inv_mul_cancel z]
    grind
  have k : t*t*q ≤ 1 := by
    have g : 0 ≤ (1-t)*(1-t) := square (1-t)
    have v : t*t*q = 2*t-t*t := by grind
    rw [v]
    grind
  have c := h (-t*x) (-t*y) (by unfold disk; unfold q at k; grind)
  have m : 0 ≤ 1-t*q := by unfold q; grind
  have a := mul_nonneg m (show 0 ≤ 1+q by grind)
  have b : (1-t*q)*(1+q) = 1-q := by grind
  rw [b] at a
  unfold disk at *
  grind

theorem half_entries {a b c d : R}
    (p : 4*(a*a) ≤ 1) (q : 4*(b*b) ≤ 1)
    (r : 4*(c*c) ≤ 1) (s : 4*(d*d) ≤ 1) :
    a*a+b*b+c*c+d*d ≤ 1 := by grind

theorem gain_bound {u v r s a b c d : R}
    (h : disk u v) (k : disk r s)
    (pa : 2*(a*a) ≤ 1) (pb : 2*(b*b) ≤ 1)
    (pc : 2*(c*c) ≤ 1) (pd : 2*(d*d) ≤ 1) :
    2*((u*a*r)*(u*a*r)+(u*b*s)*(u*b*s)+(v*c*r)*(v*c*r)+(v*d*s)*(v*d*s)) ≤ 1 := by
  have i := mul_le_mul_of_nonneg_right pa (square (u*r))
  have j := mul_le_mul_of_nonneg_right pb (square (u*s))
  have l := mul_le_mul_of_nonneg_right pc (square (v*r))
  have m := mul_le_mul_of_nonneg_right pd (square (v*s))
  unfold disk at *
  have t := mul_le_mul_of_nonneg_right h (show 0 ≤ r*r+s*s by
    have := square r
    have := square s
    grind)
  grind

-- Variance accounting at one Bob node. J is Alice's contribution on that box,
-- G her pre-query gain on other unused boxes, D his new forecast variance.
theorem transfer {D G J K r : R} (hr : 0 ≤ r ∧ r ≤ 1) (nonneg : 0 ≤ G)
    (bound : D+G ≤ r*J) (cost : K = J-G) : D ≤ r*K := by
  have := mul_le_mul_of_nonneg_right hr.2 nonneg
  rw [cost]
  grind

-- Squared bound on the means contribution.
theorem chsh_means (a b c d : R) :
    (a*(c+d)+b*(c-d))*(a*(c+d)+b*(c-d)) ≤ 2*(a*a+b*b)*(c*c+d*d) := by
  have := cs a b (c+d) (c-d)
  grind

-- Join the bounds on means and on the centred terms.
theorem chsh_total {a b c d r x y : R}
    (A : a*a+c*c = 2) (B : b*b+d*d = 2)
    (U : x ≤ r*(a*b)) (V : y ≤ r*(c*d)) (P : 0 ≤ r) : x+y ≤ 2*r := by
  have h := square (a-b)
  have i := square (c-d)
  have := mul_le_mul_of_nonneg_left (show a*b+c*d ≤ 2 by grind) P
  grind

end PairChecks
