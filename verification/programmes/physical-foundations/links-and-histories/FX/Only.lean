import Tie
/-! FX: with the counted numbers (D), F1's rule (C) says no more than the one equation S = 3p - 7/8.
For ANY values e0, e1 of the two H-averages there are unlinked couples with all readings between -1 and 1 and weights that give them. -/
namespace Tie
open Finset
noncomputable def ba : Fin 3 → ℝ := ![1/2, 1, -1/2]
noncomputable def bb : Fin 3 → ℝ := ![1/2, -1/2, 1]
noncomputable def dz : Fin 3 → ℝ := ![1, -1, 0]
noncomputable def dh : Fin 3 → ℝ := ![1/4, 1/4, 1]
noncomputable def wt (e0 e1 : ℝ) : Fin 3 → Fin 3 → ℝ :=
  ![![-(2/3)*(2*e0+2*e1-1/4)+3/4, -(2/3)*(2*e0+2*e1-1/4)-3/4, 4/3*(2*e0+2*e1-1/4)],
    ![(1-2*(1/4-2/3*e0-4/3*e1))/3-1/4, (1-2*(1/4-2/3*e0-4/3*e1))/3+1/4, (4*(1/4-2/3*e0-4/3*e1)-1/2)/3],
    ![(1-2*(1/4-4/3*e0-2/3*e1))/3-1/4, (1-2*(1/4-4/3*e0-2/3*e1))/3+1/4, (4*(1/4-4/3*e0-2/3*e1)-1/2)/3]]
theorem rule_is_the_equation (e0 e1 p : ℝ) (eq : 1/2 + 1/2 + e0 - e1 = 3*p - 7/8) :
    ∃ c a a' z h u : Fin 3 × Fin 3 → ℝ, (∑ k, c k = 1) ∧ Again a a' h u ∧ Numbers c a a' z
      ∧ av c (fun k => a k * h k) = e0 ∧ av c (fun k => a' k * h k) = e1 ∧ p = (1 + av c u)/2
      ∧ ∀ k, |a k| ≤ 1 ∧ |a' k| ≤ 1 ∧ |z k| ≤ 1 ∧ |h k| ≤ 1 ∧ |u k| ≤ 1 := by
  have N : Numbers (fun k : Fin 3 × Fin 3 => wt e0 e1 k.1 k.2) (fun k => ba k.1) (fun k => bb k.1) (fun k => dz k.2) := by
    constructor <;> simp [av, Fintype.sum_prod_type, Fin.sum_univ_succ, wt, ba, bb, dz] <;> ring
  have h0 : av (fun k : Fin 3 × Fin 3 => wt e0 e1 k.1 k.2) (fun k => ba k.1 * dh k.2) = e0 := by
    simp [av, Fintype.sum_prod_type, Fin.sum_univ_succ, wt, ba, dh]; ring
  have h1 : av (fun k : Fin 3 × Fin 3 => wt e0 e1 k.1 k.2) (fun k => bb k.1 * dh k.2) = e1 := by
    simp [av, Fintype.sum_prod_type, Fin.sum_univ_succ, wt, bb, dh]; ring
  refine ⟨fun k => wt e0 e1 k.1 k.2, fun k => ba k.1, fun k => bb k.1, fun k => dz k.2, fun k => dh k.2,
    fun k => ((1 + 2*dh k.2)*ba k.1 + (2 - 2*dh k.2)*bb k.1)/3, ?_, fun _ => rfl, N, h0, h1, ?_, ?_⟩
  · simp [Fintype.sum_prod_type, Fin.sum_univ_succ, wt]; ring
  · have t := tie_numbers _ _ _ _ (fun k : Fin 3 × Fin 3 => dh k.2) _ (fun _ => rfl) N _ rfl
    unfold S at t; rw [N.az, N.az', h0, h1] at t; linarith
  · rintro ⟨i, j⟩; fin_cases i <;> fin_cases j <;> simp [ba, bb, dz, dh, abs_le] <;> norm_num
#print axioms rule_is_the_equation
end Tie
