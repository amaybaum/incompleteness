import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith

/-!
An offered second slot of W. Doses and the residual signal gap are in
units of the positive isolated-slit dose L. The optical interface is
#1939 L6 and S6. Both signs can be arbitrary functions of the stock.
The matrix entries concern serviced pairs with both endpoints from
this slot. Other increments are retained separately in L6.md.
-/

noncomputable section

namespace SecondSlot

set_option autoImplicit false

structure Start where
  available : Bool
  g : ℝ
  x : ℝ
  y : ℝ
  hx : 0 ≤ x
  hy : 0 ≤ y
  hy' : y ≤ 1
  circle : x ^ 2 + y ^ 2 = 1

def Start.hit (z : Start) (a : ℝ) : ℝ :=
  if z.available = true ∧ z.g ≤ a then 1 else 0

def Start.allowance (z : Start) (k : ℝ) : ℝ :=
  if z.available = true ∧ 0 < z.g ∧ z.g ≤ 1 ∧
    (3 * z.g - 2) ^ 2 + 4 * (2 - k ^ 2) * z.g * (1 - z.g) < 0 then 1 else 0

/-- A path threshold difference and a missed lower marked signal force
a strict quadratic inequality in the gap. -/
theorem necessary (z : Start) (k : ℝ)
    (pathL : (1 - z.y) / 2 < z.g) (pathH : z.g ≤ (1 + z.y) / 2)
    (miss : 2 - k * z.x < z.g) :
    (3 * z.g - 2) ^ 2 + 4 * (2 - k ^ 2) * z.g * (1 - z.g) < 0 := by
  have hx : (2 - z.g) ^ 2 < (k * z.x) ^ 2 := by
    have a : 0 < k * z.x - (2 - z.g) := by linarith
    have b : 0 < k * z.x + (2 - z.g) := by linarith [z.hy']
    linarith only [mul_pos a b]
  have hy : (2 * z.g - 1) ^ 2 ≤ z.y ^ 2 := by
    have a : 0 ≤ z.y - (2 * z.g - 1) := by linarith
    have b : 0 ≤ z.y + (2 * z.g - 1) := by linarith
    linarith only [mul_nonneg a b]
  linarith only [hx, mul_le_mul_of_nonneg_left hy (sq_nonneg k),
    congrArg (fun t : ℝ => k ^ 2 * t) z.circle]

private theorem below_pos {u v : ℝ} (pos : 0 < v) (h : u ^ 2 < v ^ 2) : u < v := by
  by_contra hn
  have a : 0 ≤ u - v := sub_nonneg.mpr (le_of_not_gt hn)
  have b : 0 ≤ u + v := by linarith
  linarith only [h, mul_nonneg a b]

/-- Every strictly permitted gap admits an angle with both threshold
differences. Split the unused squared length between the coordinates. -/
theorem sufficient (g k : ℝ) (hk : 0 < k)
    (q : (3 * g - 2) ^ 2 + 4 * (2 - k ^ 2) * g * (1 - g) < 0) :
    ∃ x y : ℝ, 0 < x ∧ 0 < y ∧ x ^ 2 + y ^ 2 = 1 ∧
      (1 - y) / 2 < g ∧ g < (1 + y) / 2 ∧ 2 - k * x < g := by
  let a := (2 - g) / k
  let b := 2 * g - 1
  have ak : a * k = 2 - g := div_mul_cancel₀ _ hk.ne'
  have room : a ^ 2 + b ^ 2 < 1 := by
    apply lt_of_mul_lt_mul_right _ (sq_nonneg k)
    unfold b
    linarith only [q, congrArg (fun t : ℝ => t ^ 2) ak]
  let d := (1 - a ^ 2 - b ^ 2) / 2
  have hd : 0 < d := by unfold d; linarith only [room]
  let x := Real.sqrt (a ^ 2 + d)
  let y := Real.sqrt (b ^ 2 + d)
  have ap := add_pos_of_nonneg_of_pos (sq_nonneg a) hd
  have bp := add_pos_of_nonneg_of_pos (sq_nonneg b) hd
  have xpos : 0 < x := Real.sqrt_pos.mpr ap
  have ypos : 0 < y := Real.sqrt_pos.mpr bp
  have xx : x ^ 2 = a ^ 2 + d := Real.sq_sqrt ap.le
  have yy : y ^ 2 = b ^ 2 + d := Real.sq_sqrt bp.le
  have ua : a < x := below_pos xpos (by linarith only [xx, hd])
  have ub : b < y := below_pos ypos (by linarith only [yy, hd])
  have lb : -b < y := below_pos ypos (by linarith only [yy, hd])
  refine ⟨x, y, xpos, ypos, ?_, ?_, ?_, ?_⟩
  · rw [xx, yy]
    unfold d
    linarith
  · unfold b at lb
    linarith only [lb]
  · unfold b at ub
    linarith only [ub]
  · linarith only [mul_lt_mul_of_pos_right ua hk, ak]

theorem zero_allowance (z : Start) (k : ℝ) (small : k ^ 2 ≤ 2) :
    z.allowance k = 0 := by
  unfold Start.allowance
  split
  · rename_i h
    have aux := mul_nonneg (mul_nonneg (sub_nonneg.mpr small) h.2.1.le)
      (sub_nonneg.mpr h.2.2.1)
    linarith only [aux, h.2.2.2, sq_nonneg (3 * z.g - 2)]
  · rfl

private theorem hit_nonneg (z : Start) (a : ℝ) : 0 ≤ z.hit a := by
  unfold Start.hit
  split <;> linarith

private theorem path_cost (z : Start) (k : ℝ) :
    z.hit ((1 + z.y) / 2) - z.hit ((1 - z.y) / 2) ≤
      z.hit (2 - k * z.x) + z.allowance k := by
  have hm := hit_nonneg z (2 - k * z.x)
  have hp := hit_nonneg z ((1 - z.y) / 2)
  have he : 0 ≤ z.allowance k := by
    unfold Start.allowance
    split <;> linarith
  by_cases upper : z.available = true ∧ z.g ≤ (1 + z.y) / 2
  · rw [show z.hit ((1 + z.y) / 2) = 1 from if_pos upper]
    by_cases lower : z.g ≤ (1 - z.y) / 2
    · rw [show z.hit ((1 - z.y) / 2) = 1 from if_pos ⟨upper.1, lower⟩]
      linarith
    by_cases marked : z.g ≤ 2 - k * z.x
    · rw [show z.hit (2 - k * z.x) = 1 from if_pos ⟨upper.1, marked⟩]
      linarith
    have pos : 0 < z.g := by linarith [z.hy']
    have top : z.g ≤ 1 := by linarith [z.hy', upper.2]
    have q := necessary z k (lt_of_not_ge lower) upper.2 (lt_of_not_ge marked)
    rw [show z.allowance k = 1 from if_pos ⟨upper.1, pos, top, q⟩]
    linarith
  · rw [show z.hit ((1 + z.y) / 2) = 0 from if_neg upper]
    linarith

/-- Rows in decreasing signal dose, columns in decreasing partner dose. -/
structure Table where
  hh : ℝ
  hl : ℝ
  lh : ℝ
  ll : ℝ

def Table.diff (a : Table) : ℝ := a.hh - a.hl - a.lh + a.ll

def Table.valid (a : Table) (v u : ℝ) : Prop :=
  0 ≤ a.hh ∧ a.hh ≤ v ∧ 0 ≤ a.hl ∧ a.hl ≤ v ∧
  0 ≤ a.lh ∧ a.lh ≤ u ∧ 0 ≤ a.ll ∧ a.ll ≤ u

def Table.charge (a : Table) (u : ℝ) : ℝ :=
  if u = 1 then max 0 (a.hh - a.lh) + max 0 (a.ll - a.hl) else 0

/-- Only settings with both signal responses live can require this charge. -/
theorem gate (z : Start) (a : Table) (v u : ℝ) (order : u ≤ v)
    (ok : a.valid (z.hit v) (z.hit u)) :
    a.diff ≤ z.hit v - z.hit u + a.charge (z.hit u) := by
  obtain ⟨_, one, two, _, three, _, _, four⟩ := ok
  unfold Table.diff Table.charge
  by_cases h : z.available = true ∧ z.g ≤ u
  · rw [show z.hit u = 1 from if_pos h,
      show z.hit v = 1 from if_pos ⟨h.1, h.2.trans order⟩, if_pos rfl]
    linarith only [le_max_right (0 : ℝ) (a.hh - a.lh),
      le_max_right (0 : ℝ) (a.ll - a.hl)]
  · rw [show z.hit u = 0 from if_neg h] at four ⊢
    rw [if_neg zero_ne_one]
    linarith

/-- Per offered second slot, before any weighting or selection. -/
theorem joint (z : Start) (k : ℝ) (hk : 0 ≤ k) (a t : Table)
    (marked : a.valid (z.hit (2 + k * z.x)) (z.hit (2 - k * z.x)))
    (path : t.valid (z.hit ((1 + z.y) / 2)) (z.hit ((1 - z.y) / 2))) :
    a.diff + 2 * t.diff ≤ z.hit (2 + k * z.x) + z.hit (2 - k * z.x) +
      2 * z.allowance k + a.charge (z.hit (2 - k * z.x)) +
      2 * t.charge (z.hit ((1 - z.y) / 2)) := by
  have m := gate z a _ _ (by linarith [mul_nonneg hk z.hx]) marked
  have p := gate z t _ _ (by linarith [z.hy]) path
  linarith only [m, p, path_cost z k]

end SecondSlot

end

#print axioms SecondSlot.necessary
#print axioms SecondSlot.sufficient
#print axioms SecondSlot.zero_allowance
#print axioms SecondSlot.gate
#print axioms SecondSlot.joint
