import OIBridge.CombRealization
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Data.Int.LeastGreatest
import Mathlib.Order.Monotone.Basic

/-! Exact recurrence of an orbit and rigidity of a periodic profile on the integer line. -/

namespace PeriodicProfile

open OIBridge.CombRealization

/-- A finite description distinguishing all visited states and injectivity on those
states give a positive period from time zero. The ambient state space may be infinite. -/
theorem periodic_of_finite_description {X C : Type*} [Finite C]
    (z : ℕ → X) (T : X → X) (step : ∀ t, z (t + 1) = T (z t))
    (inj : Set.InjOn T (Set.range z))
    (code : Set.range z → C) (faithful : Function.Injective code) :
    ∃ p : ℕ, 0 < p ∧ Function.Periodic z p := by
  let _ : Finite (Set.range z) := Finite.of_injective code faithful
  have closed : Set.MapsTo T (Set.range z) (Set.range z) := by
    rintro _ ⟨t, rfl⟩
    exact ⟨t + 1, step t⟩
  let g : Set.range z → Set.range z := fun x => ⟨T x, closed x.property⟩
  have hg : Function.Injective g := fun x y h =>
    Subtype.ext (inj x.property y.property (congrArg Subtype.val h))
  let start : Set.range z := ⟨z 0, 0, rfl⟩
  have trace : ∀ t, (orbit g start t).val = z t := by
    intro t
    induction t with
    | zero => rw [orbit_zero]
    | succ t ih =>
      rw [orbit_succ]
      exact (congrArg T ih).trans (step t).symm
  obtain ⟨p, hp, ret⟩ := exists_return hg start
  refine ⟨p, hp, ?_⟩
  intro t
  induction t with
  | zero => rw [Nat.zero_add, ← trace p, ret]
  | succ t ih =>
    rw [Nat.succ_add]
    exact (step (t + p)).trans ((congrArg T ih).trans (step t).symm)

/-- The sites that ever vary have a common upper bound. If a constant right
neighbour forces one direction of change for all time, periodicity forces stasis. -/
theorem rigid_of_periodic {A : Type*} [PartialOrder A] (f : ℕ → ℤ → A)
    {p : ℕ} (hp : 0 < p) (period : Function.Periodic f p)
    (bound : ∃ b : ℤ, ∀ i, (∃ t, f t i ≠ f 0 i) → i ≤ b)
    (direction : ∀ i, (∀ t, f t (i + 1) = f 0 (i + 1)) →
      Monotone (fun t => f t i) ∨ Antitone (fun t => f t i)) :
    ∀ t, f t = f 0 := by
  intro t
  funext i
  by_contra change
  obtain ⟨j, ⟨n, hn⟩, last⟩ := Int.exists_greatest_of_bdd bound ⟨i, t, change⟩
  have right : ∀ k, f k (j + 1) = f 0 (j + 1) := by
    intro k
    by_contra h
    have := last (j + 1) ⟨k, h⟩
    omega
  have next : ∀ k, f (k + 1) j = f k j := by
    intro k
    have lo : k ≤ k + 1 := Nat.le_succ k
    have hi : k + 1 ≤ k + p := Nat.add_le_add_left hp k
    have eq := congrFun (period k) j
    rcases direction j right with up | down
    · exact le_antisymm ((up hi).trans eq.le) (up lo)
    · exact le_antisymm (down lo) (eq.ge.trans (down hi))
  have fixed : ∀ k, f k j = f 0 j := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => exact (next k).trans ih
  exact hn (fixed n)

#print axioms periodic_of_finite_description
#print axioms rigid_of_periodic

end PeriodicProfile
