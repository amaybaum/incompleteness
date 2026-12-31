import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# One threshold table for the direct setting, two flanks and middle

Each port has edge masses x, y, z at increasing doses and flank double
mass f where that port receives the smallest dose. The direct double
mass is d and the middle double mass is t. Every cell may have zero mass.
-/

noncomputable section

namespace CommonScan

structure Port where
  x : ℝ
  y : ℝ
  z : ℝ
  f : ℝ

def Port.calibrated (a : Port) (d : ℝ) : Prop :=
  a.x ≤ a.y ∧ a.y ≤ a.z ∧ 0 ≤ a.f ∧ a.f ≤ d ∧
  0 ≤ a.x - a.f ∧ a.x - a.f ≤ a.z - d

def Port.lower (a : Port) (d : ℝ) := max a.f (a.y - a.z + d)

def Port.upper (a : Port) (d : ℝ) := min d (a.y - a.x + a.f)

/-- Three cells against a silent partner and two against a partner
responding at the largest dose only. Of this port's middle responses,
c are in direct doubles. Of its smallest-dose responses, u are in
middle doubles. -/
def Port.cells (a : Port) (d c t u : ℝ) : Prop :=
  0 ≤ a.x - a.f ∧
  0 ≤ a.y - c - (a.x - a.f) ∧
  0 ≤ a.z - d - (a.y - c) ∧
  0 ≤ a.f - u ∧
  0 ≤ c - t - (a.f - u)

/-- All sixteen nonnegative cell constraints. The final four cells
split the middle doubles according to the two smallest-dose bits. -/
def table (a b : Port) (d t : ℝ) : Prop :=
  0 ≤ 1 - a.z - b.z + d ∧
  ∃ c k u v w : ℝ, a.cells d c t u ∧ b.cells d k t v ∧
    0 ≤ d - c - k + t ∧
    0 ≤ w ∧ 0 ≤ u - w ∧ 0 ≤ v - w ∧ 0 ≤ t - u - v + w

theorem ordered {a : Port} {d : ℝ} (h : a.calibrated d) :
    a.lower d ≤ a.upper d := by
  obtain ⟨xy, yz, _, fd, _, cap⟩ := h
  exact max_le (le_min fd (by linarith only [xy]))
    (le_min (by linarith only [yz]) (by linarith only [cap]))

theorem project {a : Port} {d c t u : ℝ} (h : a.cells d c t u)
    (hu : 0 ≤ u) (ut : u ≤ t) (cd : c ≤ d) :
    a.calibrated d ∧ a.lower d ≤ c ∧ c ≤ a.upper d := by
  obtain ⟨x, y, z, f, g⟩ := h
  have fc : a.f ≤ c := by linarith only [ut, g]
  exact ⟨⟨by linarith only [y, fc], by linarith only [z, cd],
      by linarith only [hu, f], fc.trans cd, x, by linarith only [y, z]⟩,
    max_le fc (by linarith only [z]), le_min cd (by linarith only [y])⟩

theorem splitPort {a : Port} {d c t : ℝ} (h : a.calibrated d)
    (lo : a.lower d ≤ c) (hi : c ≤ a.upper d) (ht : 0 ≤ t) (tc : t ≤ c) :
    ∃ u, 0 ≤ u ∧ u ≤ t ∧ a.cells d c t u := by
  obtain ⟨_, _, hf, _, hx, _⟩ := h
  obtain ⟨fc, z⟩ := max_le_iff.mp lo
  obtain ⟨_, y⟩ := le_min_iff.mp hi
  refine ⟨min a.f t, le_min hf ht, min_le_right _ _, hx, by linarith only [y],
    by linarith only [z], sub_nonneg.mpr (min_le_left _ _), ?_⟩
  have m : a.f - c + t ≤ min a.f t :=
    le_min (by linarith only [tc]) (by linarith only [fc])
  linarith only [m]

/-- The direct and flank calibrations and the sharp interval for t
decide whether a single four-by-four gap table exists. -/
theorem middle (a b : Port) (d t : ℝ) :
    table a b d t ↔
      0 ≤ 1 - a.z - b.z + d ∧ a.calibrated d ∧ b.calibrated d ∧
      max 0 (a.lower d + b.lower d - d) ≤ t ∧
      t ≤ min (a.upper d) (b.upper d) := by
  constructor
  · rintro ⟨blank, c, k, u, v, w, ha, hb, large, hw, wu, wv, both⟩
    have hu : 0 ≤ u := by linarith only [hw, wu]
    have hv : 0 ≤ v := by linarith only [hw, wv]
    have ut : u ≤ t := by linarith only [wv, both]
    have vt : v ≤ t := by linarith only [wu, both]
    have tc : t ≤ c := by linarith only [ha.2.2.2.1, ha.2.2.2.2]
    have tk : t ≤ k := by linarith only [hb.2.2.2.1, hb.2.2.2.2]
    obtain ⟨ca, al, au⟩ := project ha hu ut (by linarith only [tk, large])
    obtain ⟨cb, bl, bu⟩ := project hb hv vt (by linarith only [tc, large])
    exact ⟨blank, ca, cb, max_le (hu.trans ut) (by linarith only [al, bl, large]),
      le_min (tc.trans au) (tk.trans bu)⟩
  rintro ⟨blank, ca, cb, low, high⟩
  obtain ⟨ht, hl⟩ := max_le_iff.mp low
  obtain ⟨ua, ub⟩ := le_min_iff.mp high
  let c := max (a.lower d) t
  let k := max (b.lower d) t
  have ac : c ≤ a.upper d := max_le (ordered ca) ua
  have bk : k ≤ b.upper d := max_le (ordered cb) ub
  have kd : k ≤ d := bk.trans (min_le_left _ _)
  have ad : a.lower d ≤ d := (ordered ca).trans (min_le_left _ _)
  have r : k ≤ d + t - a.lower d :=
    max_le (by linarith only [hl]) (by linarith only [ad])
  have s : c ≤ d + t - k :=
    max_le (by linarith only [r]) (by linarith only [kd])
  obtain ⟨u, hu, ut, ha⟩ := splitPort ca (le_max_left _ _) ac ht (le_max_right _ _)
  obtain ⟨v, hv, vt, hb⟩ := splitPort cb (le_max_left _ _) bk ht (le_max_right _ _)
  refine ⟨blank, c, k, u, v, min u v, ha, hb, by linarith only [s],
    le_min hu hv, sub_nonneg.mpr (min_le_left _ _),
    sub_nonneg.mpr (min_le_right _ _), ?_⟩
  have m : u + v - t ≤ min u v := le_min (by linarith only [vt]) (by linarith only [ut])
  linarith only [m]

end CommonScan

end

#print axioms CommonScan.ordered
#print axioms CommonScan.project
#print axioms CommonScan.splitPort
#print axioms CommonScan.middle
