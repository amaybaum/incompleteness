import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Fintype.BigOperators
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
/-! B2.  Unavoidable change inside a run.  Contents: a finite set; laws of readings: arbitrary chances.  At the end: arbitrary probability spaces. -/
open Finset
namespace Change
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
open Classical in
/-- run "i, then j, then k" from contents l: chance that the product of the answers is s -/
noncomputable def World.right (i j k : Q) (s : ℝ) (l : Λ) : ℝ :=
  ∑ a, ∑ b, ∑ c, if sgn a * sgn b * sgn c = s then ∑ l₁, ∑ l₂, W.p i l a l₁ * W.p j l₁ b l₂ * W.ans k l₂ c else 0
/-- j's chances have not changed when j is asked -/
def World.kept (q : Q) (l l' : Λ) : Prop := ∀ b, W.ans q l' b = W.ans q l b
open Classical in
/-- chance that within the run the contents change so that j's chances differ when j is asked, or k's when k is asked -/
noncomputable def World.changed (i j k : Q) (l : Λ) : ℝ :=
  ∑ a, ∑ b, ∑ l₁, ∑ l₂, if W.kept j l l₁ ∧ W.kept k l l₂ then 0 else W.p i l a l₁ * W.p j l₁ b l₂
open Classical in
theorem step (i j k : Q) (l : Λ) (a b c : Bool) : ∑ l₁, ∑ l₂, W.p i l a l₁ * W.p j l₁ b l₂ * W.ans k l₂ c ≤
    W.ans i l a * W.ans j l b * W.ans k l c + ∑ l₁, ∑ l₂, (if W.kept j l l₁ ∧ W.kept k l l₂ then 0 else W.p i l a l₁ * W.p j l₁ b l₂) * W.ans k l₂ c := by
  have h : ∀ l₁, ∑ l₂, W.p i l a l₁ * W.p j l₁ b l₂ * W.ans k l₂ c ≤
      W.p i l a l₁ * (W.ans j l b * W.ans k l c) + ∑ l₂, (if W.kept j l l₁ ∧ W.kept k l l₂ then 0 else W.p i l a l₁ * W.p j l₁ b l₂) * W.ans k l₂ c := by
    intro l₁
    have P := W.nn i l a l₁
    by_cases hj : W.kept j l l₁
    · rw [← hj b, World.ans, sum_mul, mul_sum, ← sum_add_distrib]
      refine sum_le_sum fun l₂ _ => ?_
      have R := W.nn j l₁ b l₂
      by_cases hk : W.kept k l l₂
      · rw [if_pos ⟨hj, hk⟩, hk c]; linarith [mul_assoc (W.p i l a l₁) (W.p j l₁ b l₂) (W.ans k l c)]
      · rw [if_neg fun h => hk h.2]; have := mul_nonneg P (mul_nonneg R (W.ans_nn k l c)); linarith
    · have : 0 ≤ W.p i l a l₁ * (W.ans j l b * W.ans k l c) := mul_nonneg P (mul_nonneg (W.ans_nn _ _ _) (W.ans_nn _ _ _))
      have e : ∑ l₂, (if W.kept j l l₁ ∧ W.kept k l l₂ then 0 else W.p i l a l₁ * W.p j l₁ b l₂) * W.ans k l₂ c = ∑ l₂, W.p i l a l₁ * W.p j l₁ b l₂ * W.ans k l₂ c :=
        sum_congr rfl fun l₂ _ => by rw [if_neg fun h => hj h.1]
      rw [e]; linarith
  refine (sum_le_sum fun l₁ _ => h l₁).trans ?_
  rw [sum_add_distrib, ← sum_mul, mul_assoc]; rfl
/-- **One run.**  Chance of the right product ≤ what unchanged contents allow + chance of a change. -/
theorem one_run (i j k : Q) {s : ℝ} (hs : s = 1 ∨ s = -1) (l : Λ) :
    W.right i j k s l ≤ (1 + s * (W.mean l i * W.mean l j * W.mean l k)) / 2 + W.changed i j k l := by
  classical
  have A : W.right i j k s l ≤ (∑ a, ∑ b, ∑ c, if sgn a * sgn b * sgn c = s then W.ans i l a * W.ans j l b * W.ans k l c else 0) + W.changed i j k l := by
    unfold World.right World.changed
    rw [← sum_add_distrib]; refine sum_le_sum fun a _ => ?_
    rw [← sum_add_distrib]; refine sum_le_sum fun b _ => ?_
    have e : ∑ l₁, ∑ l₂, (if W.kept j l l₁ ∧ W.kept k l l₂ then 0 else W.p i l a l₁ * W.p j l₁ b l₂) =
        ∑ c, ∑ l₁, ∑ l₂, (if W.kept j l l₁ ∧ W.kept k l l₂ then 0 else W.p i l a l₁ * W.p j l₁ b l₂) * W.ans k l₂ c := by
      rw [Fintype.sum_bool, ← sum_add_distrib]; refine sum_congr rfl fun l₁ _ => ?_
      rw [← sum_add_distrib]; refine sum_congr rfl fun l₂ _ => ?_
      rw [← mul_add, W.ans_one, mul_one]
    rw [e, ← sum_add_distrib]; refine sum_le_sum fun c _ => ?_
    have n : 0 ≤ ∑ l₁, ∑ l₂, (if W.kept j l l₁ ∧ W.kept k l l₂ then 0 else W.p i l a l₁ * W.p j l₁ b l₂) * W.ans k l₂ c :=
      sum_nonneg fun l₁ _ => sum_nonneg fun l₂ _ => mul_nonneg (by split_ifs; exacts [le_rfl, mul_nonneg (W.nn _ _ _ _) (W.nn _ _ _ _)]) (W.ans_nn _ _ _)
    split_ifs
    · exact step W i j k l a b c
    · simpa using n
  refine A.trans (add_le_add ?_ le_rfl)
  have x := W.ans_one i l; have y := W.ans_one j l; have z := W.ans_one k l
  have x' : W.ans i l false = 1 - W.ans i l true := by linarith
  have y' : W.ans j l false = 1 - W.ans j l true := by linarith
  have z' : W.ans k l false = 1 - W.ans k l true := by linarith
  simp only [Fintype.sum_bool, World.mean, sgn, x', y', z']
  rcases hs with r | r <;> subst r <;> norm_num <;> ring_nf <;> exact le_rfl

/-! ### Worst case: settled lists -/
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
/-- **Unavoidable change.**  If every settled list of answers fails in at least b of the N runs (Σ sign·product ≤ N − 2b), then in EVERY world with fresh devices, whatever the chances of its readings,
from every starting content: Σ over the runs of (chance of a change inside the run + chance of a wrong product) ≥ b. -/
theorem unavoidable [Fintype Q] [DecidableEq Q] {N : ℕ} (R : Runs N Q) (b : ℝ) (lists : ∀ v : Q → ℝ, PM v → ∑ c, R.s c * (v (R.i c) * v (R.j c) * v (R.k c)) ≤ N - 2 * b) (l : Λ) :
    b ≤ ∑ c, (W.changed (R.i c) (R.j c) (R.k c) l + (1 - W.right (R.i c) (R.j c) (R.k c) (R.s c) l)) := by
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
  have H := sum_le_sum fun c (_ : c ∈ univ) => one_run W (R.i c) (R.j c) (R.k c) (R.pm c) l
  have e₁ : ∑ c, ((1 + R.s c * (W.mean l (R.i c) * W.mean l (R.j c) * W.mean l (R.k c))) / 2 + W.changed (R.i c) (R.j c) (R.k c) l) =
      (N + ∑ c, R.s c * (W.mean l (R.i c) * W.mean l (R.j c) * W.mean l (R.k c))) / 2 + ∑ c, W.changed (R.i c) (R.j c) (R.k c) l := by
    rw [sum_add_distrib, ← sum_div, sum_add_distrib]; simp
  have e₂ : ∑ c, (W.changed (R.i c) (R.j c) (R.k c) l + (1 - W.right (R.i c) (R.j c) (R.k c) (R.s c) l)) =
      ∑ c, W.changed (R.i c) (R.j c) (R.k c) l + (N - ∑ c, W.right (R.i c) (R.j c) (R.k c) (R.s c) l) := by
    rw [sum_add_distrib, sum_sub_distrib]; simp
  rw [e₁] at H; rw [e₂]
  have h' : ∑ c, R.s c * (W.mean l (R.i c) * W.mean l (R.j c) * W.mean l (R.k c)) ≤ N - 2 * b := h
  linarith
/-- the same for every spread of starting contents -/
theorem unavoidable_mean [Fintype Q] [DecidableEq Q] {N : ℕ} (R : Runs N Q) (b : ℝ) (lists : ∀ v : Q → ℝ, PM v → ∑ c, R.s c * (v (R.i c) * v (R.j c) * v (R.k c)) ≤ N - 2 * b)
    (μ : Λ → ℝ) (nn : ∀ l, 0 ≤ μ l) (one : ∑ l, μ l = 1) :
    b ≤ ∑ c, ((∑ l, μ l * W.changed (R.i c) (R.j c) (R.k c) l) + (1 - ∑ l, μ l * W.right (R.i c) (R.j c) (R.k c) (R.s c) l)) := by
  have h := sum_le_sum fun l (_ : l ∈ univ) => mul_le_mul_of_nonneg_left (unavoidable W R b lists l) (nn l)
  rw [← sum_mul, one, one_mul] at h
  refine h.trans (le_of_eq ?_)
  simp_rw [mul_sum]; rw [sum_comm]; refine sum_congr rfl fun c _ => ?_
  simp_rw [mul_add, mul_sub, mul_one]; rw [sum_add_distrib, sum_sub_distrib, one]
theorem six {a b c d e f : ℝ} (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1) (hc : c = 1 ∨ c = -1) (hd : d = 1 ∨ d = -1) (he : e = 1 ∨ e = -1) (hf : f = 1 ∨ f = -1)
    (h : a * b * c * d * e * f = -1) : a + b + c + d + e + f ≤ 4 := by
  rcases ha with r | r <;> rcases hb with s | s <;> rcases hc with t | t <;> rcases hd with u | u <;> rcases he with v | v <;> rcases hf with w | w <;>
    rw [r, s, t, u, v, w] at h ⊢ <;> first | (exfalso; norm_num at h; done) | norm_num
theorem pm3 {s x y z : ℝ} (hs : s = 1 ∨ s = -1) (hx : x = 1 ∨ x = -1) (hy : y = 1 ∨ y = -1) (hz : z = 1 ∨ z = -1) : s * (x * y * z) = 1 ∨ s * (x * y * z) = -1 := by
  rcases hs with r | r <;> rcases hx with s | s <;> rcases hy with t | t <;> rcases hz with u | u <;> rw [r, s, t, u] <;> norm_num
theorem sq {x : ℝ} (h : x = 1 ∨ x = -1) : x * x = 1 := by rcases h with r | r <;> rw [r] <;> norm_num
/-- three couples of three bodies, letters X, Z, Y; three lines with the couples' signs t, three columns with sign + -/
def threeCouples (t : Fin 3 → ℝ) (ht : ∀ x, t x = 1 ∨ t x = -1) : Runs 6 (Fin 9) where
  i := ![0, 3, 6, 0, 1, 2]
  j := ![1, 4, 7, 3, 4, 5]
  k := ![2, 5, 8, 6, 7, 8]
  s := ![t 0, t 1, t 2, 1, 1, 1]
  pm := by intro c; fin_cases c <;> simp [ht]
  ij := by decide
  ik := by decide
  jk := by decide
/-- **Six runs.**  Product of the three couple signs −1: changes inside the runs + wrong products ≥ 1, in every world with fresh devices. -/
theorem six_runs (t : Fin 3 → ℝ) (ht : ∀ x, t x = 1 ∨ t x = -1) (odd : t 0 * t 1 * t 2 = -1) (μ : Λ → ℝ) (nn : ∀ l, 0 ≤ μ l) (one : ∑ l, μ l = 1) (W : World Λ (Fin 9)) :
    let R := threeCouples t ht
    1 ≤ ∑ c, ((∑ l, μ l * W.changed (R.i c) (R.j c) (R.k c) l) + (1 - ∑ l, μ l * W.right (R.i c) (R.j c) (R.k c) (R.s c) l)) := by
  refine unavoidable_mean W (threeCouples t ht) 1 (fun v hv => ?_) μ nn one
  have h := six (pm3 (ht 0) (hv 0) (hv 1) (hv 2)) (pm3 (ht 1) (hv 3) (hv 4) (hv 5)) (pm3 (ht 2) (hv 6) (hv 7) (hv 8)) (pm3 (.inl rfl) (hv 0) (hv 3) (hv 6)) (pm3 (.inl rfl) (hv 1) (hv 4) (hv 7)) (pm3 (.inl rfl) (hv 2) (hv 5) (hv 8))
    (by
      have e : t 0 * (v 0 * v 1 * v 2) * (t 1 * (v 3 * v 4 * v 5)) * (t 2 * (v 6 * v 7 * v 8)) * (1 * (v 0 * v 3 * v 6)) * (1 * (v 1 * v 4 * v 7)) * (1 * (v 2 * v 5 * v 8))
        = (t 0 * t 1 * t 2) * (v 0 * v 0) * (v 1 * v 1) * (v 2 * v 2) * (v 3 * v 3) * (v 4 * v 4) * (v 5 * v 5) * (v 6 * v 6) * (v 7 * v 7) * (v 8 * v 8) := by ring
      rw [e, odd]; simp only [sq (hv _)]; norm_num)
  rw [Fin.sum_univ_six]
  show t 0 * (v 0 * v 1 * v 2) + t 1 * (v 3 * v 4 * v 5) + t 2 * (v 6 * v 7 * v 8) + 1 * (v 0 * v 3 * v 6) + 1 * (v 1 * v 4 * v 7) + 1 * (v 2 * v 5 * v 8) ≤ ((6 : ℕ) : ℝ) - 2 * 1
  norm_num at h ⊢; linarith
/-- three bodies with single questions X (0,1,2) and Y (3,4,5), asked one body after another: XXX = +, XYY = YXY = YYX = − -/
def threeBodies : Runs 4 (Fin 6) where
  i := ![0, 0, 3, 3]
  j := ![1, 4, 1, 4]
  k := ![2, 5, 5, 2]
  s := ![1, -1, -1, -1]
  pm := by intro c; fin_cases c <;> simp
  ij := by decide
  ik := by decide
  jk := by decide
/-- **The change must reach other bodies.**  Here each question belongs to another body, and `changed` counts only changes of bodies not asked yet. -/
theorem reach (μ : Λ → ℝ) (nn : ∀ l, 0 ≤ μ l) (one : ∑ l, μ l = 1) (W : World Λ (Fin 6)) :
    let R := threeBodies
    1 ≤ ∑ c, ((∑ l, μ l * W.changed (R.i c) (R.j c) (R.k c) l) + (1 - ∑ l, μ l * W.right (R.i c) (R.j c) (R.k c) (R.s c) l)) := by
  refine unavoidable_mean W threeBodies 1 (fun v hv => ?_) μ nn one
  rw [Fin.sum_univ_four]
  show 1 * (v 0 * v 1 * v 2) + -1 * (v 0 * v 4 * v 5) + -1 * (v 3 * v 1 * v 5) + -1 * (v 3 * v 4 * v 2) ≤ ((4 : ℕ) : ℝ) - 2 * 1
  rcases hv 0 with r | r <;> rcases hv 1 with s | s <;> rcases hv 2 with t | t <;> rcases hv 3 with u | u <;> rcases hv 4 with w | w <;> rcases hv 5 with x | x <;>
    rw [r, s, t, u, w, x] <;> norm_num

/-! ### Many like bodies, balance of flips, certainty -/
/-- n bodies, whatever their preparation; c: the product of the three averages of one body at its present contents (±1 if answers are settled).  A full odd comparison of bodies i, j needs a change, or errs, with chance at least (1 + c i · c j)/2
(`one_run`, comparisons with product averages).  Summed over ordered pairs of different bodies: at least n(n−2)/2 of n(n−1). -/
theorem like_bodies {n : ℕ} (c : Fin n → ℝ) (h : ∀ i, |c i| ≤ 1) : (n : ℝ) * (n - 2) / 2 ≤ ∑ i, ∑ j, if i = j then (0 : ℝ) else (1 + c i * c j) / 2 := by
  have e : ∀ i j, (1 + c i * c j) / 2 - (if i = j then 1 else 0) ≤ if i = j then (0 : ℝ) else (1 + c i * c j) / 2 := by
    intro i j
    by_cases k : i = j
    · subst k; simp only [if_true]; have := abs_le.1 (h i); nlinarith
    · simp [k]
  refine le_trans ?_ (sum_le_sum fun i _ => sum_le_sum fun j _ => e i j)
  simp_rw [sum_sub_distrib, ← sum_div, sum_add_distrib, ← mul_sum, ← sum_mul]
  simp; nlinarith [mul_self_nonneg (∑ i, c i)]
/-- **Independent bodies of the same make: at least half.**  Contents of the pair: (l, l'), chances ν l · ν l'.  At given contents each comparison L has the average x_L(l) · x_L(l').  Odd sign.  Then change + wrong product ≥ 1/2 in a full comparison. -/
theorem alike_half {B : Type} [Fintype B] (W : World (B × B) Q) (i j k : Q) (x : Q → B → ℝ) (ν : B → ℝ) (nn : ∀ l, 0 ≤ ν l) (one : ∑ l, ν l = 1)
    (h : ∀ q l l', W.mean (l, l') q = x q l * x q l') :
    1 / 2 ≤ ∑ l, ∑ l', ν l * ν l' * (W.changed i j k (l, l') + (1 - W.right i j k (-1) (l, l'))) := by
  have e : ∑ l, ∑ l', ν l * ν l' * ((1 + (x i l * x j l * x k l) * (x i l' * x j l' * x k l')) / 2) = (1 + (∑ l, ν l * (x i l * x j l * x k l)) * (∑ l, ν l * (x i l * x j l * x k l))) / 2 := by
    have : ∀ l l', ν l * ν l' * ((1 + (x i l * x j l * x k l) * (x i l' * x j l' * x k l')) / 2) = (ν l * ν l' + (ν l * (x i l * x j l * x k l)) * (ν l' * (x i l' * x j l' * x k l'))) / 2 := fun l l' => by ring
    simp_rw [this, ← sum_div, sum_add_distrib, ← mul_sum, ← sum_mul, one]; norm_num
  refine le_trans ?_ (sum_le_sum fun l _ => sum_le_sum fun l' _ => mul_le_mul_of_nonneg_left (?_ : (1 + (x i l * x j l * x k l) * (x i l' * x j l' * x k l')) / 2 ≤ _) (mul_nonneg (nn l) (nn l')))
  · rw [e]; nlinarith [mul_self_nonneg (∑ l, ν l * (x i l * x j l * x k l))]
  · have := one_run W i j k (s := -1) (.inr rfl) (l, l'); rw [h, h, h] at this; linarith
/-- **Gentleness caps the flips.**  Settled answers v before and v' after with the same average m: the chance of a flip is at most 1 − |m|. -/
theorem balance (d : Λ → ℝ) (nn : ∀ l, 0 ≤ d l) (one : ∑ l, d l = 1) (v v' : Λ → ℝ) (h : PM v) (h' : PM v') {m : ℝ} (e : ∑ l, d l * v l = m) (e' : ∑ l, d l * v' l = m) :
    ∑ l, (if v l = v' l then 0 else d l) ≤ 1 - |m| := by
  have key : ∀ s : ℝ, (s = 1 ∨ s = -1) → ∑ l, (if v l = v' l then 0 else d l) ≤ 1 - s * m := by
    intro s hs
    have : 1 - s * m = ∑ l, d l * (1 - s * (v l + v' l) / 2) := by
      have : ∀ l, d l * (1 - s * (v l + v' l) / 2) = d l - s / 2 * (d l * v l) - s / 2 * (d l * v' l) := fun l => by ring
      simp_rw [this, sum_sub_distrib, ← mul_sum]; rw [one, e, e']; ring
    rw [this]; refine sum_le_sum fun l _ => ?_
    have := nn l
    rcases h l with a | a <;> rcases h' l with b | b <;> rcases hs with c | c <;> rw [a, b, c] <;> norm_num <;> linarith
  rcases abs_cases m with ⟨r, _⟩ | ⟨r, _⟩ <;> rw [r]
  · simpa using key 1 (.inl rfl)
  · simpa using key (-1) (.inr rfl)
/-- a certain answer is certain in every sorted part: here the average alone is enough -/
theorem certain (d : Λ → ℝ) (nn : ∀ l, 0 ≤ d l) (one : ∑ l, d l = 1) (v : Λ → ℝ) (le : ∀ l, v l ≤ 1) (e : ∑ l, d l * v l = 1) : ∀ l, d l ≠ 0 → v l = 1 := by
  have z : ∑ l, d l * (1 - v l) = 0 := by simp_rw [mul_sub, mul_one]; rw [sum_sub_distrib, one, e]; ring
  intro l hl
  have := (sum_eq_zero_iff_of_nonneg fun l _ => mul_nonneg (nn l) (sub_nonneg.2 (le l))).1 z l (mem_univ l)
  linarith [(mul_eq_zero.1 this).resolve_left hl]

/-! ### Endless contents: any probability space, no condition on the answers -/
open MeasureTheory in
/-- six runs, settled answers: v first-asked, u in the runs; `bad c`: an answer of run c differs from v or the product is wrong -/
theorem any_contents {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (bad : Fin 6 → Set Ω) (t : Fin 3 → ℝ) (ht : ∀ x, t x = 1 ∨ t x = -1) (odd : t 0 * t 1 * t 2 = -1)
    (v : Ω → Fin 9 → ℝ) (u : Ω → Fin 6 → Fin 3 → ℝ)
    (def_bad : ∀ c x, x ∉ bad c → u x c 0 = v x ((threeCouples t ht).i c) ∧ u x c 1 = v x ((threeCouples t ht).j c) ∧ u x c 2 = v x ((threeCouples t ht).k c) ∧ u x c 0 * u x c 1 * u x c 2 = (threeCouples t ht).s c) :
    1 ≤ ∑ c, μ (bad c) := by
  have cover : (Set.univ : Set Ω) ⊆ ⋃ c, bad c := by
    intro x _
    by_contra k
    simp only [Set.mem_iUnion, not_exists] at k
    have g : ∀ c, v x ((threeCouples t ht).i c) * v x ((threeCouples t ht).j c) * v x ((threeCouples t ht).k c) = (threeCouples t ht).s c := fun c => by
      obtain ⟨a, b, d, e⟩ := def_bad c x (k c); rw [← a, ← b, ← d, e]
    have g0 : v x 0 * v x 1 * v x 2 = t 0 := g 0
    have g1 : v x 3 * v x 4 * v x 5 = t 1 := g 1
    have g2 : v x 6 * v x 7 * v x 8 = t 2 := g 2
    have g3 : v x 0 * v x 3 * v x 6 = 1 := g 3
    have g4 : v x 1 * v x 4 * v x 7 = 1 := g 4
    have g5 : v x 2 * v x 5 * v x 8 = 1 := g 5
    have e : t 0 * t 1 * t 2 = (v x 0 * v x 3 * v x 6) * (v x 1 * v x 4 * v x 7) * (v x 2 * v x 5 * v x 8) := by rw [← g0, ← g1, ← g2]; ring
    rw [g3, g4, g5, odd] at e; norm_num at e
  calc (1 : ENNReal) = μ Set.univ := measure_univ.symm
    _ ≤ μ (⋃ c, bad c) := measure_mono cover
    _ ≤ ∑ c, μ (bad c) := measure_iUnion_fintype_le _ _
end Change
#print axioms Change.one_run
#print axioms Change.cube
#print axioms Change.unavoidable
#print axioms Change.unavoidable_mean
#print axioms Change.six_runs
#print axioms Change.reach
#print axioms Change.like_bodies
#print axioms Change.alike_half
#print axioms Change.balance
#print axioms Change.certain
#print axioms Change.any_contents
