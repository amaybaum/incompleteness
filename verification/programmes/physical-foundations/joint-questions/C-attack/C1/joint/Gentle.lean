import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
/-! C1, joint task.  Gentle comparisons, turns, the sign, hidden kicks.  Runs: a finite set with weights. -/
open Finset
namespace Gentle
structure Dist (Ω : Type) [Fintype Ω] where
  p : Ω → ℝ
  nn : ∀ x, 0 ≤ p x
  one : ∑ x, p x = 1
variable {Ω Ω₁ Ω₂ Ω₃ : Type} [Fintype Ω] [Fintype Ω₁] [Fintype Ω₂] [Fintype Ω₃]
def Dist.mean (d : Dist Ω) (g : Ω → ℝ) : ℝ := ∑ x, d.p x * g x
def PM (a : Ω → ℝ) : Prop := ∀ x, a x = 1 ∨ a x = -1
theorem Dist.nonneg (d : Dist Ω) {g : Ω → ℝ} (k : ∀ x, 0 ≤ g x) : 0 ≤ d.mean g := Finset.sum_nonneg fun x _ => mul_nonneg (d.nn x) (k x)
omit [Fintype Ω] in
theorem PM.neg {a : Ω → ℝ} (h : PM a) : PM fun x => -a x := fun x => by rcases h x with r | r <;> simp [r]
/-- three ±1 answers whose product is σ in every run -/
theorem line (d : Dist Ω) {a b c : Ω → ℝ} (ha : PM a) (hb : PM b) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) (h : ∀ x, a x * b x * c x = σ) :
    d.mean a + d.mean b - 1 ≤ σ * d.mean c := by
  have k : 0 ≤ d.mean fun x => 1 + σ * c x - a x - b x := d.nonneg fun x => by
    have := h x
    rcases ha x with p | p <;> rcases hb x with q | q <;> rcases hσ with r | r <;> rw [p, q, r] at this <;> rw [p, q, r] <;> linarith
  have e : (d.mean fun x => 1 + σ * c x - a x - b x) = 1 + σ * d.mean c - d.mean a - d.mean b := by
    have o := d.one
    unfold Dist.mean; conv_rhs => rw [← o]
    rw [Finset.mul_sum, ← sum_add_distrib, ← sum_sub_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun _ _ => by ring
  linarith

/-- **The sign of three bodies.**  Averages of products of single answers on bodies 1, 2, 3: x3 = X₁X₂X₃, z12, z23, z13 = ZZ of the couples, yyx = Y₁Y₂X₃, yxy = Y₁X₂Y₃.
Run 1: XX, ZZ, YY of couple 12 read together, each multiplied where needed by the answer X₃ (a = XX·X₃, c = YY·X₃); product s₁₂.
Run 2: the same for couple 13 beside X₂; product s₁₃.
Run 3: couple 23 beside Y₁, axes of one body a quarter turn about Z further: Y₂X₃, X₂Y₃, Z₂Z₃; product -s₂₃ (that is the quarter turn).
Each comparison has the average of the product of single answers.
If the product of the three couple signs is +1, then 2·x3 + z12 + z13 + z23 ≤ 3.  (Gentle reading reaches 5.) -/
theorem sign_bound (d₁ : Dist Ω₁) (d₂ : Dist Ω₂) (d₃ : Dist Ω₃) {a₁ b₁ c₁ : Ω₁ → ℝ} {a₂ b₂ c₂ : Ω₂ → ℝ} {a₃ b₃ c₃ : Ω₃ → ℝ}
    (A₁ : PM a₁) (B₁ : PM b₁) (A₂ : PM a₂) (B₂ : PM b₂) (A₃ : PM a₃) (B₃ : PM b₃) {s₁₂ s₁₃ s₂₃ : ℝ}
    (p₁ : s₁₂ = 1 ∨ s₁₂ = -1) (p₂ : s₁₃ = 1 ∨ s₁₃ = -1) (p₃ : s₂₃ = 1 ∨ s₂₃ = -1)
    (l₁ : ∀ x, a₁ x * b₁ x * c₁ x = s₁₂) (l₂ : ∀ x, a₂ x * b₂ x * c₂ x = s₁₃) (l₃ : ∀ x, a₃ x * b₃ x * c₃ x = -s₂₃)
    {x3 z12 z13 z23 yyx yxy : ℝ} (e₁ : d₁.mean a₁ = x3) (e₂ : d₁.mean b₁ = z12) (e₃ : d₁.mean c₁ = yyx)
    (f₁ : d₂.mean a₂ = x3) (f₂ : d₂.mean b₂ = z13) (f₃ : d₂.mean c₂ = yxy) (g₁ : d₃.mean a₃ = yyx) (g₂ : d₃.mean b₃ = yxy) (g₃ : d₃.mean c₃ = z23)
    (prod : s₁₂ * s₁₃ * s₂₃ = 1) : 2 * x3 + z12 + z13 + z23 ≤ 3 := by
  have h₁ := line d₁ A₁ B₁ p₁ l₁; have h₂ := line d₂ A₂ B₂ p₂ l₂
  have h₃ := line d₃ A₃ B₃ (σ := -s₂₃) (by rcases p₃ with r | r <;> rw [r] <;> norm_num) l₃
  have h₄ := line d₃ A₃.neg B₃.neg (c := c₃) (σ := -s₂₃) (by rcases p₃ with r | r <;> rw [r] <;> norm_num) (fun x => by rw [← l₃ x]; ring)
  have h₅ := line d₃ A₃ B₃.neg (c := c₃) p₃ (fun x => by have := l₃ x; linarith)
  have h₆ := line d₃ A₃.neg B₃ (c := c₃) p₃ (fun x => by have := l₃ x; linarith)
  have n : ∀ f : Ω₃ → ℝ, d₃.mean (fun x => -f x) = -d₃.mean f := fun f => by unfold Dist.mean; rw [← sum_neg_distrib]; exact sum_congr rfl fun _ _ => by ring
  rw [n, n] at h₄; rw [n] at h₅ h₆
  rw [e₁, e₂, e₃] at h₁; rw [f₁, f₂, f₃] at h₂; rw [g₁, g₂, g₃] at h₃ h₄; rw [g₁, g₂, g₃] at h₅ h₆
  rcases p₁ with r₁ | r₁ <;> rcases p₂ with r₂ | r₂ <;> rcases p₃ with r₃ | r₃ <;> rw [r₁, r₂, r₃] at prod <;>
    first | (exfalso; norm_num at prod; done) | (rw [r₁] at h₁; rw [r₂] at h₂; rw [r₃] at h₃ h₄ h₅ h₆; linarith)
/-- So where X₁X₂X₃ and the three ZZ can be made certain (gentle ZZ on couples 12 and 23 of three X+ bodies), the product of the three signs is -1; alike bodies: each sign is -1. -/
theorem alike {s : ℝ} (ps : s = 1 ∨ s = -1) (bound : s * s * s = 1 → (2 * 1 + 1 + 1 + 1 : ℝ) ≤ 3) : s = -1 := by
  rcases ps with r | r
  · rw [r] at bound; have := bound (by norm_num); norm_num at this
  · exact r

/-! ### Hidden kicks -/
/-- nine comparisons: (couple, letter).  Six runs: three lines (one couple, all letters) and three columns (one letter, all couples). -/
def ans (c : Fin 6) (i : Fin 3) : Fin 9 := ![![0,1,2], ![3,4,5], ![6,7,8], ![0,3,6], ![1,4,7], ![2,5,8]] c i
/-- sign true = −.  Product of a line: the couple's sign; of a column: + -/
def want (t : Fin 3 → Bool) (c : Fin 6) : Bool := ![t 0, t 1, t 2, false, false, false] c
theorem one_differs : ∀ t : Fin 3 → Bool, (t 0 ^^ t 1 ^^ t 2) = true → ∀ v : Fin 9 → Bool, ∃ c, (v (ans c 0) ^^ v (ans c 1) ^^ v (ans c 2)) ≠ want t c := by
  intro t h v
  by_contra k; push Not at k
  have a0 := k 0; have a1 := k 1; have a2 := k 2; have a3 := k 3; have a4 := k 4; have a5 := k 5
  simp only [ans, want, Matrix.cons_val] at a0 a1 a2 a3 a4 a5
  revert h a0 a1 a2 a3 a4 a5
  generalize t 0 = t0; generalize t 1 = t1; generalize t 2 = t2
  generalize v 0 = v0; generalize v 1 = v1; generalize v 2 = v2; generalize v 3 = v3; generalize v 4 = v4; generalize v 5 = v5; generalize v 6 = v6; generalize v 7 = v7; generalize v 8 = v8
  revert t0 t1 t2 v0 v1 v2 v3 v4 v5 v6 v7 v8; decide
/-- chance that in run c some answer differs from the answer the same contents give when that comparison is asked FIRST -/
noncomputable def kick (d : Dist Ω) (v : Ω → Fin 9 → Bool) (u : Ω → Fin 6 → Fin 3 → Bool) (c : Fin 6) : ℝ :=
  ∑ x, if (∀ i, u x c i = v x (ans c i)) then 0 else d.p x
/-- chance that run c shows the wrong product -/
noncomputable def wrong (d : Dist Ω) (t : Fin 3 → Bool) (u : Ω → Fin 6 → Fin 3 → Bool) (c : Fin 6) : ℝ :=
  ∑ x, if (u x c 0 ^^ u x c 1 ^^ u x c 2) = want t c then 0 else d.p x
/-- **Hidden kicks.**  Definite contents x (fresh digits included), v: first-asked answers, u: answers in the six runs.  Product of the couple signs −1.
Then kicks and wrong products together have total chance at least 1. -/
theorem kicks (d : Dist Ω) (t : Fin 3 → Bool) (h : (t 0 ^^ t 1 ^^ t 2) = true) (v : Ω → Fin 9 → Bool) (u : Ω → Fin 6 → Fin 3 → Bool) :
    1 ≤ ∑ c, (kick d v u c + wrong d t u c) := by
  unfold kick wrong
  simp_rw [← sum_add_distrib]; rw [sum_comm, ← d.one]
  refine sum_le_sum fun x _ => ?_
  obtain ⟨c, hc⟩ := one_differs t h (v x)
  have nn := d.nn x
  refine le_trans ?_ (single_le_sum (f := fun c => (if (∀ i, u x c i = v x (ans c i)) then 0 else d.p x) + (if (u x c 0 ^^ u x c 1 ^^ u x c 2) = want t c then 0 else d.p x))
    (fun c _ => add_nonneg (by split_ifs <;> simp [nn]) (by split_ifs <;> simp [nn])) (mem_univ c))
  by_cases k : ∀ i, u x c i = v x (ans c i)
  · have : ¬ (u x c 0 ^^ u x c 1 ^^ u x c 2) = want t c := by rw [k 0, k 1, k 2]; exact hc
    rw [if_pos k, if_neg this, zero_add]
  · simp only [k, if_false]; split_ifs <;> linarith

/-! ### Finitely many contents -/
/-- Preparations i, each certain under its own question, and no other preparation certain under it.  With m contents there are at most 2^m of them. -/
theorem finite_contents {ι : Type} [Fintype ι] {m : ℕ} (μ q : ι → Fin m → ℝ) (nn : ∀ i x, 0 ≤ μ i x) (sum : ∀ i, ∑ x, μ i x = 1) (le : ∀ i x, q i x ≤ 1)
    (own : ∀ i, ∑ x, μ i x * q i x = 1) (other : ∀ i j, i ≠ j → ∑ x, μ j x * q i x ≠ 1) : Fintype.card ι ≤ 2 ^ m := by
  classical
  let S : ι → Finset (Fin m) := fun i => univ.filter fun x => μ i x ≠ 0
  have inj : Function.Injective S := by
    intro i j e
    by_contra ne
    have cert : ∀ x, μ i x ≠ 0 → q i x = 1 := by
      have z : ∑ x, μ i x * (1 - q i x) = 0 := by simp_rw [mul_sub, mul_one]; rw [sum_sub_distrib, sum, own]; ring
      intro x hx
      have := (sum_eq_zero_iff_of_nonneg fun x _ => mul_nonneg (nn i x) (sub_nonneg.2 (le i x))).1 z x (mem_univ x)
      have := (mul_eq_zero.1 this).resolve_left hx; linarith
    refine other i j ne ?_
    rw [← sum j]; refine sum_congr rfl fun x _ => ?_
    by_cases hx : μ j x = 0
    · rw [hx, zero_mul]
    · have : x ∈ S j := by simp [S, hx]
      rw [← e] at this; rw [cert x (by simpa [S] using this), mul_one]
  have := Fintype.card_le_of_injective S inj
  simpa using this
end Gentle
open Gentle
#print axioms sign_bound
#print axioms alike
#print axioms kicks
#print axioms finite_contents
