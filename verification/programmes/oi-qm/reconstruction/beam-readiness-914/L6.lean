import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring

/-!
# One four-route law for a finite list of calibrated bounds

At a fixed joint calibration, use the four-route parametrization of
#1942 L4 with total mass one. The first and second port-0 probabilities
are p and q. Every cut uses the same x, the address (0,0) probability.
-/

noncomputable section
namespace RouteBounds

set_option autoImplicit false

/-- Signed lower test. For an upper test negate all six entries. -/
structure Cut where
  outside : ℝ
  a : ℝ
  b : ℝ
  c : ℝ
  d : ℝ
  target : ℝ

def reading (r : Cut) (p q x : ℝ) :=
  r.outside + r.a * x + r.b * (p - x) + r.c * (q - x) + r.d * (1 - p - q + x)

def slope (r : Cut) := r.a - r.b - r.c + r.d

def gap (r : Cut) (p q : ℝ) := r.target - reading r p q 0

/-- The empty list imposes exactly nonnegativity of the four address weights. -/
def Fits (p q x : ℝ) : List Cut → Prop
  | [] => max 0 (p + q - 1) ≤ x ∧ x ≤ min p q
  | r :: rs => r.target ≤ reading r p q x ∧ Fits p q x rs

def FlatOK (p q : ℝ) : List Cut → Prop
  | [] => True
  | r :: rs => (slope r = 0 → gap r p q ≤ 0) ∧ FlatOK p q rs

def lower (p q : ℝ) : List Cut → ℝ
  | [] => max 0 (p + q - 1)
  | r :: rs => if 0 < slope r then max (gap r p q / slope r) (lower p q rs)
               else lower p q rs

def upper (p q : ℝ) : List Cut → ℝ
  | [] => min p q
  | r :: rs => if slope r < 0 then min (gap r p q / slope r) (upper p q rs)
               else upper p q rs

/-- Preserve every witness for further checks on support or shared histories. -/
theorem interval (p q x : ℝ) (rs : List Cut) :
    Fits p q x rs ↔ FlatOK p q rs ∧ lower p q rs ≤ x ∧ x ≤ upper p q rs := by
  induction rs with
  | nil => simp [Fits, FlatOK, lower, upper]
  | cons r rs ih =>
    have line : reading r p q x = x * slope r + reading r p q 0 := by
      unfold reading slope
      ring
    have cut : r.target ≤ reading r p q x ↔ gap r p q ≤ x * slope r := by
      rw [line, gap, sub_le_iff_le_add]
    rw [Fits, cut, ih, FlatOK, lower, upper]
    rcases lt_trichotomy 0 (slope r) with h | h | h
    · rw [if_pos h, if_neg (not_lt.mpr h.le), max_le_iff, div_le_iff₀ h]
      exact ⟨fun ⟨a, v, l, u⟩ => ⟨⟨fun e => (h.ne e.symm).elim, v⟩, ⟨a, l⟩, u⟩,
        fun ⟨⟨_, v⟩, ⟨a, l⟩, u⟩ => ⟨a, v, l, u⟩⟩
    · rw [if_neg (not_lt.mpr h.symm.le), if_neg (not_lt.mpr h.le), ← h, mul_zero]
      exact ⟨fun ⟨a, v, l, u⟩ => ⟨⟨fun _ => a, v⟩, l, u⟩,
        fun ⟨⟨z, v⟩, l, u⟩ => ⟨z rfl, v, l, u⟩⟩
    · rw [if_neg (not_lt.mpr h.le), if_pos h, le_min_iff, le_div_iff_of_neg h]
      exact ⟨fun ⟨a, v, l, u⟩ => ⟨⟨fun e => (h.ne e).elim, v⟩, l, a, u⟩,
        fun ⟨⟨_, v⟩, l, a, u⟩ => ⟨a, v, l, u⟩⟩

/-- For the finite closed cuts alone, the lower endpoint attains feasibility. -/
theorem common (p q : ℝ) (rs : List Cut) :
    (∃ x, Fits p q x rs) ↔ FlatOK p q rs ∧ lower p q rs ≤ upper p q rs := by
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨v, l, u⟩ := (interval p q x rs).mp hx
    exact ⟨v, l.trans u⟩
  · rintro ⟨v, h⟩
    exact ⟨lower p q rs, (interval p q _ rs).mpr ⟨v, le_rfl, h⟩⟩

#print axioms interval
#print axioms common

end RouteBounds
end
