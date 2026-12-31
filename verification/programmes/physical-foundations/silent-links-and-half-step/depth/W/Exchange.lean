import Mathlib
/-! World W. (1) Silence when the far party A may react to everything, B's records included, and B to his own.
(2) The identities behind the exchange of two tests on different carriers: chances and the contents left behind. -/
open Finset Matrix
namespace W
section Silence
variable {M : Type*} [AddCommGroup M] [Module ℚ M] {X Y O U : Type*} [Fintype O]
/-- turns `true` = A, `false` = B. A chooses by the whole history, B by his own records.
Weight of B's records `s`, summed over A's records. -/
def run (A : X → O → Module.End ℚ M) (B : Y → U → Module.End ℚ M) (α : List (O ⊕ U) → X) (β : List U → Y) :
    List Bool → List (O ⊕ U) → List U → List U → Module.End ℚ M
  | [], _, _, _ => 1
  | true :: l, h, hb, s => ∑ r, run A B α β l (.inl r :: h) hb s * A (α h) r
  | false :: _, _, _, [] => 0
  | false :: l, h, hb, u :: s => run A B α β l (.inr u :: h) (u :: hb) s * B (β hb) u
/-- the same turns with A doing nothing -/
def alone (B : Y → U → Module.End ℚ M) (β : List U → Y) : List Bool → List U → List U → Module.End ℚ M
  | [], _, _ => 1
  | true :: l, hb, s => alone B β l hb s
  | false :: _, _, [] => 0
  | false :: l, hb, u :: s => alone B β l (u :: hb) s * B (β hb) u
lemma alone_comm {B : Y → U → Module.End ℚ M} {β : List U → Y} {T : Module.End ℚ M}
    (h : ∀ y u, Commute T (B y u)) : ∀ l hb s, Commute T (alone B β l hb s)
  | [], _, _ => Commute.one_right _
  | true :: l, hb, s => alone_comm h l hb s
  | false :: _, _, [] => Commute.zero_right _
  | false :: l, hb, u :: s => (alone_comm h l (u :: hb) s).mul_right (h (β hb) u)
/-- **Silence.** Acts of A exchange with acts of B and lose no weight: B's records have the same chances
as if A had done nothing, for every plan of A, every plan of B and every order of turns. -/
theorem silent (tot : M →ₗ[ℚ] ℚ) (A : X → O → Module.End ℚ M) (B : Y → U → Module.End ℚ M)
    (α : List (O ⊕ U) → X) (β : List U → Y)
    (hc : ∀ x r y u, Commute (A x r) (B y u)) (hA : ∀ x v, ∑ r, tot (A x r v) = tot v) :
    ∀ l h hb s v, tot (run A B α β l h hb s v) = tot (alone B β l hb s v) := by
  intro l
  induction l with
  | nil => intro h hb s v; rfl
  | cons b l ih =>
    intro h hb s v
    cases b with
    | true =>
      have e : ∀ r, tot (run A B α β l (.inl r :: h) hb s (A (α h) r v)) = tot (A (α h) r (alone B β l hb s v)) := by
        intro r
        rw [ih]
        exact congrArg tot (congrArg (fun f => f v) (alone_comm (hc (α h) r) l hb s).eq.symm)
      simp only [run, alone, LinearMap.sum_apply, map_sum, Module.End.mul_apply]
      rw [Finset.sum_congr rfl fun r _ => e r, hA]
    | false =>
      cases s with
      | nil => rfl
      | cons u s => exact ih _ _ s _
end Silence

section Exchange
/-! Two tests on different carriers that share one link (relation T, from the first to the second carrier).
What a test shows to the link is a vector (question: ±n; comparison with a separate carrier: relation times its direction)
or a matrix (comparison with a half whose partner is untested). Two shared links: a ring. No shared link: the tests
touch different cells. -/
variable {R : Type*} [CommRing R] (T A B P Q : Matrix (Fin 3) (Fin 3) R) (n m d e : Fin 3 → R)
/-- question/question: digit counts multiply to the same number -/
theorem qq : (50:R) * (50 + 2 * ((Tᵀ *ᵥ n) ⬝ᵥ m)) = 50 * (50 + 2 * (n ⬝ᵥ (T *ᵥ m))) := by
  rw [mulVec_transpose, ← dotProduct_mulVec]
/-- question n / comparison A of the other half with a separate carrier d -/
theorem qc : (50:R) * (25 + (Tᵀ *ᵥ n) ⬝ᵥ (A *ᵥ d)) = 25 * (50 + 2 * (n ⬝ᵥ (T *ᵥ (A *ᵥ d)))) := by
  rw [mulVec_transpose, ← dotProduct_mulVec]; ring
/-- two comparisons A, B with separate carriers d, e -/
theorem cc : (25:R) * (25 + (Tᵀ *ᵥ (Aᵀ *ᵥ d)) ⬝ᵥ (B *ᵥ e)) = 25 * (25 + d ⬝ᵥ (A *ᵥ (T *ᵥ (B *ᵥ e)))) := by
  simp only [mulVec_transpose, ← dotProduct_mulVec]
/-- content of an untested partner beyond the second test (relation Q), first test shows the vector n -/
theorem left_vector : Qᵀ *ᵥ (Aᵀ *ᵥ (Tᵀ *ᵥ n)) = (T * A * Q)ᵀ *ᵥ n := by
  simp [transpose_mul, mulVec_mulVec, Matrix.mul_assoc]
/-- relation of two untested partners beyond both tests -/
theorem left_matrix : (Pᵀ * A * T) * B * Q = Pᵀ * A * (T * B * Q) := by simp only [Matrix.mul_assoc]
/-- ring of two comparisons A (between the first ends) and B (between the second ends) of links T, P -/
theorem ring_ : ((Tᵀ * A * P)ᵀ * B).trace = ((T * B * Pᵀ)ᵀ * A).trace := by
  have r : ((T * B * Pᵀ)ᵀ * A).trace = (Aᵀ * T * B * Pᵀ).trace := by
    rw [← trace_transpose]; simp [transpose_mul, Matrix.mul_assoc]
  have l : ((Tᵀ * A * P)ᵀ * B).trace = (Pᵀ * (Aᵀ * T * B)).trace := by simp [transpose_mul, Matrix.mul_assoc]
  rw [r, l, trace_mul_comm]
end Exchange
#print axioms silent
#print axioms qq
#print axioms qc
#print axioms cc
#print axioms left_vector
#print axioms left_matrix
#print axioms ring_
end W
