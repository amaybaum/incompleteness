import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
/-! LIT's example (`../LIT/BARANDES.md`, part b) checked afresh, and how far its silence reaches.  Written by D2.
Two-valued q, r; settings x, y are part of the configuration.  √2·U_xy|q₀,r₀⟩ = Σ_q (−1)^(q q₀) |q, q+q₀+r₀+xy⟩. All chances below are multiplied by 2. -/
namespace Plane
/-- √2 · amplitude of (q, r) from (q₀, r₀) -/
def amp (x y q r q₀ r₀ : Bool) : ℤ := if r = (q ^^ q₀ ^^ r₀ ^^ (x && y)) then (if q && q₀ then -1 else 1) else 0
def sumZ (f : Bool → ℤ) : ℤ := f false + f true
def sg (b : Bool) : ℤ := if b then -1 else 1
/-- with the settings kept as part of the configuration the whole 16 × 16 table is one unitary: entries from (x,y,q₀,r₀) to (x',y',q,r) -/
def big (x y q₀ r₀ x' y' q r : Bool) : ℤ := if x' = x ∧ y' = y then amp x y q r q₀ r₀ else 0
theorem unitary : ∀ x y q₀ r₀ x' y' q₀' r₀' : Bool,
    (sumZ fun u => sumZ fun v => sumZ fun q => sumZ fun r => big x y q₀ r₀ u v q r * big x' y' q₀' r₀' u v q r) = if x = x' ∧ y = y' ∧ q₀ = q₀' ∧ r₀ = r₀' then 2 else 0 := by decide
/-- locality in the sense of the marginal condition: from EVERY configuration (x,y,q₀,r₀) either side's chances are 1/2 -/
theorem marginals : ∀ x y q₀ r₀ z : Bool, (sumZ fun r => amp x y z r q₀ r₀ ^ 2) = 1 ∧ (sumZ fun q => amp x y q z q₀ r₀ ^ 2) = 1 := by decide
def E (x y q₀ r₀ : Bool) : ℤ := sumZ fun q => sumZ fun r => sg (q ^^ r) * amp x y q r q₀ r₀ ^ 2
/-- … and S = 4 from (0,0) -/
theorem four : E false false false false + E false true false false + E true false false false - E true true false false = 2 * 4 := by decide
/-! Starts that are waves: a(q₀)·b(r₀) for separately prepared bodies, c(q₀,r₀) for any pair; real numbers = directions in one plane. -/
/-- √2 · amplitude of (q, r) after the step, from the start c -/
def out (x y : Bool) (c : Bool → Bool → ℝ) (q r : Bool) : ℝ :=
  (amp x y q r false false : ℝ) * c false false + (amp x y q r false true : ℝ) * c false true + (amp x y q r true false : ℝ) * c true false + (amp x y q r true true : ℝ) * c true true
/-- mean reading of r (weight ±1), times 2 -/
def meanR (x y : Bool) (c : Bool → Bool → ℝ) : ℝ := out x y c false false ^ 2 + out x y c true false ^ 2 - out x y c false true ^ 2 - out x y c true true ^ 2
def meanQ (x y : Bool) (c : Bool → Bool → ℝ) : ℝ := out x y c false false ^ 2 + out x y c false true ^ 2 - out x y c true false ^ 2 - out x y c true true ^ 2
/-- **In a plane, separately prepared bodies never show it.** For all directions of both bodies in one plane, r is even, whatever x and y -/
theorem plane_silent_R (x y : Bool) (a b : Bool → ℝ) : meanR x y (fun p q => a p * b q) = 0 := by
  cases x <;> cases y <;> simp [meanR, out, amp] <;> ring
/-- the other side reads the same whatever both settings are, for EVERY real start, linked or not -/
theorem plane_silent_Q (x y : Bool) (c : Bool → Bool → ℝ) : meanQ x y c = meanQ false false c := by
  cases x <;> cases y <;> simp [meanQ, out, amp] <;> ring
/-- **A linked pair shows it**: start |00⟩+|11⟩ (not normalised: weight 2, so the mean reading ±1 appears as ±4); with y = 1, r tells x in every run -/
theorem linked_shows (x y : Bool) : meanR x y (fun p q => if p = q then 1 else 0) = if (x && y) then -4 else 4 := by
  cases x <;> cases y <;> simp [meanR, out, amp] <;> norm_num
#print axioms unitary
#print axioms marginals
#print axioms four
#print axioms plane_silent_R
#print axioms plane_silent_Q
#print axioms linked_shows
end Plane
