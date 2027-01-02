import Std
namespace Slanted
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

/-- Quantities scaled by 64/h. For the Y probe take s=9b+c, u,v
the two real coherence components, each multiplied by six. -/
theorem other {s u v : R} (cal : u*u+v*v ≤ s*s)
    (pos : 0 ≤ s) (hi : s ≤ 1161) (vv : 1146 ≤ v) :
    974 ≤ s-u := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ v-1146 by grind) (show 0 ≤ v+1146 by grind)
  have h2 : 1146 ≤ s := by
    have h3 : 0 ≤ u*u := by
      rcases Std.le_total (a:=0) (b:=u) with h|h
      · exact OrderedRing.mul_nonneg h h
      · have := OrderedRing.mul_nonneg (show 0 ≤ -u by grind) (show 0 ≤ -u by grind)
        grind
    apply Classical.byContradiction
    intro h
    have := OrderedRing.mul_pos (show 0 < 1146-s by grind) (show 0 < 1146+s by grind)
    grind
  apply Classical.byContradiction
  intro h
  have h3 := OrderedRing.mul_pos (show 0 < u-(s-974) by grind) (show 0 < u+(s-974) by grind)
  grind

/-- The unscored fifth probe is (241,-22,22)/243 on the unit sphere.
Only the competing channel must produce an allowed output there. -/
theorem conflict (o x y z w : R) (oMax : o ≤ 1551) (xMax : x ≤ 15)
    (yMin : 974 ≤ y) (zMax : z ≤ 650) (pos : 0 ≤ w)
    (aff : 243*w = 2*o+241*x-22*y+22*z) : False := by
  grind

theorem obstruction (o x z w b c u v : R)
    (s : 9*b+c ≤ 1161) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (cal : u*u+v*v ≤ 36*b*c) (y : 1146 ≤ v)
    (oMax : o ≤ 1551) (xMax : x ≤ 15) (zMax : z ≤ 650) (pos : 0 ≤ w)
    (aff : 243*w = 2*o+241*x-22*(9*b+c-u)+22*z) : False := by
  have h : 0 ≤ (9*b-c)*(9*b-c) := by
    rcases Std.le_total (a:=0) (b:=9*b-c) with e|e
    · exact OrderedRing.mul_nonneg e e
    · have := OrderedRing.mul_nonneg (show 0 ≤ c-9*b by grind) (show 0 ≤ c-9*b by grind)
      grind
  exact conflict o x (9*b+c-u) z w oMax xMax
    (other (by grind) (by grind) s y) zMax pos aff
end Slanted
#print axioms Slanted.obstruction
