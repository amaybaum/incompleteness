import Mathlib
/- What containment and repair exclude, for any reversible rule. -/
namespace Logic
open Function

/-- **A contained error never heals.** F is any injective step on any (infinite) state space. The reference x is periodic in
time. The damaged run y takes only finitely many states at multiples of the period (for example: its damage never leaves a
finite set of cells with finitely many values). Then the damaged and the undamaged state both return exactly, together, at
arbitrarily late times. So every fault that is ever visible is visible again after any waiting time. -/
theorem contained_returns {S : Type*} (F : S → S) (hF : Injective F) (x y : S) (p : ℕ) (hp : 0 < p) (hx : F^[p] x = x)
    (fin : (Set.range fun n => (F^[p])^[n] y).Finite) (T : ℕ) : ∃ t, T ≤ t ∧ F^[t] x = x ∧ F^[t] y = y := by
  have hG : Injective F^[p] := hF.iterate p
  obtain ⟨m, n, hne, e⟩ : ∃ m n, m < n ∧ (F^[p])^[m] y = (F^[p])^[n] y := by
    have : ¬ Injective (fun n => (F^[p])^[n] y) := fun h => Set.infinite_range_of_injective h fin
    simp only [Injective, not_forall] at this
    obtain ⟨a, b, h, ne⟩ := this
    rcases lt_or_gt_of_ne ne with l | l
    · exact ⟨a, b, l, h⟩
    · exact ⟨b, a, l, h.symm⟩
  have per : (F^[p])^[n - m] y = y := by
    have : (F^[p])^[m] ((F^[p])^[n-m] y) = (F^[p])^[m] y := by rw [← iterate_add_apply, Nat.add_sub_cancel' hne.le, e]
    exact hG.iterate m this
  have x1 : ∀ k, (F^[p])^[k] x = x := fun k => IsFixedPt.iterate hx k
  have y1 : ∀ k, ((F^[p])^[n-m])^[k] y = y := fun k => IsFixedPt.iterate per k
  refine ⟨p * ((n-m) * T), ?_, ?_, ?_⟩
  · have : 1 ≤ n - m := by omega
    calc T = 1 * (1 * T) := by ring
      _ ≤ p * ((n-m)*T) := Nat.mul_le_mul hp (Nat.mul_le_mul this le_rfl)
  · rw [iterate_mul]; exact x1 _
  · rw [iterate_mul, iterate_mul]; exact y1 T

/-- Any reading that differs now differs again after every waiting time. -/
theorem no_repair_inside {S α : Type*} (F : S → S) (hF : Injective F) (x y : S) (p : ℕ) (hp : 0 < p) (hx : F^[p] x = x)
    (fin : (Set.range fun n => (F^[p])^[n] y).Finite) (read : S → α) (bad : read y ≠ read x) :
    ∀ T, ∃ t, T ≤ t ∧ read (F^[t] y) ≠ read (F^[t] x) := fun T => by
  obtain ⟨t, h, a, b⟩ := contained_returns F hF x y p hp hx fin T
  exact ⟨t, h, by rwa [a, b]⟩

/-- **Repair needs growth.** `small s y`: at tick s the state y differs from the reference in at most k cells.
Suppose every small fault, whenever it strikes, is repaired within τ ticks. Then a state that reads wrongly at tick s0
had a large difference at every tick before s0 - τ. (Apply it to the inverse step for the ticks after s0.) -/
theorem repair_needs_growth {S : Type*} (F : Equiv.Perm S) (small good : ℤ → S → Prop) (τ : ℤ)
    (rep : ∀ s y, small s y → ∀ t, s + τ ≤ t → good t ((F^(t-s)) y)) (s0 : ℤ) (y : S) (bad : ¬ good s0 y) :
    ∀ s, s ≤ s0 - τ → ¬ small s ((F^(s-s0)) y) := by
  intro s hs h
  apply bad
  have := rep s _ h s0 (by omega)
  rwa [← Equiv.Perm.mul_apply, ← zpow_add, show s0 - s + (s - s0) = 0 by ring, zpow_zero, Equiv.Perm.one_apply] at this
end Logic
#print axioms Logic.contained_returns
#print axioms Logic.no_repair_inside
#print axioms Logic.repair_needs_growth
