import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Collective readout on a finite product

All expectations are uniform on the indicated finite factors. A repeated
coordinate in an integrand denotes the very same draw. The two calibrations
use one table. The scoring rules and which variables are held are inputs.
-/

noncomputable section
namespace CollectiveReadout

open scoped BigOperators
open Finset

set_option autoImplicit false

/-- The sign convention of JointRealization.Sign. -/
def IsSign (x : ℝ) : Prop := x = 1 ∨ x = -1

variable {U V : Type*} (F : U → V → ℝ)

def SignTable : Prop := ∀ u v, IsSign (F u v)

variable [Fintype U] [Fintype V]

def Centered : Prop := (𝔼 u, 𝔼 v, F u v) = 0
def row (u : U) : ℝ := 𝔼 v, F u v
def col (v : V) : ℝ := 𝔼 u, F u v
def gain : ℝ := 𝔼 u, |row F u|

/-- Reread the label after drawing a fresh row at fixed column. -/
def reread : ℝ := 𝔼 u, 𝔼 v, 𝔼 u', F u v * F u' v
def loss : ℝ := 1 - reread F

def score (D : U → ℝ) : ℝ := 𝔼 u, 𝔼 v, D u * F u v
def best (u : U) : ℝ := if 0 ≤ row F u then 1 else -1

theorem score_le_gain (D : U → ℝ) (hD : ∀ u, IsSign (D u)) : score F D ≤ gain F := by
  refine expect_le_expect fun u _ => ?_
  rw [← mul_expect]
  change D u * row F u ≤ |row F u|
  rcases hD u with h | h
  · rw [h, one_mul]
    exact le_abs_self _
  · rw [h, neg_one_mul]
    exact neg_le_abs _

theorem best_attains : (∀ u, IsSign (best F u)) ∧ score F (best F) = gain F := by
  constructor
  · intro u
    unfold best IsSign
    split <;> simp
  · refine expect_congr rfl fun u _ => ?_
    rw [← mul_expect]
    change best F u * row F u = |row F u|
    unfold best
    split
    · rename_i h
      rw [one_mul, abs_of_nonneg h]
    · rename_i h
      rw [neg_one_mul, abs_of_neg (lt_of_not_ge h)]

/-- The conjugate score is the mean square of the column projection. -/
theorem reread_eq : reread F = 𝔼 v, (col F v) ^ 2 := by
  unfold reread
  rw [expect_comm]
  refine expect_congr rfl fun v _ => ?_
  rw [sq, col, Fintype.expect_mul_expect]

variable [Nonempty U] [Nonempty V]

/-- Binary success normalization, the specialization of TheoremG.gain at two. -/
theorem score_eq (hF : SignTable F) (D : U → ℝ) (hD : ∀ u, IsSign (D u)) :
    score F D = 2 * (𝔼 u, 𝔼 v, if D u = F u v then (1 : ℝ) else 0) - 1 := by
  have h (u : U) (v : V) :
      D u * F u v = 2 * (if D u = F u v then (1 : ℝ) else 0) - 1 := by
    rcases hF u v with h₁ | h₁ <;> rcases hD u with h₂ | h₂ <;> rw [h₁, h₂] <;> norm_num
  simp only [score, h, expect_sub_distrib, Fintype.expect_const, ← mul_expect]

omit [Nonempty V] in
/-- The centered real inequality uses the same complement on both rows. -/
theorem gain_le_variation (hc : Centered F) :
    gain F ≤ 𝔼 u, 𝔼 v, 𝔼 u', |F u v - F u' v| := by
  refine expect_le_expect fun u _ => ?_
  have h : (𝔼 v, 𝔼 u', (F u v - F u' v)) = row F u := by
    have hz : (𝔼 v, 𝔼 u', F u' v) = 0 := by
      rw [expect_comm]
      exact hc
    simp only [expect_sub_distrib, Fintype.expect_const, hz, sub_zero, row]
  rw [← h]
  exact (abs_expect_le _ _).trans (expect_le_expect fun _ _ => abs_expect_le _ _)

theorem loss_eq (hF : SignTable F) :
    loss F = (𝔼 u, 𝔼 v, 𝔼 u', |F u v - F u' v|) ∧
    loss F = 2 * (𝔼 u, 𝔼 v, 𝔼 u', if F u v ≠ F u' v then (1 : ℝ) else 0) := by
  have h (u u' : U) (v : V) :
      |F u v - F u' v| = 1 - F u v * F u' v ∧
      1 - F u v * F u' v = 2 * (if F u v ≠ F u' v then (1 : ℝ) else 0) := by
    rcases hF u v with h₁ | h₁ <;> rcases hF u' v with h₂ | h₂ <;> rw [h₁, h₂] <;> norm_num
  constructor
  · simp only [fun u u' v => (h u u' v).1, expect_sub_distrib, Fintype.expect_const,
      loss, reread]
  · calc
      loss F = 𝔼 u, 𝔼 v, 𝔼 u', (1 - F u v * F u' v) := by
        simp only [expect_sub_distrib, Fintype.expect_const, loss, reread]
      _ = _ := by simp only [fun u u' v => (h u u' v).2, ← mul_expect]

