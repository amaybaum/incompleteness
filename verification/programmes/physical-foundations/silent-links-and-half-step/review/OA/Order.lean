import Mathlib
/-! Opponent's version of `silent`: acts may depend on the turn, and A's act must exchange only with LATER acts of B.
(`W.silent` asks that every act of A exchanges with every act of B; that fails when a carrier walks from B's side to A's.) -/
open Finset
namespace OA
variable {M : Type*} [AddCommGroup M] [Module ℚ M] {X Y O U : Type*} [Fintype O]
def run (A : ℕ → X → O → Module.End ℚ M) (B : ℕ → Y → U → Module.End ℚ M) (α : List (O ⊕ U) → X) (β : List U → Y) :
    List Bool → ℕ → List (O ⊕ U) → List U → List U → Module.End ℚ M
  | [], _, _, _, _ => 1
  | true :: l, n, h, hb, s => ∑ r, run A B α β l (n+1) (.inl r :: h) hb s * A n (α h) r
  | false :: _, _, _, _, [] => 0
  | false :: l, n, h, hb, u :: s => run A B α β l (n+1) (.inr u :: h) (u :: hb) s * B n (β hb) u
def alone (B : ℕ → Y → U → Module.End ℚ M) (β : List U → Y) : List Bool → ℕ → List U → List U → Module.End ℚ M
  | [], _, _, _ => 1
  | true :: l, n, hb, s => alone B β l (n+1) hb s
  | false :: _, _, _, [] => 0
  | false :: l, n, hb, u :: s => alone B β l (n+1) (u :: hb) s * B n (β hb) u
lemma alone_comm {B : ℕ → Y → U → Module.End ℚ M} {β : List U → Y} {T : Module.End ℚ M} :
    ∀ l n hb s, (∀ j, n ≤ j → ∀ y u, Commute T (B j y u)) → Commute T (alone B β l n hb s)
  | [], _, _, _, _ => Commute.one_right _
  | true :: l, n, hb, s, h => alone_comm l (n+1) hb s fun j hj => h j (by omega)
  | false :: _, _, _, [], _ => Commute.zero_right _
  | false :: l, n, hb, u :: s, h =>
      (alone_comm l (n+1) (u :: hb) s fun j hj => h j (by omega)).mul_right (h n le_rfl (β hb) u)
theorem silent (tot : M →ₗ[ℚ] ℚ) (A : ℕ → X → O → Module.End ℚ M) (B : ℕ → Y → U → Module.End ℚ M)
    (α : List (O ⊕ U) → X) (β : List U → Y)
    (hc : ∀ i j, i < j → ∀ x r y u, Commute (A i x r) (B j y u)) (hA : ∀ i x v, ∑ r, tot (A i x r v) = tot v) :
    ∀ l n h hb s v, tot (run A B α β l n h hb s v) = tot (alone B β l n hb s v) := by
  intro l
  induction l with
  | nil => intro n h hb s v; rfl
  | cons b l ih =>
    intro n h hb s v
    cases b with
    | true =>
      have e : ∀ r, tot (run A B α β l (n+1) (.inl r :: h) hb s (A n (α h) r v)) = tot (A n (α h) r (alone B β l (n+1) hb s v)) := by
        intro r
        rw [ih]
        exact congrArg tot (congrArg (fun f => f v)
          (alone_comm l (n+1) hb s fun j hj => hc n j (by omega) (α h) r).eq.symm)
      simp only [run, alone, LinearMap.sum_apply, map_sum, Module.End.mul_apply]
      rw [Finset.sum_congr rfl fun r _ => e r, hA]
    | false =>
      cases s with
      | nil => rfl
      | cons u s => exact ih _ _ _ s _
#print axioms silent
end OA
