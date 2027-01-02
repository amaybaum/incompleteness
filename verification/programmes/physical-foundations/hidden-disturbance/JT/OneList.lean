/-! JT.  One statement behind several limits.  `NoList` is A2's (Joint.lean), repeated here.  true = minus, products are xor.  Core Lean. -/
namespace JT
def par : List Bool → Bool := List.foldr (· ^^ ·) false
def NoList {Q ι : Type _} (run : ι → List Q) (want : ι → Bool) : Prop := ∀ v : Q → Bool, ∃ c, par ((run c).map v) ≠ want c
/-- S ≤ 2: far letters 0 1, near letters 2 3; four runs of two questions. -/
theorem far_pairs : NoList (fun c : Fin 4 => [[0,2],[0,3],[1,2],[1,3]][c]) (fun c => [false,false,false,true][c] : Fin 4 → Bool) (Q := Fin 4) := by
  intro v; apply Classical.byContradiction; intro n
  have h : ∀ c : Fin 4, _ = _ := fun c => Classical.byContradiction fun k => n ⟨c, k⟩
  have a : (v 0 ^^ (v 2 ^^ false)) = false := h 0
  have b : (v 0 ^^ (v 3 ^^ false)) = false := h 1
  have c : (v 1 ^^ (v 2 ^^ false)) = false := h 2
  have d : (v 1 ^^ (v 3 ^^ false)) = true := h 3
  revert a b c d; generalize v 0 = p; generalize v 1 = q; generalize v 2 = r; generalize v 3 = s
  revert p q r s; decide
/-- **Whoever holds a fixed list errs for certain in a whole run.**  cases: what run c shows in each single case.  If products are right in all cases of all runs, then in some run every case departs from the list. -/
theorem whole_run {Q ι : Type _} {run : ι → List Q} {want : ι → Bool} (n : NoList run want) (v : Q → Bool) (cases : ι → List (List Bool))
    (right : ∀ c, ∀ x ∈ cases c, par x = want c) : ∃ c, ∀ x ∈ cases c, x ≠ (run c).map v := by
  obtain ⟨c, h⟩ := n v
  exact ⟨c, fun x m e => h (by rw [← e]; exact right c x m)⟩
end JT
#print axioms JT.far_pairs
#print axioms JT.whole_run
