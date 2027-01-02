import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
/-! B2.  The bound weighted by the SIZE of the change.  Statement and idea of proof: the opponent BX.  Definitions up to `mean_le`, `cube` and `Runs` are those of Change.lean. -/
open Finset
namespace Size
variable {Λ Q : Type} [Fintype Λ]
def sgn (a : Bool) : ℝ := if a then 1 else -1
def PM (v : Q → ℝ) : Prop := ∀ q, v q = 1 ∨ v q = -1
/-- A world with fresh devices: the chance that question q, put to contents l, gives answer a and leaves contents l'.  It depends on l only. -/
structure World (Λ Q : Type) [Fintype Λ] where
  p : Q → Λ → Bool → Λ → ℝ
  nn : ∀ q l a l', 0 ≤ p q l a l'
  one : ∀ q l, ∑ a, ∑ l', p q l a l' = 1
variable (W : World Λ Q)
/-- chance of answer a to q, asked at contents l -/
def World.ans (q : Q) (l : Λ) (a : Bool) : ℝ := ∑ l', W.p q l a l'
theorem World.ans_nn (q l a) : 0 ≤ W.ans q l a := sum_nonneg fun _ _ => W.nn _ _ _ _
theorem World.ans_one (q l) : W.ans q l true + W.ans q l false = 1 := by
  have := W.one q l; rw [Fintype.sum_bool] at this; exact this
def World.mean (l : Λ) (q : Q) : ℝ := W.ans q l true - W.ans q l false
theorem World.mean_le (l q) : |W.mean l q| ≤ 1 := by
  have := W.ans_one q l; have := W.ans_nn q l true; have := W.ans_nn q l false
  unfold World.mean; rw [abs_le]; constructor <;> linarith
