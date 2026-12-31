import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Both waits on one first-singleton class

All weights include the first event. Short and long local writer, silent-site
and double masses are (w,v,d) and (W,V,D). A second outcome has bits in
writer, silent-site order. The writer can gain, the silent site can lose.
-/

namespace TwoWaits

set_option autoImplicit false

/-- Four nonnegative cells at one wait, of total mass m. -/
def Row (m w v d : ℝ) : Prop :=
  0 ≤ d ∧ d ≤ w ∧ d ≤ v ∧ w + v - m ≤ d

/-- Short rows and long columns are ordered 00,10,01,11.
Write n = m-w-v+d, N = m-W-V+D. The allowed matrix is

    p     n-p    0     0
    0     w-d    0     0
    N-p   z      V-D   D-q
    0     d-q    0     q

These are its nine nonnegativity checks and the two outstanding sums.
The simultaneous change z goes from a switch to a repeat. -/
def Joint (m w v d W V D z : ℝ) : Prop :=
  ∃ p q : ℝ, 0 ≤ p ∧ p ≤ m - w - v + d ∧ p ≤ m - W - V + D ∧
    0 ≤ q ∧ q ≤ d ∧ q ≤ D ∧ 0 ≤ w - d ∧ 0 ≤ V - D ∧ 0 ≤ z ∧
    W - D = (m - w - v + d - p) + (w - d) + z + (d - q) ∧
    v - d = (m - W - V + D - p) + z + (V - D) + (D - q)

variable {m w v d W V D z : ℝ}

/-- Sharp simultaneous-change range, including empty rows. -/
theorem sharp :
    Joint m w v d W V D z ↔ Row m w v d ∧ Row m W V D ∧
      max 0 (v - d + (W - D) - m) ≤ z ∧ z ≤ W - w ∧ z ≤ v - V ∧
      z ≤ W - D - (w - d) ∧ z ≤ v - d - (V - D) := by
  constructor
  · rintro ⟨p, q, hp, ps, pl, hq, qs, ql, hr, hc, hz, er, ec⟩
    refine ⟨⟨hq.trans qs, sub_nonneg.mp hr, ?_, ?_⟩,
      ⟨hq.trans ql, ?_, sub_nonneg.mp hc, ?_⟩, max_le hz ?_, ?_, ?_, ?_, ?_⟩
    all_goals linarith
  rintro ⟨⟨hd, hr, _, hn⟩, ⟨hD, _, hC, hN⟩, h, hw, hv, hb, ha⟩
  obtain ⟨hz, hk⟩ := max_le_iff.mp h
  let k := m - (v - d) - (W - D) + z
  have ek : k = m - (v - d) - (W - D) + z := rfl
  have k0 : 0 ≤ k := by linarith only [ek, hk]
  let p := max 0 (max (k - d) (k - D))
  have pk : p ≤ k := max_le k0 (max_le (sub_le_self _ hd) (sub_le_self _ hD))
  have pd : k - d ≤ p := le_trans (le_max_left _ _) (le_max_right _ _)
  have pD : k - D ≤ p := le_trans (le_max_right _ _) (le_max_right _ _)
  have ps : p ≤ m - w - v + d :=
    max_le (by linarith only [hn])
      (max_le (by linarith only [ek, hb]) (by linarith only [ek, hw]))
  have pl : p ≤ m - W - V + D :=
    max_le (by linarith only [hN])
      (max_le (by linarith only [ek, hv]) (by linarith only [ek, ha]))
  exact ⟨p, k - p, le_max_left _ _, ps, pl, sub_nonneg.mpr pk,
    by linarith only [pd], by linarith only [pD], sub_nonneg.mpr hr,
    sub_nonneg.mpr hC, hz, by linarith only [ek], by linarith only [ek]⟩

/-- Eliminate the latent pairing. Both doubles are tested together. -/
theorem ordered :
    (∃ z, Joint m w v d W V D z) ↔
      Row m w v d ∧ Row m W V D ∧ w ≤ W ∧ V ≤ v ∧
      V - v ≤ D - d ∧ D - d ≤ W - w := by
  constructor
  · rintro ⟨z, h⟩
    obtain ⟨hs, hl, hz, hw, hv, hr, hc⟩ := sharp.mp h
    have h0 : 0 ≤ z := (max_le_iff.mp hz).1
    exact ⟨hs, hl, by linarith only [h0, hw], by linarith only [h0, hv],
      by linarith only [h0, hc], by linarith only [h0, hr]⟩
  rintro ⟨hs, hl, hw, hv, hV, hW⟩
  refine ⟨max 0 (v - d + (W - D) - m), sharp.mpr ⟨hs, hl, le_refl _, ?_, ?_, ?_, ?_⟩⟩
  all_goals
    obtain ⟨hd, _, _, hn⟩ := hs
    obtain ⟨hD, _, _, hN⟩ := hl
    apply max_le <;> linarith

end TwoWaits

#print axioms TwoWaits.sharp
#print axioms TwoWaits.ordered
