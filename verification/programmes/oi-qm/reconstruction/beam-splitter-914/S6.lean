import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Common gap refinement for the middle and second-slot double

Use L3 and L6 on one direct table. In a given orientation c counts
middle responses in direct doubles. In a direct singleton k counts
opposite gaps in (L,2L]. Excluding a gap at most m against one above
2L requires all remaining middle responses to fit into k.
-/

noncomputable section

namespace GapRefinement

set_option autoImplicit false

structure Port where
  low : ℝ
  high : ℝ
  middle : ℝ
  cap : ℝ

def Port.fits (a : Port) (c k : ℝ) : Prop :=
  a.low ≤ c ∧ c ≤ a.high ∧ 0 ≤ k ∧ k ≤ a.cap ∧ a.middle - c ≤ k

/-- D = direct double plus middle double. K = total cross-slot mass. -/
def joint (a b : Port) (D K : ℝ) : Prop :=
  ∃ c e k j : ℝ, a.fits c k ∧ b.fits e j ∧ c + e ≤ D ∧ k + j = K

def need (a b : Port) (D : ℝ) :=
  max 0 (max (a.middle - a.high) (a.middle + b.low - D))

/-- Sharp residual test after the two core projections. -/
theorem restricted (a b : Port) (D K : ℝ)
    (ha : a.low ≤ a.high) (hb : b.low ≤ b.high)
    (hd : a.low + b.low ≤ D) (hk : K ≤ a.cap + b.cap) :
    joint a b D K ↔
      need a b D ≤ a.cap ∧ need b a D ≤ b.cap ∧
      max (need a b D + need b a D) (a.middle + b.middle - D) ≤ K := by
  constructor
  · rintro ⟨c, e, k, j, ⟨ac, ca, k0, kc, ck⟩, ⟨be, eb, j0, jc, ej⟩, ce, rfl⟩
    have ak : need a b D ≤ k :=
      max_le k0 (max_le (by linarith only [ca, ck]) (by linarith only [ck, be, ce]))
    have bj : need b a D ≤ j :=
      max_le j0 (max_le (by linarith only [eb, ej]) (by linarith only [ej, ac, ce]))
    exact ⟨ak.trans kc, bj.trans jc,
      max_le (add_le_add ak bj) (by linarith only [ce, ck, ej])⟩
  rintro ⟨aa, bb, sum⟩
  obtain ⟨ab, total⟩ := max_le_iff.mp sum
  let k := max (need a b D) (K - b.cap)
  let j := K - k
  have ak : need a b D ≤ k := le_max_left _ _
  have kc : k ≤ a.cap := max_le aa (by linarith only [hk])
  have bj : need b a D ≤ j := by
    have h : k ≤ K - need b a D :=
      max_le (by linarith only [ab]) (by linarith only [bb])
    change need b a D ≤ K - k
    linarith only [h]
  have jc : j ≤ b.cap := by
    have h : K - b.cap ≤ k := le_max_right _ _
    change K - k ≤ b.cap
    linarith only [h]
  have kj : k + j = K := by
    change k + (K - k) = K
    linarith
  simp only [need, max_le_iff] at ak bj
  obtain ⟨k0, ka, kd⟩ := ak
  obtain ⟨j0, jb, jd⟩ := bj
  let c := max a.low (a.middle - k)
  let e := max b.low (b.middle - j)
  have ca : c ≤ a.high := max_le ha (by linarith only [ka])
  have eb : e ≤ b.high := max_le hb (by linarith only [jb])
  have ck : a.middle - c ≤ k := by
    linarith only [show a.middle - k ≤ c from le_max_right _ _]
  have ej : b.middle - e ≤ j := by
    linarith only [show b.middle - j ≤ e from le_max_right _ _]
  have lo : c ≤ D - b.low :=
    max_le (by linarith only [hd]) (by linarith only [kd])
  have hi : c ≤ D - (b.middle - j) :=
    max_le (by linarith only [jd]) (by linarith only [total, kj])
  have bound : e ≤ D - c :=
    max_le (by linarith only [lo]) (by linarith only [hi])
  exact ⟨c, e, k, j, ⟨le_max_left _ _, ca, k0, kc, ck⟩,
    ⟨le_max_left _ _, eb, j0, jc, ej⟩, by linarith only [bound], kj⟩

#print axioms restricted

end GapRefinement

end
