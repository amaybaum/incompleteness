import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# The two marked exposures

All doses use total drive one. Each firing site's original gap returns.
Only a silent site carries excess. Packet support is checked per origin.
The table theorem needs only that support and two marginal equalities.
-/

namespace MarkedPorts

set_option autoImplicit false

/-- Inclusive second crossing with gap g and first and second doses x and d. -/
def edge (g x d r : ℝ) : Prop :=
  (g ≤ x ∧ g ≤ d) ∨ (x < g ∧ g ≤ d + r * x)

theorem ready {g x d r : ℝ} (hx : 0 ≤ x) (hr : 0 ≤ r) (hg : g ≤ d) :
    edge g x d r := by
  rcases le_or_gt g x with h | h
  · exact Or.inl ⟨h, hg⟩
  · exact Or.inr ⟨h, hg.trans (le_add_of_nonneg_right (mul_nonneg hr hx))⟩

/-- The lower sector gives exactly one first B edge, no first B′,
and at least one second B edge. The sign doses are in site order. -/
theorem lower (g h z x y r : ℝ)
    (gh : g + h = 1/2) (hz : 1/2 < z) (xy : x + y = 1/2)
    (cut : g ≠ x) (hx : 0 ≤ x) (hy : 0 ≤ y) (hr : 0 ≤ r) :
    ((g ≤ x ∧ y < h) ∨ (x < g ∧ h ≤ y)) ∧ 1/2 < z ∧
      (edge g x (1/4) r ∨ edge h y (1/4) r) := by
  refine ⟨?_, hz, ?_⟩
  · rcases lt_or_gt_of_ne cut with a | a
    · exact Or.inl ⟨a.le, by linarith only [gh, xy, a]⟩
    · exact Or.inr ⟨a, by linarith only [gh, xy, a]⟩
  · rcases le_or_gt g (1/4) with a | a
    · exact Or.inl (ready hx hr a)
    · exact Or.inr (ready hy hr (by linarith only [gh, a]))

/-- Above the split only B′ fires first. It repeats and the sign
sites cannot both fire. Even total sign gap strictly above one suffices. -/
theorem upper (g h z x y r : ℝ)
    (hg : 1/2 < g) (hh : 1/2 < h) (hz : z ≤ 1/2) (xy : x + y = 1/2)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hr : r ≤ 1) :
    x < g ∧ y < h ∧ z ≤ 1/2 ∧ edge z (1/2) (1/2) r ∧
      ¬ (edge g x (1/4) r ∧ edge h y (1/4) r) := by
  have a : x < g := by linarith only [hg, xy, hy]
  have b : y < h := by linarith only [hh, xy, hx]
  refine ⟨a, b, hz, Or.inl ⟨hz, hz⟩, ?_⟩
  rintro ⟨u, v⟩
  have ug := (u.resolve_left (fun p => a.not_ge p.1)).2
  have vh := (v.resolve_left (fun p => b.not_ge p.1)).2
  linarith only [hg, hh, xy, ug, vh, mul_le_of_le_one_left hx hr,
    mul_le_of_le_one_left hy hr]

/-- Joint masses indexed by lower sector, second B count and B′ bit.
Only second word (1,true) can be shared by the two rows. -/
def support (T : Bool → ℕ → Bool → ℝ) : Prop :=
  (∀ b, T true 0 b = 0) ∧ (∀ n, T false n false = 0) ∧
  (∀ n, 2 ≤ n → T false n true = 0)

/-- Equality of the upper row total and all second-word totals suffices.
Counts beyond two have zero mass in the application. -/
theorem unique (T U : Bool → ℕ → Bool → ℝ)
    (t : support T) (u : support U)
    (first : T false 0 true + T false 1 true = U false 0 true + U false 1 true)
    (second : ∀ n b, T true n b + T false n b = U true n b + U false n b) :
    T = U := by
  have e0 : T false 0 true = U false 0 true := by
    simpa only [t.1, u.1, zero_add] using second 0 true
  have e1 : T false 1 true = U false 1 true := by linarith only [first, e0]
  have high (n : ℕ) (b : Bool) : T false n b = U false n b := by
    cases b with
    | false => rw [t.2.1, u.2.1]
    | true =>
      match n with
      | 0 => exact e0
      | 1 => exact e1
      | k + 2 => rw [t.2.2 _ (Nat.le_add_left 2 k), u.2.2 _ (Nat.le_add_left 2 k)]
  funext a n b
  cases a with
  | false => exact high n b
  | true =>
    have e := second n b
    rw [high n b] at e
    exact add_right_cancel e

/-- On the lower half, label the low gap g and the high gap h.
Exactly which retention values prevent an extra B crossing? -/
theorem cutoff (g h x y r : ℝ)
    (hg : g ≤ 1/4) (hh : 1/4 < h) (hx : 0 ≤ x) (hr : 0 ≤ r) :
    ¬ (edge g x (1/4) r ∧ edge h y (1/4) r) ↔ h ≤ y ∨ 1/4 + r*y < h := by
  constructor
  · intro e
    rcases le_or_gt h y with a | a
    · exact Or.inl a
    · exact Or.inr (lt_of_not_ge fun b => e ⟨ready hx hr hg, Or.inr ⟨a, b⟩⟩)
  · rintro a ⟨_, (⟨_, b⟩ | ⟨c, d⟩)⟩
    · exact hh.not_ge b
    · exact a.elim c.not_ge d.not_gt

/-- A single positive-stock class below 3/8 tested with equal sign
doses bounds the common fraction whenever second B doubles are absent. -/
theorem quarter_bound (g h r : ℝ)
    (hg : g ≤ 1/4) (hh : 1/4 < h) (hu : h < 3/8) (hr : 0 ≤ r)
    (none : ¬ (edge g (1/4) (1/4) r ∧ edge h (1/4) (1/4) r)) :
    r < 1/2 := by
  have e := (cutoff g h (1/4) (1/4) r hg hh (by norm_num) hr).mp none
  linarith only [e.resolve_left hh.not_ge, hu]

#print axioms ready
#print axioms lower
#print axioms upper
#print axioms unique
#print axioms cutoff
#print axioms quarter_bound

end MarkedPorts
