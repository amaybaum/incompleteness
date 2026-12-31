import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Which single count distinguishes the paired starts?

Use #1940 S4, range II. On B the left singleton has mass LH in this
block. The correspondence to physical records is analytical.
-/
noncomputable section
namespace PairedStarts

set_option autoImplicit false

/-- Shifted lead L or R, strong tail H or vacant tail V. -/
structure Four where
  lh : ℝ
  lv : ℝ
  rh : ℝ
  rv : ℝ

/-- Marginals per offered start. The remaining mass is outside the block. -/
def margins (m l h : ℝ) (w : Four) : Prop :=
  w.lh + w.lv = l ∧ w.lh + w.rh = h ∧ w.lh + w.lv + w.rh + w.rv = m

def fits (m l h : ℝ) (w : Four) : Prop :=
  margins m l h w ∧ m ≤ 1 ∧ 0 ≤ w.lh ∧ 0 ≤ w.lv ∧ 0 ≤ w.rh ∧ 0 ≤ w.rv

def table (m l h x : ℝ) : Four := ⟨x, l - x, h - x, m - l - h + x⟩

variable {m l h x : ℝ} {u v : Four}

theorem determined (hu : margins m l h u) : u = table m l h u.lh := by
  cases u with
  | mk a b c d =>
    simp only [margins] at hu
    obtain ⟨ha, hb, hc⟩ := hu
    have eb : b = l - a := by linarith
    have ec : c = h - a := by linarith
    have ed : d = m - l - h + a := by linarith
    simp only [table, eb, ec, ed]

private theorem bounds :
    fits m l h (table m l h x) ↔
    m ≤ 1 ∧ max 0 (l + h - m) ≤ x ∧ x ≤ min l h := by
  simp only [fits, margins, table, max_le_iff, le_min_iff]
  constructor
  · rintro ⟨_, hm, a, b, c, d⟩
    exact ⟨hm, ⟨a, by linarith⟩, by linarith, by linarith⟩
  · rintro ⟨hm, ⟨a, b⟩, c, d⟩
    exact ⟨⟨by linarith, by linarith, by linarith⟩, hm, a,
      by linarith, by linarith, by linarith⟩

/-- The extra predicate keeps the actual support or schedule restrictions. -/
theorem attainable (allow : Four → Prop) :
    (∃ w, fits m l h w ∧ allow w ∧ w.lh = x) ↔
    (m ≤ 1 ∧ max 0 (l + h - m) ≤ x ∧ x ≤ min l h) ∧ allow (table m l h x) := by
  constructor
  · rintro ⟨w, hw, ok, hx⟩
    have e := determined hw.1
    rw [hx] at e
    rw [e] at hw ok
    exact ⟨bounds.mp hw, ok⟩
  · rintro ⟨interval, ok⟩
    exact ⟨_, bounds.mpr interval, ok, rfl⟩

def positive (w : Four) : Prop := 0 < w.lh ∧ 0 < w.lv ∧ 0 < w.rh ∧ 0 < w.rv

theorem full_support :
    (∃ w, fits m l h w ∧ positive w ∧ w.lh = x) ↔
    m ≤ 1 ∧ max 0 (l + h - m) < x ∧ x < min l h := by
  rw [attainable]
  simp only [positive, table, max_lt_iff, lt_min_iff, max_le_iff, le_min_iff]
  constructor
  · rintro ⟨⟨hm, _⟩, a, b, c, d⟩
    exact ⟨hm, ⟨a, by linarith⟩, by linarith, by linarith⟩
  · rintro ⟨hm, ⟨a, b⟩, c, d⟩
    exact ⟨⟨hm, ⟨a.le, b.le⟩, c.le, d.le⟩, a, by linarith, by linarith, by linarith⟩

/-- q gives the four calibrated responses. k is the fixed outside contribution. -/
def readout (k : ℝ) (q w : Four) : ℝ :=
  k + q.lh * w.lh + q.lv * w.lv + q.rh * w.rh + q.rv * w.rv

def contrast (q : Four) : ℝ := q.lh - q.lv - q.rh + q.rv

theorem equal_readout (k : ℝ) (q : Four) (hu : margins m l h u) (hv : margins m l h v) :
    readout k q u = readout k q v ↔ u.lh = v.lh ∨ contrast q = 0 := by
  have change : readout k q u - readout k q v = (u.lh - v.lh) * contrast q := by
    conv_lhs => rw [determined hu, determined hv]
    simp only [readout, table, contrast]
    ring
  rw [← sub_eq_zero, change, mul_eq_zero, sub_eq_zero]

/-- Exactly when one common-law read identifies the left rate, including
the case where the original calibration already determines it. -/
theorem identifies (m l h k : ℝ) (allow : Four → Prop) (q : Four) :
    (∀ u v, fits m l h u → allow u → fits m l h v → allow v →
      readout k q u = readout k q v → u.lh = v.lh) ↔
    (∀ u v, fits m l h u → allow u → fits m l h v → allow v → u.lh = v.lh) ∨
    contrast q ≠ 0 := by
  constructor
  · intro recover
    by_cases hc : contrast q = 0
    · left
      intro u v hu au hv av
      exact recover u v hu au hv av ((equal_readout k q hu.1 hv.1).mpr (Or.inr hc))
    · exact Or.inr hc
  · intro test u v hu au hv av same
    rcases test with fixed | signal
    · exact fixed u v hu au hv av
    · exact ((equal_readout k q hu.1 hv.1).mp same).resolve_right signal

#print axioms determined
#print axioms attainable
#print axioms full_support
#print axioms equal_readout
#print axioms identifies

end PairedStarts
end
