import Quantum
import Family
/- Concrete real-coordinate matrix of TWICE the qutrit Gross operator.
   The ordered field has a chosen square root r of 3. No analytic prerequisites. -/
open Lean.Grind Std Join Quantum
namespace Wigner
variable {R : Type} [Field R]

def offdiagonal (r : R) (u : Z → R) : C R :=
  (2*u 0-u 1-u 2,r*(u 2-u 1))
def matrix (r : R) (w : Tab R) (i j : Z) : C R :=
  match i,j with
  | 0,0 => (2*sum3 (w 0),0)
  | 1,1 => (2*sum3 (w 1),0)
  | 2,2 => (2*sum3 (w 2),0)
  | 0,1 => offdiagonal r (w 2)
  | 1,2 => offdiagonal r (w 0)
  | 2,0 => offdiagonal r (w 1)
  | 1,0 => star (offdiagonal r (w 2))
  | 2,1 => star (offdiagonal r (w 0))
  | 0,2 => star (offdiagonal r (w 1))

def tr (H : Mat R Z) := (H 0 0).1 + (H 1 1).1 + (H 2 2).1
def trSq (H : Mat R Z) := sigma fun i j => (mul (H i j) (H j i)).1
def determinant (H : Mat R Z) := sum3 fun j =>
    (mul (mul (H 0 j) (H 1 (j+1))) (H 2 (j+2))).1 -
    (mul (mul (H 0 j) (H 1 (j+2))) (H 2 (j+1))).1

theorem trace_eq (r : R) (w : Tab R) : tr (matrix r w) = 2*sigma w := by
  simp only [tr,matrix,sigma,sum3]; grind
theorem point (r : R) (w : Tab R) :
    (matrix r w 0 0).1 + 2*(matrix r w 1 2).1 = 6*w 0 0 := by
  simp only [matrix,offdiagonal,sum3]; grind
set_option maxHeartbeats 800000 in
theorem square_eq (r : R) (hr : r*r=3) (w : Tab R) :
    trSq (matrix r w) = 12*square w := by
  simp only [trSq,matrix,sigma,sum3,offdiagonal,mul,star,square]
  grind
set_option maxHeartbeats 1200000 in
theorem det_eq (r : R) (hr : r*r=3) (w : Tab R) :
    determinant (matrix r w) = 8*(3*lines w - cube w) := by
  simp only [determinant,matrix,sigma,sum3,offdiagonal,mul,star,cube,lines,plus3]
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
/-- Spectral bridge. The actual spectral theorem supplies the last three hypotheses. -/
theorem criterion (r : R) (hr : r*r=3) (w : Tab R) (norm : sigma w=1) (x y z : R)
    (t : tr (matrix r w)=2*(x+y+z))
    (s : trSq (matrix r w)=4*(x*x+y*y+z*z))
    (d : determinant (matrix r w)=8*(x*y*z)) :
    Family.Q w ↔ (0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z) := by
  rw [trace_eq,norm] at t
  rw [square_eq r hr] at s
  rw [det_eq r hr] at d
  rw [Trit.spectral x y z (by grind)]
  unfold Family.Q; grind

theorem centre_bound (r : R) (w : Tab R) (h : Gram (matrix r w)) :
    3*w 0 0 ≤ sigma w := by
  have trc := trace_eq r w
  have pt := point r w
  have cap := upper h (mass:=2*sigma w) (p:=2*w 0 0) trc.symm (by grind)
  grind
#print axioms trace_eq
#print axioms point
#print axioms square_eq
#print axioms det_eq
#print axioms criterion
#print axioms centre_bound
end Wigner
