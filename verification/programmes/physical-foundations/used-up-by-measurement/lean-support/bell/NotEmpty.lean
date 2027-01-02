/- Example by the opponent of this check (line OX); only this line was added. -/
import Needed
/-! Opponent: all hypotheses of `rounded_bell` hold together in the rounded rule itself and the bound 2 is attained. -/
open MeasureTheory Set
open scoped ENNReal
noncomputable section
namespace ClosedWorld
attribute [local instance] Classical.propDecidable
theorem not_empty {q : ℕ} [NeZero q] (h2 : 2 ≤ q) : ∃ (μ : Measure (Cell → ZMod q × ZMod q)) (_ : IsProbabilityMeasure μ)
    (q' r : Rec Cell (ZMod q × ZMod q) Bool) (x : Bool → ({sA} : Finset Cell) → ZMod q × ZMod q)
    (y : Bool → ({sB} : Finset Cell) → ZMod q × ZMod q),
    Far q'.T q'.R {sB} ∧ Far r.T r.R {sA} ∧ (∀ i j, μ (runs (cont {sA}) (cont {sB}) (x i) (y j)) ≠ 0) ∧
    SameRest μ (cont {sA}) (cont {sB}) (cont (rest (rounded q).law q' r {sA} {sB})) x y ∧
    chsh μ (cont {sA}) (cont {sB}) (q'.val (rounded q).law) (r.val (rounded q).law) x y (true, true) = 2 := by
  have ha : ∀ i j, cont {sA} (marks (q := q) (plain i j)) = col sA i := fun i j => cont_marks _ _ _ (by simp [plain, ab, ba])
  have hb : ∀ i j, cont {sB} (marks (q := q) (plain i j)) = col sB j := fun i j => cont_marks _ _ _ (by simp [plain, ab, ba])
  have ix := col_inj h2 sA
  have iy := col_inj h2 sB
  have fair := quad_fair ha hb ix iy
  refine ⟨quad fun i j => marks (plain i j), inferInstance, look (0, 0, 0), look (10, 0, 0), col sA, col sB,
    by simp [Far, look, dist1], by simp [Far, look, dist1], fun i j => by rw [fair]; simp, fun i j i' j' u => ?_, ?_⟩
  · have e : ∀ i j i' j', cont (rest (rounded q).law (look (0, 0, 0)) (look (10, 0, 0)) {sA} {sB}) (marks (q := q) (plain i j)) =
        cont (rest (rounded q).law (look (0, 0, 0)) (look (10, 0, 0)) {sA} {sB}) (marks (q := q) (plain i' j')) := fun i _ i' _ => by
      funext ⟨v, hv⟩
      have n1 : v ≠ sA := fun h => (rest_free hv).1 (by simp [h])
      have n2 : v ≠ sB := fun h => (rest_free hv).2 (by simp [h])
      have n3 : (v == sA) = false := by simpa using n1
      have n4 : (v == sB) = false := by simpa using n2
      simp [cont, marks, plain, n3, n4]
    have k := quad_runs ha hb ix iy
    rw [fair, fair, k, k]
    simp only [mem_preimage, mem_singleton_iff]
    rw [e i j i' j']
  · have v1 : ∀ i j, (look (0, 0, 0)).val (rounded q).law (marks (plain i j)) = true := fun i j => by
      rw [look_marks h2]; simp [plain, oa, ob]
    have v2 : ∀ i j, (look (10, 0, 0)).val (rounded q).law (marks (plain i j)) = true := fun i j => by
      rw [look_marks h2]; simp [plain, ca, cb]
    have c : ∀ i j, corr (quad fun i j => marks (q := q) (plain i j)) (cont {sA}) (cont {sB}) ((look (0, 0, 0)).val (rounded q).law)
        ((look (10, 0, 0)).val (rounded q).law) (col sA i) (col sB j) = 1 := by
      intro i j
      unfold corr
      rw [quad_int, quad_int]
      simp only [ind, ha, hb, ix.eq_iff, iy.eq_iff, v1, v2, sg]
      cases i <;> cases j <;> norm_num
    unfold chsh
    simp_rw [c]
    norm_num
end ClosedWorld
#print axioms ClosedWorld.not_empty
