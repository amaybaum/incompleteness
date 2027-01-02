import Mathlib
/-! What survives of "never certain": the exact floor is the overlap of the arrivals that are possible after the two pasts.
u = the arrivals after the loss, P u and P' u = their chances after past h and past h' (the device is in the same state after both). -/
open Finset
namespace Overlap
variable {U : Type*} [Fintype U]
theorem floor (P P' : U → ℝ) (ans : U → Bool) : ∑ u, min (P u) (P' u) ≤ ∑ u, (if ans u then P u else P' u) :=
  sum_le_sum fun u _ => by split; exacts [min_le_left _ _, min_le_right _ _]
theorem reached (P P' : U → ℝ) : ∃ ans : U → Bool, ∑ u, (if ans u then P u else P' u) = ∑ u, min (P u) (P' u) := by
  classical
  refine ⟨fun u => decide (P u ≤ P' u), sum_congr rfl fun u _ => ?_⟩
  by_cases h : P u ≤ P' u
  · simp [h]
  · simp [h, min_eq_right (le_of_not_ge h)]
/-- certainty on every run = no arrival is possible after both pasts -/
theorem certain_iff (P P' : U → ℝ) (h : ∀ u, 0 ≤ P u) (h' : ∀ u, 0 ≤ P' u) :
    (∃ ans : U → Bool, ∑ u, (if ans u then P u else P' u) = 0) ↔ ∀ u, P u = 0 ∨ P' u = 0 := by
  constructor
  · rintro ⟨ans, e⟩ u
    have := (sum_eq_zero_iff_of_nonneg (fun u _ => by split; exacts [h u, h' u])).1 e u (mem_univ u)
    by_cases q : ans u = true
    · left; simpa [q] using this
    · right; simpa [q] using this
  · intro d
    obtain ⟨a, e⟩ := reached P P'
    refine ⟨a, e.trans (sum_eq_zero fun u _ => ?_)⟩
    rcases d u with q | q
    · rw [q]; exact min_eq_left (h' u)
    · rw [q]; exact min_eq_right (h u)
/-- with abstention: whoever tell "h" only when it is certain speaks, after h, at most with the chance of the arrivals that are impossible after h' -/
theorem speaks (P P' : U → ℝ) (h : ∀ u, 0 ≤ P u) (tell : U → Prop) [DecidablePred tell] [DecidablePred fun u => P' u = 0] (right : ∀ u, tell u → P' u = 0) :
    ∑ u with tell u, P u ≤ ∑ u with P' u = 0, P u :=
  sum_le_sum_of_subset_of_nonneg (fun u hu => by simp at *; exact right u hu) fun u _ _ => h u
end Overlap
#print axioms Overlap.floor
#print axioms Overlap.reached
#print axioms Overlap.certain_iff
#print axioms Overlap.speaks
