import Copies
/-! O3.  The smallest message, "one right mover or none", dies from ONE wrong cell for every reader:
the empty stripes with cell 0 wrong at tick 1, and the mover with cell −1 wrong at tick 2, are the same world from tick 2 on. -/
namespace Mover
open Copies
/-- marks after both faults have happened: what the rule gives at tick 2, with the fault of `v` put in -/
theorem same_world {u v : Nat → Int → Int → Int → Bool}
    -- u: empty stripes, tick 1 has one wrong cell at the origin, rule afterwards
    (u0 : ∀ x y z, u 0 x y z = false) (u1 : ∀ x y z, u 1 x y z = decide (x = 0 ∧ y = 0 ∧ z = 0))
    (ul : ∀ t x y z, LawAt u t x y z)
    -- v: a right mover (tick 0 at height −1, tick 1 at height 0); at tick 2 the one cell (0,0,−1) is wrong, rule elsewhere and afterwards
    (v0 : ∀ x y z, v 0 x y z = decide (x = 0 ∧ y = 0 ∧ z = -1)) (v1 : ∀ x y z, v 1 x y z = decide (x = 0 ∧ y = 0 ∧ z = 0))
    (v2 : ∀ x y z, ¬ (x = 0 ∧ y = 0 ∧ z = -1) → LawAt v 0 x y z) (hit : ¬ LawAt v 0 0 0 (-1))
    (vl : ∀ t, 1 ≤ t → ∀ x y z, LawAt v t x y z) :
    ∀ t, 1 ≤ t → ∀ x y z, u t x y z = v t x y z := by
  have e2 : ∀ x y z, u 2 x y z = v 2 x y z := by
    intro x y z
    have a := ul 0 x y z
    by_cases h : x = 0 ∧ y = 0 ∧ z = -1
    · obtain ⟨rfl, rfl, rfl⟩ := h
      unfold LawAt at a hit
      simp only [u0, u1, v0, v1] at a hit
      have p : u 2 0 0 (-1) = true := by rw [show 2 = 0+2 by rfl, a]; decide
      have q : v 2 0 0 (-1) = true := by
        cases c : v 2 0 0 (-1)
        · exact absurd (by rw [show 0+2 = 2 by rfl, c]; decide) hit
        · rfl
      rw [p, q]
    · have b := v2 x y z h
      unfold LawAt at a b
      rw [show 2 = 0+2 by rfl, a, b]
      simp only [u0, u1, v0, v1, h, decide_false]
  have key : ∀ t, (∀ x y z, u (t+1) x y z = v (t+1) x y z) ∧ (∀ x y z, u (t+2) x y z = v (t+2) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨fun x y z => by rw [show 0+1 = 1 by rfl, u1, v1], e2⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z => ?_⟩
      have a := ul (t+1) x y z
      have b := vl (t+1) (by omega) x y z
      unfold LawAt at a b
      rw [show t+1+2 = (t+1)+2 by rfl, a, b]
      simp only [show t+1+1 = t+2 by rfl, ih.1, ih.2]
  intro t ht x y z
  obtain ⟨s, rfl⟩ : ∃ s, t = s+1 := ⟨t-1, by omega⟩
  exact (key s).1 x y z
end Mover
#print axioms Mover.same_world
