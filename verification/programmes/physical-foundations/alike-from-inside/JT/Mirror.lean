import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Module.Pi
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The mirror: whatever can be prepared can be told apart
`B` contents of the body, `R` contents of everything else (devices, memory, deciders), all finite.
An act is a table `K z w` = chance that total contents `z` go to `w`; one-to-one contacts are the tables with entries 0, 1.
The only demand on the law: the reversed table of an act is an act too (`back`). For one-to-one contacts that form a finite group this holds by repetition. -/
open Finset
namespace JT
variable {B R : Type*} [Fintype B] [Fintype R]
abbrev Act (B R : Type*) := B × R → B × R → ℝ
/-- Weight of body contents `x` after: body starts as `b`, the rest as `s`, act `K`, then only runs are kept in which the rest shows `k`. -/
def prep (K : Act B R) (b : B → ℝ) (s k : R → ℝ) (x : B) : ℝ := ∑ r, ∑ z : B × R, b z.1 * s z.2 * K z (x, r) * k r
/-- Chance, for body contents `x`, that after meeting a rest started as `s` under act `K` the body shows `b` and the rest shows `k`. -/
def test (K : Act B R) (b : B → ℝ) (s k : R → ℝ) (x : B) : ℝ := ∑ r, ∑ z : B × R, s r * K (x, r) z * (b z.1 * k z.2)
/-- Making a spread is a test run backwards. -/
theorem prep_is_test (K : Act B R) (b : B → ℝ) (s k : R → ℝ) : prep K b s k = test (fun z w => K w z) b k s := by
  funext x; unfold prep test; exact sum_congr rfl fun r _ => sum_congr rfl fun z _ => by ring
/-- All tests: acts of the law, helpers started as in `S`, final looks `L` at the body and `Q` at the rest. -/
def Tests (𝒦 : Set (Act B R)) (S Q : Set (R → ℝ)) (L : Set (B → ℝ)) : Set (B → ℝ) := {t | ∃ K ∈ 𝒦, ∃ b ∈ L, ∃ s ∈ S, ∃ k ∈ Q, t = test K b s k}
def Preps (𝒦 : Set (Act B R)) (S Q : Set (R → ℝ)) (L₀ : Set (B → ℝ)) : Set (B → ℝ) := {t | ∃ K ∈ 𝒦, ∃ b ∈ L₀, ∃ s ∈ S, ∃ k ∈ Q, t = prep K b s k}

theorem lin3 {𝒦 : Set (Act B R)} {S Q : Set (R → ℝ)} {L : Set (B → ℝ)} {K : Act B R} (hK : K ∈ 𝒦)
    {b : B → ℝ} {s k : R → ℝ} (hb : b ∈ Submodule.span ℝ L) (hs : s ∈ Submodule.span ℝ S) (hk : k ∈ Submodule.span ℝ Q) :
    test K b s k ∈ Submodule.span ℝ (Tests 𝒦 S Q L) := by
  induction hb using Submodule.span_induction with
  | zero => have : test K 0 s k = 0 := by funext x; simp [test]
            rw [this]; exact Submodule.zero_mem _
  | add u v _ _ hu hv => have : test K (u + v) s k = test K u s k + test K v s k := by
                           funext x; simp only [test, Pi.add_apply, ← sum_add_distrib]
                           exact sum_congr rfl fun r _ => sum_congr rfl fun z _ => by ring
                         rw [this]; exact Submodule.add_mem _ hu hv
  | smul c u _ hu => have : test K (c • u) s k = c • test K u s k := by
                       funext x; simp only [test, Pi.smul_apply, smul_eq_mul, mul_sum]
                       exact sum_congr rfl fun r _ => sum_congr rfl fun z _ => by ring
                     rw [this]; exact Submodule.smul_mem _ _ hu
  | mem b hb =>
  induction hs using Submodule.span_induction with
  | zero => have : test K b 0 k = 0 := by funext x; simp [test]
            rw [this]; exact Submodule.zero_mem _
  | add u v _ _ hu hv => have : test K b (u + v) k = test K b u k + test K b v k := by
                           funext x; simp only [test, Pi.add_apply, ← sum_add_distrib]
                           exact sum_congr rfl fun r _ => sum_congr rfl fun z _ => by ring
                         rw [this]; exact Submodule.add_mem _ hu hv
  | smul c u _ hu => have : test K b (c • u) k = c • test K b u k := by
                       funext x; simp only [test, Pi.smul_apply, smul_eq_mul, mul_sum]
                       exact sum_congr rfl fun r _ => sum_congr rfl fun z _ => by ring
                     rw [this]; exact Submodule.smul_mem _ _ hu
  | mem s hs =>
  induction hk using Submodule.span_induction with
  | zero => have : test K b s 0 = 0 := by funext x; simp [test]
            rw [this]; exact Submodule.zero_mem _
  | add u v _ _ hu hv => have : test K b s (u + v) = test K b s u + test K b s v := by
                           funext x; simp only [test, Pi.add_apply, ← sum_add_distrib]
                           exact sum_congr rfl fun r _ => sum_congr rfl fun z _ => by ring
                         rw [this]; exact Submodule.add_mem _ hu hv
  | smul c u _ hu => have : test K b s (c • u) = c • test K b s u := by
                       funext x; simp only [test, Pi.smul_apply, smul_eq_mul, mul_sum]
                       exact sum_congr rfl fun r _ => sum_congr rfl fun z _ => by ring
                     rw [this]; exact Submodule.smul_mem _ _ hu
  | mem k hk => exact Submodule.subset_span ⟨K, hK, b, hb, s, hs, k, hk, rfl⟩

