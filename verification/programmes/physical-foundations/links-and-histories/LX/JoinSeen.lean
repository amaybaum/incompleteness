import Silent
import Carry
/-! LX: UN's `Join.limit` with the counts really seen in the joint run (B first, then A) instead of each act asked alone. -/
namespace Join
open Finset
variable {G : Type} [AddCommGroup G] {w : G → ℝ}
noncomputable def seen (w : G → ℝ) (A B : Bool → Bool → (G →+ G)) (s : G) : Bool × Bool × Bool → ℝ
  | (false, y, x) => E1L.seenA w s (A x y) (B x y)
  | (true, x, y) => E1L.seenB w s (A x y) (B x y)
theorem limit_seen {Q : Type} (tab : G → Q → ℝ) (h : E1L.NoLoss w) (pos : ∀ x, 0 ≤ w x) (s : G) (one : w s = 1) (A B : Bool → Bool → (G →+ G))
    (a : ∀ x y, E1L.Act w (A x y)) (b : ∀ x y, E1L.Act w (B x y)) (N : Carry.Signed tab (seen w A B)) (U : G → Prop)
    (span : ∀ s, ∃ (m : ℕ) (k : Fin m → G) (c : Fin m → ℝ), (∀ i, U (k i)) ∧ ∀ q, tab s q = ∑ i, c i * tab (k i) q)
    (silA : ∀ u, U u → ∀ x, E1L.seenA w u (A x false) (B x false) = E1L.seenA w u (A x true) (B x true))
    (silB : ∀ u, U u → ∀ y, E1L.seenB w u (A false y) (B false y) = E1L.seenB w u (A true y) (B true y)) :
    E1L.corr w s (A false false) (B false false) + E1L.corr w s (A false true) (B false true) + E1L.corr w s (A true false) (B true false)
      - E1L.corr w s (A true true) (B true true) ≤ 2 * √2 :=
  E1L.silent_seen h pos s one A B a b
    (fun x s => by obtain ⟨m, k, c, hU, ht⟩ := span s; exact Carry.silence N k c s ht (false, false, x) (false, true, x) fun i => silA _ (hU i) x)
    (fun y s => by obtain ⟨m, k, c, hU, ht⟩ := span s; exact Carry.silence N k c s ht (true, false, y) (true, true, y) fun i => silB _ (hU i) y)
end Join
#print axioms Join.limit_seen
