import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring

/-!
# Two rejected optical modes

Order the columns by increasing allowed support size and put any
singleton of the first column in slot zero. The required inner
product of the rejects is x + i y, the negative of the collected
inner product. The two residual flux budgets are a and b.
-/

noncomputable section
namespace Recombiner
set_option autoImplicit false

structure Slots where
  l0 : Prop
  l1 : Prop
  r0 : Prop
  r1 : Prop
  ordered : l1 → l0 ∧ r0 ∧ r1

/-- Real quadratures of two arbitrary complex vectors, with support constraints.
Each allowed slot may have zero amplitude. -/
def fits (m : Slots) (a b x y : ℝ) : Prop :=
  ∃ p q r s u v w z : ℝ,
    (¬m.l0 → p = 0 ∧ q = 0) ∧ (¬m.l1 → r = 0 ∧ s = 0) ∧
    (¬m.r0 → u = 0 ∧ v = 0) ∧ (¬m.r1 → w = 0 ∧ z = 0) ∧
    p ^ 2 + q ^ 2 + r ^ 2 + s ^ 2 = a ∧
    u ^ 2 + v ^ 2 + w ^ 2 + z ^ 2 = b ∧
    p * u + q * v + r * w + s * z = x ∧
    p * v - q * u + r * z - s * w = y

/-- Besides the ordinary budget bound, a missing first right slot forces
zero overlap and a missing second right slot forces saturation. -/
def passes (m : Slots) (a b x y : ℝ) : Prop :=
  0 ≤ a ∧ 0 ≤ b ∧ (¬m.l0 → a = 0) ∧ (¬m.r0 → ¬m.r1 → b = 0) ∧
  x ^ 2 + y ^ 2 ≤ a * b ∧
  (¬m.r0 → x = 0 ∧ y = 0) ∧ (¬m.r1 → x ^ 2 + y ^ 2 = a * b)

theorem completion_iff (m : Slots) (a b x y : ℝ) :
    fits m a b x y ↔ passes m a b x y := by
  constructor
  · rintro ⟨p, q, r, s, u, v, w, z, hp, hr, hu, hw, ha, hb, hx, hy⟩
    have gram : a * b = x ^ 2 + y ^ 2 +
        ((p * w - q * z - r * u + s * v) ^ 2 +
         (p * z + q * w - r * v - s * u) ^ 2) := by
      rw [← ha, ← hb, ← hx, ← hy]
      ring
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [← ha]
      exact add_nonneg (add_nonneg (add_nonneg (sq_nonneg p) (sq_nonneg q))
        (sq_nonneg r)) (sq_nonneg s)
    · rw [← hb]
      exact add_nonneg (add_nonneg (add_nonneg (sq_nonneg u) (sq_nonneg v))
        (sq_nonneg w)) (sq_nonneg z)
    · intro h
      obtain ⟨e, f⟩ := hp h
      obtain ⟨g, k⟩ := hr (fun j => h (m.ordered j).1)
      simp [← ha, e, f, g, k]
    · intro h j
      obtain ⟨e, f⟩ := hu h
      obtain ⟨g, k⟩ := hw j
      simp [← hb, e, f, g, k]
    · rw [gram]
      exact le_add_of_nonneg_right (add_nonneg (sq_nonneg _) (sq_nonneg _))
    · intro h
      obtain ⟨e, f⟩ := hu h
      obtain ⟨g, k⟩ := hr (fun j => h (m.ordered j).2.1)
      simp [← hx, ← hy, e, f, g, k]
    · intro h
      obtain ⟨e, f⟩ := hw h
      obtain ⟨g, k⟩ := hr (fun j => h (m.ordered j).2.2)
      rw [gram]
      simp [e, f, g, k]
  · rintro ⟨ha, hb, hl, hr, bound, zero, full⟩
    rcases ha.eq_or_lt with empty | pos
    · subst a
      rw [zero_mul] at bound
      have hx := sq_eq_zero_iff.mp (le_antisymm
        ((le_add_of_nonneg_right (sq_nonneg y)).trans bound) (sq_nonneg x))
      have hy := sq_eq_zero_iff.mp (le_antisymm
        ((le_add_of_nonneg_left (sq_nonneg x)).trans bound) (sq_nonneg y))
      subst x
      subst y
      by_cases h : m.r0
      · refine ⟨0, 0, 0, 0, Real.sqrt b, 0, 0, 0, ?_⟩
        simp [h, Real.sq_sqrt hb]
      · refine ⟨0, 0, 0, 0, 0, 0, Real.sqrt b, 0, fun _ => ⟨rfl, rfl⟩,
          fun _ => ⟨rfl, rfl⟩, fun _ => ⟨rfl, rfl⟩,
          fun j => ⟨(Real.sqrt_eq_zero hb).mpr (hr h j), rfl⟩, ?_⟩
        simp [Real.sq_sqrt hb]
    · let p := Real.sqrt a
      have hp : p ≠ 0 := (Real.sqrt_pos.mpr pos).ne'
      have pp : p ^ 2 = a := Real.sq_sqrt ha
      let u := x / p
      let v := y / p
      have pu : p * u = x := mul_div_cancel₀ x hp
      have pv : p * v = y := mul_div_cancel₀ y hp
      have cost : a * (u ^ 2 + v ^ 2) = x ^ 2 + y ^ 2 := by
        rw [← pp, mul_add, ← mul_pow, ← mul_pow, pu, pv]
      have room : u ^ 2 + v ^ 2 ≤ b :=
        (mul_le_mul_iff_right₀ pos).mp (cost.le.trans bound)
      have gap := sub_nonneg.mpr room
      refine ⟨p, 0, 0, 0, u, v, Real.sqrt (b - (u ^ 2 + v ^ 2)), 0,
        fun h => (pos.ne' (hl h)).elim, fun _ => ⟨rfl, rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · intro h
        obtain ⟨e, f⟩ := zero h
        simp [u, v, e, f]
      · intro h
        have exactCost := mul_left_cancel₀ pos.ne' (cost.trans (full h))
        exact ⟨(Real.sqrt_eq_zero gap).mpr (sub_eq_zero.mpr exactCost.symm), rfl⟩
      · simp [pp]
      · rw [Real.sq_sqrt gap]
        ring
      · simp [pu]
      · simp [pv]

#print axioms completion_iff

end Recombiner
