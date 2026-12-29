import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! ## (i) Asking many questions in a row (S2, Theorem 1a) -/
namespace Asks
open Finset

section Probability
variable {Ω : Type*} [Fintype Ω]

open Classical in
/-- Chance of the event `E` on a finite probability space with weights `μ`. -/
noncomputable def Pr (μ : Ω → ℝ) (E : Ω → Prop) : ℝ := ∑ ω with E ω, μ ω

theorem Pr_eq (μ : Ω → ℝ) (E : Ω → Prop) [DecidablePred E] : Pr μ E = ∑ ω with E ω, μ ω := by
  unfold Pr; congr

/-- Mean value of `f`. -/
def mean (μ : Ω → ℝ) (f : Ω → ℝ) : ℝ := ∑ ω, μ ω * f ω

theorem Pr_union {μ : Ω → ℝ} (hμ : ∀ ω, 0 ≤ μ ω) (n : ℕ) (E : ℕ → Ω → Prop) (d : ℝ)
    (h : ∀ i < n, Pr μ (E i) ≤ d) : Pr μ (fun ω => ∃ i < n, E i ω) ≤ n * d := by
  classical
  induction n with
  | zero => simp [Pr]
  | succ n ih =>
    have h1 := ih fun i hi => h i (by omega)
    have h2 := h n (by omega)
    have h3 : Pr μ (fun ω => ∃ i < n + 1, E i ω) ≤ Pr μ (fun ω => ∃ i < n, E i ω) + Pr μ (E n) := by
      unfold Pr
      rw [← Finset.sum_union_inter]
      refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg ?_ fun ω _ _ => hμ ω)
        (le_add_of_nonneg_right (Finset.sum_nonneg fun ω _ => hμ ω))
      intro ω hω
      simp only [mem_filter, mem_univ, true_and, mem_union] at hω ⊢
      obtain ⟨i, hi, hE⟩ := hω
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h | rfl
      · exact Or.inl ⟨i, h, hE⟩
      · exact Or.inr hE
    push_cast; linarith

variable {S R X Y : Type*}

/-- State of record + reused apparatus just before ask number `i` (counting from 0), when the
questions `q 0, q 1, ...` are really asked one after the other. `act s r x` is the state left behind
by asking `s` in state `r` with the fresh batch `x`. -/
def state (act : S → R → X → R) (q : ℕ → S) (r : Ω → R) (x : ℕ → Ω → X) : ℕ → Ω → R
  | 0, ω => r ω
  | i + 1, ω => act (q i) (state act q r x i ω) (x i ω)

/-- **Theorem (asking in a row).** Assumed: a finite probability space; a starting state `r` and
batches `x i` with ANY joint law (no independence); for each of the first `m - 1` asks, asking that
question *in the starting state* fails to put the state back with chance at most `d`.
Then, except with chance at most `(m-1) d`, ALL `m` answers really shown equal the answers that would
be shown if each question had been asked alone, in the untouched starting state, with its own batch. -/
theorem asks_in_a_row {μ : Ω → ℝ} (hμ : ∀ ω, 0 ≤ μ ω)
    (act : S → R → X → R) (shown : S → R → X → Y) (q : ℕ → S) (r : Ω → R) (x : ℕ → Ω → X)
    (m : ℕ) (d : ℝ)
    (hback : ∀ i < m - 1, Pr μ (fun ω => act (q i) (r ω) (x i ω) ≠ r ω) ≤ d) :
    Pr μ (fun ω => ∃ i < m, shown (q i) (state act q r x i ω) (x i ω)
      ≠ shown (q i) (r ω) (x i ω)) ≤ (m - 1 : ℕ) * d := by
  classical
  refine le_trans ?_ (Pr_union hμ (m - 1) _ d hback)
  unfold Pr
  refine Finset.sum_le_sum_of_subset_of_nonneg (fun ω hω => ?_) fun ω _ _ => hμ ω
  simp only [mem_filter, mem_univ, true_and] at hω ⊢
  by_contra hno
  push Not at hno
  have hst : ∀ i < m, state act q r x i ω = r ω := by
    intro i
    induction i with
    | zero => intro _; rfl
    | succ i ih => intro hi; rw [state, ih (by omega)]; exact hno i (by omega)
  obtain ⟨i, hi, hne⟩ := hω
  exact hne (by rw [hst i hi])

