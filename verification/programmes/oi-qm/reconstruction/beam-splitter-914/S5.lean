import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# A pre-choice block at the scored receiver

The four action rates retain the full denominator. A is the mass outside
the certified block. The tests on this mass use the rescaled L5 criterion.
The overlap between blocked histories and each route is unknown.
-/

noncomputable section

namespace BlockedReceiver

/-- A horizontal and a vertical edge always meet at some corner p.
Here F bounds both the ordinary and the available-mass complement excesses. -/
theorem corner {p q r A F : ℝ}
    (p0 : 0 ≤ p) (q0 : 0 ≤ q) (r0 : 0 ≤ r)
    (p1 : p ≤ A) (q1 : q ≤ A) (r1 : r ≤ A)
    (f0 : 0 ≤ F) (high : p - q - r ≤ F) (low : q + r - p - A ≤ F) :
    |p - q| + |p - r| ≤ A + F := by
  rw [abs_eq_max_neg, abs_eq_max_neg, max_def, max_def]
  split <;> split <;> linarith only [p0, q0, r0, p1, q1, r1, f0, high, low]

/-- Tests on route masses with all rates measured per original opportunity. -/
structure Bounds (F H V D X Y E : ℝ) : Prop where
  opposite : F ≤ E
  first : H ≤ X + E
  second : V ≤ Y + E
  diagonal : D ≤ X + Y + E

/-- Unblocked masses of first, second, neither and unrestricted routes. -/
structure Shares (A X Y N E x y n e : ℝ) : Prop where
  x0 : 0 ≤ x
  x1 : x ≤ X
  y0 : 0 ≤ y
  y1 : y ≤ Y
  n0 : 0 ≤ n
  n1 : n ≤ N
  e0 : 0 ≤ e
  e1 : e ≤ E
  total : x + y + n + e = A

/-- Eliminating the unknown allocation leaves the same directional bounds.
Only the free-route term F has to be computed with available mass A. -/
theorem allocate {A X Y N E F H V D : ℝ}
    (a0 : 0 ≤ A) (a1 : A ≤ 1)
    (hx : 0 ≤ X) (hy : 0 ≤ Y) (hn : 0 ≤ N) (he : 0 ≤ E)
    (total : X + Y + N + E = 1)
    (fa : F ≤ A) (ha : H ≤ A) (va : V ≤ A) (da : D ≤ A)
    (meet : H + V ≤ A + F) :
    (∃ x y n e, Shares A X Y N E x y n e ∧ Bounds F H V D x y e) ↔
    Bounds F H V D X Y E := by
  constructor
  · rintro ⟨x, y, n, e, w, b⟩
    exact ⟨b.opposite.trans w.e1, b.first.trans (add_le_add w.x1 w.e1),
      b.second.trans (add_le_add w.y1 w.e1),
      b.diagonal.trans (add_le_add (add_le_add w.x1 w.y1) w.e1)⟩
  · intro b
    let e := min E A
    let s := min (X + Y) (A - e)
    let x := max (max 0 (H - e)) (s - Y)
    have ea : e ≤ A := min_le_right _ _
    have fe : F ≤ e := le_min b.opposite fa
    have ex : H - X ≤ e :=
      le_min (by linarith only [b.first]) (by linarith only [ha, hx])
    have ey : V - Y ≤ e :=
      le_min (by linarith only [b.second]) (by linarith only [va, hy])
    have ed : D - X - Y ≤ e :=
      le_min (by linarith only [b.diagonal]) (by linarith only [da, hx, hy])
    have en : A - N - X - Y ≤ e :=
      le_min (by linarith only [total, a1]) (by linarith only [hn, hx, hy])
    have sn : A - e - N ≤ s :=
      le_min (by linarith only [en]) (by linarith only [hn])
    have s0 : 0 ≤ s := le_min (add_nonneg hx hy) (sub_nonneg.mpr ea)
    have sa : s ≤ A - e := min_le_right _ _
    have sc : s ≤ X + Y := min_le_left _ _
    have sh : H - e ≤ s :=
      le_min (by linarith only [ex, hy]) (by linarith only [ha])
    have sv : V - e ≤ s :=
      le_min (by linarith only [ey, hx]) (by linarith only [va])
    have sd : D - e ≤ s :=
      le_min (by linarith only [ed]) (by linarith only [da])
    have both : H + V - 2 * e ≤ s :=
      le_min (by linarith only [ex, ey]) (by linarith only [meet, fe])
    have x0 : 0 ≤ x := le_max_of_le_left (le_max_left _ _)
    have x1 : x ≤ X :=
      max_le (max_le hx (by linarith only [ex])) (by linarith only [sc])
    have xl : H - e ≤ x := le_max_of_le_left (le_max_right _ _)
    have xr : s - Y ≤ x := le_max_right _ _
    have xs : x ≤ s := max_le (max_le s0 sh) (sub_le_self _ hy)
    have xv : x ≤ s - V + e :=
      max_le (max_le (by linarith only [sv]) (by linarith only [both]))
        (by linarith only [ey])
    exact ⟨x, s - x, A - e - s, e,
      ⟨x0, x1, sub_nonneg.mpr xs, by linarith only [xr], sub_nonneg.mpr sa,
        by linarith only [sn], le_min he a0, min_le_left _ _, by linarith only⟩,
      ⟨fe, by linarith only [xl], by linarith only [xv], by linarith only [sd]⟩⟩

#print axioms BlockedReceiver.corner
#print axioms BlockedReceiver.allocate

end BlockedReceiver