/-- **Mirror theorem.** Suppose every reversed act is an act, every start can be checked by looks (`S ⊆ span Q`, `L₀ ⊆ span L`) and every look
can be supplied as a start (`Q ⊆ span S`). If two (mixtures of) preparable spreads of the body pass every test alike, they are the same spread. -/
theorem mirror {𝒦 : Set (Act B R)} {S Q : Set (R → ℝ)} {L₀ L : Set (B → ℝ)} (back : ∀ K ∈ 𝒦, (fun z w => K w z) ∈ 𝒦)
    (checkable : S ⊆ Submodule.span ℝ Q) (checkable' : L₀ ⊆ Submodule.span ℝ L) (suppliable : Q ⊆ Submodule.span ℝ S)
    {μ ν : B → ℝ} (hμ : μ ∈ Submodule.span ℝ (Preps 𝒦 S Q L₀)) (hν : ν ∈ Submodule.span ℝ (Preps 𝒦 S Q L₀))
    (alike : ∀ t ∈ Tests 𝒦 S Q L, ∑ x, μ x * t x = ∑ x, ν x * t x) : μ = ν := by
  have sub : Submodule.span ℝ (Preps 𝒦 S Q L₀) ≤ Submodule.span ℝ (Tests 𝒦 S Q L) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨K, hK, b, hb, s, hs, k, hk, rfl⟩
    rw [prep_is_test]; exact lin3 (back K hK) (checkable' hb) (suppliable hk) (checkable hs)
  have d := sub (Submodule.sub_mem _ hμ hν)
  have all : ∀ t ∈ Submodule.span ℝ (Tests 𝒦 S Q L), ∑ x, (μ - ν) x * t x = 0 := by
    intro t ht
    induction ht using Submodule.span_induction with
    | mem t h => have := alike t h; simp only [Pi.sub_apply, sub_mul, sum_sub_distrib]; linarith
    | zero => simp
    | add u v _ _ hu hv => simp only [Pi.add_apply, mul_add, sum_add_distrib, hu, hv, add_zero]
    | smul c u _ hu => have : ∑ x, (μ - ν) x * (c • u) x = c * ∑ x, (μ - ν) x * u x := by
                         rw [mul_sum]; exact sum_congr rfl fun x _ => by simp only [Pi.smul_apply, smul_eq_mul]; ring
                       rw [this, hu, mul_zero]
  have z := all _ d
  have := (sum_eq_zero_iff_of_nonneg fun x _ => mul_self_nonneg ((μ - ν) x)).1 z
  funext x; have h := mul_self_eq_zero.1 (this x (mem_univ x)); simpa [sub_eq_zero] using h

/-- **No first test in such a world.** `qy qn`: weights of the body's contents after reading q with answer yes, no; `my mn` after reading m; both preparable.
`f g`: chances of yes for fresh later readings m, k. If the unused readings q and m are alike and m repeats, the changes of answer obey the triangle rule.
So ¼, ¼, ¾ (0°, 60°, 120°) and 0.146, 0.146, 0.5 (0°, 45°, 90°) are impossible. -/
theorem no_first_test {𝒦 : Set (Act B R)} {S Q : Set (R → ℝ)} {L₀ L : Set (B → ℝ)} (back : ∀ K ∈ 𝒦, (fun z w => K w z) ∈ 𝒦)
    (checkable : S ⊆ Submodule.span ℝ Q) (checkable' : L₀ ⊆ Submodule.span ℝ L) (suppliable : Q ⊆ Submodule.span ℝ S)
    {qy qn my mn f g : B → ℝ} (hq : qy + qn ∈ Submodule.span ℝ (Preps 𝒦 S Q L₀)) (hm : my + mn ∈ Submodule.span ℝ (Preps 𝒦 S Q L₀))
    (alike : ∀ t ∈ Tests 𝒦 S Q L, ∑ x, (qy + qn) x * t x = ∑ x, (my + mn) x * t x)
    (pos : ∀ x, 0 ≤ qy x ∧ 0 ≤ qn x ∧ 0 ≤ my x ∧ 0 ≤ mn x) (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (hg : ∀ x, 0 ≤ g x ∧ g x ≤ 1)
    (rep : ∑ x, (my x * (1 - f x) + mn x * f x) = 0) :
    ∑ x, (qy x * (1 - g x) + qn x * g x) ≤ ∑ x, (qy x * (1 - f x) + qn x * f x) + ∑ x, (my x * (1 - g x) + mn x * g x) := by
  have same := mirror back checkable checkable' suppliable hq hm alike
  have r := (sum_eq_zero_iff_of_nonneg fun x _ => add_nonneg (mul_nonneg (pos x).2.2.1 (by linarith [(hf x).2])) (mul_nonneg (pos x).2.2.2 (hf x).1)).1 rep
  rw [← sum_add_distrib]; refine sum_le_sum fun x _ => ?_
  obtain ⟨a, b, c, d⟩ := pos x; obtain ⟨f0, f1⟩ := hf x; obtain ⟨g0, g1⟩ := hg x
  have e : qy x + qn x = my x + mn x := congrFun same x
  have rx := r x (mem_univ x)
  have u : my x * (1 - f x) = 0 := by nlinarith [mul_nonneg c (by linarith : 0 ≤ 1 - f x), mul_nonneg d f0]
  have v : mn x * f x = 0 := by nlinarith [mul_nonneg c (by linarith : 0 ≤ 1 - f x), mul_nonneg d f0]
  rcases mul_eq_zero.1 u with h | h
  · rcases mul_eq_zero.1 v with h' | h'
    · rw [h, h'] at e; have q1 : qy x = 0 := by linarith
      have q2 : qn x = 0 := by linarith
      simp [h, h', q1, q2]
    · rw [h, h', mul_zero, zero_mul]; rw [h] at e; nlinarith [mul_nonneg a g0, mul_nonneg b g0]
  · have f' : f x = 1 := by linarith
    rw [f', mul_one] at v; rw [f', v]; rw [v] at e; nlinarith [mul_nonneg a g0, mul_nonneg b g0, mul_nonneg b (by linarith : 0 ≤ 1 - g x)]
/-- One-to-one contacts of a finite world: if acts can be repeated, every act's reverse is an act (`n` more repeats bring it about). -/
theorem back_by_repeating {Ω : Type*} [Finite Ω] (g : Equiv.Perm Ω) : ∃ n : ℕ, g ^ n = g⁻¹ :=
  ⟨Nat.card (Equiv.Perm Ω) - 1, by
    have h : g ^ Nat.card (Equiv.Perm Ω) = 1 := pow_card_eq_one'
    have p : 0 < Nat.card (Equiv.Perm Ω) := Nat.card_pos
    apply eq_inv_of_mul_eq_one_left; rw [← pow_succ, Nat.sub_add_cancel p, h]⟩
end JT
#print axioms JT.mirror
#print axioms JT.no_first_test
#print axioms JT.back_by_repeating
