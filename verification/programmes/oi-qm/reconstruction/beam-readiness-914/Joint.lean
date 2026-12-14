import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# One allowance for disagreement at both waits

A fixed first-silent class has mass m. Ordered fresh high-dose controls
give gains x (short) and y (long) over the first dose. The corresponding
second writes have observed masses u and v. A common part of mass m-e
has gains a and b, identical in the two descriptions. On the complement
only the fresh controls must stay ordered. Masses may be split.
-/

namespace Reuse

set_option autoImplicit false

/-- The retained high-dose cells are b, a-b, m-e-a.
Each is within its available cell y, x-y, m-x.
The two residual write marginals are allowed to couple freely. -/
def Keep (m x y u v e : ℝ) : Prop :=
  ∃ a b : ℝ, 0 ≤ b ∧ b ≤ a ∧ a ≤ m - e ∧
    b ≤ y ∧ a - b ≤ x - y ∧ x - e ≤ a ∧
    a ≤ u ∧ u ≤ a + e ∧ b ≤ v ∧ v ≤ b + e

/-- The signed contrast matters, even if the two individual
disagreements separately fit within the proposed budget. -/
theorem joint_budget {m x y u v e : ℝ}
    (h₀ : 0 ≤ y) (h₁ : y ≤ x) (h₂ : x ≤ m)
    (hu : 0 ≤ u) (hum : u ≤ m) (hv : 0 ≤ v) (hvm : v ≤ m)
    (he : 0 ≤ e) (hem : e ≤ m) :
    Keep m x y u v e ↔
      u - x ≤ e ∧ x - u ≤ e ∧ v - y ≤ e ∧ y - v ≤ e ∧
      (u - v) - (x - y) ≤ e ∧ v - u ≤ e := by
  constructor
  · rintro ⟨a, b, hb, hba, _, hby, hab, hxa, hau, hua, hbv, hvb⟩
    exact ⟨by linarith, by linarith, by linarith, by linarith,
      by linarith, by linarith⟩
  rintro ⟨ux, xu, vy, yv, diff, rev⟩
  let a := max (max 0 (x - e)) (max (u - e) (v - e))
  have abnd {t : ℝ} : a ≤ t ↔
      (0 ≤ t ∧ x - e ≤ t) ∧ (u - e ≤ t ∧ v - e ≤ t) := by
    simp only [a, max_le_iff]
  obtain ⟨⟨ha, xa⟩, ua, va⟩ := abnd.mp (le_refl a)
  have ax : a ≤ x := abnd.mpr ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
  have av : a ≤ x - y + v :=
    abnd.mpr ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
  let b := max (max 0 (y - e)) (max (v - e) (a - (x - y)))
  have bbnd {t : ℝ} : b ≤ t ↔
      (0 ≤ t ∧ y - e ≤ t) ∧ (v - e ≤ t ∧ a - (x - y) ≤ t) := by
    simp only [b, max_le_iff]
  obtain ⟨⟨hb, _⟩, vb, ba⟩ := bbnd.mp (le_refl b)
  refine ⟨a, b, hb, bbnd.mpr ?_, abnd.mpr ?_, bbnd.mpr ?_, by linarith, xa,
    abnd.mpr ?_, by linarith, bbnd.mpr ?_, by linarith⟩
  all_goals exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩

end Reuse

#print axioms Reuse.joint_budget
