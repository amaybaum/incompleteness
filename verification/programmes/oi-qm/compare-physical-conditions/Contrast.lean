import Std

/- Two contrasts against a common reference. All arithmetic is over
   an ordered commutative ring. The affine extension to sharp inputs is
   explained in the assessment. -/
namespace Contrast
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

omit [LT R] [LE R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem equal_predictions {A B p q r u v w : R}
    (h0 : u=A*p+B*(1-p)) (h1 : v=A*q+B*(1-q))
    (h2 : w=A*r+B*(1-r)) :
    (q-p)*(w-u)-(r-p)*(v-u)=0 := by grind

theorem bounded {d e t : R} (hd : -1 ≤ d ∧ d ≤ 1) (he : -t ≤ e ∧ e ≤ t) :
    -(t:R) ≤ d*e ∧ d*e ≤ t := by
  rcases Std.le_total (a := 0) (b := d) with h|h
  · have h₁ := OrderedRing.mul_le_mul_of_nonneg_left he.1 h
    have h₂ := OrderedRing.mul_le_mul_of_nonneg_left he.2 h
    have h₃ := OrderedRing.mul_le_mul_of_nonneg_right hd.2 (show 0 ≤ t by grind)
    grind
  · have h₁ := OrderedRing.mul_le_mul_of_nonneg_left he.1 (show 0 ≤ -d by grind)
    have h₂ := OrderedRing.mul_le_mul_of_nonneg_left he.2 (show 0 ≤ -d by grind)
    have h₃ := OrderedRing.mul_le_mul_of_nonneg_right
      (show -d ≤ 1 by grind) (show 0 ≤ t by grind)
    grind

theorem det_interval {a b c d A B C D δ : R}
    (na : -1 ≤ a ∧ a ≤ 1) (nb : -1 ≤ b ∧ b ≤ 1)
    (nc : -1 ≤ C ∧ C ≤ 1) (nd : -1 ≤ D ∧ D ≤ 1)
    (ea : -δ ≤ A-a ∧ A-a ≤ δ) (eb : -δ ≤ B-b ∧ B-b ≤ δ)
    (ec : -δ ≤ C-c ∧ C-c ≤ δ) (ed : -δ ≤ D-d ∧ D-d ≤ δ)
    (hz : a*d-b*c=0) :
    -(4*δ) ≤ A*D-B*C ∧ A*D-B*C ≤ 4*δ := by
  have h₁ := bounded na ed
  have h₂ := bounded nb ec
  have h₃ := bounded nc eb
  have h₄ := bounded nd ea
  grind
end Contrast
#print axioms Contrast.equal_predictions
#print axioms Contrast.det_interval
