import Endless
/-! The repeated AND in a rod of 7×5 columns whose outer ring of columns is exact works for every pair of endless words
in ANY world outside: X is any integer field that obeys the raw rule inside the rod and starts like the prepared one there.
Outside the rod X may be random, wrong everywhere, or not obey any rule; only its values must be 0 or 1. -/
namespace AndSafe
open Copies GateRod

variable (a0 a1 b0 b1 : Int → Bool)

theorem rod_safe (hs : Gate.Shield a0 a1 b0 b1) (X : Nat → Int → Int → Int → Int)
    (bin : ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1)
    (law : ∀ t x y z, In x y → RuleAt X t x y z)
    (s0 : ∀ x y z, In x y → X 0 x y z = field (Gate.M a0 a1 b0 b1) 0 x y z)
    (s1 : ∀ x y z, In x y → X 1 x y z = field (Gate.M a0 a1 b0 b1) 1 x y z) :
    ∀ t x y z, In x y → X t x y z = field (Gate.M a0 a1 b0 b1) t x y z := by
  have both : ∀ t, (∀ x y z, In x y → X t x y z = field (Gate.M a0 a1 b0 b1) t x y z) ∧
      (∀ x y z, In x y → X (t+1) x y z = field (Gate.M a0 a1 b0 b1) (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨s0, s1⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z hin => ?_⟩
      have r := law t x y z hin
      by_cases core : -2 ≤ x ∧ x ≤ 2 ∧ 0 ≤ y ∧ y ≤ 2
      · have e := Gate.eternal_gate a0 a1 b0 b1 hs t x y z
        unfold RuleAt S6 at r e
        show X (t+2) x y z = _
        rw [r, ih.1 _ _ _ hin, ih.2 (x-1) y z (by unfold In; omega), ih.2 (x+1) y z (by unfold In; omega),
          ih.2 x (y-1) z (by unfold In; omega), ih.2 x (y+1) z (by unfold In; omega), ih.2 x y (z-1) hin, ih.2 x y (z+1) hin]
        exact e.symm
      · have ns : ¬ Gate.Sp x y := by unfold Gate.Sp; unfold In at hin; omega
        have side : ∀ x' y', In x' y' → ¬ (-2 ≤ x' ∧ x' ≤ 2 ∧ 0 ≤ y' ∧ y' ≤ 2) →
            (x' = x-1 ∧ y' = y ∨ x' = x+1 ∧ y' = y ∨ x' = x ∧ y' = y-1 ∨ x' = x ∧ y' = y+1) → X (t+1) x' y' z = 1 - bg (t+1) x y := by
          intro x' y' h1 h2 h3
          rw [ih.2 _ _ _ h1, fclean _ _ _ _ _ _ _ _ (by unfold Gate.Sp; omega)]
          rcases h3 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact bxm ..
          · exact bxp ..
          · exact bym ..
          · exact byp ..
        have u1 : X (t+1) x y (z-1) = bg (t+1) x y := by rw [ih.2 _ _ _ hin, fclean _ _ _ _ _ _ _ _ ns]
        have u2 : X (t+1) x y (z+1) = bg (t+1) x y := by rw [ih.2 _ _ _ hin, fclean _ _ _ _ _ _ _ _ ns]
        have b2 := bg2 t x y
        have bb := bg01 t x y
        have bv := bg01 (t+1) x y
        have p1 := bin (t+1) (x-1) y z
        have p2 := bin (t+1) (x+1) y z
        have p3 := bin (t+1) x (y-1) z
        have p4 := bin (t+1) x (y+1) z
        show X (t+2) x y z = field _ (t+2) x y z
        unfold RuleAt S6 at r
        rw [r, u1, u2, ih.1 _ _ _ hin, fclean _ _ _ _ _ _ _ _ ns, fclean _ _ _ _ _ _ _ _ ns, b2]
        -- two ring neighbours are opposite, the two others are anything
        have two : 2 * (1 - bg (t+1) x y) ≤ X (t+1) (x-1) y z + X (t+1) (x+1) y z + X (t+1) x (y-1) z + X (t+1) x (y+1) z ∧
            X (t+1) (x-1) y z + X (t+1) (x+1) y z + X (t+1) x (y-1) z + X (t+1) x (y+1) z ≤ 2 * (1 - bg (t+1) x y) + 2 := by
          unfold In at hin
          by_cases hy : y = -1 ∨ y = 3
          · by_cases hx : x = -3 ∨ x = 3
            · rcases hx with hx | hx <;> rcases hy with hy | hy
              · have q1 := side (x+1) y (by unfold In; omega) (by omega) (by omega); have q2 := side x (y+1) (by unfold In; omega) (by omega) (by omega); omega
              · have q1 := side (x+1) y (by unfold In; omega) (by omega) (by omega); have q2 := side x (y-1) (by unfold In; omega) (by omega) (by omega); omega
              · have q1 := side (x-1) y (by unfold In; omega) (by omega) (by omega); have q2 := side x (y+1) (by unfold In; omega) (by omega) (by omega); omega
              · have q1 := side (x-1) y (by unfold In; omega) (by omega) (by omega); have q2 := side x (y-1) (by unfold In; omega) (by omega) (by omega); omega
            · have q1 := side (x-1) y (by unfold In; omega) (by omega) (by omega); have q2 := side (x+1) y (by unfold In; omega) (by omega) (by omega); omega
          · have q1 := side x (y-1) (by unfold In; omega) (by omega) (by omega); have q2 := side x (y+1) (by unfold In; omega) (by omega) (by omega); omega
        omega
  exact fun t => (both t).1

open Endless in
/-- **Repeated AND in arbitrary surroundings.** -/
theorem and_in_any_world {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p) (a b : Nat → Bool) (X : Nat → Int → Int → Int → Int)
    (bin : ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1) (law : ∀ t x y z, In x y → RuleAt X t x y z)
    (s0 : ∀ x y z, In x y → X 0 x y z = field (W p q a b) 0 x y z)
    (s1 : ∀ x y z, In x y → X 1 x y z = field (W p q a b) 1 x y z) :
    ∀ (j n : Nat), (n:Int) = use p q a b j → (X (n+1) (-1) 1 0 ≠ bg (n+1) (-1) 1 ↔ (a j = true ∧ b j = true)) := by
  intro j n hn
  have f := rod_safe _ _ _ _ (shield hq hp a b) X bin law s0 s1 (n+1) (-1) 1 0 (by unfold In; omega)
  have g := ((and_all_words hq hp a b).2.2.2 j n hn).2.2.1
  rw [f]; unfold field; rw [show Gate.M _ _ _ _ (n+1) (-1) 1 0 = _ from g]
  have := bg01 (n+1) (-1) 1
  cases a j <;> cases b j <;> simp [fl] <;> omega
end AndSafe
#print axioms AndSafe.rod_safe
#print axioms AndSafe.and_in_any_world
