import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Two balanced slots with no rearming

The fixed direct table is (h,r,s,d) in order 00,10,01,11.
The three gap bins are A (first edge), B (second edge), C (no edge).
The bright marginals minus direct singles are p,q. The withheld mass is
x = BB. The bright sequence measures d + z. The direct cell AA = d
is fixed and checked separately. All remaining cells are explicit.
-/

namespace TwoSlots

set_option autoImplicit false

/-- u = BA and v = AB. The last cell CC uses the bright pair equation. -/
def Feasible (h r s p q x z : ℝ) : Prop :=
  ∃ u v : ℝ, 0 ≤ u ∧ 0 ≤ v ∧ 0 ≤ s - u ∧ 0 ≤ r - v ∧
    0 ≤ x ∧ 0 ≤ p - x - u ∧ 0 ≤ q - x - v ∧ 0 ≤ h - p - q + z ∧
    z = x + u + v

variable {h r s p q x z : ℝ}

/-- Exact joint test for the withheld rate and a synchronized bright pair. -/
theorem synchronized (hr : 0 ≤ r) (hs : 0 ≤ s) :
    Feasible h r s p q x z ↔
      p + q - h ≤ z ∧ z ≤ min (p + r) (q + s) ∧
      max 0 (z - r - s) ≤ x ∧ x ≤ min (min p q) (min z (p + q - z)) := by
  simp only [Feasible, max_le_iff, le_min_iff]
  constructor
  · rintro ⟨u, v, hu, hv, su, rv, hx, pu, qv, cc, eq⟩
    exact ⟨by linarith only [cc],
      ⟨by linarith only [eq, pu, rv], by linarith only [eq, qv, su]⟩,
      ⟨hx, by linarith only [eq, su, rv]⟩,
      ⟨by linarith only [pu, hu], by linarith only [qv, hv]⟩,
      by linarith only [eq, hu, hv], by linarith only [eq, pu, qv]⟩
  rintro ⟨cc, ⟨pr, qs⟩, ⟨hx, rs⟩, ⟨xp, xq⟩, xz, pq⟩
  let u := max 0 (max (z - x - r) (z - q))
  have a : 0 ≤ u := le_max_left _ _
  have b : z - x - r ≤ u := le_trans (le_max_left _ _) (le_max_right _ _)
  have c : z - q ≤ u := le_trans (le_max_right _ _) (le_max_right _ _)
  have e : u ≤ s :=
    max_le hs (max_le (by linarith only [rs]) (by linarith only [qs]))
  have f : u ≤ z - x :=
    max_le (by linarith only [xz]) (max_le (sub_le_self _ hr) (by linarith only [xq]))
  have g : u ≤ p - x :=
    max_le (by linarith only [xp])
      (max_le (by linarith only [pr]) (by linarith only [pq]))
  exact ⟨u, z - x - u, a, sub_nonneg.mpr f, sub_nonneg.mpr e,
    by linarith only [b], hx, sub_nonneg.mpr g, by linarith only [c],
    by linarith only [cc], by linarith⟩

/-- Sharp projection when the bright slots supply only separate marginals. -/
theorem separate (hr : 0 ≤ r) (hs : 0 ≤ s) :
    (∃ z, Feasible h r s p q x z) ↔
      p ≤ h + s ∧ q ≤ h + r ∧ max 0 (p + q - h - r - s) ≤ x ∧
      x ≤ min h (min p q) := by
  simp only [synchronized hr hs, max_le_iff, le_min_iff]
  constructor
  · rintro ⟨z, cc, ⟨pr, qs⟩, ⟨hx, rs⟩, ⟨xp, xq⟩, _, pq⟩
    exact ⟨by linarith only [cc, qs], by linarith only [cc, pr],
      ⟨hx, by linarith only [cc, rs]⟩, by linarith only [cc, pq], xp, xq⟩
  rintro ⟨ps, qr, ⟨hx, rs⟩, xh, xp, xq⟩
  let z := max x (p + q - h)
  have pr : z ≤ p + r := max_le (by linarith only [xp, hr]) (by linarith only [qr])
  have qs : z ≤ q + s := max_le (by linarith only [xq, hs]) (by linarith only [ps])
  have a : z ≤ x + r + s := max_le (by linarith only [hr, hs]) (by linarith only [rs])
  have b : z ≤ p + q - x := max_le (by linarith only [xp, xq]) (by linarith only [xh])
  exact ⟨z, le_max_right _ _, ⟨pr, qs⟩, ⟨hx, by linarith only [a]⟩, ⟨xp, xq⟩,
    le_max_left _ _, by linarith only [b]⟩

#print axioms synchronized
#print axioms separate

end TwoSlots