/-- Additive obstruction for every balanced sign table on a finite product. -/
theorem additive_bound (hc : Centered F) (hF : SignTable F) : gain F ≤ loss F :=
  (gain_le_variation F hc).trans_eq (loss_eq F hF).1.symm

/-! ## Orthogonal projections -/

def mixed (u : U) (v : V) : ℝ := F u v - row F u - col F v

theorem projections (hc : Centered F) :
    (∀ u, (𝔼 v, mixed F u v) = 0) ∧ (∀ v, (𝔼 u, mixed F u v) = 0) ∧
    (𝔼 u, 𝔼 v, row F u * col F v) = 0 := by
  have ha : (𝔼 u, row F u) = 0 := hc
  have hb : (𝔼 v, col F v) = 0 := by
    unfold col
    rw [expect_comm]
    exact hc
  refine ⟨fun u => ?_, fun v => ?_, ?_⟩
  · unfold mixed
    rw [expect_sub_distrib, hb, expect_sub_distrib, Fintype.expect_const, row, sub_self, sub_zero]
  · unfold mixed
    rw [expect_sub_distrib, Fintype.expect_const, expect_sub_distrib, ha, sub_zero, col, sub_self]
  · rw [← Fintype.expect_mul_expect, ha, zero_mul]

/-- The squared norms of the two projections and the orthogonal remainder. -/
theorem projection_identity (hc : Centered F) :
    (𝔼 u, (row F u) ^ 2) + (𝔼 v, (col F v) ^ 2) + (𝔼 u, 𝔼 v, (mixed F u v) ^ 2)
      = 𝔼 u, 𝔼 v, (F u v) ^ 2 := by
  obtain ⟨hu, hv, hab⟩ := projections F hc
  have haw : (𝔼 u, 𝔼 v, row F u * mixed F u v) = 0 := by
    simp only [← mul_expect, hu, mul_zero, Fintype.expect_const]
  have hbw : (𝔼 u, 𝔼 v, col F v * mixed F u v) = 0 := by
    rw [expect_comm]
    simp only [← mul_expect, hv, mul_zero, Fintype.expect_const]
  have expand (u : U) (v : V) : F u v ^ 2 =
      row F u ^ 2 + col F v ^ 2 + mixed F u v ^ 2 +
      2 * (row F u * col F v + row F u * mixed F u v + col F v * mixed F u v) := by
    unfold mixed
    ring
  simp only [expand, expect_add_distrib, Fintype.expect_const, ← mul_expect _ _ (2 : ℝ),
    hab, haw, hbw, add_zero, mul_zero]

omit [Nonempty V] in
theorem gain_sq_le : gain F ^ 2 ≤ 𝔼 u, row F u ^ 2 := by
  simpa only [gain, mul_one, sq_abs, one_pow, Fintype.expect_const] using
    expect_mul_sq_le_sq_mul_sq univ (fun u => |row F u|) (fun _ => (1 : ℝ))

/-- Quadratic bound from the two projections and Cauchy–Schwarz. -/
theorem quadratic_bound (hc : Centered F) (hF : SignTable F) :
    gain F ^ 2 + reread F ≤ 1 := by
  have hf (u : U) (v : V) : F u v ^ 2 = 1 := by
    rcases hF u v with h | h <;> rw [h] <;> norm_num
  have hw : 0 ≤ 𝔼 u, 𝔼 v, mixed F u v ^ 2 :=
    expect_nonneg fun _ _ => expect_nonneg fun _ _ => sq_nonneg _
  have he := projection_identity F hc
  simp only [hf, Fintype.expect_const] at he
  rw [reread_eq]
  linarith only [he, hw, gain_sq_le F]

end CollectiveReadout

#print axioms CollectiveReadout.score_le_gain
#print axioms CollectiveReadout.best_attains
#print axioms CollectiveReadout.reread_eq
#print axioms CollectiveReadout.score_eq
#print axioms CollectiveReadout.gain_le_variation
#print axioms CollectiveReadout.loss_eq
#print axioms CollectiveReadout.additive_bound
#print axioms CollectiveReadout.projections
#print axioms CollectiveReadout.projection_identity
#print axioms CollectiveReadout.gain_sq_le
#print axioms CollectiveReadout.quadratic_bound
