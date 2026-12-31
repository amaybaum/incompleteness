import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option linter.unusedSectionVars false

/-!
# Hidden entropy used by repeated Bell tests

A hidden value `ω` with weight `p ω`, the same for all settings, fixes the answers of successive Bell tests:
`q t a b ω` and `r t a b ω` are the answers in round `t` for the settings `a`, `b`, all earlier rounds having been run with the
settings `false`, `false`. `past q r t ω` is the list of the answers of both wings in the rounds before `t`.

* `hidden_entropy` : if in every round and for every value of `past` the weight of an answer does not depend on the far setting,
  the entropy of `p` (natural units) is at least `log 2 * ∑ t, (S_t - 2) / 2`.
* `hidden_count` : if moreover `S_t ≥ s` in all `m` rounds, then `log 2 * (m * ((s - 2) / 2)) ≤ log (card Ω)`.
* `reached` : a control with `S = 4` and one hidden fair sign, where the bound `log 2` is reached.
-/
namespace HiddenEntropy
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
variable {Ω : Type*} [Fintype Ω] {α β : Type*} [DecidableEq α] [DecidableEq β]

/-- weight of the hidden values that give the same record as `ω` -/
noncomputable def wt (p : Ω → ℝ) (h : Ω → α) (z : α) : ℝ := ∑ ω with h ω = z, p ω
/-- entropy (natural units) of a record -/
noncomputable def ent (p : Ω → ℝ) (h : Ω → α) : ℝ := ∑ ω, p ω * -log (wt p h (h ω))

theorem ent_mono (p : Ω → ℝ) (pos : ∀ ω, 0 ≤ p ω) (h : Ω → α) (g : Ω → β) (f : ∀ a b, g a = g b → h a = h b) : ent p h ≤ ent p g := by
  refine sum_le_sum fun ω _ => ?_
  rcases (pos ω).eq_or_lt with e | e
  · rw [← e]; simp
  refine mul_le_mul_of_nonneg_left (neg_le_neg (log_le_log ?_ ?_)) e.le
  · exact e.trans_le (single_le_sum (f := p) (fun i _ => pos i) (by simp))
  · exact sum_le_sum_of_subset_of_nonneg (fun a ha => by simp only [mem_filter, mem_univ, true_and] at ha ⊢; exact f _ _ ha) fun i _ _ => pos i

/-- one box, no-signalling on every record cell -/
theorem cell (s : Finset Ω) (p : Ω → ℝ) (pos : ∀ ω, 0 ≤ p ω) (q r : Bool → Bool → Ω → Bool)
    (nq : ∀ a, ∑ ω ∈ s with q a true ω = true, p ω = ∑ ω ∈ s with q a false ω = true, p ω)
    (nr : ∀ b, ∑ ω ∈ s with r true b ω = true, p ω = ∑ ω ∈ s with r false b ω = true, p ω) :
    ∑ a, ∑ b, sgn (a && b) * ∑ ω ∈ s, p ω * (sgn (q a b ω) * sgn (r a b ω)) ≤
      2 * ∑ ω ∈ s, p ω + 4 * min (∑ ω ∈ s with q false false ω = true, p ω) (∑ ω ∈ s with q false false ω = false, p ω) := by
  have tot : ∑ ω ∈ s with q false false ω = true, p ω + ∑ ω ∈ s with q false false ω = false, p ω = ∑ ω ∈ s, p ω := by
    rw [← sum_filter_add_sum_filter_not s (fun ω => q false false ω = true)]; simp
  set Q : Bool → Bool → ℝ := fun a b => ∑ ω ∈ s with q a b ω = true, p ω with hQ
  set R : Bool → Bool → ℝ := fun a b => ∑ ω ∈ s with r a b ω = true, p ω with hR
  set w := ∑ ω ∈ s, p ω with hw
  -- E ≤ w - 2 |Q - R|,  -E ≤ w - 2 |Q + R - w|
  have key : ∀ a b, ∑ ω ∈ s, p ω * (sgn (q a b ω) * sgn (r a b ω)) ≤ w - 2 * (Q a b - R a b) ∧ ∑ ω ∈ s, p ω * (sgn (q a b ω) * sgn (r a b ω)) ≤ w - 2 * (R a b - Q a b) ∧
      -(∑ ω ∈ s, p ω * (sgn (q a b ω) * sgn (r a b ω))) ≤ w - 2 * (Q a b + R a b - w) ∧ -(∑ ω ∈ s, p ω * (sgn (q a b ω) * sgn (r a b ω))) ≤ w - 2 * (w - Q a b - R a b) := by
    intro a b
    simp only [hQ, hR, hw, sum_filter]
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
    · simp only [← sum_sub_distrib, ← sum_add_distrib, mul_sum, ← sum_neg_distrib]
      refine sum_le_sum fun ω _ => ?_
      have := pos ω
      cases q a b ω <;> cases r a b ω <;> simp [sgn] <;> linarith
  have k00 := key false false; have k01 := key false true; have k10 := key true false; have k11 := key true true
  have n0 : Q false true = Q false false := nq false
  have n1 : Q true true = Q true false := nq true
  have m0 : R true false = R false false := nr false
  have m1 : R true true = R false true := nr true
  simp only [Fintype.sum_bool, Bool.and_true, Bool.and_false]
  have e : ∑ ω ∈ s with q false false ω = true, p ω = Q false false := rfl
  rw [e] at tot ⊢
  have e2 : ∑ ω ∈ s with q false false ω = false, p ω = w - Q false false := by linarith
  rw [e2]
  rw [show sgn true = -1 from rfl, show sgn false = 1 from rfl]
  rcases min_cases (Q false false) (w - Q false false) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;>
    linarith [n0, n1, m0, m1, k00.1, k00.2.1, k01.1, k01.2.1, k10.1, k10.2.1, k11.2.2.1, k11.2.2.2]

