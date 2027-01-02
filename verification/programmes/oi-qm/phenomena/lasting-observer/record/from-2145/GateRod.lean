import Gate
/-! The background is only needed in a rod of 7×5 columns −3 ≤ x ≤ 3, −1 ≤ y ≤ 3, infinite along z.  Outside: zeros (quiet space).
Inside: stripes with the six wrong cells and the two lanes.  This is still an exact solution for all time. (Adapted from S1/Rod.lean.) -/
namespace GateRod
open Copies Gate

def In (x y : Int) : Prop := -3 ≤ x ∧ x ≤ 3 ∧ -1 ≤ y ∧ y ≤ 3
instance (x y) : Decidable (In x y) := by unfold In; infer_instance

variable (a0 a1 b0 b1 : Int → Bool)
/-- values of the world: stripes with marks in the rod, 0 elsewhere -/
def W (t : Nat) (x y z : Int) : Int := if In x y then field (M a0 a1 b0 b1) t x y z else 0

theorem win (t x y z) (h : In x y) : W a0 a1 b0 b1 t x y z = field (M a0 a1 b0 b1) t x y z := by unfold W; rw [ite_eq_left h]
theorem wout (t x y z) (h : ¬ In x y) : W a0 a1 b0 b1 t x y z = 0 := by unfold W; rw [ite_eq_right h]
theorem f01 (w t x y z) : field w t x y z = 0 ∨ field w t x y z = 1 := by
  unfold field fl; have := bg01 t x y; split <;> omega
theorem fclean (t x y z) (h : ¬ Sp x y) : field (M a0 a1 b0 b1) t x y z = bg t x y := by
  unfold field; rw [far _ _ _ _ _ _ _ _ h]; rfl

