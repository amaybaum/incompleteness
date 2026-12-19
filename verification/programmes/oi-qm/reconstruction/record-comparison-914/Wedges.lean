import Discrepancy

/-!
# Computing sector masses from hemisphere calibration

The positive transverse half uses x > 0. The negative half gets x = 0.
The oblique boundary belongs to neither open wedge. The identities below
are weighted pointwise identities, so no division by a density is used.
-/
namespace Records
open Std Lean.Grind Classical Setting
noncomputable section

variable {X K : Type} [CommRing K]

def along (K : Type) [CommRing K] (side : Bool) : Vec K := if side then east else west
def cut (a b : K) (side : Bool) := tilted a (if side then b else -b)

theorem along_unit (side : Bool) : UnitVec (along K side) := by
  cases side
  · exact west_unit
  · exact east_unit

theorem cut_unit {a b : K} (h : a*a+b*b=1) (side : Bool) : UnitVec (cut a b side) := by
  cases side
  · exact tilt_unit (c := a) (d := -b) (by grind)
  · exact tilt_unit h

theorem cut_south (a b : K) (side : Bool) : dot south (cut a b side) = a := by
  cases side <;> simp only [cut, dot, tilted, south] <;> grind

theorem cut_along (a b : K) (side : Bool) :
    dot (along K side) (cut a b side) = -b := by
  cases side <;> simp only [cut, along, dot, tilted, east, west, Bool.false_eq_true,
    ↓reduceIte] <;> grind

theorem cut_dot (a b : K) (side : Bool) (v : Vec K) :
    dot (cut a b side) v = a*(-v.z) - b*dot (along K side) v := by
  cases side <;> simp only [cut, along, dot, tilted, east, west, Bool.false_eq_true,
    ↓reduceIte] <;> grind

namespace Source
theorem east_dot (v : Vec K) : dot east v = v.x := by
  simp only [dot, east]
  grind

theorem west_dot (v : Vec K) : dot west v = -v.x := by
  simp only [dot, west]
  grind

theorem south_dot (v : Vec K) : dot south v = -v.z := by
  simp only [dot, south]
  grind

variable [LE K] [LT K] (S : Source X K)

def slice (a b : K) (side : Bool) (i : X) := S.read east side i * S.H (cut a b side) i
def wedge (a b : K) (i : X) := S.slice a b true i + S.slice a b false i

theorem slice_ok (a b : K) (side : Bool) : S.m.ok (S.slice a b side) :=
  S.m.mul (S.read_ok east side) (S.hok _)

theorem wedge_ok (a b : K) : S.m.ok (S.wedge a b) :=
  S.m.add (S.slice_ok a b true) (S.slice_ok a b false)

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem slice_formula (a b : K) (side : Bool) (i : X) :
    S.slice a b side i =
    S.read east side i * hit (a*(-(S.dir i).z) - b*magnitude (S.dir i).x) := by
  unfold slice H
  rw [cut_dot]
  cases side <;> simp only [read, H, along, east_dot, west_dot, Bool.false_eq_true,
    ↓reduceIte] <;> grind [hit,magnitude]

theorem wedge_formula (a b : K) (i : X) :
    S.wedge a b i = hit (a*(-(S.dir i).z) - b*magnitude (S.dir i).x) := by
  unfold wedge
  rw [S.slice_formula,S.slice_formula,← Semiring.right_distrib,S.read_sum,Semiring.one_mul]

theorem wedge_binary (a b : K) (i : X) : S.wedge a b i = 0 ∨ S.wedge a b i = 1 := by
  rw [S.wedge_formula]
  exact hit_binary _

