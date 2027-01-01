import Timeout

/- Correction following nonauthor review. A list of selected probe weights
   and a scalar cast need not identify physical branch mass. Use an actual
   balanced pair at a reference-discard setting. Positivity is separate. -/
namespace Joined.Survey
open Remote
open Joint
variable {P G U B V Z I R J E H C : Type} [DecidableEq I] [DecidableEq R]
  [Scalars C] (s : Survey G I R J E H C) {M : Model P G U B V Z}

/-- Trace of the observed matrix after forgetting the reference.
    This is the sum of all diagonal entries including the reference. -/
theorem trace_of_pair {x : P} {Y : Mat (I × R) C}
    (obs : s.Observed M x Y) (e f : E) (h : H)
    (discard : s.refTest h = ident) (pairing : plus (s.sysTest e) (s.sysTest f) = ident)
    (add : ∀ u v, s.cast (u + v) = s.cast u + s.cast v)
    (balance : M.weight x (s.atKey e h) + M.weight x (s.atKey f h) = M.mass x) :
    trace s.sys.items (forget s.ref.items Y) = s.cast (M.mass x) := by
  rw [← balance, add, obs, obs, discard, ← dual, ← dual,
    ignore _ s.ref.distinct s.ref.complete, ← trace_pair _ s.sys.distinct s.sys.complete,
    ← pairing]
  simp only [pair, plus, Scalars.mulAdd, sum_add]

end Joined.Survey

namespace FilterCase
open Joint
open Remote (Mat)
open Exact (q Qi)

/-- In the actual H example any represented result has the incident mass,
    by the outcome partition, before conditioning on a successful delivery. -/
theorem checked_mass (σ τ : Bool) (X : Mat (Bool × Unit) Qi)
    (obs : (protocol σ).Observed M (M.update (.source,τ) () .timeout) X) :
    Remote.trace bits.items (Remote.forget idle.items X) =
      q (M.mass (M.update (.source,τ) () .timeout)) := by
  apply (protocol σ).trace_of_pair obs .z0 .z1 ()
  · rfl
  · funext i j
    cases σ <;> cases i <;> cases j <;> decide +kernel
  · intro a b
    apply Exact.ext
    · rfl
    · change (0 : Rat) = 0 + 0
      decide +kernel
  · cases σ <;> cases τ <;> decide +kernel

theorem timeout_mass :
    Remote.trace bits.items (Remote.forget idle.items Y) = q (1/5) := by
  exact (checked_mass true true Y (readY true true)).trans (by decide +kernel)

end FilterCase
#print axioms Joined.Survey.trace_of_pair
#print axioms FilterCase.checked_mass
#print axioms FilterCase.timeout_mass
