import Mathlib.Topology.Compactness.Compact
import Mathlib.Data.Real.Basic

/-!
The space X consists of comparisons that must be resolved. Applications use
ordered pairs at distance at least a chosen tolerance, and gap = absolute
tidal contrast. The hypothesis on strict superlevel sets allows lower
semicontinuous gaps. No modulus or sampling cost is assumed.
-/
namespace VisibleCollapse.Resolution

theorem finite_margin {X Q : Type*} [TopologicalSpace X]
    (K : Set X) (compact : IsCompact K) (gap : Q → X → ℝ)
    (opens : ∀ q a, IsOpen {x | a < gap q x})
    (sep : ∀ x ∈ K, ∃ q, 0 < gap q x) :
    ∃ (T : Finset Q) (b : ℝ), 0 < b ∧ ∀ x ∈ K, ∃ q ∈ T, b < gap q x := by
  classical
  let I := Q × {a : ℝ // 0 < a}
  let U : I → Set X := fun i => {x | i.2.val < gap i.1 x}
  have covers : K ⊆ ⋃ i, U i := by
    intro x hx
    obtain ⟨q, hq⟩ := sep x hx
    obtain ⟨a, ha, hab⟩ := exists_between hq
    exact Set.mem_iUnion.mpr ⟨(q, ⟨a, ha⟩), hab⟩
  obtain ⟨s, hs⟩ := compact.elim_finite_subcover U (fun i => opens i.1 i.2.val) covers
  have lower (t : Finset I) : ∃ b : ℝ, 0 < b ∧ ∀ i ∈ t, b ≤ i.2.val := by
    induction t using Finset.induction_on with
    | empty => exact ⟨1, zero_lt_one, by simp⟩
    | @insert i t _ ih =>
      obtain ⟨a, ha, ht⟩ := ih
      refine ⟨min a i.2.val, lt_min ha i.2.property, ?_⟩
      intro j hj
      rcases Finset.mem_insert.mp hj with h | h
      · subst j
        exact min_le_right _ _
      · exact (min_le_left _ _).trans (ht j h)
  obtain ⟨b, hb, low⟩ := lower s
  refine ⟨s.image (fun i => i.1), b, hb, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := Set.mem_iUnion.mp (hs hx)
  obtain ⟨his, hu⟩ := Set.mem_iUnion.mp hi
  exact ⟨i.1, Finset.mem_image.mpr ⟨i, his, rfl⟩, lt_of_le_of_lt (low i his) hu⟩

#print axioms VisibleCollapse.Resolution.finite_margin
end VisibleCollapse.Resolution
