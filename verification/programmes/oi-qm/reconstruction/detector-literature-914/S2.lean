import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring

/-!
# A necessary checkpoint test

All masses use the same denominator. Among the eligible mass p, a
preparation subset of mass u has no transition bound. On the remaining
rows, m j is the mass passing the first j sampled band tests. The next
test retains at most a fraction r of these rows. This is an aggregate
hypothesis, even on prefixes of zero mass. The quantity s is the mass
meeting a requirement at least as strong as passing all checkpoints.
-/

namespace BandCheckpoints
set_option autoImplicit false

variable {n : ℕ} {p u r s : ℝ}

def Permits (n : ℕ) (p u r s : ℝ) : Prop :=
  0 ≤ s ∧ ∃ m : ℕ → ℝ,
    m 0 = p - u ∧
    (∀ j ≤ n, 0 ≤ m j) ∧
    (∀ j < n, m (j+1) ≤ m j ∧ m (j+1) ≤ m j * r) ∧
    s ≤ u + m n

theorem envelope (h : Permits n p u r s) (hr : 0 ≤ r) :
    s ≤ u + (p - u) * r^n := by
  obtain ⟨_, m, start, _, step, finish⟩ := h
  have prefix_bound : ∀ j : ℕ, j ≤ n → m j ≤ (p - u) * r^j := by
    intro j hj
    induction j with
    | zero => simp [start]
    | succ j ih =>
      calc
        m (j+1) ≤ m j * r := (step j hj).2
        _ ≤ (p - u) * r^j * r :=
          mul_le_mul_of_nonneg_right (ih (Nat.le_of_succ_le hj)) hr
        _ = (p - u) * r^(j+1) := by rw [pow_succ, mul_assoc]
  exact finish.trans (add_le_add le_rfl (prefix_bound n le_rfl))

/-- Exact only in the relaxation to prefix masses. The converse makes
no claim to realize such a table by a specified diffusion. -/
theorem required_uncontrolled_mass (hu : u ≤ p) (hr : 0 ≤ r) (hr1 : r ≤ 1) :
    Permits n p u r s ↔ 0 ≤ s ∧ s - p * r^n ≤ u * (1 - r^n) := by
  have rearrange : u * (1 - r^n) + p * r^n = u + (p - u) * r^n := by ring
  rw [sub_le_iff_le_add, rearrange]
  constructor
  · exact fun h => ⟨h.1, envelope h hr⟩
  · rintro ⟨hs, bound⟩
    have nn (j : ℕ) : 0 ≤ (p - u) * r^j :=
      mul_nonneg (sub_nonneg.mpr hu) (pow_nonneg hr j)
    refine ⟨hs, fun j => (p - u) * r^j, by simp, fun j _ => nn j, ?_, bound⟩
    intro j _
    dsimp only
    rw [pow_succ, ← mul_assoc]
    exact ⟨mul_le_of_le_one_right (nn j) hr1, le_rfl⟩

/-- An explicit finite exclusion at power n. A window mass at most C a
and n retention factors at most K a are tested against d a^n. -/
theorem power_gap {a C K D d : ℝ} (h : Permits n p u r s)
    (hu : 0 ≤ u) (hup : u ≤ p) (hr : 0 ≤ r) (ha : 0 < a)
    (window : p ≤ C * a) (retain : r ≤ K * a) (uncontrolled : u ≤ D * a^n)
    (small : D + C * K^n * a < d) :
    s < d * a^n := by
  have good : p - u ≤ C * a := (sub_le_self p hu).trans window
  have product : (p - u) * r^n ≤ (C * a) * (K * a)^n :=
    mul_le_mul good (pow_le_pow_left₀ hr retain n) (pow_nonneg hr n)
      ((hu.trans hup).trans window)
  calc
    s ≤ u + (p - u) * r^n := envelope h hr
    _ ≤ D * a^n + (C * a) * (K * a)^n := add_le_add uncontrolled product
    _ = (D + C * K^n * a) * a^n := by
      rw [mul_pow]
      ring
    _ < d * a^n := mul_lt_mul_of_pos_right small (pow_pos ha n)

#print axioms envelope
#print axioms required_uncontrolled_mass
#print axioms power_gap

end BandCheckpoints
