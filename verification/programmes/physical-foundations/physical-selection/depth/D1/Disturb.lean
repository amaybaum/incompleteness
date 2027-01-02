import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
One specimen, any apparatus, any helpers. At the end two answers X', Z' (each + or -) are on the table.
`Joint`: the four chances (pp, pm, mp, mm) of the pair of answers. -/

structure Joint where
  pp : ℝ
  pm : ℝ
  mp : ℝ
  mm : ℝ
  hpp : 0 ≤ pp
  hpm : 0 ≤ pm
  hmp : 0 ≤ mp
  hmm : 0 ≤ mm
  tot : pp + pm + mp + mm = 1

namespace Joint
def X (j : Joint) : ℝ := j.pp + j.pm - j.mp - j.mm
def Z (j : Joint) : ℝ := j.pp - j.pm + j.mp - j.mm
/-- mean of "do the two answers agree" -/
def A (j : Joint) : ℝ := j.pp - j.pm - j.mp + j.mm

theorem low (j : Joint) : j.X + j.Z - 1 ≤ j.A := by
  have := j.tot; have := j.hmm; unfold X Z A; linarith
theorem low' (j : Joint) : -j.X - j.Z - 1 ≤ j.A := by
  have := j.tot; have := j.hpp; unfold X Z A; linarith
theorem high (j : Joint) : j.A ≤ 1 - (j.X - j.Z) := by
  have := j.tot; have := j.hmp; unfold X Z A; linarith
theorem high' (j : Joint) : j.A ≤ 1 + (j.X - j.Z) := by
  have := j.tot; have := j.hpm; unfold X Z A; linarith

/-- Four starts with averages (±c, ±c). The apparatus shows x with share `a` and z with share `b`.
If the even and the odd mixture differ by at most `2 l` in this apparatus, then (a+b) c ≤ 1 + l. -/
theorem disturbance (s1 s2 s3 s4 : Joint) (a b c l : ℝ)
    (x1 : s1.X = a * c) (z1 : s1.Z = b * c) (x2 : s2.X = a * c) (z2 : s2.Z = -(b * c))
    (x3 : s3.X = -(a * c)) (z3 : s3.Z = b * c) (x4 : s4.X = -(a * c)) (z4 : s4.Z = -(b * c))
    (hid : (s1.A + s4.A) / 2 - (s2.A + s3.A) / 2 ≤ 2 * l) : (a + b) * c ≤ 1 + l := by
  have h1 := s1.low; have h4 := s4.low'; have h2 := s2.high; have h3 := s3.high'
  rw [x1, z1] at h1; rw [x4, z4] at h4; rw [x2, z2] at h2; rw [x3, z3] at h3
  linarith

/-- Any classical world turned by eighths. x and z (x a quarter turn earlier) are read together.
Suppose every mean is described by three numbers, al + be cos + ga sin, up to `l`; x is certainly +
at 0 and certainly - at the half turn (z likewise a quarter later). r = 1/√2.
s: the starts at 45°, 135°, 225°, 315°. -/
theorem gap (s : Fin 4 → Joint) (r l al be ga al' be' ga' ap bp gp : ℝ) (hr : 0 < r)
    (cert0 : 1 ≤ al + be + l) (cert1 : al - be - l ≤ -1)
    (z0 : 1 ≤ al' + ga' + l) (z1 : al' - ga' - l ≤ -1)
    (x45 : al + be * r + ga * r - l ≤ (s 0).X) (x135 : (s 1).X ≤ al - be * r + ga * r + l)
    (x225 : (s 2).X ≤ al - be * r - ga * r + l) (x315 : al + be * r - ga * r - l ≤ (s 3).X)
    (z45 : al' + be' * r + ga' * r - l ≤ (s 0).Z) (z135 : al' - be' * r + ga' * r - l ≤ (s 1).Z)
    (z225 : (s 2).Z ≤ al' - be' * r - ga' * r + l) (z315 : (s 3).Z ≤ al' + be' * r - ga' * r + l)
    (p45 : (s 0).A ≤ ap + bp * r + gp * r + l) (p135 : ap - bp * r + gp * r - l ≤ (s 1).A)
    (p225 : (s 2).A ≤ ap - bp * r - gp * r + l) (p315 : ap + bp * r - gp * r - l ≤ (s 3).A) :
    2 * r * (1 - l) ≤ 1 + 3 * l := by
  have h0 := (s 0).low; have h2 := (s 2).low'; have h3 := (s 3).high; have h1 := (s 1).high'
  have b1 : 1 - l ≤ be := by linarith
  have b2 : 1 - l ≤ ga' := by linarith
  have m1 := mul_le_mul_of_nonneg_right b1 hr.le
  have m2 := mul_le_mul_of_nonneg_right b2 hr.le
  linarith

theorem gap_number (r l : ℝ) (hr : 0 < r) (r2 : r * r = 1 / 2) (h : 2 * r * (1 - l) ≤ 1 + 3 * l) :
    0.093 ≤ l := by
  have : 0.707 ≤ r := by nlinarith
  by_contra hl
  push Not at hl
  nlinarith
end Joint

/-- Two answers of one round carrier (all averages with x²+z² ≤ 1 occur; an answer has chance
w + u x + v z ≥ 0 there, that is u²+v² ≤ w²). Shares a of x and b of z obey a²+b² ≤ 1. -/
theorem share_circle (w u v : Fin 4 → ℝ) (a b : ℝ) (w0 : ∀ i, 0 ≤ w i)
    (pos : ∀ i, u i ^ 2 + v i ^ 2 ≤ w i ^ 2) (tot : w 0 + w 1 + w 2 + w 3 = 1)
    (uu : u 0 + u 1 + u 2 + u 3 = 0) (vv : v 0 + v 1 + v 2 + v 3 = 0)
    (xu : u 0 + u 1 = a / 2) (xv : v 0 + v 1 = 0)
    (zu : u 0 + u 2 = 0) (zv : v 0 + v 2 = b / 2) : a ^ 2 + b ^ 2 ≤ 1 := by
  have key : ∀ i j, (u i - u j) ^ 2 + (v i - v j) ^ 2 ≤ (w i + w j) ^ 2 := by
    intro i j
    have m := mul_le_mul (pos i) (pos j) (by positivity) (by positivity)
    have sq : (u i * u j + v i * v j) ^ 2 ≤ (w i * w j) ^ 2 := by
      nlinarith [sq_nonneg (u i * v j - v i * u j)]
    have h := (abs_le.1 (abs_le_of_sq_le_sq sq (mul_nonneg (w0 i) (w0 j)))).1
    nlinarith [pos i, pos j]
  have k1 := key 0 3
  have k2 := key 1 2
  have e1 : u 0 - u 3 = a / 2 := by linarith
  have e2 : v 0 - v 3 = b / 2 := by linarith
  have e3 : u 1 - u 2 = a / 2 := by linarith
  have e4 : v 1 - v 2 = -(b / 2) := by linarith
  rw [e1, e2] at k1; rw [e3, e4] at k2
  have g0 := w0 0; have g1 := w0 1; have g2 := w0 2; have g3 := w0 3
  rcases le_total (w 0 + w 3) (1/2) with h | h
  · nlinarith
  · have h' : w 1 + w 2 ≤ 1/2 := by linarith
    nlinarith

#print axioms Joint.disturbance
#print axioms Joint.gap
#print axioms Joint.gap_number
#print axioms share_circle