/-- one round adds at least `log 2 * (S - 2) / 2` -/
theorem round (p : Ω → ℝ) (pos : ∀ ω, 0 ≤ p ω) (one : ∑ ω, p ω = 1) (h : Ω → α) (q r : Bool → Bool → Ω → Bool)
    (nq : ∀ z a, ∑ ω with h ω = z ∧ q a true ω = true, p ω = ∑ ω with h ω = z ∧ q a false ω = true, p ω)
    (nr : ∀ z b, ∑ ω with h ω = z ∧ r true b ω = true, p ω = ∑ ω with h ω = z ∧ r false b ω = true, p ω) :
    ent p h + log 2 * ((∑ a, ∑ b, sgn (a && b) * ∑ ω, p ω * (sgn (q a b ω) * sgn (r a b ω)) - 2) / 2) ≤ ent p fun ω => (q false false ω, h ω) := by
  classical
  set T := univ.image h with hT
  have fib : ∀ F : Ω → ℝ, ∑ ω, F ω = ∑ z ∈ T, ∑ ω with h ω = z, F ω := fun F =>
    (sum_fiberwise_of_maps_to (fun ω _ => mem_image_of_mem h (mem_univ ω)) F).symm
  have c : ∀ z ∈ T, ∑ ω with h ω = z, p ω * -log (wt p h (h ω)) + log 2 * ((∑ a, ∑ b, sgn (a && b) * ∑ ω with h ω = z, p ω * (sgn (q a b ω) * sgn (r a b ω)) - 2 * ∑ ω with h ω = z, p ω) / 2) ≤
      ∑ ω with h ω = z, p ω * -log (wt p (fun ω => (q false false ω, h ω)) (q false false ω, h ω)) := by
    intro z _
    have b := cell (univ.filter fun ω => h ω = z) p pos q r (fun a => by simpa only [filter_filter] using nq z a) (fun a => by simpa only [filter_filter] using nr z a)
    set P := ∑ ω ∈ univ.filter (fun ω => h ω = z) with q false false ω = true, p ω with hP
    set N := ∑ ω ∈ univ.filter (fun ω => h ω = z) with q false false ω = false, p ω with hN
    have tot : P + N = ∑ ω with h ω = z, p ω := by
      rw [← sum_filter_add_sum_filter_not (univ.filter fun ω => h ω = z) (fun ω => q false false ω = true)]; simp [hP, hN]
    have s := split P N (sum_nonneg fun i _ => pos i) (sum_nonneg fun i _ => pos i)
    have e1 : ∑ ω with h ω = z, p ω * -log (wt p h (h ω)) = negMulLog (P + N) := by
      rw [negMulLog, tot, neg_mul, ← mul_neg, sum_mul]
      refine sum_congr rfl fun ω hω => ?_
      rw [(mem_filter.1 hω).2]; rfl
    have e2 : ∑ ω with h ω = z, p ω * -log (wt p (fun ω => (q false false ω, h ω)) (q false false ω, h ω)) = negMulLog P + negMulLog N := by
      rw [← sum_filter_add_sum_filter_not (univ.filter fun ω => h ω = z) (fun ω => q false false ω = true)]
      have w1 : wt p (fun ω => (q false false ω, h ω)) (true, z) = P := by
        rw [wt, hP, filter_filter]; exact sum_congr (by ext ω; simp [and_comm]) fun _ _ => rfl
      have w2 : wt p (fun ω => (q false false ω, h ω)) (false, z) = N := by
        rw [wt, hN, filter_filter]; exact sum_congr (by ext ω; simp [and_comm]) fun _ _ => rfl
      congr 1
      · rw [negMulLog, neg_mul, ← mul_neg, hP, sum_mul]
        refine sum_congr rfl fun ω hω => ?_
        simp only [mem_filter, mem_univ, true_and] at hω
        rw [hω.1, hω.2, w1]
      · rw [negMulLog, neg_mul, ← mul_neg, hN, sum_mul]
        simp only [Bool.not_eq_true]
        refine sum_congr rfl fun ω hω => ?_
        simp only [mem_filter, mem_univ, true_and] at hω
        rw [hω.1, hω.2, w2]
    rw [← tot] at b
    rw [e1, e2, ← tot]
    have l := log_pos (show (1 : ℝ) < 2 by norm_num)
    have : log 2 * ((∑ a, ∑ b, sgn (a && b) * ∑ ω with h ω = z, p ω * (sgn (q a b ω) * sgn (r a b ω)) - 2 * (P + N)) / 2) ≤ log 2 * (2 * min P N) :=
      mul_le_mul_of_nonneg_left (by linarith) l.le
    linarith
  have t := sum_le_sum c
  rw [sum_add_distrib, ← fib, ← fib, ← mul_sum, ← sum_div, sum_sub_distrib, ← mul_sum, ← fib, one] at t
  rw [ent, ent]
  refine le_trans (le_of_eq ?_) t
  congr 4
  symm; rw [sum_comm]; refine sum_congr rfl fun a _ => ?_
  rw [sum_comm]; refine sum_congr rfl fun b _ => ?_
  rw [← mul_sum, ← fib]
  · ring
