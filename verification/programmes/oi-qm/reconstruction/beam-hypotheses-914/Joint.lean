import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Matched comparison of readiness with suppression

Use one population at one setting, in order blank, only 0, only 1, double.
The only permitted changes are from a double to one of its two singletons.
The converse below constructs masses. Physical availability, causal service,
weighted starts and implementation across settings remain separate obligations.
-/

namespace PairedResponse

set_option autoImplicit false

def excess (m x y d : ℝ) := x * y - m * d

/-- Undo u suppressions ending at 0 and v ending at 1. -/
def Fits (m x y d cap : ℝ) : Prop :=
  ∃ u v : ℝ, 0 ≤ u ∧ u ≤ x ∧ 0 ≤ v ∧ v ≤ y ∧ u + v ≤ cap ∧
    excess m (x-u) (y-v) (d+u+v) = 0

variable {m x y d u v cap : ℝ}

/-- The earlier table may be dependent. No unit-mass normalization is needed. -/
theorem change (hm : 0 ≤ m) (hu : 0 ≤ u) (hx : u ≤ x) (hv : 0 ≤ v) (hy : v ≤ y) :
    0 ≤ excess m x y d - excess m (x-u) (y-v) (d+u+v) ∧
    excess m x y d - excess m (x-u) (y-v) (d+u+v) ≤
      (m + max x y) * (u+v) := by
  have h : excess m x y d - excess m (x-u) (y-v) (d+u+v) =
      m * (u+v) + u * (y-v) + x * v := by unfold excess; ring
  rw [h]
  constructor
  · exact add_nonneg (add_nonneg (mul_nonneg hm (add_nonneg hu hv))
      (mul_nonneg hu (sub_nonneg.mpr hy))) (mul_nonneg (hu.trans hx) hv)
  · have h₁ := mul_le_mul_of_nonneg_left (le_max_right x y) hu
    have h₂ := mul_le_mul_of_nonneg_right (le_max_left x y) hv
    linarith [mul_nonneg hu hv]

/-- Exact budget for a product table at the earlier cut, at the level of real masses. -/
theorem fits_iff (hm : 0 ≤ m) (hx : 0 ≤ x) (hy : 0 ≤ y) (hd : 0 ≤ d)
    (hc : 0 ≤ cap) :
    Fits m x y d cap ↔ 0 ≤ excess m x y d ∧
      excess m x y d ≤ (m + max x y) * cap := by
  constructor
  · rintro ⟨u,v,hu,hux,hv,hvy,hs,he⟩
    have h := change (d := d) hm hu hux hv hvy
    rw [he, sub_zero] at h
    exact ⟨h.1, h.2.trans (mul_le_mul_of_nonneg_left hs
      (add_nonneg hm (hx.trans (le_max_left x y))))⟩
  · rintro ⟨h, he⟩
    rcases h.eq_or_lt with hz | hp
    · refine ⟨0,0,le_rfl,hx,le_rfl,hy,by simpa using hc,?_⟩
      simpa using hz.symm
    have hprod : 0 < x * y := by unfold excess at hp; linarith [mul_nonneg hm hd]
    rcases le_total x y with hxy | hyx
    · rw [max_eq_right hxy] at he
      have hmy : 0 < m+y := by
        have yp : 0 < y := lt_of_not_ge fun e => (not_le_of_gt hprod)
          (mul_nonpos_of_nonneg_of_nonpos hx e)
        exact add_pos_of_nonneg_of_pos hm yp
      let a := excess m x y d / (m+y)
      have ha : a*(m+y) = excess m x y d := div_mul_cancel₀ _ hmy.ne'
      have hax : a ≤ x := by
        apply (mul_le_mul_iff_left₀ hmy).mp
        rw [ha]
        unfold excess
        linarith [mul_nonneg hm hx, mul_nonneg hm hd]
      refine ⟨a,0, (div_pos hp hmy).le, hax, le_rfl, hy,?_,?_⟩
      · rw [add_zero]
        apply (mul_le_mul_iff_left₀ hmy).mp
        rw [ha, mul_comm cap]
        exact he
      · unfold excess at ha ⊢
        linarith
    · rw [max_eq_left hyx] at he
      have hmx : 0 < m+x := by
        have xp : 0 < x := lt_of_not_ge fun e => (not_le_of_gt hprod)
          (mul_nonpos_of_nonpos_of_nonneg e hy)
        exact add_pos_of_nonneg_of_pos hm xp
      let a := excess m x y d / (m+x)
      have ha : a*(m+x) = excess m x y d := div_mul_cancel₀ _ hmx.ne'
      have hay : a ≤ y := by
        apply (mul_le_mul_iff_left₀ hmx).mp
        rw [ha]
        unfold excess
        linarith [mul_nonneg hm hy, mul_nonneg hm hd]
      refine ⟨0,a,le_rfl,hx,(div_pos hp hmx).le,hay,?_,?_⟩
      · rw [zero_add]
        apply (mul_le_mul_iff_left₀ hmx).mp
        rw [ha, mul_comm cap]
        exact he
      · unfold excess at ha ⊢
        linarith

#print axioms change
#print axioms fits_iff

end PairedResponse
