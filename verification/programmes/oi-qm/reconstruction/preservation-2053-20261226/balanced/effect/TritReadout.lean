import Contraction
import Phase
/-! Local matrix elements for the two complementary readouts. -/
open Lean.Grind Std Join T9Mask Quantum Scope Contraction
namespace TritReadout
variable {R : Type} [Field R]

theorem cases3 (x : Z) : x=0 ∨ x=1 ∨ x=2 := by revert x; decide

theorem phase_star (r h : R) (u : Z) :
    star (phase r h u) = phase r h (0-u) := by
  rcases cases3 u with rfl | rfl | rfl <;>
    simp only [minus3,phase,star] <;> congr 1 <;> grind

/-- The constrained pairs have differences 0, 1 and 2 once each. -/
theorem along (x : Z) (f : Z → C R) :
    s [0,1,2] (fun u : Z => s [0,1,2] (fun v : Z =>
      if u+v=x+x then f (u-v) else (0,0))) = s [0,1,2] f := by
  rcases cases3 x with rfl | rfl | rfl <;>
    simp [s,plus3,minus3,add] <;> grind

theorem character (r h : R) (hh : h+h=1) (d : Z) :
    s [0,1,2] (fun u : Z => phase r h (u*d)) =
      if d=0 then (3,0) else (0,0) := by
  have times3 : ∀ u v : Z, u*v =
      match u,v with
      | 0,_ => 0 | 1,n => n | 2,0 => 0 | 2,1 => 2 | 2,2 => 1 := by decide
  rcases cases3 d with rfl | rfl | rfl <;>
    simp [s,times3,phase,add] <;> grind

/-- The bra uses the negative exponent. Its real normalization t satisfies 3t²=1. -/
def bra (r h t : R) (j u : Z) := realMul t (phase r h (0-u*j))

theorem entry (r h t : R) (hr : r*r=3) (hh : h+h=1) (j x y u v : Z) :
    term (bra r h t j u) (bra r h t j v) (atom r h x y u v) =
      if u+v=x+x then realMul (t*t) (phase r h ((u-v)*(y-j))) else (0,0) := by
  have e (a b z : C R) : term (realMul t a) (realMul t b) z =
      realMul (t*t) (mul (mul a z) (star b)) := by
    simp only [term,realMul,mul,star]; congr 1 <;> grind
  have k : 0-u*j+(u-v)*y+(0-(0-v*j)) = (u-v)*(y-j) := by grind
  simp only [bra,atom]
  split
  · rw [e,phase_star,Transport.pMul r h hr hh,Transport.pMul r h hr hh,k]
  · simp only [term,mul,star]; congr 1 <;> grind

theorem readY (r h t : R) (hr : r*r=3) (hh : h+h=1) (ht : 3*(t*t)=1)
    (j x y : Z) :
    value [0,1,2] (bra r h t j) (atom r h x y) = (keep ((Mark.y j).pass x y) 1,0) := by
  simp only [value,entry r h t hr hh]
  rw [along x (fun u => realMul (t*t) (phase r h (u*(y-j)))),sReal,
      character r h hh,keep_y]
  have e : ∀ a b : Z, a-b=0 ↔ a=b := by decide
  simp only [e]
  split <;> simp only [realMul] <;> congr 1 <;> grind

theorem readX (r h : R) (i x y : Z) :
    atom r h x y i i = (keep ((Mark.x i).pass x y) 1,0) := by
  have dbl : ∀ i x : Z, i+i=x+x ↔ x=i := by decide
  have diff : ∀ i y : Z, (i-i)*y=0 := by decide
  simp only [atom,dbl,diff,phase,keep_x]
  split <;> rfl

end TritReadout