end

/-- The records of both wings from the rounds before `t`, all taken with the settings `false`, `false`. -/
def past {Ω : Type*} (q r : ℕ → Bool → Bool → Ω → Bool) : ℕ → Ω → List (Bool × Bool)
  | 0, _ => []
  | t + 1, ω => (q t false false ω, r t false false ω) :: past q r t ω

section main
variable {Ω : Type*} [Fintype Ω]
/-- CHSH value of round `t` -/
noncomputable def S (p : Ω → ℝ) (q r : Bool → Bool → Ω → Bool) : ℝ := ∑ a, ∑ b, sgn (a && b) * ∑ ω, p ω * (sgn (q a b ω) * sgn (r a b ω))

/-- **Hidden entropy used by repeated Bell tests.** -/
theorem hidden_entropy (p : Ω → ℝ) (pos : ∀ ω, 0 ≤ p ω) (one : ∑ ω, p ω = 1) (q r : ℕ → Bool → Bool → Ω → Bool) (m : ℕ)
    (nq : ∀ t < m, ∀ z a, ∑ ω with past q r t ω = z ∧ q t a true ω = true, p ω = ∑ ω with past q r t ω = z ∧ q t a false ω = true, p ω)
    (nr : ∀ t < m, ∀ z b, ∑ ω with past q r t ω = z ∧ r t true b ω = true, p ω = ∑ ω with past q r t ω = z ∧ r t false b ω = true, p ω) :
    log 2 * ∑ t ∈ range m, (S p (q t) (r t) - 2) / 2 ≤ ∑ ω, negMulLog (p ω) := by
  classical
  have ind : ∀ n ≤ m, log 2 * ∑ t ∈ range n, (S p (q t) (r t) - 2) / 2 ≤ ent p (past q r n) := by
    intro n
    induction n with
    | zero => intro _; simp [ent, wt, past, one]
    | succ n ih =>
      intro hn
      rw [sum_range_succ, mul_add]
      refine le_trans (add_le_add (ih (by omega)) le_rfl) ((round p pos one (past q r n) (q n) (r n) (nq n (by omega)) (nr n (by omega))).trans (ent_mono p pos _ _ ?_))
      intro a b h
      simp only [past, List.cons.injEq, Prod.mk.injEq] at h ⊢
      exact ⟨h.1.1, h.2⟩
  refine (ind m le_rfl).trans ((ent_mono p pos _ (id : Ω → Ω) (fun a b h => by rw [show a = b from h])).trans (le_of_eq ?_))
  refine sum_congr rfl fun ω _ => ?_
  have : wt p id (id ω) = p ω := by simp [wt, sum_filter]
  rw [this, negMulLog]; ring

