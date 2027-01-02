/- A discrete comparison argument. On the first quadrant nonnegativity
   replaces monotonicity. The endpoint covers both parities of the half-grid. -/
namespace Calibration
open Lean.Grind Std
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

structure Scan (c : Nat → K) (m : Nat) : Prop where
  start : c 0 = 1
  recur : ∀ i, c (i+2) = 2*c 1*c (i+1) - c i
  positive : ∀ i, i ≤ m → 0 ≤ c i

def cross (c d : Nat → K) (i : Nat) := c i*d (i+1) - d i*c (i+1)

theorem separation {c d : Nat → K} {m : Nat} (a : Scan c m) (b : Scan d m)
    (lt : c 1 < d 1) : ∀ i, i ≤ m → 0 < cross c d i := by
  intro i
  induction i with
  | zero =>
    intro _
    unfold cross
    rw [a.start,b.start]
    grind
  | succ i ih =>
    intro hi
    have h := ih (by omega)
    have step : cross c d (i+1) - cross c d i =
        2*(d 1-c 1)*(c (i+1)*d (i+1)) := by
      unfold cross
      rw [a.recur i, b.recur i]
      grind
    have hn := OrderedRing.mul_nonneg (a.positive (i+1) hi) (b.positive (i+1) hi)
    have ht : 0 ≤ 2*(d 1-c 1) := by grind
    have := OrderedRing.mul_nonneg ht hn
    grind

theorem unique {c d : Nat → K} {m : Nat} (a : Scan c m) (b : Scan d m)
    (edge : (c m = 0 ∧ d m = 0) ∨ (c (m+1) = - c m ∧ d (m+1) = - d m)) :
    ∀ i, c i = d i := by
  have k : c 1 = d 1 := by
    rcases LinearOrder.trichotomy (c 1) (d 1) with (lt | eq | gt)
    · have h := separation a b lt m (by omega)
      unfold cross at h
      rcases edge with (⟨u,v⟩ | ⟨u,v⟩) <;> rw [u,v] at h <;> grind
    · exact eq
    · have h := separation b a gt m (by omega)
      unfold cross at h
      rcases edge with (⟨u,v⟩ | ⟨u,v⟩) <;> rw [u,v] at h <;> grind
  have pair : ∀ i, c i = d i ∧ c (i+1) = d (i+1) := by
    intro i
    induction i with
    | zero => exact ⟨a.start.trans b.start.symm, k⟩
    | succ i h =>
      refine ⟨h.2, ?_⟩
      rw [a.recur i, b.recur i, k, h.1, h.2]
  exact fun i => (pair i).1
#print axioms unique
end Calibration
