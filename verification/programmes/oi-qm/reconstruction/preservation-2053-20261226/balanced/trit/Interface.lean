import FibreTest
open Lean.Grind Std Join T9 T9Mask Quantum
namespace Scope
variable {R I : Type} [Field R]
def scale (c : R) (M : Quantum.Mat R I) : Quantum.Mat R I :=
  fun i j => (c*(M i j).1,c*(M i j).2)
structure Lin (f : Quantum.Mat R I → R) : Prop where
  plusL : ∀ M N, f (plus M N) = f M + f N
  scaleL : ∀ c M, f (scale c M) = c*f M

def phase (r h : R) (k : Z) : C R :=
  match k with
  | 0 => (1,0)
  | 1 => (-h,r*h)
  | 2 => (-h,-(r*h))

def atom (r h : R) (x y : Z) : Quantum.Mat R Z :=
  fun i j => if i+j=x+x then phase r h ((i-j)*y) else (0,0)

def base (r h : R) : (a : Layout) → Vec a → Vec a → Quantum.Mat R (Vec a)
| .empty, _, _ => fun _ _ => (1,0)
| .single, x,y => atom r h x y
| .fork a b,x,y => tens (base r h a x.1 y.1) (base r h b x.2 y.2)

def Roots (R : Type) [Field R] [LE R] : Prop :=
  ∀ x : R, 0 ≤ x → ∃ y : R, y*y=x
end Scope
