import Interface
import Factor
open Lean.Grind Std

namespace Op
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/-- The inherited factorization applies on this exact operator and root convention.
    It treats the zero coefficient case without dividing by that coefficient. -/
theorem promote (roots : Scope.Roots R) (r : R) (hr : r*r=3)
    (w : Join.Tab R) (q : Maximal.quant w) : Quantum.Gram (Wigner.matrix r w) :=
  Factor.positive roots r hr w q.1 q.2

end Op
