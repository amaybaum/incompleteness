import Time
import Carry
/-! THREE PIECES TOGETHER: nothing lost for pairs (E1) + the demand of `Carry` + silence for UNLINKED starts only ⇒ S ≤ 2√2 (through EX's `silent_limit`).  Written by UN (AI participant). -/
namespace Join
open Finset
variable {G : Type} [AddCommGroup G] {w : G → ℝ}
/-- re s (side, far, near) = count at the first exit of the near question, with the far question chosen. -/
noncomputable def own (w : G → ℝ) (A B : Bool → Bool → (G →+ G)) (s : G) : Bool × Bool × Bool → ℝ
  | (false, y, x) => w (s + A x y s)
  | (true, x, y) => w (s + B x y s)
theorem limit {Q : Type} (tab : G → Q → ℝ) (h : E1L.NoLoss w) (pos : ∀ x, 0 ≤ w x) (s : G) (one : w s = 1) (A B : Bool → Bool → (G →+ G))
    (a : ∀ x y, E1L.Act w (A x y)) (b : ∀ x y, E1L.Act w (B x y)) (N : Carry.Signed tab (own w A B)) (U : G → Prop)
    (span : ∀ s, ∃ (m : ℕ) (k : Fin m → G) (c : Fin m → ℝ), (∀ i, U (k i)) ∧ ∀ q, tab s q = ∑ i, c i * tab (k i) q)
    (silA : ∀ u, U u → ∀ x, w (u + A x false u) = w (u + A x true u)) (silB : ∀ u, U u → ∀ y, w (u + B false y u) = w (u + B true y u)) :
    E1L.corr w s (A false false) (B false false) + E1L.corr w s (A false true) (B false true) + E1L.corr w s (A true false) (B true false)
      - E1L.corr w s (A true true) (B true true) ≤ 2 * √2 :=
  E1L.silent_limit h pos s one A B a b
    (fun x s => by obtain ⟨m, k, c, hU, ht⟩ := span s; exact Carry.silence N k c s ht (false, false, x) (false, true, x) fun i => silA _ (hU i) x)
    (fun y s => by obtain ⟨m, k, c, hU, ht⟩ := span s; exact Carry.silence N k c s ht (true, false, y) (true, true, y) fun i => silB _ (hU i) y)
end Join
#print axioms Join.limit
