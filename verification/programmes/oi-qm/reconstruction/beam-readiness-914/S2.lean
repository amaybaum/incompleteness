import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# One missed trim between the first two bookings

In units of L/8 the two equal capacitors conserve total gap during
sharing. The difference left is z times the initial difference.
There is one z across both local contacts and both release orders.
The circuit model identifying z, the booking scores and the powered
interpretation of the thresholds are analytical.
-/

namespace MissedTrim
set_option autoImplicit false

def share (z old target kept : ℝ) : Prop :=
  ∃ rest : ℝ, kept + rest = old + target ∧
    kept - rest = z * (old - target)

/-- a, h are the active and partner gaps on order a at booking b₀.
b, j are the corresponding gaps on order b. Undo the ordinary export
to obtain the detector gaps just after the failed trim. -/
def carry (z a h b j : ℝ) : Prop :=
  share z 5 1 (a-4) ∧ share z 11 15 (h+4) ∧
  share z 3 1 (b-2) ∧ share z 13 15 (j+2)

def coarse (a h : ℝ) : Prop :=
  0 < a ∧ a ≤ 8 ∧ 8 < h ∧ h ≤ 16

def singleton (a h : ℝ) : Prop := a ≤ 4 ∧ 4 < h

variable {z a h b j : ℝ}

/-- Both necessity and existence of the local reference endpoints. -/
theorem states :
    carry z a h b j ↔
      a = 7+2*z ∧ h = 9-2*z ∧ b = 4+z ∧ j = 12-z := by
  unfold carry share
  constructor
  · rintro ⟨⟨_, e, f⟩, ⟨_, g, k⟩, ⟨_, r, s⟩, ⟨_, m, n⟩⟩
    exact ⟨by linarith only [e, f], by linarith only [g, k],
      by linarith only [r, s], by linarith only [m, n]⟩
  · rintro ⟨ha, hh, hb, hj⟩
    exact ⟨⟨3-2*z, by linarith, by linarith⟩, ⟨13+2*z, by linarith, by linarith⟩,
      ⟨2-z, by linarith, by linarith⟩, ⟨14+z, by linarith, by linarith⟩⟩

/-- The equality at z = 1/2 would double at balance. -/
theorem admission (path : carry z a h b j) (hz : 0 ≤ z) :
    coarse a h ∧ coarse b j ↔ 2*z < 1 := by
  obtain ⟨ha, hh, hb, hj⟩ := states.mp path
  unfold coarse
  constructor
  · rintro ⟨⟨_, _, hs, _⟩, _⟩
    linarith only [hs, hh]
  · intro small
    exact ⟨⟨by linarith, by linarith, by linarith, by linarith⟩,
      ⟨by linarith, by linarith, by linarith, by linarith⟩⟩

/-- A common failed trim passing both checks forces the high-gap
responses at the two waits. At full equalization the low and reflected
cuts on order b can both include the same history. -/
theorem exposures (path : carry z a h b j) (hz : 0 ≤ z)
    (ok : coarse a h ∧ coarse b j) :
    ¬singleton a h ∧ (singleton b j ↔ z = 0) ∧
    h ≤ 10 ∧ 10 < j ∧ j ≤ 12 ∧ (j = 12 ↔ z = 0) := by
  have small := (admission path hz).mp ok
  obtain ⟨ha, hh, hb, hj⟩ := states.mp path
  unfold singleton
  refine ⟨?_, ?_, by linarith, by linarith, by linarith, ?_⟩
  · rintro ⟨lo, _⟩
    linarith
  · constructor
    · rintro ⟨lo, _⟩
      linarith
    · intro eq
      exact ⟨by linarith, by linarith⟩
  · constructor <;> intro eq <;> linarith

#print axioms states
#print axioms admission
#print axioms exposures

end MissedTrim