theorem rod_exact (hs : Shield a0 a1 b0 b1) : ∀ t x y z, RuleAt (W a0 a1 b0 b1) t x y z := by
  intro t x y z
  by_cases hin : In x y
  · by_cases core : -2 ≤ x ∧ x ≤ 2 ∧ 0 ≤ y ∧ y ≤ 2
    · -- all six neighbours lie in the rod
      have e := eternal_gate a0 a1 b0 b1 hs t x y z
      unfold RuleAt S6 at *
      unfold In at hin
      rw [win _ _ _ _ (t+2) x y z (by unfold In; omega), win _ _ _ _ t x y z (by unfold In; omega),
        win _ _ _ _ (t+1) (x-1) y z (by unfold In; omega), win _ _ _ _ (t+1) (x+1) y z (by unfold In; omega),
        win _ _ _ _ (t+1) x (y-1) z (by unfold In; omega), win _ _ _ _ (t+1) x (y+1) z (by unfold In; omega),
        win _ _ _ _ (t+1) x y (z-1) (by unfold In; omega), win _ _ _ _ (t+1) x y (z+1) (by unfold In; omega)]
      exact e
    · -- skin of the rod: never wrong, at most one side neighbour may be wrong, at most one (corner: two) is empty space
      have ns : ¬ Sp x y := by unfold Sp; omega
      unfold RuleAt S6
      rw [win _ _ _ _ (t+2) x y z hin, win _ _ _ _ t x y z hin, win _ _ _ _ (t+1) x y (z-1) hin, win _ _ _ _ (t+1) x y (z+1) hin,
        fclean _ _ _ _ _ _ _ _ ns, fclean _ _ _ _ _ _ _ _ ns, fclean _ _ _ _ _ _ _ _ ns, fclean _ _ _ _ _ _ _ _ ns]
      have b2 := bg2 t x y
      have bb := bg01 t x y
      have bv := bg01 (t+1) x y
      have side : ∀ x' y', In x' y' → ¬ (-2 ≤ x' ∧ x' ≤ 2 ∧ 0 ≤ y' ∧ y' ≤ 2) → (x' = x-1 ∧ y' = y ∨ x' = x+1 ∧ y' = y ∨ x' = x ∧ y' = y-1 ∨ x' = x ∧ y' = y+1) →
          W a0 a1 b0 b1 (t+1) x' y' z = 1 - bg (t+1) x y := by
        intro x' y' h1 h2 h3
        rw [win _ _ _ _ _ _ _ _ h1, fclean _ _ _ _ _ _ _ _ (by unfold Sp; omega)]
        rcases h3 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · exact bxm ..
        · exact bxp ..
        · exact bym ..
        · exact byp ..
      have any : ∀ x' y', W a0 a1 b0 b1 (t+1) x' y' z = 0 ∨ W a0 a1 b0 b1 (t+1) x' y' z = 1 := by
        intro x' y'
        by_cases h : In x' y'
        · rw [win _ _ _ _ _ _ _ _ h]; exact f01 ..
        · exact .inl (wout _ _ _ _ _ _ _ _ h)
      unfold In at hin
      -- two opposite or adjacent skin/core patterns
      by_cases hx : x = -3 ∨ x = 3
      · by_cases hy : y = -1 ∨ y = 3
        · -- corner: two skin neighbours, two empty ones
          have ex : W a0 a1 b0 b1 (t+1) (x-1) y z + W a0 a1 b0 b1 (t+1) (x+1) y z = 1 - bg (t+1) x y := by
            rcases hx with rfl | rfl
            · rw [wout _ _ _ _ _ (-3-1) y z (by unfold In; omega), side (-3+1) y (by unfold In; omega) (by omega) (by omega)]; omega
            · rw [wout _ _ _ _ _ (3+1) y z (by unfold In; omega), side (3-1) y (by unfold In; omega) (by omega) (by omega)]; omega
          have ey : W a0 a1 b0 b1 (t+1) x (y-1) z + W a0 a1 b0 b1 (t+1) x (y+1) z = 1 - bg (t+1) x y := by
            rcases hy with rfl | rfl
            · rw [wout _ _ _ _ _ x (-1-1) z (by unfold In; omega), side x (-1+1) (by unfold In; omega) (by omega) (by omega)]; omega
            · rw [wout _ _ _ _ _ x (3+1) z (by unfold In; omega), side x (3-1) (by unfold In; omega) (by omega) (by omega)]; omega
          have hs' := bg01 (t+1) x y
          omega
        · have s1 := side x (y-1) (by unfold In; omega) (by omega) (by omega)
          have s2 := side x (y+1) (by unfold In; omega) (by omega) (by omega)
          have : W a0 a1 b0 b1 (t+1) (x-1) y z = 0 ∨ W a0 a1 b0 b1 (t+1) (x+1) y z = 0 := by
            rcases hx with rfl | rfl
            · exact .inl (wout _ _ _ _ _ _ _ _ (by unfold In; omega))
            · exact .inr (wout _ _ _ _ _ _ _ _ (by unfold In; omega))
          have a1 := any (x-1) y
          have a2 := any (x+1) y
          omega
      · have s1 := side (x-1) y (by unfold In; omega) (by omega) (by omega)
        have s2 := side (x+1) y (by unfold In; omega) (by omega) (by omega)
        have : W a0 a1 b0 b1 (t+1) x (y-1) z = 0 ∨ W a0 a1 b0 b1 (t+1) x (y+1) z = 0 := by
          by_cases hy : y = -1
          · subst hy; exact .inl (wout _ _ _ _ _ _ _ _ (by unfold In; omega))
          · exact .inr (wout _ _ _ _ _ _ _ _ (by unfold In; omega))
        have a1 := any x (y-1)
        have a2 := any x (y+1)
        omega
  · -- quiet space: at most one neighbour lies in the rod
    unfold RuleAt S6
    rw [wout _ _ _ _ (t+2) x y z hin, wout _ _ _ _ t x y z hin, wout _ _ _ _ (t+1) x y (z-1) hin, wout _ _ _ _ (t+1) x y (z+1) hin]
    have any : ∀ x' y', W a0 a1 b0 b1 (t+1) x' y' z = 0 ∨ W a0 a1 b0 b1 (t+1) x' y' z = 1 := by
      intro x' y'
      by_cases h : In x' y'
      · rw [win _ _ _ _ _ _ _ _ h]; exact f01 ..
      · exact .inl (wout _ _ _ _ _ _ _ _ h)
    have o : ∀ x' y', ¬ In x' y' → W a0 a1 b0 b1 (t+1) x' y' z = 0 := fun x' y' h => wout _ _ _ _ _ _ _ _ h
    have a1 := any (x-1) y
    have a2 := any (x+1) y
    have a3 := any x (y-1)
    have a4 := any x (y+1)
    have o1 := o (x-1) y
    have o2 := o (x+1) y
    have o3 := o x (y-1)
    have o4 := o x (y+1)
    unfold In at *
    by_cases c1 : x = 4 ∧ -1 ≤ y ∧ y ≤ 3
    · have := o2 (by omega); have := o3 (by omega); have := o4 (by omega); omega
    · by_cases c2 : x = -4 ∧ -1 ≤ y ∧ y ≤ 3
      · have := o1 (by omega); have := o3 (by omega); have := o4 (by omega); omega
      · have := o1 (by omega); have := o2 (by omega)
        by_cases c3 : y = 4
        · have := o4 (by omega); omega
        · have := o3 (by omega); omega
/-- the repeated AND gate in a rod of stripes in otherwise empty space -/
theorem rod_gate (hi : Isolated a0 a1 b0 b1) : ∀ t x y z, RuleAt (W a0 a1 b0 b1) t x y z :=
  rod_exact _ _ _ _ (shield _ _ _ _ hi)
end GateRod
#print axioms GateRod.rod_exact
#print axioms GateRod.rod_gate