/-- a mean that is affine in the answer -/
theorem affine (q : Q) (l : Λ) (α β : ℝ) : ∑ a, ∑ l', W.p q l a l' * (α + sgn a * β) = α + W.mean l q * β := by
  have h := W.ans_one q l
  simp_rw [← sum_mul]; rw [Fintype.sum_bool]
  show W.ans q l true * (α + sgn true * β) + W.ans q l false * (α + sgn false * β) = _
  have h' : W.ans q l false = 1 - W.ans q l true := by linarith
  simp only [World.mean, sgn, h']; norm_num; ring
open Classical in
/-- run i, j, k from contents l: chance that the product of the answers is s -/
noncomputable def World.right (i j k : Q) (s : ℝ) (l : Λ) : ℝ :=
  ∑ a, ∑ l₁, W.p i l a l₁ * ∑ b, ∑ l₂, W.p j l₁ b l₂ * ∑ c, if sgn a * sgn b * sgn c = s then W.ans k l₂ c else 0
/-- half the mean size of the change of j's average when j is asked, plus the same for k; compared with the start of the run -/
noncomputable def World.size (i j k : Q) (l : Λ) : ℝ :=
  ∑ a, ∑ l₁, W.p i l a l₁ * (|W.mean l₁ j - W.mean l j| / 2 + ∑ b, ∑ l₂, W.p j l₁ b l₂ * (|W.mean l₂ k - W.mean l k| / 2))
theorem last (k : Q) {s : ℝ} (hs : s = 1 ∨ s = -1) (l l₂ : Λ) (a b : Bool) [∀ x y : ℝ, Decidable (x = y)] :
    (∑ c, if sgn a * sgn b * sgn c = s then W.ans k l₂ c else 0) ≤ (1 / 2 + sgn b * (s * sgn a * W.mean l k / 2)) + |W.mean l₂ k - W.mean l k| / 2 := by
  have h := W.ans_one k l₂
  have e : W.mean l₂ k = 2 * W.ans k l₂ true - 1 := by unfold World.mean; linarith
  have h' : W.ans k l₂ false = 1 - W.ans k l₂ true := by linarith
  have u := le_abs_self (W.mean l₂ k - W.mean l k); have v := neg_abs_le (W.mean l₂ k - W.mean l k)
  rw [Fintype.sum_bool, h']
  generalize |W.mean l₂ k - W.mean l k| = d at *
  rw [e] at u v
  rcases hs with r | r <;> subst r <;> cases a <;> cases b <;> norm_num [sgn] <;> linarith
/-- **One run, by size.** -/
theorem one_run_size (i j k : Q) {s : ℝ} (hs : s = 1 ∨ s = -1) (l : Λ) :
    W.right i j k s l ≤ (1 + s * (W.mean l i * W.mean l j * W.mean l k)) / 2 + W.size i j k l := by
  classical
  have inner : ∀ a l₁, (∑ b, ∑ l₂, W.p j l₁ b l₂ * ∑ c, if sgn a * sgn b * sgn c = s then W.ans k l₂ c else 0) ≤
      (1 / 2 + sgn a * (s * (W.mean l j * W.mean l k) / 2)) + (|W.mean l₁ j - W.mean l j| / 2 + ∑ b, ∑ l₂, W.p j l₁ b l₂ * (|W.mean l₂ k - W.mean l k| / 2)) := by
    intro a l₁
    have A : (∑ b, ∑ l₂, W.p j l₁ b l₂ * ∑ c, if sgn a * sgn b * sgn c = s then W.ans k l₂ c else 0) ≤
        ∑ b, ∑ l₂, W.p j l₁ b l₂ * (1 / 2 + sgn b * (s * sgn a * W.mean l k / 2)) + ∑ b, ∑ l₂, W.p j l₁ b l₂ * (|W.mean l₂ k - W.mean l k| / 2) := by
      simp_rw [← sum_add_distrib, ← mul_add]
      exact sum_le_sum fun b _ => sum_le_sum fun l₂ _ => mul_le_mul_of_nonneg_left (last W k hs l l₂ a b) (W.nn _ _ _ _)
    rw [affine] at A
    have M := abs_le.1 (W.mean_le l k)
    have u := le_abs_self (W.mean l₁ j - W.mean l j); have v := neg_abs_le (W.mean l₁ j - W.mean l j)
    have B : (W.mean l₁ j - W.mean l j) * (s * sgn a * W.mean l k) ≤ |W.mean l₁ j - W.mean l j| := by
      refine (le_abs_self _).trans ?_
      rw [abs_mul]; refine mul_le_of_le_one_right (abs_nonneg _) ?_
      rw [abs_le]; rcases hs with r | r <;> subst r <;> cases a <;> norm_num [sgn] <;> constructor <;> linarith
    nlinarith
  have C : W.right i j k s l ≤ ∑ a, ∑ l₁, W.p i l a l₁ * (1 / 2 + sgn a * (s * (W.mean l j * W.mean l k) / 2)) + W.size i j k l := by
    unfold World.right World.size
    simp_rw [← sum_add_distrib, ← mul_add]
    exact sum_le_sum fun a _ => sum_le_sum fun l₁ _ => mul_le_mul_of_nonneg_left (inner a l₁) (W.nn _ _ _ _)
  rw [affine] at C
  linarith
theorem cube [Fintype Q] [DecidableEq Q] (g : (Q → ℝ) → ℝ) (aff : ∀ i m, g m = (1 + m i) / 2 * g (Function.update m i 1) + (1 - m i) / 2 * g (Function.update m i (-1)))
    (B : ℝ) (vert : ∀ v, PM v → g v ≤ B) (m : Q → ℝ) (hm : ∀ q, |m q| ≤ 1) : g m ≤ B := by
  have key : ∀ S : Finset Q, ∀ m : Q → ℝ, (∀ q, |m q| ≤ 1) → (∀ q, q ∉ S → m q = 1 ∨ m q = -1) → g m ≤ B := by
    intro S; induction S using Finset.induction with
    | empty => exact fun m _ h => vert m fun q => h q (notMem_empty q)
    | insert i S _ ih =>
      intro m hm h
      have u : ∀ t : ℝ, (t = 1 ∨ t = -1) → g (Function.update m i t) ≤ B := by
        intro t ht; refine ih _ (fun q => ?_) (fun q hq => ?_)
        · by_cases e : q = i
          · subst e; rcases ht with r | r <;> simp [r]
          · rw [Function.update_of_ne e]; exact hm q
        · by_cases e : q = i
          · subst e; simpa using ht
          · rw [Function.update_of_ne e]; exact h q (by simp [e, hq])
      rw [aff i m]
      have a := u 1 (.inl rfl); have b := u (-1) (.inr rfl); have c := abs_le.1 (hm i)
      nlinarith [mul_le_mul_of_nonneg_left a (by linarith : (0:ℝ) ≤ (1 + m i) / 2), mul_le_mul_of_nonneg_left b (by linarith : (0:ℝ) ≤ (1 - m i) / 2)]
  exact key univ m hm fun q hq => absurd (mem_univ q) hq
/-- a family of runs of three different questions, each with the sign its product should have -/
structure Runs (N : ℕ) (Q : Type) where
  i : Fin N → Q
  j : Fin N → Q
  k : Fin N → Q
  s : Fin N → ℝ
  pm : ∀ c, s c = 1 ∨ s c = -1
  ij : ∀ c, i c ≠ j c
  ik : ∀ c, i c ≠ k c
  jk : ∀ c, j c ≠ k c
/-- **Unavoidable change, by size** (BX).  If every settled list fails in at least b of N runs: Σ (half sizes of the changes + chance of a wrong product) ≥ b, in every world with fresh devices, from every start. -/
theorem unavoidable_size [Fintype Q] [DecidableEq Q] {N : ℕ} (R : Runs N Q) (b : ℝ) (lists : ∀ v : Q → ℝ, PM v → ∑ c, R.s c * (v (R.i c) * v (R.j c) * v (R.k c)) ≤ N - 2 * b) (l : Λ) :
    b ≤ ∑ c, (W.size (R.i c) (R.j c) (R.k c) l + (1 - W.right (R.i c) (R.j c) (R.k c) (R.s c) l)) := by
  have h := cube (fun v => ∑ c, R.s c * (v (R.i c) * v (R.j c) * v (R.k c))) (fun q m => by
    rw [mul_sum, mul_sum, ← sum_add_distrib]; refine sum_congr rfl fun c _ => ?_
    have a := R.ij c; have b := R.ik c; have d := R.jk c
    by_cases e₁ : R.i c = q
    · subst e₁; rw [Function.update_self, Function.update_self, Function.update_of_ne a.symm, Function.update_of_ne a.symm, Function.update_of_ne b.symm, Function.update_of_ne b.symm]; ring
    · by_cases e₂ : R.j c = q
      · subst e₂; rw [Function.update_self, Function.update_self, Function.update_of_ne a, Function.update_of_ne a, Function.update_of_ne d.symm, Function.update_of_ne d.symm]; ring
      · by_cases e₃ : R.k c = q
        · subst e₃; rw [Function.update_self, Function.update_self, Function.update_of_ne b, Function.update_of_ne b, Function.update_of_ne d, Function.update_of_ne d]; ring
        · rw [Function.update_of_ne e₁, Function.update_of_ne e₁, Function.update_of_ne e₂, Function.update_of_ne e₂, Function.update_of_ne e₃, Function.update_of_ne e₃]; ring) _ lists (W.mean l) (W.mean_le l)
  have H := sum_le_sum fun c (_ : c ∈ univ) => one_run_size W (R.i c) (R.j c) (R.k c) (R.pm c) l
  have e₁ : ∑ c, ((1 + R.s c * (W.mean l (R.i c) * W.mean l (R.j c) * W.mean l (R.k c))) / 2 + W.size (R.i c) (R.j c) (R.k c) l) =
      (N + ∑ c, R.s c * (W.mean l (R.i c) * W.mean l (R.j c) * W.mean l (R.k c))) / 2 + ∑ c, W.size (R.i c) (R.j c) (R.k c) l := by
    rw [sum_add_distrib, ← sum_div, sum_add_distrib]; simp
  have e₂ : ∑ c, (W.size (R.i c) (R.j c) (R.k c) l + (1 - W.right (R.i c) (R.j c) (R.k c) (R.s c) l)) =
      ∑ c, W.size (R.i c) (R.j c) (R.k c) l + (N - ∑ c, W.right (R.i c) (R.j c) (R.k c) (R.s c) l) := by
    rw [sum_add_distrib, sum_sub_distrib]; simp
  rw [e₁] at H; rw [e₂]
  have h' : ∑ c, R.s c * (W.mean l (R.i c) * W.mean l (R.j c) * W.mean l (R.k c)) ≤ N - 2 * b := h
  linarith
end Size
#print axioms Size.one_run_size
#print axioms Size.unavoidable_size
