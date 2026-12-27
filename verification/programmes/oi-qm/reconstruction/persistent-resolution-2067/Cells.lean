import Std

/-!
At depth j, measure lengths in units of the new mesh. The old cell
count is m = 2^(j-1) and the old left prefix is k in old units.
When the next digit b arrives, the new prefix is 2*k + b.
All intervals are half-open. The proof covers negative k as well.
-/
namespace SignalCells

def inside (l r x : Int) : Prop := l ≤ x ∧ x < r

def added (k m b : Int) : Int :=
  if b = 0 then 2*k + 1 else 2*k + 2*m

/-- The certified core grows by exactly one cell, disjoint from the old core. -/
theorem split (k m b x : Int) (hm : 1 ≤ m) (hb : b = 0 ∨ b = 1) :
    (inside (2*k+b+1) (2*k+b+2*m) x ↔
       inside (2*k+2) (2*k+2*m) x ∨ x = added k m b) ∧
    ¬ (inside (2*k+2) (2*k+2*m) x ∧ x = added k m b) := by
  rcases hb with h | h <;> subst b <;> simp [inside, added] <;> omega

/-- Truncating the refinement at N leaves exactly one unit of total
    length uncovered at mesh 2^(-N), irrespective of the digit string. -/
def covered : Nat → Nat
  | 0 => 0
  | n+1 => 2 * covered n + 1

theorem mass (n : Nat) : covered n + 1 = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [covered, Nat.pow_succ, ← ih]
    omega

/-- On any common finer grid, reflecting a cell sends its microcells
    bijectively to those of its reflected cell. The involution on
    half-open cell indices is x -> -x-1. -/
theorem reflect (lo hi x : Int) :
    inside lo hi x ↔ inside (-hi) (-lo) (-x-1) := by
  unfold inside
  omega

#print axioms split
#print axioms mass
#print axioms reflect
end SignalCells
