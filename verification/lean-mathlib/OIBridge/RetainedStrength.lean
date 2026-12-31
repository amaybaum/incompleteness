import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# A retained record and later correlations

One wing (far) applies a setting and records a sign `q`.  The other wing (near) carries out one fixed procedure: it retains a
sign `t` and later obtains a sign `w`.  `corr μ f g` is the mean of the product of two signs under the weights `μ`.

* `pair_bound` : for two far settings with laws `μ₀`, `μ₁`,
  `⟨q t⟩₀ + ⟨q w⟩₀ + ⟨q t⟩₁ - ⟨q w⟩₁ ≤ 2 + ⟨t w⟩₀ - ⟨t w⟩₁`.
* `budget_of_gap` : if at the far setting `(c, s)`, `c² + s² = 1`, the mean of `q t` is `G c` and the mean of `q w` is `V s`, and
  `⟨t w⟩` differs between two far settings by at most `2 D`, then `G² + V² ≤ (1 + D)²`.
* `budget_iff` : laws with these means and with `⟨t w⟩` the same for all far settings exist if and only if `G² + V² ≤ 1`.
* `two_settings`, `near_first` : the same with two far settings only, `G c + V s ≤ 1 + D`; if `t` and `w` are functions of a
  microstate whose law does not depend on the far setting, `D = 0`.  With `c : s = G : V` this gives `G² + V² ≤ 1`.
-/
namespace RetainedStrength
open Finset

/-- the sign of a digit -/
def sgn (b : Bool) : ℝ := if b then -1 else 1
/-- mean of the product of two signs -/
def corr {Z : Type*} [Fintype Z] (μ : Z → ℝ) (f g : Z → Bool) : ℝ := ∑ z, μ z * (sgn (f z) * sgn (g z))

theorem point_plus (m : ℝ) (h : 0 ≤ m) (q t w : Bool) :
    m * (sgn q * sgn t) + m * (sgn q * sgn w) ≤ m + m * (sgn t * sgn w) := by
  cases q <;> cases t <;> cases w <;> simp [sgn] <;> linarith
theorem point_minus (m : ℝ) (h : 0 ≤ m) (q t w : Bool) :
    m * (sgn q * sgn t) - m * (sgn q * sgn w) ≤ m - m * (sgn t * sgn w) := by
  cases q <;> cases t <;> cases w <;> simp [sgn] <;> linarith

section
variable {Z : Type*} [Fintype Z]

theorem pair_bound (μ₀ μ₁ : Z → ℝ) (p₀ : ∀ z, 0 ≤ μ₀ z) (p₁ : ∀ z, 0 ≤ μ₁ z) (o₀ : ∑ z, μ₀ z = 1) (o₁ : ∑ z, μ₁ z = 1)
    (q₀ t₀ w₀ q₁ t₁ w₁ : Z → Bool) :
    corr μ₀ q₀ t₀ + corr μ₀ q₀ w₀ + corr μ₁ q₁ t₁ - corr μ₁ q₁ w₁ ≤ 2 + corr μ₀ t₀ w₀ - corr μ₁ t₁ w₁ := by
  have h₀ := sum_le_sum fun z (_ : z ∈ univ) => point_plus (μ₀ z) (p₀ z) (q₀ z) (t₀ z) (w₀ z)
  have h₁ := sum_le_sum fun z (_ : z ∈ univ) => point_minus (μ₁ z) (p₁ z) (q₁ z) (t₁ z) (w₁ z)
  simp only [sum_add_distrib, sum_sub_distrib, o₀, o₁] at h₀ h₁
  unfold corr; linarith

/-- Two far settings `(c, s)` and `(c, -s)`. -/
theorem two_settings (G V D c s : ℝ) (μ₀ μ₁ : Z → ℝ) (p₀ : ∀ z, 0 ≤ μ₀ z) (p₁ : ∀ z, 0 ≤ μ₁ z) (o₀ : ∑ z, μ₀ z = 1)
    (o₁ : ∑ z, μ₁ z = 1) (q₀ t₀ w₀ q₁ t₁ w₁ : Z → Bool)
    (r₀ : corr μ₀ q₀ t₀ = G * c) (r₁ : corr μ₁ q₁ t₁ = G * c) (l₀ : corr μ₀ q₀ w₀ = V * s) (l₁ : corr μ₁ q₁ w₁ = V * -s)
    (gap : corr μ₀ t₀ w₀ - corr μ₁ t₁ w₁ ≤ 2 * D) : G * c + V * s ≤ 1 + D := by
  have b := pair_bound μ₀ μ₁ p₀ p₁ o₀ o₁ q₀ t₀ w₀ q₁ t₁ w₁
  rw [r₀, r₁, l₀, l₁] at b; linarith

