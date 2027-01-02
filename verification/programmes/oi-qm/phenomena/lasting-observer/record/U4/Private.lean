import Mathlib
/-! What only the observer knows cannot last.  δ = probability per tick that the errors strike all of the observer at once
(δ = d^n for n cells struck independently, biased or not).  Any law, reversible or not; the outside is perfect and of any kind.
D t = difference of the two laws of (observer, outside) that belong to the two values of a kept bit. -/
namespace Private
open Finset
variable {M O : Type*} [Fintype M] [Fintype O]

/-- size of a difference of laws (twice the total variation); best guess of the bit is right with probability 1/2 + size/4 -/
def size {A : Type*} [Fintype A] (f : A → ℝ) : ℝ := ∑ a, |f a|
/-- what the outside alone shows -/
def outer (f : M × O → ℝ) (o : O) : ℝ := ∑ m, f (m, o)
/-- a random or deterministic step with transition probabilities K -/
def step {A : Type*} [Fintype A] (K : A → A → ℝ) (f : A → ℝ) (b : A) : ℝ := ∑ a, f a * K a b
structure Stoch {A : Type*} [Fintype A] (K : A → A → ℝ) : Prop where
  pos : ∀ a b, 0 ≤ K a b
  sum : ∀ a, ∑ b, K a b = 1

theorem step_le {A : Type*} [Fintype A] {K : A → A → ℝ} (hK : Stoch K) (f : A → ℝ) : size (step K f) ≤ size f := by
  unfold size step
  calc ∑ b, |∑ a, f a * K a b| ≤ ∑ b, ∑ a, |f a| * K a b := sum_le_sum fun b _ => (abs_sum_le_sum_abs _ _).trans
        (le_of_eq (sum_congr rfl fun a _ => by rw [abs_mul, abs_of_nonneg (hK.pos a b)]))
    _ = ∑ a, |f a| * ∑ b, K a b := by rw [sum_comm]; exact sum_congr rfl fun a _ => (mul_sum _ _ _).symm
    _ = _ := sum_congr rfl fun a _ => by rw [hK.sum, mul_one]

/-- errors: with probability δ the observer is overwritten by a value of law r, otherwise some other error process N acts -/
def errors (δ : ℝ) (r : M → ℝ) (N : M × O → M × O → ℝ) (f : M × O → ℝ) (p : M × O) : ℝ := (1-δ) * step N f p + δ * (r p.1 * outer f p.2)

theorem errors_le {δ : ℝ} (h0 : 0 ≤ δ) (h1 : δ ≤ 1) {r : M → ℝ} (r0 : ∀ m, 0 ≤ r m) (r1 : ∑ m, r m = 1) {N : M × O → M × O → ℝ} (hN : Stoch N)
    (f : M × O → ℝ) : size (errors δ r N f) ≤ (1-δ) * size f + δ * size (outer f) := by
  have a : size (errors δ r N f) ≤ (1-δ) * size (step N f) + δ * ∑ p : M × O, r p.1 * |outer f p.2| := by
    unfold size errors
    rw [mul_sum, mul_sum, ← sum_add_distrib]
    refine sum_le_sum fun p _ => (abs_add_le _ _).trans (le_of_eq ?_)
    rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg h0, abs_of_nonneg (by linarith : 0 ≤ 1-δ), abs_of_nonneg (r0 p.1)]
  have b : ∑ p : M × O, r p.1 * |outer f p.2| = size (outer f) := by
    rw [Fintype.sum_prod_type]; simp only [← mul_sum]; rw [← sum_mul, r1, one_mul]; rfl
  rw [b] at a
  have := mul_le_mul_of_nonneg_left (step_le hN f) (by linarith : 0 ≤ 1-δ)
  linarith

/-- **Private knowledge is short-lived.**  Summed over all ticks, the excess of what observer and outside together show about the bit
over what the outside alone shows is at most (initial size)/δ. -/
theorem private_total {δ : ℝ} (h0 : 0 < δ) (h1 : δ ≤ 1) (r : ℕ → M → ℝ) (r0 : ∀ t m, 0 ≤ r t m) (r1 : ∀ t, ∑ m, r t m = 1)
    (N L : ℕ → M × O → M × O → ℝ) (hN : ∀ t, Stoch (N t)) (hL : ∀ t, Stoch (L t))
    (D : ℕ → M × O → ℝ) (law : ∀ t, D (t+1) = step (L t) (errors δ (r t) (N t) (D t))) (T : ℕ) :
    ∑ t ∈ range T, (size (D t) - size (outer (D t))) ≤ size (D 0) / δ := by
  have key : ∀ T, δ * ∑ t ∈ range T, (size (D t) - size (outer (D t))) ≤ size (D 0) - size (D T) := by
    intro T
    induction T with
    | zero => simp
    | succ T ih =>
      have := (step_le (hL T) _).trans (errors_le h0.le h1 (r0 T) (r1 T) (hN T) (D T))
      rw [← law T] at this
      rw [sum_range_succ, mul_add]; linarith
  have p : 0 ≤ size (D T) := sum_nonneg fun _ _ => abs_nonneg _
  rw [le_div_iff₀ h0, mul_comm]; linarith [key T]
omit [Fintype M] [Fintype O] in
/-- certain version: if the errors can put the observer into any state and the bit can still always be read, the outside alone shows it -/
theorem certain {A : Type*} [Nonempty M] (can : A → M → O → Prop) (any : ∀ a m o, can a m o → ∀ m', can a m' o)
    (read : M → O → A) (right : ∀ a m o, can a m o → read m o = a) : ∃ look : O → A, ∀ a m o, can a m o → look o = a :=
  ⟨fun o => read (Classical.arbitrary M) o, fun a m o h => right a _ o (any a m o h _)⟩
end Private
#print axioms Private.private_total
#print axioms Private.certain
