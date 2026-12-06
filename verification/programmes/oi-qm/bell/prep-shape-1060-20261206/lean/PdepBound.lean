/-
  PdepBound.lean — PREP-SHAPE-1060, plan section 7 step 2: the CHSH bound in terms of the weight
  of setting-dependent response tables (L-a).

  A finite family of response tables `ω : Ω` carries, for each setting pair `(x, y)`, a first-wing
  response `A ω x y` and a second-wing response `B ω x y` in `[-1, 1]`; deterministic `±1` tables
  are the special case. A table is local when `A ω x y` does not depend on `y` and `B ω x y` does
  not depend on `x`. One law `p` on `Ω` is used for every setting pair: measurement independence.

    `chsh_le_two_add_two_pdep`: |E00 + E01 + E10 - E11| ≤ 2 + 2 p_dep, with `p_dep` the weight
    of the non-local tables.
    `chsh_le_two_of_pdep_zero` (control C1): with `p_dep = 0` the bound is 2.
    `chsh_tight_dep` (control C4): a single dependent `±1` table reaches CHSH value 4.

  `chsh_pointwise` is the statement and proof of `OIBridge.Compose868.chsh_pointwise`
  (compose-868-20261206, `ClassicalComposition.lean`), restated here because that module is not a
  target of the `lean-mathlib` package and this file is checked against Mathlib alone.

  Mathematics only: nothing here states which laws OI's preparations generate.
-/
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace OIBridge
namespace PrepShape1060

open Finset

/-- The CHSH bound for numbers in `[-1, 1]` (as `OIBridge.Compose868.chsh_pointwise`). -/
theorem chsh_pointwise {a₀ a₁ b₀ b₁ : ℝ} (ha₀ : |a₀| ≤ 1) (ha₁ : |a₁| ≤ 1) (hb₀ : |b₀| ≤ 1)
    (hb₁ : |b₁| ≤ 1) : |a₀ * b₀ + a₀ * b₁ + a₁ * b₀ - a₁ * b₁| ≤ 2 := by
  have h : a₀ * b₀ + a₀ * b₁ + a₁ * b₀ - a₁ * b₁ = a₀ * (b₀ + b₁) + a₁ * (b₀ - b₁) := by ring
  rw [h]
  calc |a₀ * (b₀ + b₁) + a₁ * (b₀ - b₁)|
      ≤ |a₀ * (b₀ + b₁)| + |a₁ * (b₀ - b₁)| := abs_add_le _ _
    _ = |a₀| * |b₀ + b₁| + |a₁| * |b₀ - b₁| := by rw [abs_mul, abs_mul]
    _ ≤ 1 * |b₀ + b₁| + 1 * |b₀ - b₁| :=
        add_le_add (mul_le_mul_of_nonneg_right ha₀ (abs_nonneg _))
          (mul_le_mul_of_nonneg_right ha₁ (abs_nonneg _))
    _ ≤ 2 := by
        rw [one_mul, one_mul]
        rw [abs_le] at hb₀ hb₁
        rcases abs_cases (b₀ + b₁) with ⟨h1, _⟩ | ⟨h1, _⟩ <;>
          rcases abs_cases (b₀ - b₁) with ⟨h2, _⟩ | ⟨h2, _⟩ <;>
          rw [h1, h2] <;> linarith [hb₀.1, hb₀.2, hb₁.1, hb₁.2]

open Classical

variable {Ω : Type*} [Fintype Ω]

/-- A table is local when neither response depends on the remote setting. -/
def IsLocal (A B : Ω → Fin 2 → Fin 2 → ℝ) (ω : Ω) : Prop :=
  (∀ x, A ω x 0 = A ω x 1) ∧ (∀ y, B ω 0 y = B ω 1 y)

/-- The CHSH value of one table. -/
def chshTab (A B : Ω → Fin 2 → Fin 2 → ℝ) (ω : Ω) : ℝ :=
  A ω 0 0 * B ω 0 0 + A ω 0 1 * B ω 0 1 + A ω 1 0 * B ω 1 0 - A ω 1 1 * B ω 1 1

/-- The correlation at setting pair `(x, y)` under the law `p`. -/
def corr (p : Ω → ℝ) (A B : Ω → Fin 2 → Fin 2 → ℝ) (x y : Fin 2) : ℝ :=
  ∑ ω, p ω * (A ω x y * B ω x y)

/-- The CHSH combination of the correlations. -/
def chsh (p : Ω → ℝ) (A B : Ω → Fin 2 → Fin 2 → ℝ) : ℝ :=
  corr p A B 0 0 + corr p A B 0 1 + corr p A B 1 0 - corr p A B 1 1

/-- The weight of the tables in which some response depends on the remote setting. -/
noncomputable def pdep (p : Ω → ℝ) (A B : Ω → Fin 2 → Fin 2 → ℝ) : ℝ :=
  ∑ ω, if IsLocal A B ω then 0 else p ω

