import Mathlib.Data.Real.Basic

/-!
# A local receiver with no first pulse

The exposure is inclusive. At a crossing we allow an arbitrary timestamp
or other pulse payload. Only the no-pulse cell is used in the test.
-/

namespace LocalTiming

set_option autoImplicit false

/-- No shape information is needed to test for absence. An upper bound
and an attained endpoint suffice, including for a flat segment. -/
theorem crosses {Time : Type} (f : Time → ℝ) (cap : ∀ t, f t ≤ 1)
    (endpt : ∃ t, f t = 1) (g x : ℝ) (hx : 0 ≤ x) :
    (∃ t, g ≤ x * f t) ↔ g ≤ x := by
  constructor
  · rintro ⟨t, ht⟩
    exact ht.trans ((mul_le_mul_of_nonneg_left (cap t) hx).trans_eq (mul_one x))
  · intro h
    obtain ⟨t, ht⟩ := endpt
    exact ⟨t, by rw [ht, mul_one]; exact h⟩

variable {Ω Tick : Type}

/-- H is one actual status class on silent starts. A marked receiver
with missing time has a payload of its own inside some. -/
noncomputable def quiet (H : Ω → Prop) (gap : Ω → ℝ)
    (tick : ℝ → Ω → Tick) (x : ℝ) (i : Ω) : Prop :=
  H i ∧ (if gap i ≤ x then some (tick x i) else none) = none

theorem quiet_iff (H : Ω → Prop) (gap : Ω → ℝ)
    (tick : ℝ → Ω → Tick) (x : ℝ) (i : Ω) :
    quiet H gap tick x i ↔ H i ∧ x < gap i := by
  by_cases h : gap i ≤ x
  · simp [quiet, h, not_lt.mpr h]
  · simp [quiet, h, not_le.mp h]

/-- For the packet response from the recovered law, one probability
works on this silent status cell at every dose exactly when the cell
separates the two sides of the balanced cut up to null sets.
The menu beyond the two required doses is arbitrary. -/
theorem silent_iff (H : Ω → Prop) (gap : Ω → ℝ) (tick : ℝ → Ω → Tick)
    (menu : ℝ → Prop) (dark : menu 0) (bal : menu (1/2))
    (pos : ∀ i, 0 < gap i) (mass : (Ω → Prop) → ℝ)
    (zero : mass (fun _ => False) = 0)
    (mono : ∀ A B : Ω → Prop, (∀ i, A i → B i) → mass A ≤ mass B)
    (split : ∀ A : Ω → Prop, mass A =
      mass (fun i => A i ∧ gap i ≤ 1/2) + mass (fun i => A i ∧ 1/2 < gap i)) :
    (∃ p : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ ∀ x, menu x →
      mass (fun i => quiet H gap tick x i ∧ gap i ≤ 1/2) =
        p * mass (quiet H gap tick x)) ↔
      mass (fun i => H i ∧ gap i ≤ 1/2) = 0 ∨
      mass (fun i => H i ∧ 1/2 < gap i) = 0 := by
  constructor
  · rintro ⟨p, _, _, law⟩
    have d : quiet H gap tick 0 = H := by
      funext i
      exact propext ((quiet_iff H gap tick 0 i).trans
        ⟨And.left, fun h => ⟨h, pos i⟩⟩)
    have b : quiet H gap tick (1/2) = (fun i => H i ∧ 1/2 < gap i) :=
      funext fun i => propext (quiet_iff H gap tick (1/2) i)
    have e : (fun i => quiet H gap tick (1/2) i ∧ gap i ≤ 1/2) =
        (fun _ => False) := by
      funext i
      rw [b]
      exact propext ⟨fun h => (not_le.mpr h.1.2) h.2, False.elim⟩
    have lb := law (1/2) bal
    rw [e, zero, b] at lb
    rcases mul_eq_zero.mp lb.symm with hp | hh
    · left
      have ld := law 0 dark
      rw [d, hp, zero_mul] at ld
      exact ld
    · exact Or.inr hh
  · have sub : ∀ A B : Ω → Prop, (∀ i, A i → B i) → mass B = 0 → mass A = 0 := by
      intro A B inc h
      have lo := mono (fun _ => False) A (fun _ f => False.elim f)
      rw [zero] at lo
      exact le_antisymm ((mono A B inc).trans_eq h) lo
    rintro (low | high)
    · refine ⟨0, le_rfl, zero_le_one, ?_⟩
      intro x _
      rw [zero_mul]
      exact sub _ _ (fun _ h => ⟨h.1.1, h.2⟩) low
    · refine ⟨1, zero_le_one, le_rfl, ?_⟩
      intro x _
      have null : mass (fun i => quiet H gap tick x i ∧ 1/2 < gap i) = 0 :=
        sub _ _ (fun _ h => ⟨h.1.1, h.2⟩) high
      rw [one_mul, split (quiet H gap tick x), null, add_zero]

#print axioms crosses
#print axioms quiet_iff
#print axioms silent_iff

end LocalTiming