/-- **Consequence for use.** `u` is the hidden preparation, `pay` any payoff in `[0,1]` for question
`q i`. With the one transcript of all `m` answers, EVERY question earns at least what it earns when
asked alone, minus `(m-1) d`. -/
theorem every_question_served {U : Type*} {μ : Ω → ℝ} (hμ : ∀ ω, 0 ≤ μ ω)
    (act : S → R → X → R) (shown : S → R → X → Y) (q : ℕ → S) (r : Ω → R) (x : ℕ → Ω → X)
    (m : ℕ) (d : ℝ)
    (hback : ∀ i < m - 1, Pr μ (fun ω => act (q i) (r ω) (x i ω) ≠ r ω) ≤ d)
    (u : Ω → U) (pay : S → U → Y → ℝ) (h0 : ∀ s a y, 0 ≤ pay s a y) (h1 : ∀ s a y, pay s a y ≤ 1)
    (i : ℕ) (hi : i < m) :
    mean μ (fun ω => pay (q i) (u ω) (shown (q i) (r ω) (x i ω))) - (m - 1 : ℕ) * d
      ≤ mean μ (fun ω => pay (q i) (u ω) (shown (q i) (state act q r x i ω) (x i ω))) := by
  classical
  have key := asks_in_a_row hμ act shown q r x m d hback
  suffices mean μ (fun ω => pay (q i) (u ω) (shown (q i) (r ω) (x i ω)))
      ≤ mean μ (fun ω => pay (q i) (u ω) (shown (q i) (state act q r x i ω) (x i ω)))
        + Pr μ (fun ω => ∃ i < m, shown (q i) (state act q r x i ω) (x i ω)
          ≠ shown (q i) (r ω) (x i ω)) by linarith
  unfold mean Pr
  rw [Finset.sum_filter, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun ω _ => ?_
  split_ifs with hE
  · nlinarith [hμ ω, h0 (q i) (u ω) (shown (q i) (state act q r x i ω) (x i ω)),
      h1 (q i) (u ω) (shown (q i) (r ω) (x i ω)),
      mul_nonneg (hμ ω) (h0 (q i) (u ω) (shown (q i) (state act q r x i ω) (x i ω))),
      mul_nonneg (hμ ω) (sub_nonneg.2 (h1 (q i) (u ω) (shown (q i) (r ω) (x i ω))))]
  · push Not at hE
    simp only [hE i hi, add_zero, le_refl]

/-- Example: the hypotheses can be met with `d = 1/4 > 0`, and for `m = 2` the bound is reached.
Four equally likely cases; the record is a bit, an ask shows it and flips it in one case of four. -/
example : ∃ (μ : Fin 4 → ℝ) (act : Unit → ZMod 2 → ZMod 2 → ZMod 2)
    (shown : Unit → ZMod 2 → ZMod 2 → ZMod 2) (q : ℕ → Unit) (r : Fin 4 → ZMod 2)
    (x : ℕ → Fin 4 → ZMod 2),
    (∀ ω, 0 ≤ μ ω) ∧ ∑ ω, μ ω = 1 ∧
    (∀ i < 2 - 1, Pr μ (fun ω => act (q i) (r ω) (x i ω) ≠ r ω) ≤ 1 / 4) ∧
    Pr μ (fun ω => ∃ i < 2, shown (q i) (state act q r x i ω) (x i ω)
      ≠ shown (q i) (r ω) (x i ω)) = (2 - 1 : ℕ) * (1 / 4 : ℝ) := by
  refine ⟨fun _ => 1 / 4, fun _ r x => r + x, fun _ r _ => r, fun _ => (), fun _ => 0,
    fun _ ω => if ω = 0 then 1 else 0, fun _ => by norm_num, by simp, ?_, ?_⟩
  · intro i _
    have : (univ.filter fun ω : Fin 4 =>
        (0 : ZMod 2) + (if ω = 0 then 1 else 0) ≠ 0) = {0} := by decide
    rw [Pr_eq, this]; simp
  · have h : ∀ ω : Fin 4, (∃ i < 2,
        state (fun (_ : Unit) (r x : ZMod 2) => r + x) (fun _ => ()) (fun _ => 0)
          (fun _ (ω : Fin 4) => if ω = 0 then 1 else 0) i ω ≠ 0) ↔ ω = 0 := by decide
    have e : Pr (fun _ : Fin 4 => (1 / 4 : ℝ)) (fun ω => ω = 0) = 1 / 4 := by
      rw [Pr_eq]; simp [Finset.filter_eq']
    refine Eq.trans ?_ (e.trans (by norm_num))
    congr 1; funext ω; exact propext (h ω)

end Probability

/-! ## (ii) A closed finite region with free copying (S1, Theorem B) -/

/-- A one-to-one map of a finite set returns: some positive number of repetitions is the identity. -/
theorem returns {Q : Type*} [Finite Q] (f : Q → Q) (hf : Function.Injective f) :
    ∃ n, 0 < n ∧ ∀ q, f^[n] q = q := by
  let p : Equiv.Perm Q := Equiv.ofBijective f (Finite.injective_iff_bijective.1 hf)
  refine ⟨orderOf p, orderOf_pos p, fun q => ?_⟩
  have h : (p ^ orderOf p) q = q := by rw [pow_orderOf_eq_one]; rfl
  rwa [Equiv.Perm.coe_pow] at h

variable {S Q Y : Type*} [DecidableEq S] [AddCommGroup Y]

/-- What the insider can do. The sealed region has state `(s, q)`: dial `s`, all the rest `q`.
Outside it is a notebook with one page per question. -/
inductive Op (S : Type*)
  /-- let the region run by its own law for one step -/
  | run
  /-- add the answer now displayed by the region to page `s` of the notebook; region unchanged -/
  | copy (s : S)
  /-- turn the dial from `s` to `s'` (and `s'` to `s`); the rest of the region unchanged -/
  | turn (s s' : S)

/-- Effect of one operation on (region, notebook). `F` is the region's own law, `ans` its display. -/
def Op.act (F : S × Q → S × Q) (ans : S × Q → Y) : Op S → (S × Q) × (S → Y) → (S × Q) × (S → Y)
  | run, z => (F z.1, z.2)
  | copy s, z => (z.1, fun j => if j = s then z.2 j + ans z.1 else z.2 j)
  | turn s s', z => ((Equiv.swap s s' z.1.1, z.1.2), z.2)

/-- Carry out a list of operations, first one first. -/
def exec (F : S × Q → S × Q) (ans : S × Q → Y) (L : List (Op S)) (z : (S × Q) × (S → Y)) :
    (S × Q) × (S → Y) := L.foldl (fun z o => o.act F ans z) z

theorem exec_append (F : S × Q → S × Q) (ans : S × Q → Y) (L L' : List (Op S)) (z) :
    exec F ans (L ++ L') z = exec F ans L' (exec F ans L z) := List.foldl_append

theorem exec_run (F : S × Q → S × Q) (ans : S × Q → Y) (n : ℕ) (z) :
    exec F ans (List.replicate n Op.run) z = (F^[n] z.1, z.2) := by
  induction n generalizing z with
  | zero => rfl
  | succ n ih => rw [List.replicate_succ]; exact ih _

/-- No operation loses anything: each is one-to-one if the region's law is. -/
theorem act_injective (F : S × Q → S × Q) (hF : Function.Injective F) (ans : S × Q → Y) (o : Op S) :
    Function.Injective (o.act F ans) := by
  rintro ⟨a, n⟩ ⟨b, k⟩ h
  cases o with
  | run => simp only [Op.act, Prod.mk.injEq] at h; exact Prod.ext (hF h.1) h.2
  | copy s =>
    simp only [Op.act, Prod.mk.injEq] at h
    obtain ⟨rfl, h2⟩ := h
    refine Prod.ext rfl (funext fun j => ?_)
    have := congrFun h2 j
    split_ifs at this
    · exact add_right_cancel this
    · exact this
  | turn s s' =>
    simp only [Op.act, Prod.mk.injEq, EmbeddingLike.apply_eq_iff_eq] at h
    exact Prod.ext (Prod.ext h.1.1 h.1.2) h.2

/-- One round: from dial `s0`, get the answer to `s`, come back. -/
theorem one_round [Finite S] [Finite Q] (F : S × Q → S × Q) (hF : Function.Injective F)
    (ans : S × Q → Y) (t : ℕ) (s0 s : S) : ∃ L : List (Op S), ∀ (q : Q) (b : S → Y),
      exec F ans L ((s0, q), b)
        = ((s0, q), fun j => if j = s then b j + ans (F^[t] (s, q)) else b j) := by
  obtain ⟨n, hn, hret⟩ := returns F hF
  refine ⟨[Op.turn s0 s] ++ (List.replicate t Op.run ++ ([Op.copy s] ++
    (List.replicate (n * t - t) Op.run ++ [Op.turn s0 s]))), fun q b => ?_⟩
  have hback : F^[n * t - t] (F^[t] (s, q)) = (s, q) := by
    rw [← Function.iterate_add_apply, Nat.sub_add_cancel (Nat.le_mul_of_pos_left t hn),
      Function.iterate_mul]
    exact Function.iterate_fixed (hret _) t
  simp only [exec_append, exec_run]
  simp [exec, Op.act, hback]

/-- **Theorem (closed regions with free copying protect nothing).** Assumed: the region (record,
apparatus and dial) has finitely many states and runs alone by a one-to-one law `F`; its display `ans`
can be added to an outside notebook without changing the region; the dial can be turned without
changing the rest. `t s` is the waiting time after which the answer to `s` is on display.
Then ONE fixed list of operations, not depending on the unknown state `q`, writes the answers to ALL
questions `s`, each as if it alone had been asked, and leaves the region exactly as it was. -/
theorem all_answers_and_back [Fintype S] [Finite Q] (F : S × Q → S × Q)
    (hF : Function.Injective F) (ans : S × Q → Y) (t : S → ℕ) (s0 : S) :
    ∃ L : List (Op S), ∀ (q : Q) (b : S → Y),
      exec F ans L ((s0, q), b) = ((s0, q), fun s => b s + ans (F^[t s] (s, q))) := by
  suffices h : ∀ A : Finset S, ∃ L : List (Op S), ∀ (q : Q) (b : S → Y),
      exec F ans L ((s0, q), b)
        = ((s0, q), fun s => if s ∈ A then b s + ans (F^[t s] (s, q)) else b s) by
    simpa using h Finset.univ
  intro A
  induction A using Finset.induction_on with
  | empty => exact ⟨[], fun q b => by simp [exec]⟩
  | insert a A ha ih =>
    obtain ⟨L, hL⟩ := ih
    obtain ⟨M, hM⟩ := one_round F hF ans (t a) s0 a
    refine ⟨L ++ M, fun q b => ?_⟩
    rw [exec_append, hL, hM]
    refine Prod.ext rfl (funext fun j => ?_)
    by_cases hj : j = a
    · subst hj; simp [ha]
    · simp [hj]

/-- Example: a region whose contact spoils the answer not asked for (dial `s`, two bits, display bit
`c`; asking `s` adds the bit number `s` to `c` and swaps the two bits). All assumptions hold. -/
example : ∃ L : List (Op Bool), ∀ (q : (Bool → ZMod 2) × ZMod 2) (b : Bool → ZMod 2),
    exec (fun z : Bool × ((Bool → ZMod 2) × ZMod 2) =>
        (z.1, (fun j => z.2.1 (!j), z.2.2 + z.2.1 z.1))) (fun z => z.2.2) L ((false, q), b)
      = ((false, q), fun s => b s + (q.2 + q.1 s)) :=
  all_answers_and_back _ (by
    rintro ⟨s, u, c⟩ ⟨s', u', c'⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, h2, h3⟩ := h
    have : u = u' := funext fun j => by simpa using congrFun h2 (!j)
    subst this; simp at h3; simp [h3]) _ (fun _ => 1) false

end Asks
#print axioms Asks.asks_in_a_row
#print axioms Asks.every_question_served
#print axioms Asks.returns
#print axioms Asks.all_answers_and_back