theorem chsh_eq_sum (p : Ω → ℝ) (A B : Ω → Fin 2 → Fin 2 → ℝ) :
    chsh p A B = ∑ ω, p ω * chshTab A B ω := by
  simp only [chsh, corr, chshTab, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun ω _ => ?_
  ring

omit [Fintype Ω] in
theorem abs_chshTab_le (A B : Ω → Fin 2 → Fin 2 → ℝ)
    (hA : ∀ ω x y, |A ω x y| ≤ 1) (hB : ∀ ω x y, |B ω x y| ≤ 1) (ω : Ω) :
    |chshTab A B ω| ≤ if IsLocal A B ω then 2 else 4 := by
  split_ifs with hl
  · obtain ⟨hA', hB'⟩ := hl
    have h : chshTab A B ω = A ω 0 0 * B ω 0 0 + A ω 0 0 * B ω 0 1 + A ω 1 0 * B ω 0 0
        - A ω 1 0 * B ω 0 1 := by
      simp only [chshTab]
      rw [← hA' 0, ← hA' 1, ← hB' 0, ← hB' 1]
    rw [h]
    exact chsh_pointwise (hA _ _ _) (hA _ _ _) (hB _ _ _) (hB _ _ _)
  · have hm : ∀ x y, |A ω x y * B ω x y| ≤ 1 := fun x y => by
      rw [abs_mul]
      exact mul_le_one₀ (hA _ _ _) (abs_nonneg _) (hB _ _ _)
    unfold chshTab
    have h1 := hm 0 0
    have h2 := hm 0 1
    have h3 := hm 1 0
    have h4 := hm 1 1
    calc |A ω 0 0 * B ω 0 0 + A ω 0 1 * B ω 0 1 + A ω 1 0 * B ω 1 0 - A ω 1 1 * B ω 1 1|
        ≤ |A ω 0 0 * B ω 0 0 + A ω 0 1 * B ω 0 1 + A ω 1 0 * B ω 1 0| + |A ω 1 1 * B ω 1 1| :=
          abs_sub _ _
      _ ≤ |A ω 0 0 * B ω 0 0 + A ω 0 1 * B ω 0 1| + |A ω 1 0 * B ω 1 0|
            + |A ω 1 1 * B ω 1 1| := by gcongr; exact abs_add_le _ _
      _ ≤ |A ω 0 0 * B ω 0 0| + |A ω 0 1 * B ω 0 1| + |A ω 1 0 * B ω 1 0|
            + |A ω 1 1 * B ω 1 1| := by gcongr; exact abs_add_le _ _
      _ ≤ 4 := by linarith

/-- L-a: for a measurement-independent law on response tables with responses in `[-1, 1]`, the
CHSH combination is at most `2 + 2 p_dep` in absolute value. -/
theorem chsh_le_two_add_two_pdep (p : Ω → ℝ) (A B : Ω → Fin 2 → Fin 2 → ℝ)
    (hp : ∀ ω, 0 ≤ p ω) (hsum : ∑ ω, p ω = 1)
    (hA : ∀ ω x y, |A ω x y| ≤ 1) (hB : ∀ ω x y, |B ω x y| ≤ 1) :
    |chsh p A B| ≤ 2 + 2 * pdep p A B := by
  rw [chsh_eq_sum]
  calc |∑ ω, p ω * chshTab A B ω|
      ≤ ∑ ω, |p ω * chshTab A B ω| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ ω, p ω * |chshTab A B ω| := by
        refine Finset.sum_congr rfl fun ω _ => ?_
        rw [abs_mul, abs_of_nonneg (hp ω)]
    _ ≤ ∑ ω, p ω * (if IsLocal A B ω then 2 else 4) := by
        refine Finset.sum_le_sum fun ω _ => ?_
        exact mul_le_mul_of_nonneg_left (abs_chshTab_le A B hA hB ω) (hp ω)
    _ = ∑ ω, (2 * p ω + 2 * (if IsLocal A B ω then 0 else p ω)) := by
        refine Finset.sum_congr rfl fun ω _ => ?_
        split_ifs <;> ring
    _ = 2 + 2 * pdep p A B := by
        rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hsum, pdep]
        ring

/-- Control C1: with no weight on dependent tables, the local bound `2`. -/
theorem chsh_le_two_of_pdep_zero (p : Ω → ℝ) (A B : Ω → Fin 2 → Fin 2 → ℝ)
    (hp : ∀ ω, 0 ≤ p ω) (hsum : ∑ ω, p ω = 1)
    (hA : ∀ ω x y, |A ω x y| ≤ 1) (hB : ∀ ω x y, |B ω x y| ≤ 1) (h0 : pdep p A B = 0) :
    |chsh p A B| ≤ 2 := by
  have := chsh_le_two_add_two_pdep p A B hp hsum hA hB
  rw [h0] at this
  linarith

/-- Control C4: a single dependent `±1` table (the second wing flips at `(1, 1)`) has CHSH value
`4`, so the dependent-table bound `4` used above is attained. -/
theorem chsh_tight_dep :
    let A : Unit → Fin 2 → Fin 2 → ℝ := fun _ _ _ => 1
    let B : Unit → Fin 2 → Fin 2 → ℝ := fun _ x y => if x = 1 ∧ y = 1 then -1 else 1
    ¬ IsLocal A B () ∧ chshTab A B () = 4 := by
  intro A B
  refine ⟨fun h => ?_, ?_⟩
  · have := h.2 1
    norm_num [A, B] at this
  · norm_num [chshTab, A, B]

end PrepShape1060
end OIBridge
