import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
/-! Weak waves beside strong ones.  Each wave has two coordinates q, p.  A strong wave of known strength acts on weak ones by a linear canonical map.
Linear readings: coefficients (u i, v i) in front of (q i, p i); bracket = Σ (u i v' i - v i u' i). -/
open Finset
namespace Mix
variable {n : Type} [Fintype n]
/-- bracket of two linear readings of the helpers -/
def br (u v u' v' : n → ℝ) : ℝ := ∑ i, (u i * v' i - v i * u' i)
/-- spread of a linear reading when every coordinate of every helper has the background spread w, independently -/
def var (w : ℝ) (u v : n → ℝ) : ℝ := w * ∑ i, (u i ^ 2 + v i ^ 2)
theorem br_le (u v u' v' : n → ℝ) : br u v u' v' ^ 2 ≤ (∑ i, (u i ^ 2 + v i ^ 2)) * ∑ i, (u' i ^ 2 + v' i ^ 2) := by
  have h := sum_mul_sq_le_sq_mul_sq (univ : Finset (n ⊕ n)) (Sum.elim u v) (Sum.elim v' (fun i => -u' i))
  simp only [Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr] at h
  have e : br u v u' v' = ∑ i, u i * v' i + ∑ i, v i * -u' i := by
    unfold br; rw [← sum_add_distrib]; exact sum_congr rfl fun _ _ => by ring
  rw [e, sum_add_distrib, sum_add_distrib (f := fun i => u' i ^ 2)]
  calc _ ≤ _ := h
    _ = _ := by simp only [neg_sq]; ring
/-- **Singles exclude each other.**  Two readings, q + (helpers) and p + (helpers), that can stand side by side (total bracket 0) have errors with
product of spreads at least w², whatever the number of helpers and contacts. -/
theorem singles (w : ℝ) (u v u' v' : n → ℝ) (side : 1 + br u v u' v' = 0) : w ^ 2 ≤ var w u v * var w u' v' := by
  have h := br_le u v u' v'
  have e : br u v u' v' = -1 := by linarith
  rw [e] at h
  have : w ^ 2 * 1 ≤ w ^ 2 * ((∑ i, (u i ^ 2 + v i ^ 2)) * ∑ i, (u' i ^ 2 + v' i ^ 2)) := mul_le_mul_of_nonneg_left (by linarith) (sq_nonneg w)
  unfold var; nlinarith [this]
/-- The contact: a strong third wave of strength P, working for a time t; c = cosh(Pt), s = sinh(Pt). -/
structure W where (q p : ℝ)
def a' (c s : ℝ) (a b : W) : W := ⟨c * a.q - s * b.q, c * a.p + s * b.p⟩
def b' (c s : ℝ) (a b : W) : W := ⟨c * b.q - s * a.q, c * b.p + s * a.p⟩
/-- **Comparisons fit.**  Difference of q and sum of p grow together by the same factor c + s, and nothing of the other two combinations enters. -/
theorem compare (c s : ℝ) (a b : W) : (a' c s a b).q - (b' c s a b).q = (c + s) * (a.q - b.q) ∧ (a' c s a b).p + (b' c s a b).p = (c + s) * (a.p + b.p) := by
  constructor <;> simp only [a', b'] <;> ring
theorem rest_shrinks (c s : ℝ) (a b : W) : (a' c s a b).q + (b' c s a b).q = (c - s) * (a.q + b.q) ∧ (a' c s a b).p - (b' c s a b).p = (c - s) * (a.p - b.p) := by
  constructor <;> simp only [a', b'] <;> ring
/-- **The same contact copies.**  The second wave becomes a mirrored copy of the first; its only error is its own old content times c/s. -/
theorem copy (c s : ℝ) (hs : s ≠ 0) (a b : W) : -(b' c s a b).q / s = a.q - c / s * b.q ∧ (b' c s a b).p / s = a.p + c / s * b.p := by
  constructor <;> simp only [b'] <;> field_simp <;> ring
/-- one refresh cycle (gain g² = c², then a splitter that takes the amplitude back): the spread grows by 2(1 - 1/c²)w -/
theorem cycle (c s V w : ℝ) (hc : c ≠ 0) (h : c ^ 2 - s ^ 2 = 1) : (c ^ 2 * V + s ^ 2 * w) / c ^ 2 + (1 - 1 / c ^ 2) * w = V + 2 * (1 - 1 / c ^ 2) * w := by
  have : s ^ 2 = c ^ 2 - 1 := by linarith
  rw [this]; field_simp; ring
#print axioms singles
#print axioms compare
#print axioms copy
#print axioms cycle
end Mix
