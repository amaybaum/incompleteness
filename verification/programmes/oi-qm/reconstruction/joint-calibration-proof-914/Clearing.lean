import Projection

/-!
# Intermediate clearing from release alone

Two alignments and three K coordinates each. No delay, arm, stock, or
calibration search. The four regular returns determine the only possible
delay. The test uses the actual fifth response at the exceptional input.
-/

namespace A3
namespace Exclusion

set_option maxHeartbeats 6000000 in
theorem aligned : ∀ p u l : K, possible p u 0 l = false := by
  decide +kernel

set_option maxHeartbeats 6000000 in
theorem unaligned : ∀ p u l : K, possible p u 1 l = false := by
  decide +kernel

end Exclusion

theorem t6 (c : Cal) (u : U c) : ∀ x y, cur c .F 5 x y = (extract c).D := by
  intro x y
  apply Classical.byContradiction
  intro bad
  obtain ⟨p, a, l, h⟩ := Exclusion.coverage c u x y bad
  rcases h with h | h
  · exact Bool.false_ne_true ((Exclusion.aligned p a l).symm.trans h)
  · exact Bool.false_ne_true ((Exclusion.unaligned p a l).symm.trans h)

/-- D is the physical d2 current at tick three, independent of both labels. -/
theorem clearing (c : Cal) (u : U c) (x y : K) :
    cur c .F 5 x y = cur c .d2 3 x y := by
  rw [t6 c u, cur_D]

#print axioms Exclusion.aligned
#print axioms Exclusion.unaligned
#print axioms t6
#print axioms clearing

end A3
