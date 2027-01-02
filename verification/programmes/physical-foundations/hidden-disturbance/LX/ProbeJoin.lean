import LXChange
/-! LX. `like_bodies` (an inequality between numbers) joined with `one_run` (a theorem on worlds). `LXChange` is B2/Change.lean, compiled. -/
open Finset Change
/-- n bodies, one full odd comparison of every ordered pair, each started at the same contents l. Condition P: at l every comparison averages the product of a value of each body.
Then change + wrong product, added over the n(n−1) ordered pairs, is at least n(n−2)/2. -/
theorem like_bodies_joined {Λ Q : Type} [Fintype Λ] {n : ℕ} (W : World Λ Q) (q : Fin 3 → Fin n → Fin n → Q) (x : Fin 3 → Fin n → ℝ) (hx : ∀ L i, |x L i| ≤ 1) (l : Λ)
    (P : ∀ L i j, i ≠ j → W.mean l (q L i j) = x L i * x L j) :
    (n : ℝ) * (n - 2) / 2 ≤ ∑ i, ∑ j, if i = j then (0 : ℝ) else W.changed (q 0 i j) (q 1 i j) (q 2 i j) l + (1 - W.right (q 0 i j) (q 1 i j) (q 2 i j) (-1) l) := by
  have B : ∀ a b : ℝ, |a| ≤ 1 → |b| ≤ 1 → |a * b| ≤ 1 := fun a b ha hb => by
    rw [abs_mul]; exact (mul_le_mul ha hb (abs_nonneg b) zero_le_one).trans (by norm_num)
  refine (like_bodies (fun i => x 0 i * x 1 i * x 2 i) fun i => B _ _ (B _ _ (hx 0 i) (hx 1 i)) (hx 2 i)).trans
    (sum_le_sum fun i _ => sum_le_sum fun j _ => ?_)
  by_cases h : i = j
  · rw [if_pos h, if_pos h]
  · rw [if_neg h, if_neg h]
    have k := one_run W (q 0 i j) (q 1 i j) (q 2 i j) (s := -1) (.inr rfl) l
    rw [P 0 i j h, P 1 i j h, P 2 i j h] at k
    have e : x 0 i * x 0 j * (x 1 i * x 1 j) * (x 2 i * x 2 j) = (x 0 i * x 1 i * x 2 i) * (x 0 j * x 1 j * x 2 j) := by ring
    rw [e] at k; linarith
#print axioms like_bodies_joined
