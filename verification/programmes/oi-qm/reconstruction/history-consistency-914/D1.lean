import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Two contact cuts on one preparation

The contact trace and its physical conversion are supplied. We check a
changed-gap bound, the contrast at fixed outer load and two populations
of complete donor sums. Counts are per 32 at each retained offset.
-/

namespace ContactBias

set_option autoImplicit false

/-- A new high gap is either unchanged or raised by half a unit.
The old margin is used only in the unchanged case. This result assumes
an armed site and makes no claim about the preceding switching interval. -/
theorem after_miss {g d x e : ℝ} (miss : x < g) (loss : 0 ≤ e ∧ e ≤ x)
    (high : 1/2 < d → d = g ∨ d = g + 1/2)
    (old : 1/2 < g → e < g - 1/2) :
    d ≤ 1/2 + e ↔ d ≤ 1/2 := by
  constructor
  · intro hit
    apply le_of_not_gt
    intro hd
    rcases high hd with eq | eq
    · have h := old (by linarith)
      linarith
    · linarith [loss.2]
  · intro h
    linarith [loss.1]

abbrev Trit := Fin 3

/-- The later sum is zero exactly on a left response to the packet. -/
def left (r t : Trit) : Bool := decide (r + t = 0)

/-- The two different first halves come from zero and a nonzero inner sum. -/
theorem contrast : ∀ t r : Trit, r ≠ 0 →
    (left 0 t ≠ left r t ↔ t = 0 ∨ r + t = 0) := by decide

abbrev Score := Trit → Trit → Nat

/-- Inner sum indexes rows and outer sum indexes columns. -/
def A (f : Score) : Nat :=
   8 * f 0 0 + 4 * f 0 1 + 4 * f 0 2 +
   2 * f 1 0 + 2 * f 1 1 + 4 * f 1 2 +
   2 * f 2 0 + 4 * f 2 1 + 2 * f 2 2

def B (f : Score) : Nat :=
  10 * f 0 0 + 3 * f 0 1 + 3 * f 0 2 +
   1 * f 1 0 + 4 * f 1 1 + 3 * f 1 2 +
   1 * f 2 0 + 3 * f 2 1 + 4 * f 2 2

/-- Test any additional integer score on the same two populations. -/
theorem equal_score (f : Score) : A f = B f ↔
    2 * (f 0 0 + f 1 1 + f 2 2) =
      f 0 1 + f 0 2 + f 1 0 + f 1 2 + f 2 0 + f 2 1 := by
  unfold A B
  omega

def margins (P : Score → Nat) : Prop :=
  P (fun _ _ => 1) = 32 ∧
    ∀ z : Trit,
      P (fun r _ => if r = z then 1 else 0) = (if z = 0 then 16 else 8) ∧
      P (fun _ t => if t = z then 1 else 0) = (if z = 0 then 12 else 10) ∧
      P (fun r t => if r + t = z then 1 else 0) = (if z = 0 then 16 else 8)

theorem matched : margins A ∧ margins B := by
  unfold margins
  decide

/-- At this offset, lo and hi say whether the first left dose would
cross in each of the two possible halves. -/
def first (lo hi : Bool) (r _t : Trit) : Nat :=
  if (if r = 0 then lo else hi) then 1 else 0

def both (lo hi : Bool) (r t : Trit) : Nat :=
  if left r t then first lo hi r t else 0

/-- All first cuts, including both bright endpoints. -/
theorem rows : ∀ lo hi : Bool,
    A (first lo hi) = B (first lo hi) ∧
    2 * A (both lo hi) = A (first lo hi) ∧
    B (both lo hi) = (if lo then 10 else 0) + (if hi then 6 else 0) := by decide

/-- The balanced first exposure always selects just the lower half. -/
theorem balance :
    A (both true false) = 8 ∧ B (both true false) = 10 ∧
    2 * B (both true false) ≠ B (first true false) := by decide

#print axioms after_miss
#print axioms contrast
#print axioms equal_score
#print axioms matched
#print axioms rows
#print axioms balance

end ContactBias