theorem entropy_le (p : Ω → ℝ) (pos : ∀ ω, 0 ≤ p ω) (one : ∑ ω, p ω = 1) : ∑ ω, negMulLog (p ω) ≤ log (Fintype.card Ω) := by
  have ne : Nonempty Ω := by
    by_contra h; rw [not_nonempty_iff] at h; simp at one
  have c : (0 : ℝ) < Fintype.card Ω := by exact_mod_cast Fintype.card_pos
  have : ∀ ω, negMulLog (p ω) ≤ p ω * log (Fintype.card Ω) + (1 / Fintype.card Ω - p ω) := fun ω => by
    rcases (pos ω).eq_or_lt with e | e
    · rw [← e]; simp
    have := log_le_sub_one_of_pos (show 0 < 1 / (Fintype.card Ω * p ω) by positivity)
    rw [one_div, log_inv, log_mul c.ne' e.ne'] at this
    have h2 := mul_le_mul_of_nonneg_left this e.le
    have h3 : p ω * ((Fintype.card Ω * p ω)⁻¹ - 1) = 1 / Fintype.card Ω - p ω := by field_simp
    rw [h3] at h2; rw [negMulLog]; linarith
  refine (sum_le_sum fun ω _ => this ω).trans (le_of_eq ?_)
  rw [sum_add_distrib, sum_sub_distrib, ← sum_mul, one]; simp [c.ne']

/-- If every round has the value `s`, the number of hidden values is at least `2 ^ (m (s - 2) / 2)`. -/
theorem hidden_count (p : Ω → ℝ) (pos : ∀ ω, 0 ≤ p ω) (one : ∑ ω, p ω = 1) (q r : ℕ → Bool → Bool → Ω → Bool) (m : ℕ)
    (nq : ∀ t < m, ∀ z a, ∑ ω with past q r t ω = z ∧ q t a true ω = true, p ω = ∑ ω with past q r t ω = z ∧ q t a false ω = true, p ω)
    (nr : ∀ t < m, ∀ z b, ∑ ω with past q r t ω = z ∧ r t true b ω = true, p ω = ∑ ω with past q r t ω = z ∧ r t false b ω = true, p ω)
    (s : ℝ) (hs : ∀ t < m, s ≤ S p (q t) (r t)) : log 2 * (m * ((s - 2) / 2)) ≤ log (Fintype.card Ω) := by
  refine le_trans (mul_le_mul_of_nonneg_left ?_ (log_pos (by norm_num : (1 : ℝ) < 2)).le) ((hidden_entropy p pos one q r m nq nr).trans (entropy_le p pos one))
  calc (m : ℝ) * ((s - 2) / 2) = ∑ _t ∈ range m, (s - 2) / 2 := by simp
    _ ≤ _ := sum_le_sum fun t ht => by have := hs t (mem_range.1 ht); linarith
end main

/-- control: one round with `S = 4` and one hidden fair sign; the bound `log 2` is reached -/
theorem reached : S (Ω := Bool) (fun _ => 1 / 2) (fun _ _ z => z) (fun a b z => xor z (a && b)) = 4 ∧
    ∑ _z : Bool, negMulLog (1 / 2) = log 2 := by
  constructor
  · simp [S, sgn]; norm_num
  · simp [negMulLog, log_inv]
end HiddenEntropy
#print axioms HiddenEntropy.hidden_entropy
#print axioms HiddenEntropy.hidden_count
#print axioms HiddenEntropy.reached
