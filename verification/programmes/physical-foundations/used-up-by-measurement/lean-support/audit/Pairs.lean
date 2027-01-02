import TwoCopies
/-! Two remarks on the premises of OX's `quadratic`, with OX's own definitions. -/
namespace TwoCopies
/-- **Equal pairs are needed, and without them nothing below 4 is left for one pair:** S = 4 beside two carriers that answer like independent coins. -/
theorem four_beside_coins : ∃ W : Exps, W.Indep ∧ W.Sum ∧ W.Silent ∧ W.S = 4 ∧ W.S' = 0 := by
  refine ⟨mk (box 1) (fun _ _ => 0) (fun _ _ _ => 0) (fun _ _ _ => 0) (fun _ _ => 0)
    (by intro a b; cases a <;> cases b <;> simp [box]) (by intro a b; simp)
    (by intro a b b' s s'; cases a <;> cases b <;> cases s <;> norm_num [box])
    (by intro b b' s s'; norm_num), mk_indep fun _ _ _ => by simp, mk_sum fun _ _ _ => rfl, mk_silent fun _ _ _ => rfl, ?_, ?_⟩
  · simp only [Exps.S, mk_c, box]; norm_num
  · simp only [Exps.S', mk_c']; norm_num
/-- **The premises alone are ordinary:** carriers that always answer +1 meet all of them, equal pairs included, with S = 2. -/
theorem ordinary_meets_all : ∃ W : Exps, W.Indep ∧ W.Sum ∧ W.Silent ∧ W.P' = W.P ∧ W.S = 2 := by
  refine ⟨mk (fun _ _ => 1) (fun _ _ => 1) (fun _ _ _ => 1) (fun _ _ _ => 1) (fun _ _ => 1)
    (by intro a b; simp) (by intro a b; simp)
    (by intro a b b' s s'; cases s <;> cases s' <;> norm_num)
    (by intro b b' s s'; cases s <;> cases s' <;> norm_num), mk_indep fun _ _ _ => by simp, mk_sum fun _ _ _ => rfl, mk_silent fun _ _ _ => rfl, rfl, ?_⟩
  simp only [Exps.S, mk_c]; norm_num
end TwoCopies
#print axioms TwoCopies.four_beside_coins
#print axioms TwoCopies.ordinary_meets_all
