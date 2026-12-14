import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Independent flight intervals for the H4 return

Use T/5 as time unit and L/5 as drive unit. A common envelope and one
rectangular pulse of fixed duration are tested on the four H4 starts.
Every real instant up to closure is included.
-/

noncomputable section
namespace ReturnTiming

set_option autoImplicit false

structure Clock where
  C : ℝ
  f : ℝ
  H : ℝ
  s : ℝ
  l : ℝ
  settled : 5 < C
  positive : 0 < f
  early : f < 1
  wait : 0 < s
  hold : 2 * C + s < H
  gone : 5 + H < C + l
  drive : ℝ → ℝ
  rise : ∀ t, 0 ≤ t → t ≤ 5 → drive t = t
  peak : ∀ t, 0 ≤ t → t ≤ C → drive t ≤ 5

structure Band where
  lo : ℝ
  hi : ℝ
  physical : 0 < lo
  possible : lo ≤ hi

def InBand (b : Band) (d : ℝ) : Prop := b.lo ≤ d ∧ d ≤ b.hi

/-- A write at x arrives after d, with the same shift at the end. -/
def dropAt (k : Clock) (a d x t : ℝ) : ℝ :=
  if x + d ≤ t ∧ t ≤ x + d + k.H - k.f then a else 0

def Block (k : Clock) (a d x y start : ℝ) : Prop :=
  ∀ t, 0 ≤ t → t ≤ k.C → k.drive t - dropAt k a d x (start + t) < y

/-- The rival at gap y is blocked initially and at short reuse. Its
unopposed peak suffices on diversion and the long exposure is clear. -/
def Row (k : Clock) (a d x y : ℝ) : Prop :=
  Block k a d x y 0 ∧ Block k a d x y (k.C + k.s) ∧ y ≤ k.drive 5 ∧
  ∀ t, 0 ≤ t → t ≤ k.C → dropAt k a d x (k.C + k.l + t) = 0

/-- Failure at the unopposed crossing or the peak is already decisive. -/
theorem required (k : Clock) {a d x y : ℝ} (hy : 0 ≤ y) (top : y ≤ 4)
    (h : Block k a d x y 0) : x + d ≤ y ∧ 5 - y < a := by
  have atGap := h y hy (by linarith only [k.settled, top])
  have atPeak := h 5 (by linarith) k.settled.le
  rw [zero_add, k.rise y hy (by linarith only [top])] at atGap
  rw [zero_add, k.rise 5 (by linarith) le_rfl] at atPeak
  constructor
  · by_contra late
    rw [dropAt, if_neg (fun e => late e.1)] at atGap
    linarith only [atGap]
  · unfold dropAt at atPeak
    split at atPeak <;> linarith only [top, atPeak]

/-- At a flight of one time unit the arriving inhibition already acts.
Even the earliest expiry is past short closure. -/
theorem sufficient (k : Clock) {a d x y : ℝ} (amp : 3 < a)
    (pos : 0 < d) (fast : d ≤ 1) (first : 1 ≤ x)
    (sep : x + 1 ≤ y) (top : y ≤ 4) : Row k a d x y := by
  have front : x + d ≤ y := by linarith only [fast, sep]
  have tail : 2 * k.C + k.s < x + d + k.H - k.f := by
    linarith only [k.hold, first, pos, k.early]
  have expired : x + d + k.H - k.f < k.C + k.l := by
    linarith only [k.gone, front, top, k.positive]
  have suppressed (t) (ht : 0 ≤ t) (hc : t ≤ k.C) : k.drive t - a < y := by
    linarith only [k.peak t ht hc, amp, first, sep]
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro t ht hc
    rw [zero_add, dropAt]
    by_cases arrived : x + d ≤ t
    · rw [if_pos ⟨arrived, by linarith only [hc, tail, k.settled, k.wait]⟩]
      exact suppressed t ht hc
    · rw [if_neg (fun e => arrived e.1),
        k.rise t ht (by linarith only [arrived, front, top])]
      linarith only [arrived, front]
  · intro t ht hc
    rw [dropAt, if_pos ⟨by linarith only [front, top, ht, k.settled, k.wait],
      by linarith only [hc, tail]⟩]
    exact suppressed t ht hc
  · rw [k.rise 5 (by linarith) le_rfl]
    linarith only [top]
  · intro t ht _
    rw [dropAt, if_neg (fun e => by linarith only [expired, ht, e.2])]

/-- Ordered by the local crossing times. The first three rows are
won by site 0 and the last by site 1. Both bands are closed. -/
def Robust (k : Clock) (a : ℝ) (b01 b10 : Band) : Prop :=
  ∀ u v, InBand b01 u → InBand b10 v →
    Row k a u 1 2 ∧ Row k a u 1 4 ∧ Row k a u 3 4 ∧ Row k a v 2 3

theorem sharp (k : Clock) (a : ℝ) (b01 b10 : Band) :
    Robust k a b01 b10 ↔ 3 < a ∧ b01.hi ≤ 1 ∧ b10.hi ≤ 1 := by
  constructor
  · intro h
    obtain ⟨left, _, _, right⟩ := h _ _ ⟨b01.possible, le_rfl⟩ ⟨b10.possible, le_rfl⟩
    have f := required k (by linarith) (by linarith) left.1
    have r := required k (by linarith) (by linarith) right.1
    exact ⟨by linarith only [f.2], by linarith only [f.1], by linarith only [r.1]⟩
  · rintro ⟨amp, f, r⟩ u v hu hv
    have left := @sufficient k a u
    have right := @sufficient k a v
    refine ⟨?_, ?_, ?_, ?_⟩
    · apply @left 1 2 amp (b01.physical.trans_le hu.1) (hu.2.trans f) <;> linarith
    · apply @left 1 4 amp (b01.physical.trans_le hu.1) (hu.2.trans f) <;> linarith
    · apply @left 3 4 amp (b01.physical.trans_le hu.1) (hu.2.trans f) <;> linarith
    · apply @right 2 3 amp (b10.physical.trans_le hv.1) (hv.2.trans r) <;> linarith

#print axioms required
#print axioms sufficient
#print axioms sharp

end ReturnTiming
end
