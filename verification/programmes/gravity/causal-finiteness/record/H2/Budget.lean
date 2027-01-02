import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Vector
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxSize 1024
/-!
# Lifetime budget of hidden data in repeated Bell tests, with signalling and with settings of any origin

`X` runs with weights `p`. `h x` is everything hidden that ever influences the answers. In round `t` the settings are `a t x`, `b t x`, the answers
`q t x`, `r t x`. `past t x` lists settings and answers of both wings before round `t`.
Hypotheses of `budget`: (1) `h`, the earlier record and the present settings fix the answers; (2) after every earlier record each setting pair occurs.
Nothing is assumed on the correlation of settings and hidden data. `S`, `sig` are the observed CHSH value and the observed total
signalling (sum of the four differences of means) after a given earlier record.
-/
namespace Budget
open Finset Real

/-- a split of a weight adds at least `2 log 2` times the smaller part -/
theorem split (P N : ℝ) (hP : 0 ≤ P) (hN : 0 ≤ N) : 2 * log 2 * min P N ≤ negMulLog P + negMulLog N - negMulLog (P + N) := by
  wlog h : P ≤ N generalizing P N
  · have := this N P hN hP (le_of_not_ge h)
    rw [min_comm, add_comm P N]; linarith
  rcases hP.eq_or_lt with rfl | hP
  · simp [hN]
  have hN : 0 < N := hP.trans_le h
  have hw : 0 < P + N := by linarith
  rw [min_eq_left h]
  set x := P / (P + N) with hx
  have x0 : 0 ≤ x := by positivity
  have x1 : 2 * x ≤ 1 := by rw [hx, ← mul_div_assoc, div_le_one hw]; linarith
  have cc := strictConcave_binEntropy.concaveOn
  have c := cc.2 (show (0 : ℝ) ∈ Set.Icc 0 1 by norm_num) (show (2⁻¹ : ℝ) ∈ Set.Icc 0 1 by norm_num) (show 0 ≤ 1 - 2 * x by linarith) (show 0 ≤ 2 * x by linarith) (by ring)
  simp only [smul_eq_mul, mul_zero, binEntropy_zero, zero_add, binEntropy_two_inv] at c
  rw [show 2 * x * 2⁻¹ = x by ring] at c
  have e : (P + N) * binEntropy x = negMulLog P + negMulLog N - negMulLog (P + N) := by
    have y : 1 - x = N / (P + N) := by rw [hx]; field_simp; ring
    rw [binEntropy_eq_negMulLog_add_negMulLog_one_sub, y, hx]
    simp only [negMulLog, log_div hP.ne' hw.ne', log_div hN.ne' hw.ne']
    field_simp; ring
  rw [← e]
  calc 2 * log 2 * P = (P + N) * (2 * x * log 2) := by rw [hx]; field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left c hw.le

def sgn (b : Bool) : ℝ := if b then -1 else 1

section
variable {X : Type*} [Fintype X] {α β γ : Type*} [DecidableEq α] [DecidableEq β] [DecidableEq γ]

/-- weight of the runs with record `z` -/
noncomputable def wt (p : X → ℝ) (h : X → α) (z : α) : ℝ := ∑ x with h x = z, p x
/-- entropy (natural units) of a record -/
noncomputable def ent (p : X → ℝ) (h : X → α) : ℝ := ∑ x, p x * -log (wt p h (h x))

theorem wt_pos (p : X → ℝ) (pos : ∀ x, 0 ≤ p x) (h : X → α) (x : X) (e : 0 < p x) : 0 < wt p h (h x) :=
  e.trans_le (single_le_sum (f := p) (fun i _ => pos i) (by simp))

theorem wt_nonneg (p : X → ℝ) (pos : ∀ x, 0 ≤ p x) (h : X → α) (z : α) : 0 ≤ wt p h z := sum_nonneg fun i _ => pos i

theorem ent_mono (p : X → ℝ) (pos : ∀ x, 0 ≤ p x) (h : X → α) (g : X → β) (f : ∀ a b, g a = g b → h a = h b) : ent p h ≤ ent p g := by
  refine sum_le_sum fun ω _ => ?_
  rcases (pos ω).eq_or_lt with e | e
  · rw [← e]; simp
  refine mul_le_mul_of_nonneg_left (neg_le_neg (log_le_log (wt_pos p pos g ω e) ?_)) e.le
  exact sum_le_sum_of_subset_of_nonneg (fun a ha => by simp only [mem_filter, mem_univ, true_and] at ha ⊢; exact f _ _ ha) fun i _ _ => pos i

