import Std
/- Scale the observed 2x2 block by 4, with ideal diagonal 2,1.
   For per-entry error d = 4δ, the margin is 2 - 3d. -/
namespace Margin
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

theorem lower {a b c e d : R} (hd : 0 ≤ d) (small : d ≤ 1)
    (ha : 2-d ≤ a) (he : 1-d ≤ e)
    (hb : -d ≤ b ∧ b ≤ d) (hc : -d ≤ c ∧ c ≤ d) :
    2-3*d ≤ a*e-b*c := by
  have h₁ := OrderedRing.mul_le_mul_of_nonneg_right ha (show 0 ≤ e by grind)
  have h₂ := OrderedRing.mul_le_mul_of_nonneg_left he (show 0 ≤ 2-d by grind)
  have h₃ : b*c ≤ d*d := by
    rcases Std.le_total (a := 0) (b := b) with h|h
    · have r := OrderedRing.mul_le_mul_of_nonneg_left hc.2 h
      have s := OrderedRing.mul_le_mul_of_nonneg_right hb.2 hd
      grind
    · have r := OrderedRing.mul_le_mul_of_nonneg_left (show -c ≤ d by grind)
        (show 0 ≤ -b by grind)
      have s := OrderedRing.mul_le_mul_of_nonneg_right (show -b ≤ d by grind) hd
      grind
  grind

theorem nonsingular {a b c e d : R} (hd : 0 ≤ d) (small : 3*d < 2)
    (ha : 2-d ≤ a) (he : 1-d ≤ e)
    (hb : -d ≤ b ∧ b ≤ d) (hc : -d ≤ c ∧ c ≤ d) :
    a*e-b*c ≠ 0 := by
  have := lower hd (show d ≤ 1 by grind) ha he hb hc
  grind
end Margin
#print axioms Margin.lower
#print axioms Margin.nonsingular