/-- The near procedure is complete before the far setting is applied: `t` and `w` are functions of a microstate `z` whose law `μ` is
the same for both settings.  No hypothesis on signals enters. -/
theorem near_first (G V c s : ℝ) (μ : Z → ℝ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (q₀ q₁ t w : Z → Bool)
    (r₀ : corr μ q₀ t = G * c) (r₁ : corr μ q₁ t = G * c) (l₀ : corr μ q₀ w = V * s) (l₁ : corr μ q₁ w = V * -s) :
    G * c + V * s ≤ 1 := by
  have := two_settings G V 0 c s μ μ pos pos one one q₀ t w q₁ t w r₀ r₁ l₀ l₁ (by simp)
  linarith

theorem budget_of_gap (G V D : ℝ) (μ : ℝ → ℝ → Z → ℝ) (q t w : ℝ → ℝ → Z → Bool)
    (pos : ∀ c s, c ^ 2 + s ^ 2 = 1 → ∀ z, 0 ≤ μ c s z) (one : ∀ c s, c ^ 2 + s ^ 2 = 1 → ∑ z, μ c s z = 1)
    (rec : ∀ c s, c ^ 2 + s ^ 2 = 1 → corr (μ c s) (q c s) (t c s) = G * c)
    (later : ∀ c s, c ^ 2 + s ^ 2 = 1 → corr (μ c s) (q c s) (w c s) = V * s)
    (gap : ∀ c s, c ^ 2 + s ^ 2 = 1 → corr (μ c s) (t c s) (w c s) - corr (μ c (-s)) (t c (-s)) (w c (-s)) ≤ 2 * D) :
    G ^ 2 + V ^ 2 ≤ (1 + D) ^ 2 := by
  rcases (add_nonneg (sq_nonneg G) (sq_nonneg V)).eq_or_lt with h0 | h0
  · rw [← h0]; positivity
  set r := Real.sqrt (G ^ 2 + V ^ 2) with hr
  have rp : 0 < r := Real.sqrt_pos.mpr h0
  have rr : r ^ 2 = G ^ 2 + V ^ 2 := Real.sq_sqrt h0.le
  have u : (G / r) ^ 2 + (V / r) ^ 2 = 1 := by field_simp; exact rr.symm
  have u' : (G / r) ^ 2 + (-(V / r)) ^ 2 = 1 := by rw [neg_sq]; exact u
  have b := two_settings G V D (G / r) (V / r) _ _ (pos _ _ u) (pos _ _ u') (one _ _ u) (one _ _ u') _ _ _ _ _ _
    (rec _ _ u) (rec _ _ u') (later _ _ u) (later _ _ u') (gap _ _ u)
  have e : G * (G / r) + V * (V / r) = r := by field_simp; exact rr.symm
  rw [e] at b
  rw [← rr]; exact pow_le_pow_left₀ rp.le b 2
end

/-- the table that reaches the bound -/
noncomputable def table (G V c s : ℝ) (z : Bool × Bool × Bool) : ℝ :=
  (1 + sgn z.1 * sgn z.2.1 * (G * c) + sgn z.1 * sgn z.2.2 * (V * s)) / 8

theorem table_nonneg (G V c s : ℝ) (h : G ^ 2 + V ^ 2 ≤ 1) (u : c ^ 2 + s ^ 2 = 1) (z : Bool × Bool × Bool) : 0 ≤ table G V c s z := by
  have key : ∀ x y : ℝ, x ^ 2 = 1 → y ^ 2 = 1 → 0 ≤ 1 + x * (G * c) + y * (V * s) := by
    intro x y hx hy
    nlinarith [sq_nonneg (G + x * c), sq_nonneg (V + y * s), mul_comm x (G * c)]
  have sq : ∀ a b : Bool, (sgn a * sgn b) ^ 2 = 1 := by intro a b; cases a <;> cases b <;> norm_num [sgn]
  unfold table
  have := key _ _ (sq z.1 z.2.1) (sq z.1 z.2.2)
  positivity

/-- **Exact range.**  `G² + V² ≤ 1` is necessary (`mp`) and sufficient (`mpr`). -/
theorem budget_iff (G V : ℝ) :
    (∃ P : ℝ → ℝ → Bool × Bool × Bool → ℝ, ∀ c s, c ^ 2 + s ^ 2 = 1 →
      (∀ z, 0 ≤ P c s z) ∧ ∑ z, P c s z = 1 ∧ corr (P c s) (fun z => z.1) (fun z => z.2.1) = G * c ∧
      corr (P c s) (fun z => z.1) (fun z => z.2.2) = V * s ∧
      ∀ c' s', c' ^ 2 + s' ^ 2 = 1 → corr (P c s) (fun z => z.2.1) (fun z => z.2.2) = corr (P c' s') (fun z => z.2.1) (fun z => z.2.2))
    ↔ G ^ 2 + V ^ 2 ≤ 1 := by
  constructor
  · rintro ⟨P, h⟩
    have := budget_of_gap G V 0 P (fun _ _ z => z.1) (fun _ _ z => z.2.1) (fun _ _ z => z.2.2)
      (fun c s u => (h c s u).1) (fun c s u => (h c s u).2.1) (fun c s u => (h c s u).2.2.1) (fun c s u => (h c s u).2.2.2.1)
      (fun c s u => by rw [(h c s u).2.2.2.2 c (-s) (by rw [neg_sq]; exact u)]; simp)
    simpa using this
  · intro h
    refine ⟨table G V, fun c s u => ⟨table_nonneg G V c s h u, ?_, ?_, ?_, fun c' s' _ => ?_⟩⟩ <;>
      simp only [corr, table, Fintype.sum_prod_type, Fintype.sum_bool, sgn, if_true, Bool.false_eq_true, if_false] <;> ring

/-- in the table the near pair `(t, w)` is uniform for every far setting -/
theorem table_near_uniform (G V c s : ℝ) (t w : Bool) : ∑ q, table G V c s (q, t, w) = 1 / 4 := by
  cases t <;> cases w <;> simp only [table, Fintype.sum_bool, sgn, if_true, Bool.false_eq_true, if_false] <;> ring

end RetainedStrength
#print axioms RetainedStrength.pair_bound
#print axioms RetainedStrength.two_settings
#print axioms RetainedStrength.budget_of_gap
#print axioms RetainedStrength.near_first
#print axioms RetainedStrength.budget_iff
#print axioms RetainedStrength.table_near_uniform