/-- strong subadditivity -/
theorem ssa (p : X → ℝ) (pos : ∀ x, 0 ≤ p x) (one : ∑ x, p x = 1) (a : X → α) (b : X → β) (c : X → γ) :
    ent p (fun x => (a x, b x, c x)) + ent p b ≤ ent p (fun x => (a x, b x)) + ent p (fun x => (b x, c x)) := by
  set W : X → ℝ := fun x => wt p (fun x => (a x, b x, c x)) (a x, b x, c x) with hW
  set V : X → ℝ := fun x => wt p b (b x) with hV
  set F : X → ℝ := fun x => wt p (fun x => (a x, b x)) (a x, b x) with hF
  set G : X → ℝ := fun x => wt p (fun x => (b x, c x)) (b x, c x) with hG
  have V0 : ∀ x, 0 ≤ V x := fun x => wt_nonneg p pos _ _
  have W0 : ∀ x, 0 ≤ W x := fun x => wt_nonneg p pos _ _
  have inner : ∀ y z, ∑ x, p x / (W x * V x) * ((if (a y, b y) = (a x, b x) then 1 else 0) * (if (b z, c z) = (b x, c x) then 1 else 0)) ≤
      if b z = b y then (V y)⁻¹ else 0 := by
    intro y z
    by_cases e : b z = b y
    · rw [if_pos e]
      have : ∀ x, p x / (W x * V x) * ((if (a y, b y) = (a x, b x) then 1 else 0) * (if (b z, c z) = (b x, c x) then 1 else 0)) =
          (if (a x, b x, c x) = (a y, b y, c z) then p x else 0) * ((wt p (fun x => (a x, b x, c x)) (a y, b y, c z))⁻¹ * (V y)⁻¹) := by
        intro x
        by_cases g : (a x, b x, c x) = (a y, b y, c z)
        · have g' := g
          simp only [Prod.mk.injEq] at g'
          rw [if_pos g, if_pos (by simp [g'.1, g'.2.1]), if_pos (by simp [g'.2.1, g'.2.2, e])]
          simp only [hW, hV]; rw [g, g'.2.1, div_eq_mul_inv, mul_inv]; ring
        · rw [if_neg g]
          by_cases g1 : (a y, b y) = (a x, b x)
          · rw [if_neg (c := (b z, c z) = (b x, c x))]
            · simp
            · intro g2; simp only [Prod.mk.injEq] at g1 g2 g; exact g ⟨g1.1.symm, g1.2.symm, g2.2.symm⟩
          · rw [if_neg g1]; simp
      rw [sum_congr rfl fun x _ => this x, ← sum_mul, ← sum_filter, ← mul_assoc]
      refine mul_le_of_le_one_left (inv_nonneg.2 (V0 y)) ?_
      exact mul_inv_le_one
    · rw [if_neg e]
      refine le_of_eq (sum_eq_zero fun x _ => ?_)
      by_cases g1 : (a y, b y) = (a x, b x)
      · rw [if_neg (c := (b z, c z) = (b x, c x))]
        · simp
        · intro g2; simp only [Prod.mk.injEq] at g1 g2; exact e (g2.1.trans g1.2.symm)
      · rw [if_neg g1]; simp
  have key : ∑ x, p x * (F x * G x / (W x * V x)) ≤ 1 := by
    have e : ∀ x, p x * (F x * G x / (W x * V x)) = ∑ y, ∑ z, p y * p z * (p x / (W x * V x) * ((if (a y, b y) = (a x, b x) then 1 else 0) * (if (b z, c z) = (b x, c x) then 1 else 0))) := by
      intro x
      have f1 : F x = ∑ y, p y * (if (a y, b y) = (a x, b x) then 1 else 0) := by simp [hF, wt, sum_filter]
      have g1 : G x = ∑ y, p y * (if (b y, c y) = (b x, c x) then 1 else 0) := by simp [hG, wt, sum_filter]
      rw [mul_div_assoc', mul_comm (p x), mul_div_assoc, f1, g1, sum_mul_sum, sum_mul]
      refine sum_congr rfl fun y _ => ?_
      rw [sum_mul]; refine sum_congr rfl fun z _ => ?_
      ring
    rw [sum_congr rfl fun x _ => e x, sum_comm]
    calc _ = ∑ y, ∑ z, p y * p z * ∑ x, p x / (W x * V x) * ((if (a y, b y) = (a x, b x) then 1 else 0) * (if (b z, c z) = (b x, c x) then 1 else 0)) := by
          refine sum_congr rfl fun y _ => ?_
          rw [sum_comm]; refine sum_congr rfl fun z _ => ?_
          rw [mul_sum]
      _ ≤ ∑ y, ∑ z, p y * p z * (if b z = b y then (V y)⁻¹ else 0) :=
          sum_le_sum fun y _ => sum_le_sum fun z _ => mul_le_mul_of_nonneg_left (inner y z) (mul_nonneg (pos y) (pos z))
      _ = ∑ y, p y * (V y * (V y)⁻¹) := by
          refine sum_congr rfl fun y _ => ?_
          have v : V y = ∑ z, if b z = b y then p z else 0 := by simp [hV, wt, sum_filter]
          rw [show V y * (V y)⁻¹ = (∑ z, if b z = b y then p z else 0) * (V y)⁻¹ by rw [← v], sum_mul, mul_sum]
          refine sum_congr rfl fun z _ => ?_
          split_ifs <;> ring
      _ ≤ ∑ y, p y := sum_le_sum fun y _ => mul_le_of_le_one_right (pos y) mul_inv_le_one
      _ = 1 := one
  have pt : ∀ x, p x * -log (W x) + p x * -log (V x) - p x * -log (F x) - p x * -log (G x) ≤ p x * (F x * G x / (W x * V x)) - p x := by
    intro x
    rcases (pos x).eq_or_lt with e | e
    · rw [← e]; simp
    have w := wt_pos p pos (fun x => (a x, b x, c x)) x e
    have v := wt_pos p pos b x e
    have f := wt_pos p pos (fun x => (a x, b x)) x e
    have g := wt_pos p pos (fun x => (b x, c x)) x e
    change 0 < W x at w; change 0 < V x at v; change 0 < F x at f; change 0 < G x at g
    have l := log_le_sub_one_of_pos (show 0 < F x * G x / (W x * V x) by positivity)
    rw [log_div (by positivity) (by positivity), log_mul f.ne' g.ne', log_mul w.ne' v.ne'] at l
    have := mul_le_mul_of_nonneg_left l e.le
    linarith
  have s := sum_le_sum fun x (_ : x ∈ univ) => pt x
  simp only [sum_sub_distrib, sum_add_distrib] at s
  rw [one] at s
  change (∑ x, p x * -log (W x)) + (∑ x, p x * -log (V x)) ≤ (∑ x, p x * -log (F x)) + ∑ x, p x * -log (G x)
  linarith

/-- mean of `f` over the runs with record `z` -/
noncomputable def mean (p : X → ℝ) (h : X → α) (f : X → ℝ) (z : α) : ℝ := (∑ x with h x = z, p x * f x) / wt p h z

/-- observed CHSH value after the earlier record `z` -/
noncomputable def S (p : X → ℝ) (P : X → α) (a b q r : X → Bool) (z : α) : ℝ :=
  ∑ i, ∑ j, sgn (i && j) * mean p (fun x => (P x, a x, b x)) (fun x => sgn (q x) * sgn (r x)) (z, i, j)

/-- observed signalling after the earlier record `z`: the sum of the four shifts of a mean by the far setting -/
noncomputable def sig (p : X → ℝ) (P : X → α) (a b q r : X → Bool) (z : α) : ℝ :=
  (∑ i, |mean p (fun x => (P x, a x, b x)) (fun x => sgn (q x)) (z, i, false) - mean p (fun x => (P x, a x, b x)) (fun x => sgn (q x)) (z, i, true)|) +
  ∑ j, |mean p (fun x => (P x, a x, b x)) (fun x => sgn (r x)) (z, false, j) - mean p (fun x => (P x, a x, b x)) (fun x => sgn (r x)) (z, true, j)|

theorem chain (A B E : Bool → Bool → ℝ) (h1 : ∀ i j, |A i j - B i j| ≤ 1 - E i j) (h2 : ∀ i j, |A i j + B i j| ≤ 1 + E i j) (i j : Bool) :
    2 * |A i j| ≤ 4 - (∑ i, ∑ j, sgn (i && j) * E i j) + ((∑ i, |A i false - A i true|) + ∑ j, |B false j - B true j|) := by
  have a1 := abs_le.1 (h1 false false); have a2 := abs_le.1 (h1 false true); have a3 := abs_le.1 (h1 true false); have a4 := abs_le.1 (h2 true true)
  simp only [Fintype.sum_bool, Bool.and_true, Bool.and_false, sgn, if_true, Bool.false_eq_true, if_false]
  have b1 := abs_le.1 (le_refl |A true false - A true true|); have b2 := abs_le.1 (le_refl |A false false - A false true|)
  have b3 := abs_le.1 (le_refl |B false true - B true true|); have b4 := abs_le.1 (le_refl |B false false - B true false|)
  cases i <;> cases j <;> rcases abs_cases (A _ _) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;>
    linarith [a1.1, a1.2, a2.1, a2.2, a3.1, a3.2, a4.1, a4.2, b1.1, b1.2, b2.1, b2.2, b3.1, b3.2, b4.1, b4.2]

/-- one round: entropy of the near answer, given record and settings -/
theorem gain (p : X → ℝ) (pos : ∀ x, 0 ≤ p x) (P : X → α) (a b q r : X → Bool)
    (free : ∀ z, 0 < wt p P z → ∀ i j, 0 < wt p (fun x => (P x, a x, b x)) (z, i, j)) :
    ent p (fun x => (P x, a x, b x)) + log 2 * ∑ x, p x * ((S p P a b q r (P x) - 2 - sig p P a b q r (P x)) / 2) ≤
      ent p (fun x => (q x, P x, a x, b x)) := by
  classical
  set K : X → α × Bool × Bool := fun x => (P x, a x, b x) with hK
  have l := log_pos (show (1 : ℝ) < 2 by norm_num)
  have fib : ∀ F : X → ℝ, ∑ x, F x = ∑ k ∈ univ.image K, ∑ x with K x = k, F x := fun F =>
    (sum_fiberwise_of_maps_to (fun x _ => mem_image_of_mem K (mem_univ x)) F).symm
  rw [mul_sum, ent, ent, ← sum_add_distrib, fib, fib (fun x => p x * -log (wt p (fun x => (q x, P x, a x, b x)) (q x, P x, a x, b x)))]
  refine sum_le_sum fun k _ => ?_
  obtain ⟨z, i, j⟩ := k
  set A := ∑ x ∈ univ.filter (fun x => K x = (z, i, j)) with q x = true, p x with hA
  set N := ∑ x ∈ univ.filter (fun x => K x = (z, i, j)) with q x = false, p x with hN
  have A0 : 0 ≤ A := sum_nonneg fun i _ => pos i
  have N0 : 0 ≤ N := sum_nonneg fun i _ => pos i
  have tot : A + N = wt p K (z, i, j) := by
    rw [wt, ← sum_filter_add_sum_filter_not (univ.filter fun x => K x = (z, i, j)) (fun x => q x = true)]; simp [hA, hN]
  have e1 : ∑ x with K x = (z, i, j), (p x * -log (wt p K (K x)) + log 2 * (p x * ((S p P a b q r (P x) - 2 - sig p P a b q r (P x)) / 2))) =
      negMulLog (A + N) + log 2 * ((A + N) * ((S p P a b q r z - 2 - sig p P a b q r z) / 2)) := by
    rw [sum_add_distrib]
    congr 1
    · rw [negMulLog, tot, neg_mul, ← mul_neg, wt, sum_mul]
      refine sum_congr rfl fun x hx => ?_
      rw [(mem_filter.1 hx).2]; rfl
    · rw [tot, wt, sum_mul, mul_sum]
      refine sum_congr rfl fun x hx => ?_
      have := (mem_filter.1 hx).2
      rw [show P x = z from congrArg Prod.fst this]
  have e2 : ∑ x with K x = (z, i, j), p x * -log (wt p (fun x => (q x, P x, a x, b x)) (q x, P x, a x, b x)) = negMulLog A + negMulLog N := by
    rw [← sum_filter_add_sum_filter_not (univ.filter fun x => K x = (z, i, j)) (fun x => q x = true)]
    have w1 : wt p (fun x => (q x, K x)) (true, (z, i, j)) = A := by
      rw [wt, hA, filter_filter]; exact sum_congr (by ext x; simp [and_comm]) fun _ _ => rfl
    have w2 : wt p (fun x => (q x, K x)) (false, (z, i, j)) = N := by
      rw [wt, hN, filter_filter]; exact sum_congr (by ext x; simp [and_comm]) fun _ _ => rfl
    congr 1
    · rw [negMulLog, neg_mul, ← mul_neg, hA, sum_mul]
      refine sum_congr rfl fun x hx => ?_
      simp only [mem_filter, mem_univ, true_and] at hx
      rw [← hA, ← w1, ← hx.1, ← hx.2]
    · rw [negMulLog, neg_mul, ← mul_neg, hN, sum_mul]
      simp only [Bool.not_eq_true]
      refine sum_congr rfl fun x hx => ?_
      simp only [mem_filter, mem_univ, true_and] at hx
      rw [← hN, ← w2, ← hx.1, ← hx.2]
  rw [e1, e2]
  have sp := split A N A0 N0
  have goal : log 2 * ((A + N) * ((S p P a b q r z - 2 - sig p P a b q r z) / 2)) ≤ 2 * log 2 * min A N := by
    rcases (add_nonneg A0 N0).eq_or_lt with w | w
    · rw [← w]; have := le_min A0 N0; nlinarith
    have wz : 0 < wt p P z := by
      refine w.trans_le ?_
      rw [tot]; refine sum_le_sum_of_subset_of_nonneg (fun x hx => ?_) fun i _ _ => pos i
      simp only [mem_filter, mem_univ, true_and] at hx ⊢; exact congrArg Prod.fst hx
    have f := free z wz
    have ab : ∀ i' j', |mean p K (fun x => sgn (q x)) (z, i', j') - mean p K (fun x => sgn (r x)) (z, i', j')| ≤ 1 - mean p K (fun x => sgn (q x) * sgn (r x)) (z, i', j') ∧
        |mean p K (fun x => sgn (q x)) (z, i', j') + mean p K (fun x => sgn (r x)) (z, i', j')| ≤ 1 + mean p K (fun x => sgn (q x) * sgn (r x)) (z, i', j') := by
      intro i' j'
      have fw := f i' j'
      have o : (1 : ℝ) = (∑ x with K x = (z, i', j'), p x) / wt p K (z, i', j') := (div_self fw.ne').symm
      rw [o]
      simp only [mean, ← sub_div, ← add_div, abs_div, abs_of_pos fw, ← sum_sub_distrib, ← sum_add_distrib]
      constructor <;> refine div_le_div_of_nonneg_right ((abs_sum_le_sum_abs _ _).trans (sum_le_sum fun x _ => ?_)) fw.le <;>
      · have := pos x
        cases q x <;> cases r x <;> simp [sgn, abs_le] <;> linarith
    have c := chain (fun i j => mean p K (fun x => sgn (q x)) (z, i, j)) (fun i j => mean p K (fun x => sgn (r x)) (z, i, j))
      (fun i j => mean p K (fun x => sgn (q x) * sgn (r x)) (z, i, j)) (fun i j => (ab i j).1) (fun i j => (ab i j).2) i j
    change 2 * |mean p K (fun x => sgn (q x)) (z, i, j)| ≤ 4 - S p P a b q r z + sig p P a b q r z at c
    have m : mean p K (fun x => sgn (q x)) (z, i, j) = (N - A) / (A + N) := by
      rw [mean, ← tot, ← sum_filter_add_sum_filter_not (univ.filter fun x => K x = (z, i, j)) (fun x => q x = true)]
      congr 1
      rw [hA, hN]; simp only [Bool.not_eq_true]
      rw [sub_eq_add_neg, add_comm, ← sum_neg_distrib]
      congr 1
      · refine sum_congr rfl fun x hx => ?_
        rw [(mem_filter.1 hx).2]; simp [sgn]
      · refine sum_congr rfl fun x hx => ?_
        rw [(mem_filter.1 hx).2]; simp [sgn]
    rw [m, abs_div, abs_of_pos w] at c
    have c2 : (A + N) * ((S p P a b q r z - 2 - sig p P a b q r z) / 2) ≤ A + N - |N - A| := by
      have : |N - A| = (A + N) * (|N - A| / (A + N)) := by field_simp
      rw [this]; nlinarith
    have mn : A + N - |N - A| = 2 * min A N := by
      rcases le_total A N with h | h
      · rw [min_eq_left h, abs_of_nonneg (by linarith)]; ring
      · rw [min_eq_right h, abs_of_nonpos (by linarith)]; ring
    rw [mn] at c2
    calc _ ≤ log 2 * (2 * min A N) := mul_le_mul_of_nonneg_left c2 l.le
      _ = _ := by ring
  linarith
end

/-- settings and answers of both wings before round `t` -/
def past {X : Type*} (a b q r : ℕ → X → Bool) : ℕ → X → List (Bool × Bool × Bool × Bool)
  | 0, _ => []
  | t + 1, x => (a t x, b t x, q t x, r t x) :: past a b q r t x

section main
variable {X : Type*} [Fintype X] {η : Type*} [DecidableEq η]

/-- information (natural units) of the hidden data on the settings of a round, given the earlier record -/
noncomputable def info (p : X → ℝ) (h : X → η) (P : X → List (Bool × Bool × Bool × Bool)) (a b : X → Bool) : ℝ :=
  ent p (fun x => (P x, a x, b x)) - ent p P - (ent p (fun x => (h x, P x, a x, b x)) - ent p (fun x => (h x, P x)))

theorem info_nonneg (p : X → ℝ) (pos : ∀ x, 0 ≤ p x) (one : ∑ x, p x = 1) (h : X → η) (P : X → List (Bool × Bool × Bool × Bool)) (a b : X → Bool) :
    0 ≤ info p h P a b := by
  have := ssa p pos one h P (fun x => (a x, b x))
  rw [info]; linarith

/-- **Lifetime budget.** Entropy of the hidden data ≥ sum over rounds of (hidden information on the settings) + log 2 * mean of (S - 2 - signalling)/2. -/
theorem budget (p : X → ℝ) (pos : ∀ x, 0 ≤ p x) (one : ∑ x, p x = 1) (h : X → η) (a b q r : ℕ → X → Bool) (m : ℕ)
    (fixed : ∀ t < m, ∀ x y, h x = h y → past a b q r t x = past a b q r t y → a t x = a t y → b t x = b t y → q t x = q t y ∧ r t x = r t y)
    (free : ∀ t < m, ∀ z, 0 < wt p (past a b q r t) z → ∀ i j, 0 < wt p (fun x => (past a b q r t x, a t x, b t x)) (z, i, j)) :
    ∑ t ∈ range m, (info p h (past a b q r t) (a t) (b t) + log 2 * ∑ x, p x *
      ((S p (past a b q r t) (a t) (b t) (q t) (r t) (past a b q r t x) - 2 - sig p (past a b q r t) (a t) (b t) (q t) (r t) (past a b q r t x)) / 2)) ≤ ent p h := by
  have ind : ∀ n ≤ m, ∑ t ∈ range n, (info p h (past a b q r t) (a t) (b t) + log 2 * ∑ x, p x *
      ((S p (past a b q r t) (a t) (b t) (q t) (r t) (past a b q r t x) - 2 - sig p (past a b q r t) (a t) (b t) (q t) (r t) (past a b q r t x)) / 2)) ≤
      ent p (past a b q r n) + ent p h - ent p (fun x => (h x, past a b q r n x)) := by
    intro n
    induction n with
    | zero =>
      intro _
      have e : ent p (fun x => (h x, past a b q r 0 x)) ≤ ent p h := ent_mono p pos _ _ (fun x y e => by simp [past, e])
      have e' : ent p h ≤ ent p (fun x => (h x, past a b q r 0 x)) := ent_mono p pos _ _ (fun x y e => congrArg Prod.fst e)
      have : ent p (past a b q r 0) = 0 := by simp [ent, wt, past, one]
      simp only [range_zero, sum_empty]; linarith
    | succ n ih =>
      intro hn
      rw [sum_range_succ]
      have g := gain p pos (past a b q r n) (a n) (b n) (q n) (r n) (free n (by omega))
      have m1 : ent p (fun x => (q n x, past a b q r n x, a n x, b n x)) ≤ ent p (past a b q r (n + 1)) := ent_mono p pos _ _ (by
        intro x y e
        simp only [past, List.cons.injEq, Prod.mk.injEq] at e ⊢
        exact ⟨e.1.2.2.1, e.2, e.1.1, e.1.2.1⟩)
      have m2 : ent p (fun x => (h x, past a b q r (n + 1) x)) ≤ ent p (fun x => (h x, past a b q r n x, a n x, b n x)) := ent_mono p pos _ _ (by
        intro x y e
        simp only [Prod.mk.injEq] at e
        have f := fixed n (by omega) x y e.1 e.2.1 e.2.2.1 e.2.2.2
        simp [past, e.1, e.2.1, e.2.2.1, e.2.2.2, f.1, f.2])
      have i := ih (by omega)
      rw [info]; linarith
  have e : ent p (past a b q r m) ≤ ent p (fun x => (h x, past a b q r m x)) := ent_mono p pos _ _ (fun x y e => congrArg Prod.snd e)
  linarith [ind m le_rfl]
end main

/-! ## Reuse of a finite hidden string, seen by an observer with a small memory -/
section reuse
variable {X : Type*} [Fintype X] {κ : Type*} [DecidableEq κ] {M : ℕ}

theorem ent_le_card (p : X → ℝ) (pos : ∀ x, 0 ≤ p x) (one : ∑ x, p x = 1) (W : X → Fin M) : ent p W ≤ log M := by
  have ne : Nonempty X := by
    by_contra h; rw [not_nonempty_iff] at h; simp at one
  have c : (0 : ℝ) < M := by exact_mod_cast (W ne.some).pos
  have pt : ∀ x, p x * -log (wt p W (W x)) ≤ p x * log M + (p x * (wt p W (W x))⁻¹ * (M : ℝ)⁻¹ - p x) := fun x => by
    rcases (pos x).eq_or_lt with e | e
    · rw [← e]; simp
    have w := wt_pos p pos W x e
    have l := log_le_sub_one_of_pos (show 0 < (wt p W (W x))⁻¹ * (M : ℝ)⁻¹ by positivity)
    rw [log_mul (inv_ne_zero w.ne') (inv_ne_zero c.ne'), log_inv, log_inv] at l
    have := mul_le_mul_of_nonneg_left l e.le
    linarith
  have g : ∑ x, p x * (wt p W (W x))⁻¹ ≤ M := by
    rw [← sum_fiberwise_of_maps_to (t := univ) (g := W) (fun x _ => mem_univ _)]
    refine (sum_le_sum (g := fun _ => (1 : ℝ)) fun z _ => ?_).trans (by simp)
    have : ∑ x with W x = z, p x * (wt p W (W x))⁻¹ = wt p W z * (wt p W z)⁻¹ := by
      conv_rhs => rw [wt, sum_mul]
      exact sum_congr rfl fun x hx => by rw [(mem_filter.1 hx).2]; rfl
    rw [this]; exact mul_inv_le_one
  refine (sum_le_sum fun x _ => pt x).trans ?_
  rw [sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_mul, one]
  have : (∑ x, p x * (wt p W (W x))⁻¹) * (M : ℝ)⁻¹ ≤ 1 := by rw [← div_eq_mul_inv, div_le_one c]; exact g
  linarith

/-- the signs `s 0, ..., s (t-1)` -/
def pre (s : ℕ → X → Bool) : ℕ → X → List Bool
  | 0, _ => []
  | t + 1, x => s t x :: pre s t x

/-- **Small memory, reused hidden string.** `L` signs with full entropy are used once per period. An observer enters the period with one of `M`
memory contents `W0`; later contents `W t` are fixed by `W0` and the signs of this period already used. Then the entropies of the next sign given the
present memory sum to at least `L log 2 - log M`: over a whole period the observer predicts at most `log M`, however long the string has been in use. -/
theorem leak (p : X → ℝ) (pos : ∀ x, 0 ≤ p x) (one : ∑ x, p x = 1) (s : ℕ → X → Bool) (L : ℕ) (full : L * log 2 ≤ ent p (pre s L))
    (W0 : X → Fin M) (W : ℕ → X → κ) (upd : ∀ t < L, ∀ x y, W0 x = W0 y → pre s t x = pre s t y → W t x = W t y) :
    L * log 2 - log M ≤ ∑ t ∈ range L, (ent p (fun x => (W t x, s t x)) - ent p (W t)) := by
  have ind : ∀ n ≤ L, ent p (fun x => (W0 x, pre s n x)) - ent p W0 ≤ ∑ t ∈ range n, (ent p (fun x => (W t x, s t x)) - ent p (W t)) := by
    intro n
    induction n with
    | zero =>
      intro _
      have := ent_mono p pos (fun x => (W0 x, pre s 0 x)) W0 (fun x y e => by simp [pre, e])
      simp only [range_zero, sum_empty]; linarith
    | succ n ih =>
      intro hn
      rw [sum_range_succ]
      have a := ssa p pos one (fun x => (W0 x, pre s n x)) (W n) (s n)
      have b := ent_mono p pos (fun x => (W0 x, pre s (n + 1) x)) (fun x => ((W0 x, pre s n x), W n x, s n x)) (by
        intro x y e
        simp only [Prod.mk.injEq] at e
        simp [pre, e.1.1, e.1.2, e.2.2])
      have c := ent_mono p pos (fun x => ((W0 x, pre s n x), W n x)) (fun x => (W0 x, pre s n x)) (by
        intro x y e
        simp only [Prod.mk.injEq] at e ⊢
        exact ⟨e, upd n (by omega) x y e.1 e.2⟩)
      linarith [ih (by omega)]
  have a := ind L le_rfl
  have b := ent_mono p pos (pre s L) (fun x => (W0 x, pre s L x)) (fun x y e => congrArg Prod.snd e)
  linarith [ent_le_card p pos one W0]
end reuse

/-! ## Measurement cycles with reset -/
section cycles
variable {L K Y : Type*}

/-- `J = L × K`: laboratory and blank carriers. In round `t` a result `y` is taken (`meas t y`), then a reversible reset `clean t` acts. -/
def run (meas : ℕ → Y → L × K → L × K) (clean : ℕ → L × K → L × K) : ℕ → List Y → L × K → L × K
  | _, [], j => j
  | t, y :: ys, j => run meas clean (t + 1) ys (clean t (meas t y j))

theorem run_inj (meas : ℕ → Y → L × K → L × K) (clean : ℕ → L × K → L × K) (read : ℕ → L × K → Y)
    (hm : ∀ t y, Function.Injective (meas t y)) (hc : ∀ t, Function.Injective (clean t)) (hr : ∀ t y j, read t (meas t y j) = y) :
    ∀ (ys zs : List Y) (t : ℕ) (j j' : L × K), ys.length = zs.length → run meas clean t ys j = run meas clean t zs j' → ys = zs ∧ j = j'
  | [], [], _, _, _, _, h => ⟨rfl, h⟩
  | y :: ys, z :: zs, t, j, j', l, h => by
    have i := run_inj meas clean read hm hc hr ys zs (t + 1) _ _ (by simpa using l) h
    have e := hc t i.2
    have yz : y = z := by rw [← hr t y j, e, hr]
    subst yz
    exact ⟨by rw [i.1], hm t y e⟩

/-- **Cycles need carriers.** If all lists of `n` results can occur and the laboratory is back in one state `l0` after `n` cycles, whatever the results,
then `|Y| ^ n ≤ |K|`: the results sit in the carriers. -/
theorem cycles [Fintype K] [Fintype Y] [DecidableEq Y] (meas : ℕ → Y → L × K → L × K) (clean : ℕ → L × K → L × K) (read : ℕ → L × K → Y)
    (hm : ∀ t y, Function.Injective (meas t y)) (hc : ∀ t, Function.Injective (clean t)) (hr : ∀ t y j, read t (meas t y j) = y)
    (n : ℕ) (j0 : L × K) (l0 : L) (back : ∀ ys : List Y, ys.length = n → (run meas clean 0 ys j0).1 = l0) :
    Fintype.card Y ^ n ≤ Fintype.card K := by
  rw [← card_vector n]
  refine Fintype.card_le_of_injective (fun v : List.Vector Y n => (run meas clean 0 v.1 j0).2) fun v w h => ?_
  have e : run meas clean 0 v.1 j0 = run meas clean 0 w.1 j0 := Prod.ext ((back _ v.2).trans (back _ w.2).symm) h
  exact Subtype.ext (run_inj meas clean read hm hc hr _ _ 0 _ _ (v.2.trans w.2.symm) e).1
end cycles
end Budget
#print axioms Budget.budget
#print axioms Budget.info_nonneg
#print axioms Budget.leak
#print axioms Budget.cycles
