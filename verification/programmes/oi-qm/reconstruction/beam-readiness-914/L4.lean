import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith

/-!
# A single delivered fraction for an entire weighted population

Each row has two positive full-port drives. The table records both
inclusive comparisons on the original drive scale. A test can inspect
any of the four cells. The finite set of candidate fractions includes
each in-range cut as the midpoint of a pair of equal cuts.
-/

noncomputable section
namespace CommonPhase

structure Row where
  g₀ : ℝ
  g₁ : ℝ
  A₀ : ℝ
  A₁ : ℝ
  pos₀ : 0 < A₀
  pos₁ : 0 < A₁

def a (r : Row) := r.g₀ / r.A₀
def b (r : Row) := 1 - r.g₁ / r.A₁

theorem rise (r : Row) (t : ℝ) : r.g₀ ≤ r.A₀ * t ↔ a r ≤ t := by
  rw [a, div_le_iff₀ r.pos₀, mul_comm r.A₀]

theorem fall (r : Row) (t : ℝ) : r.g₁ ≤ r.A₁ * (1 - t) ↔ t ≤ b r := by
  rw [b, le_sub_comm, div_le_iff₀ r.pos₁, mul_comm r.A₁]

/-- One midpoint preserves every weak comparison in either direction. -/
theorem bracket (K : Finset ℝ) (z : 0 ∈ K) (e : 1 ∈ K) (t : ℝ)
    (ht : 0 ≤ t) (th : t ≤ 1) :
    ∃ l ∈ K, ∃ u ∈ K, 0 ≤ l ∧ l ≤ u ∧ u ≤ 1 ∧
      ∀ c ∈ K, (c ≤ t ↔ c ≤ (l + u) / 2) ∧ (t ≤ c ↔ (l + u) / 2 ≤ c) := by
  let L := K.filter (· ≤ t)
  let U := K.filter (t ≤ ·)
  have hL : 0 ∈ L := Finset.mem_filter.mpr ⟨z, ht⟩
  have hU : 1 ∈ U := Finset.mem_filter.mpr ⟨e, th⟩
  let l := L.max' ⟨0, hL⟩
  let u := U.min' ⟨1, hU⟩
  have ml : l ∈ K ∧ l ≤ t := Finset.mem_filter.mp (L.max'_mem ⟨0, hL⟩)
  have mu : u ∈ K ∧ t ≤ u := Finset.mem_filter.mp (U.min'_mem ⟨1, hU⟩)
  refine ⟨l, ml.1, u, mu.1, L.le_max' 0 hL, ml.2.trans mu.2, U.min'_le 1 hU, ?_⟩
  intro c hc
  have left (h : c ≤ t) : c ≤ l := L.le_max' c (Finset.mem_filter.mpr ⟨hc, h⟩)
  have right (h : t ≤ c) : u ≤ c := U.min'_le c (Finset.mem_filter.mpr ⟨hc, h⟩)
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩⟩
  · linarith only [left h, ml.2, mu.2]
  · rcases le_total c t with k | k
    · exact k
    · linarith only [right k, h, ml.2, mu.2]
  · linarith only [right h, ml.2, mu.2]
  · rcases le_total t c with k | k
    · exact k
    · linarith only [left k, h, ml.2, mu.2]

variable {ι : Type*} (I : Finset ι) (r : ι → Row) (w : ι → ℝ)

def cuts : Finset ℝ :=
  insert 0 (insert 1 (I.image (fun i => a (r i)) ∪ I.image (fun i => b (r i))))

def contribution (p q : Prop) (weight : ℝ) (x y : Bool) : ℝ := by
  classical
  exact if (p ↔ x = true) ∧ (q ↔ y = true) then weight else 0

def table (t : ℝ) (x y : Bool) : ℝ :=
  ∑ i ∈ I, contribution ((r i).g₀ ≤ (r i).A₀ * t)
    ((r i).g₁ ≤ (r i).A₁ * (1 - t)) (w i) x y

/-- In particular take the test to be a breach of either cell budget. -/
theorem aggregate (test : (Bool → Bool → ℝ) → Prop) :
    (∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ test (table I r w t)) ↔
      ∃ l ∈ cuts I r, ∃ u ∈ cuts I r, 0 ≤ l ∧ l ≤ u ∧ u ≤ 1 ∧
        test (table I r w ((l + u) / 2)) := by
  constructor
  · rintro ⟨t, ht, th, pass⟩
    obtain ⟨l, hl, u, hu, lo, lu, up, same⟩ :=
      bracket (cuts I r) (by simp [cuts]) (by simp [cuts]) t ht th
    refine ⟨l, hl, u, hu, lo, lu, up, ?_⟩
    have eq : table I r w t = table I r w ((l + u) / 2) := by
      funext x y
      apply Finset.sum_congr rfl
      intro i hi
      have ca : a (r i) ∈ cuts I r := Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
        (Finset.mem_union.mpr (Or.inl (Finset.mem_image_of_mem (fun j => a (r j)) hi))))
      have cb : b (r i) ∈ cuts I r := Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
        (Finset.mem_union.mpr (Or.inr (Finset.mem_image_of_mem (fun j => b (r j)) hi))))
      simp only [rise, fall, (same _ ca).1, (same _ cb).2]
    exact eq ▸ pass
  · rintro ⟨l, _, u, _, lo, lu, up, pass⟩
    exact ⟨(l + u) / 2, by linarith only [lo, lu], by linarith only [lu, up], pass⟩

#print axioms rise
#print axioms fall
#print axioms bracket
#print axioms aggregate

end CommonPhase
end
