import Tie
/-! LX: models that meet ALL hypotheses of F1's three "own contents" theorems together (not in `Tie.lean`). -/
namespace Tie
open Finset
noncomputable def cc (b : Bool) : ℝ := if b then 3/4 else 1/4
noncomputable def hf (b : Bool) : ℝ := if b then 1/2 else -1/2
def zz (b : Bool) : ℝ := if b then 1 else -1
/-- a sorted mixture of bodies sure yes / sure no along 60°, h = 1/4 for either device: p = 5/8 -/
theorem own_model : Plain cc hf hf zz (fun _ => 1/4) ∧ (∀ _k : Bool, -(1/2:ℝ) ≤ 1/4) ∧ Again hf hf (fun _ => 1/4) hf ∧ Numbers cc hf hf zz ∧
    (∀ k, -1 ≤ hf k + hf k ∧ hf k + hf k ≤ 1) ∧ (∀ k, (hf k + hf k)*(hf k + hf k) = 1 → hf k = (hf k + hf k)/2) ∧ (1 + av cc hf)/2 = 5/8 := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, ?_, ⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  all_goals first
    | (intro k; cases k <;> norm_num [cc, hf, zz]; done)
    | (simp [av, cc, hf, zz]; norm_num; done)
    | (norm_num [av, cc, hf, zz]; done)
    | (intro k _; ring)
end Tie
#print axioms Tie.own_model
