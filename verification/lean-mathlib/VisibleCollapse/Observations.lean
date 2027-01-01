import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Order.ConditionallyCompleteLattice.Basic
import Mathlib.Tactic.Linarith

/-!
An overlap criterion for two traces. A single calibration function covers all
query times. Applications use c i j = L * |i - j|. The envelope uses a directed
triangle inequality. Symmetry allows the opposite calibration sign.
-/

namespace VisibleCollapse.Observations

variable {Q : Type*}

/-- The report y could be produced from x with a bounded, drifting offset
and pointwise residual errors. Both inequalities include equality. -/
def Fits (B : ℝ) (e : Q → ℝ) (c : Q → Q → ℝ) (x y : Q → ℝ) : Prop :=
  ∃ a : Q → ℝ,
    (∀ i, -B ≤ a i ∧ a i ≤ B) ∧
    (∀ i j, a i - a j ≤ c i j) ∧
    (∀ i, -e i ≤ y i - x i - a i ∧ y i - x i - a i ≤ e i)

/-- For a symmetric drift bound, all queries admit the same report in
the two worlds iff no single query or pair separates them. -/
theorem overlap_iff (B : ℝ) (e : Q → ℝ) (c : Q → Q → ℝ)
    (hB : 0 ≤ B) (hc : ∀ i j, 0 ≤ c i j)
    (diag : ∀ i, c i i = 0) (symm : ∀ i j, c i j = c j i)
    (tri : ∀ k i j, c k j ≤ c k i + c i j) (f g : Q → ℝ) :
    (∃ y, Fits B e c f y ∧ Fits B e c g y) ↔
    (∀ i, -2 * (B + e i) ≤ g i - f i ∧ g i - f i ≤ 2 * (B + e i)) ∧
    (∀ i j, (g i - f i) - (g j - f j) ≤ 2 * (e i + e j + c i j)) := by
  constructor
  · rintro ⟨y, ⟨a, ha, da, ea⟩, ⟨b, hb, db, eb⟩⟩
    constructor
    · intro i
      constructor <;> linarith only [(ha i).1, (ha i).2, (hb i).1, (hb i).2,
        (ea i).1, (ea i).2, (eb i).1, (eb i).2]
    · intro i j
      linarith only [da i j, db j i, symm i j, (ea i).2, (eb i).1, (ea j).1, (eb j).2]
  · rintro ⟨amp, inc⟩
    let S (i : Q) : Set ℝ :=
      {z | z = -B ∨ ∃ k, z = (g k - f k) / 2 - e k - c k i}
    have ne (i : Q) : (S i).Nonempty := ⟨-B, Or.inl rfl⟩
    have upper (i : Q) (z : ℝ) (hz : z ∈ S i) : z ≤ B := by
      rcases hz with rfl | ⟨k, rfl⟩
      · linarith only [hB]
      · linarith only [(amp k).2, hc k i]
    have bounded (i : Q) : BddAbove (S i) := ⟨B, fun _ hz => upper i _ hz⟩
    let a (i : Q) := sSup (S i)
    have lo (i : Q) : -B ≤ a i :=
      le_csSup (bounded i) (show -B ∈ S i from Or.inl rfl)
    have hi (i : Q) : a i ≤ B := csSup_le (ne i) (upper i)
    have fromBelow (k i : Q) : (g k - f k) / 2 - e k - c k i ≤ a i :=
      le_csSup (bounded i)
        (show (g k - f k) / 2 - e k - c k i ∈ S i from Or.inr ⟨k, rfl⟩)
    have fromAbove (i : Q) : a i ≤ (g i - f i) / 2 + e i := by
      apply csSup_le (ne i)
      intro z hz
      rcases hz with rfl | ⟨k, rfl⟩
      · linarith only [(amp i).1]
      · linarith only [inc k i]
    have drift (i j : Q) : a i - a j ≤ c i j := by
      have h : a i ≤ a j + c i j := by
        apply csSup_le (ne i)
        intro z hz
        rcases hz with rfl | ⟨k, rfl⟩
        · linarith only [lo j, hc i j]
        · linarith only [fromBelow k j, tri k i j]
      linarith only [h]
    refine ⟨fun i => (f i + g i) / 2, ⟨a, fun i => ⟨lo i, hi i⟩, drift, ?_⟩,
      ⟨fun i => -a i, ?_, ?_, ?_⟩⟩
    · intro i
      constructor <;> linarith only [fromBelow i i, diag i, fromAbove i]
    · intro i
      constructor <;> linarith only [lo i, hi i]
    · intro i j
      linarith only [drift j i, symm i j]
    · intro i
      constructor <;> linarith only [fromBelow i i, diag i, fromAbove i]

#print axioms overlap_iff

end VisibleCollapse.Observations
