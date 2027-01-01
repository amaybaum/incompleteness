import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
Alternating threshold events on one emitter. The budget bounds absolute changes
between consecutive output values. Geometry and the physical origin of the
budget are outside these statements.
-/

namespace VisibleCollapse.Scales

def Alternates (p : ℕ → ℝ) : Prop :=
  ∀ i, (p i = 1 ∧ p (i+1) = -1) ∨ (p i = -1 ∧ p (i+1) = 1)

def Tracks (p m y : ℕ → ℝ) : Prop :=
  ∀ i, |y i - p i| ≤ 1 - m i

theorem change_lower {p m y : ℕ → ℝ} (hp : Alternates p) (hy : Tracks p m y)
    (i : ℕ) : m i + m (i+1) ≤ |y (i+1) - y i| := by
  obtain ⟨a, b⟩ := abs_le.mp (hy i)
  obtain ⟨c, d⟩ := abs_le.mp (hy (i+1))
  have h := le_abs_self (y (i+1) - y i)
  have k := neg_le_abs (y (i+1) - y i)
  rcases hp i with ⟨u, v⟩ | ⟨u, v⟩ <;> linarith

/-- A single choice of the output sequence attains all interval bounds together. -/
theorem capacity_iff {p m : ℕ → ℝ} (hp : Alternates p)
    (hm : ∀ i, 0 ≤ m i ∧ m i ≤ 1) (capacity : ℕ → ℝ) :
    (∃ y, Tracks p m y ∧ ∀ i, |y (i+1) - y i| ≤ capacity i) ↔
    ∀ i, m i + m (i+1) ≤ capacity i := by
  constructor
  · rintro ⟨y, hy, h⟩ i
    exact (change_lower hp hy i).trans (h i)
  · intro h
    refine ⟨fun i => p i * m i, ?_, ?_⟩
    · intro i
      change |p i * m i - p i| ≤ 1 - m i
      apply abs_le.mpr
      obtain ⟨_, a⟩ := hm i
      rcases hp i with ⟨u, _⟩ | ⟨u, _⟩ <;> rw [u] <;> constructor <;> linarith
    · intro i
      change |p (i+1) * m (i+1) - p i * m i| ≤ capacity i
      apply abs_le.mpr
      have a := (hm i).1
      have b := (hm (i+1)).1
      have c := h i
      rcases hp i with ⟨u, v⟩ | ⟨u, v⟩ <;> rw [u, v] <;> constructor <;> linarith

/-- For a fixed positive margin a bounded cumulative budget limits the number
of successive transitions. No assumption on the internal scheduling is used. -/
theorem prefix_cost {p m y clock : ℕ → ℝ} {r : ℝ}
    (hp : Alternates p) (hy : Tracks p m y) (hr : ∀ i, r ≤ m i)
    (hc : ∀ i, |y (i+1) - y i| ≤ clock (i+1) - clock i)
    (n : ℕ) : (n : ℝ) * (2 * r) ≤ clock n - clock 0 := by
  induction n with
  | zero => simp
  | succ i ih =>
    have h := (change_lower hp hy i).trans (hc i)
    rw [Nat.cast_succ]
    linarith [hr i, hr (i+1)]

#print axioms change_lower
#print axioms capacity_iff
#print axioms prefix_cost

end VisibleCollapse.Scales