/-- On the southern support the opposite transverse half lies wholly
in this oblique hemisphere. -/
theorem south_reduction {a b : K} (ha : 0 < a) (hb : 0 ≤ b) (side : Bool) (i : X) :
    S.r south i * S.slice a b side i =
      S.r south i * (S.H (cut a b side) i - S.read east (!side) i) := by
  by_cases hz : 0 < -(S.dir i).z
  · have h₁ : 0 < a * (-(S.dir i).z) := by
      have := OrderedRing.mul_lt_mul_of_pos_left hz ha
      grind
    have agree : S.slice a b side i = S.H (cut a b side) i - S.read east (!side) i := by
      unfold slice H
      rw [cut_dot]
      by_cases hx : 0 < (S.dir i).x
      · have := nonnegMul hb (Preorder.le_of_lt hx)
        cases side <;> simp only [read, H, along, east_dot, west_dot, Bool.not_true,
          Bool.not_false, Bool.false_eq_true, ↓reduceIte] <;> grind [hit]
      · have := nonnegMul hb (show 0 ≤ -(S.dir i).x by grind)
        cases side <;> simp only [read, H, along, east_dot, west_dot, Bool.not_true,
          Bool.not_false, Bool.false_eq_true, ↓reduceIte] <;> grind [hit]
    rw [agree]
  · have zero : S.r south i = 0 := by
      unfold r
      rw [south_dot]
      grind [positive]
    rw [zero, Semiring.zero_mul, Semiring.zero_mul]

theorem along_reduction (a b : K) (side : Bool) (i : X) :
    S.r (along K side) i * S.slice a b side i =
      S.r (along K side) i * S.H (cut a b side) i ∧
    S.r (along K side) i * S.slice a b (!side) i = 0 := by
  unfold slice r
  cases side <;> simp only [read, H, along, east_dot, west_dot, Bool.not_true,
    Bool.not_false, Bool.false_eq_true, ↓reduceIte] <;> grind [positive,hit]

theorem south_slice (cal : S.Calibrated) {a b : K}
    (ha : 0 < a) (hb : 0 ≤ b) (h : a*a+b*b=1) (side : Bool) :
    2*S.prob south (S.slice a b side) = a := by
  have eq : S.prob south (S.slice a b side) =
      S.prob south (fun i => S.H (cut a b side) i - S.read east (!side) i) := by
    unfold prob
    rw [funext (S.south_reduction ha hb side)]
  rw [eq,S.prob_sub _ (S.hok _) (S.read_ok _ _)]
  have h₁ := cal south _ south_unit (cut_unit h side)
  rw [cut_south] at h₁
  have h₂ := S.read_value cal south_unit east_unit (!side)
  have z : dot (south (K := K)) east = 0 := by simp only [dot, east, south]; grind
  rw [z] at h₂
  grind

theorem south_wedge (cal : S.Calibrated) {a b : K}
    (ha : 0 < a) (hb : 0 ≤ b) (h : a*a+b*b=1) :
    S.prob south (S.wedge a b) = a := by
  unfold wedge
  rw [S.prob_add _ (S.slice_ok _ _ _) (S.slice_ok _ _ _)]
  have := S.south_slice cal ha hb h true
  have := S.south_slice cal ha hb h false
  grind

theorem along_slice (cal : S.Calibrated) {a b : K} (h : a*a+b*b=1) (side : Bool) :
    2*S.prob (along K side) (S.slice a b side) = 1-b ∧
      S.prob (along K side) (S.slice a b (!side)) = 0 := by
  have h₁ := cal _ _ (along_unit side) (cut_unit h side)
  rw [cut_along] at h₁
  unfold prob at *
  rw [funext (fun i => (S.along_reduction a b side i).1),
    funext (fun i => (S.along_reduction a b side i).2),S.m.zero]
  grind

theorem along_wedge (cal : S.Calibrated) {a b : K} (h : a*a+b*b=1) (side : Bool) :
    2*S.prob (along K side) (S.wedge a b) = 1-b := by
  unfold wedge
  rw [S.prob_add _ (S.slice_ok _ _ _) (S.slice_ok _ _ _)]
  obtain ⟨h₁,h₂⟩ := S.along_slice cal h side
  cases side <;> simp only [Bool.not_true,Bool.not_false] at h₂ <;> grind

end Source
end
end Records

#print axioms Records.Source.wedge_formula
#print axioms Records.Source.south_reduction
#print axioms Records.Source.along_reduction
#print axioms Records.Source.south_slice
#print axioms Records.Source.south_wedge
#print axioms Records.Source.along_wedge
