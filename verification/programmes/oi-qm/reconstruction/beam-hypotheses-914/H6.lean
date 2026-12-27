import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Can both first writers draw on one stock of vacancy responses?

A kept singleton must have the silent site's vacancy profile at both
waits and both doses. A row is one first writer orientation. Its two
entries count kept starts from vacancy types C and D. Each entry has
a cap, and there may also be a tighter full-dose cap on their sum.
The physical mapping of probe marginals to caps is given in H6.md.
-/

noncomputable section
namespace VacancyStock

set_option autoImplicit false

/-- Clip each type cap and their sum by the common full-dose cap. -/
structure Row where
  c : ℝ
  d : ℝ
  total : ℝ
  c0 : 0 ≤ c
  d0 : 0 ≤ d
  ct : c ≤ total
  dt : d ≤ total
  tc : total ≤ c + d

def clip (u v h : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) (hh : 0 ≤ h) : Row where
  c := min h u
  d := min h v
  total := min h (u + v)
  c0 := le_min hh hu
  d0 := le_min hh hv
  ct := min_le_min le_rfl (le_add_of_nonneg_right hv)
  dt := min_le_min le_rfl (le_add_of_nonneg_left hu)
  tc := by
    rcases le_total h u with a | a
    · rw [min_eq_left a]
      exact (min_le_left _ _).trans (le_add_of_nonneg_right (le_min hh hv))
    rw [min_eq_right a]
    rcases le_total h v with b | b
    · rw [min_eq_left b]
      exact (min_le_left _ _).trans (le_add_of_nonneg_left hu)
    rw [min_eq_right b]
    exact min_le_right _ _

def Fits (r : Row) (x y : ℝ) : Prop :=
  0 ≤ x ∧ 0 ≤ y ∧ x ≤ r.c ∧ y ≤ r.d ∧ x + y ≤ r.total

theorem clipped {u v h x y : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v) (hh : 0 ≤ h) :
    Fits (clip u v h hu hv hh) x y ↔
      0 ≤ x ∧ 0 ≤ y ∧ x ≤ u ∧ y ≤ v ∧ x + y ≤ h := by
  simp only [Fits, clip, le_min_iff]
  constructor
  · rintro ⟨hx, hy, ⟨_, hxu⟩, ⟨_, hyv⟩, ht, _⟩
    exact ⟨hx, hy, hxu, hyv, ht⟩
  rintro ⟨hx, hy, hxu, hyv, ht⟩
  exact ⟨hx, hy, ⟨by linarith only [ht, hy], hxu⟩,
    ⟨by linarith only [ht, hx], hyv⟩, ht, add_le_add hxu hyv⟩

/-- Allocate given type totals across the two orientations.
Only addition, subtraction, minima and maxima are needed. -/
theorem allocate (r s : Row) {x y : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : x ≤ r.c + s.c) (hd : y ≤ r.d + s.d)
    (ht : x + y ≤ r.total + s.total) :
    ∃ a b, Fits r a b ∧ Fits s (x - a) (y - b) := by
  let a := max 0 (max (x - s.c) (x + y - s.total - r.d))
  have ab {z : ℝ} : a ≤ z ↔
      0 ≤ z ∧ x - s.c ≤ z ∧ x + y - s.total - r.d ≤ z := by
    simp only [a, max_le_iff]
  obtain ⟨a0, ac, atot⟩ := ab.mp (le_refl a)
  have ar : a ≤ r.c := ab.mpr
    ⟨r.c0, by linarith only [hc], by linarith only [ht, r.tc]⟩
  have ax : a ≤ x := ab.mpr
    ⟨hx, by linarith only [s.c0], by linarith only [hd, s.dt]⟩
  have reserve : a ≤ r.total - y + s.d := ab.mpr
    ⟨by linarith only [hd, r.dt], by linarith only [ht, s.tc],
     by linarith only [ht, hd]⟩
  let b := max 0 (max (y - s.d) (x + y - s.total - a))
  have bb {z : ℝ} : b ≤ z ↔
      0 ≤ z ∧ y - s.d ≤ z ∧ x + y - s.total - a ≤ z := by
    simp only [b, max_le_iff]
  obtain ⟨b0, bd, btot⟩ := bb.mp (le_refl b)
  have br : b ≤ r.d := bb.mpr
    ⟨r.d0, by linarith only [hd], by linarith only [atot]⟩
  have by' : b ≤ y := bb.mpr
    ⟨hy, by linarith only [s.d0], by linarith only [ac, s.ct]⟩
  have room : b ≤ r.total - a := bb.mpr
    ⟨by linarith only [ar, r.ct], by linarith only [reserve], by linarith only [ht]⟩
  exact ⟨a, b, ⟨a0, b0, ar, br, by linarith only [room]⟩,
    sub_nonneg.mpr ax, sub_nonneg.mpr by', by linarith only [ac],
    by linarith only [bd], by linarith only [btot]⟩

/-- The two rows compete for the same stocks C and D. -/
def Keep (r s : Row) (C D k : ℝ) : Prop :=
  ∃ a b e f, Fits r a b ∧ Fits s e f ∧ a + e ≤ C ∧ b + f ≤ D ∧
    k = (a + b) + (e + f)

theorem sharp (r s : Row) {C D k : ℝ} (hC : 0 ≤ C) (hD : 0 ≤ D) :
    Keep r s C D k ↔
      0 ≤ k ∧ k ≤ min (r.total + s.total)
        (min C (r.c + s.c) + min D (r.d + s.d)) := by
  constructor
  · rintro ⟨a, b, e, f, ⟨ha, hb, ar, br, tr⟩, ⟨he, hf, es, fs, ts⟩, ac, bd, rfl⟩
    have hc := le_min ac (add_le_add ar es)
    have hd := le_min bd (add_le_add br fs)
    exact ⟨add_nonneg (add_nonneg ha hb) (add_nonneg he hf),
      le_min (add_le_add tr ts) (by linarith only [hc, hd])⟩
  rintro ⟨hk, ht⟩
  obtain ⟨hrows, hstock⟩ := le_min_iff.mp ht
  let x := min k (min C (r.c + s.c))
  have x0 : 0 ≤ x := le_min hk (le_min hC (add_nonneg r.c0 s.c0))
  have xk : x ≤ k := min_le_left _ _
  have xc : x ≤ min C (r.c + s.c) := min_le_right _ _
  have yd : k - x ≤ min D (r.d + s.d) := by
    have h0 := le_min hD (add_nonneg r.d0 s.d0)
    dsimp only [x]
    rcases le_total k (min C (r.c + s.c)) with h | h
    · rw [min_eq_left h, sub_self]
      exact h0
    rw [min_eq_right h]
    linarith only [hstock]
  obtain ⟨xC, xrows⟩ := le_min_iff.mp xc
  obtain ⟨yD, yrows⟩ := le_min_iff.mp yd
  obtain ⟨a, b, hr, hs⟩ := allocate r s x0 (sub_nonneg.mpr xk) xrows yrows
    (by linarith only [hrows])
  exact ⟨a, b, x - a, k - x - b, hr, hs,
    by linarith only [xC], by linarith only [yD], by linarith⟩

end VacancyStock

#print axioms VacancyStock.clip
#print axioms VacancyStock.clipped
#print axioms VacancyStock.allocate
#print axioms VacancyStock.sharp
