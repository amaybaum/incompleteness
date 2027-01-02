import Copies
/-! LX: the two positivity demands of F2's `quantum_limit` together say more than S² ≤ 8. (That F2's functional meets them: `Model145.lean`.) -/
namespace Copies
open Finset Matrix
variable {Ω : Type} [Fintype Ω]
/-- with the same hypotheses: p² + p'² ≤ 4, p = E₀₂+E₁₂, p' = E₀₃−E₁₃. This implies (p+p')² ≤ 8. -/
theorem disc [DecidableEq Ω] (w : ℝ) (hw : 0 < w) (R J : Ω → Ω → ℝ) (L : Fin 4 → Ω → Bool)
    (hR : ∀ h k, R k h = R h k) (hJ : ∀ h k, J k h = - J h k) (P : Fin 4 → Fin 4 → Bool → Bool → ℝ)
    (c02 : Ctx R J L 0 2 (P 0 2)) (c03 : Ctx R J L 0 3 (P 0 3)) (c12 : Ctx R J L 1 2 (P 1 2)) (c13 : Ctx R J L 1 3 (P 1 3))
    (n : ∀ i j, ∑ x, ∑ y, P i j x y = 1)
    (pos1 : 0 ≤ weight (comp w R J) (event 1 L)) (pos2 : 0 ≤ weight (comp w R J) (event (-1) L)) :
    (avg (P 0 2) + avg (P 1 2)) ^ 2 + (avg (P 0 3) - avg (P 1 3)) ^ 2 ≤ 4 := by
  have h := two_weights w R J L hR hJ P c02 c03 c12 c13 n
  by_contra hc; rw [not_le] at hc
  nlinarith [mul_pos hw (sub_pos.2 hc)]
end Copies
#print axioms Copies.disc
