import Link

/-! Concrete coefficient instance for the finite grid, with no floating point. -/
namespace Exact
structure Qi where
  re : Rat
  im : Rat
  deriving DecidableEq

@[ext] theorem ext {x y : Qi} (r : x.re = y.re) (i : x.im = y.im) : x = y := by
  cases x; cases y; congr

def q (x : Rat) : Qi := ⟨x,0⟩

def add (x y : Qi) : Qi := ⟨x.re + y.re, x.im + y.im⟩
def mul (x y : Qi) : Qi := ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re⟩

instance : Remote.Scalars Qi where
  zero := q 0
  one := q 1
  add := add
  mul := mul
  zeroAdd := by
    intro a
    change add (q 0) a = a
    apply ext <;> dsimp [add, q] <;> grind
  addZero := by
    intro a
    change add a (q 0) = a
    apply ext <;> dsimp [add, q] <;> grind
  addAssoc := by
    intro a b c
    change add (add a b) c = add a (add b c)
    apply ext <;> dsimp [add] <;> grind
  addComm := by
    intro a b
    change add a b = add b a
    apply ext <;> dsimp [add] <;> grind
  mulZero := by
    intro a
    change mul a (q 0) = q 0
    apply ext <;> dsimp [mul, q] <;> grind
  mulOne := by
    intro a
    change mul a (q 1) = a
    apply ext <;> dsimp [mul, q] <;> grind
  zeroMul := by
    intro a
    change mul (q 0) a = q 0
    apply ext <;> dsimp [mul, q] <;> grind
  mulAssoc := by
    intro a b c
    change mul (mul a b) c = mul a (mul b c)
    apply ext <;> dsimp [mul] <;> grind
  mulComm := by
    intro a b
    change mul a b = mul b a
    apply ext <;> dsimp [mul] <;> grind
  mulAdd := by
    intro a b c
    change mul a (add b c) = add (mul a b) (mul a c)
    apply ext <;> dsimp [mul, add] <;> grind

def i : Qi := ⟨0,1⟩
def half := q (1/2)
def neg := q (-1)

def tests := Remote.four half neg i

theorem frame : ∀ a b, Remote.Span tests (Remote.unit a b) :=
  Remote.frame_four half neg i (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)
end Exact

#print axioms Exact.frame
