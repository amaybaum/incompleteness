import Drain

/-! # Whoever keeps everything gets past the limit

`Ω`: all equally likely starts. `U`: what is protected (`n` pairs: `2 n` digits), as a function of the start.
`f`: the diary, all kept facts, as a function of the start. Nothing else is asked of the world: any law,
any plan. **The limit at a history `h`**, chance `1/L` (`L = q^n`: at most `n` of `2 n` digits): of the starts
that fit, at most the share `1/L` has any given value of `U`. -/
namespace Diary
open Finset

variable {Ω D G : Type*} [Fintype Ω] [DecidableEq D] [DecidableEq G]

/-- the limit at the diary `h` -/
def Limit (f : Ω → D) (U : Ω → G) (L : ℕ) (h : D) : Prop :=
  ∀ g, (univ.filter fun ω => f ω = h ∧ U ω = g).card * L ≤ (univ.filter fun ω => f ω = h).card

/-- where the limit holds, at least `L` starts still fit -/
theorem limit_needs (f : Ω → D) (U : Ω → G) (L : ℕ) (ω : Ω) (h : Limit f U L (f ω)) :
    L ≤ (univ.filter fun ω' => f ω' = f ω).card := by
  refine le_trans ?_ (h (U ω))
  exact Nat.le_mul_of_pos_left _ (Finset.card_pos.2 ⟨ω, by simp⟩)

/-- **Diary bound.** As long as the limit holds at every history that occurs, the diary has at most `|Ω| / L`
different contents. With `q^(N+2n)` starts and `L = q^n`: at most `q^(N+n)`, that is `N + n` digits. -/
theorem diary_bound (f : Ω → D) (U : Ω → G) (L : ℕ) (h : ∀ ω, Limit f U L (f ω)) :
    (univ.image f).card * L ≤ Fintype.card Ω := by
  rw [mul_comm, ← Finset.card_univ (α := Ω)]
  refine Finset.mul_card_image_le_card _ _ fun a ha => ?_
  obtain ⟨ω, -, rfl⟩ := Finset.mem_image.1 ha
  exact limit_needs f U L ω (h ω)

/-- in digits; and conversely: more than `q^(N+n)` contents, and the limit is broken at some history -/
theorem diary_digits (q N n : ℕ) (hq : 0 < q) (hM : Fintype.card Ω = q ^ (N + 2 * n)) (f : Ω → D) (U : Ω → G)
    (more : q ^ (N + n) < (univ.image f).card) : ∃ ω, ¬ Limit f U (q ^ n) (f ω) := by
  by_contra no
  push Not at no
  have a := diary_bound f U (q ^ n) no
  rw [hM, show N + 2 * n = (N + n) + n by omega, pow_add q (N + n) n] at a
  exact absurd (Nat.le_of_mul_le_mul_right a (pow_pos hq n)) (not_le.2 more)

/-- **Reading by reading, history by history.** Any closed deterministic world with `q^(N+2n)` equally likely
starts, any strategy (`Drain.lean`). If along the history of `ω` the first `m` answers were evenly uncertain
(share at most `1/q` beforehand) and all are kept, and the limit still holds there, then `m ≤ N + n`. -/
theorem readings_until_broken {Q A : Type*} [DecidableEq A] (read : Q → Ω → A × Ω) (ask : List A → Q)
    (U : Ω → G) (q N n : ℕ) (hq : 2 ≤ q) (hM : Fintype.card Ω = q ^ (N + 2 * n)) (ω : Ω) (m : ℕ)
    (h : ∀ i < m, q * (Drain.fits read ask ω (i + 1)).card ≤ (Drain.fits read ask ω i).card)
    (lim : Limit (fun ω' => (Drain.go read ask ω' m).1) U (q ^ n) (Drain.go read ask ω m).1) : m ≤ N + n := by
  have a : q ^ n ≤ (Drain.fits read ask ω m).card := limit_needs _ U _ ω lim
  have key : ∀ i ≤ m, q ^ i * (Drain.fits read ask ω i).card ≤ q ^ (N + 2 * n) := by
    intro i
    induction i with
    | zero => intro _; rw [← hM]; simpa using Finset.card_le_univ (Drain.fits read ask ω 0)
    | succ i ih =>
      intro hi
      refine le_trans ?_ (ih (by omega))
      rw [pow_succ, mul_assoc]
      exact Nat.mul_le_mul_left _ (h i (by omega))
  have b := le_trans (Nat.mul_le_mul_left (q ^ m) a) (key m le_rfl)
  rw [← pow_add] at b
  have := (Nat.pow_le_pow_iff_right (show 1 < q by omega)).1 b
  omega

/-- **Reached**: one pair `(x, p)` and one hidden bit `d` (`q = 2`, `n = 1`, `N = 1`). The diary `(x, d)` has
`4 = q^(N+n)` contents and the limit holds everywhere. -/
theorem reached :
    (∀ ω : Bool × Bool × Bool, Limit (fun w : Bool × Bool × Bool => (w.1, w.2.2)) (fun w => (w.1, w.2.1)) 2
      (ω.1, ω.2.2)) ∧
    (univ.image fun w : Bool × Bool × Bool => (w.1, w.2.2)).card = 4 := by
  unfold Limit; decide

end Diary

#print axioms Diary.diary_bound
#print axioms Diary.diary_digits
#print axioms Diary.readings_until_broken
#print axioms Diary.reached
