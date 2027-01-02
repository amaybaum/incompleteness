import Mathlib.Data.Real.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.List.OfFn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp

import Mathlib.Data.ZMod.Defs
import Mathlib.GroupTheory.OrderOfElement

/-! # Notes about linked pairs, kept runs, and laws of second order
Definitions up to `linked_share` are copied from the file HiddenCost of #2115. -/
namespace NotesAndLinks
open Finset

/-- `μ` is a distribution of chances -/
def IsLaw {Λ : Type*} [Fintype Λ] (μ : Λ → ℝ) : Prop := (∀ l, 0 ≤ μ l) ∧ ∑ l, μ l = 1

/-- the chance that `f` gives `c` when the hidden value has the chances `μ` -/
def chance {Λ C : Type*} [Fintype Λ] [DecidableEq C] (μ : Λ → ℝ) (f : Λ → C) (c : C) : ℝ := ∑ l, if f l = c then μ l else 0

section Bell
set_option linter.unusedSectionVars false
variable {Λ : Type*} [Fintype Λ]

def sgn (r : Bool) : ℝ := if r then -1 else 1

/-- the four products of the standard Bell test for one hidden value; `A l a b`, `B l a b`: the results when the settings
are `a` (left) and `b` (right) -/
def four (A B : Λ → Bool → Bool → Bool) (l : Λ) : ℝ :=
  sgn (A l false false) * sgn (B l false false) + sgn (A l false true) * sgn (B l false true)
    + sgn (A l true false) * sgn (B l true false) - sgn (A l true true) * sgn (B l true true)

/-- **value of the Bell test** -/
def S (μ : Λ → ℝ) (A B : Λ → Bool → Bool → Bool) : ℝ := ∑ l, μ l * four A B l

/-- for this hidden value a left result depends on the right setting -/
def ToLeft (A : Λ → Bool → Bool → Bool) (l : Λ) : Prop := ∃ a, A l a false ≠ A l a true
/-- for this hidden value a right result depends on the left setting -/
def ToRight (B : Λ → Bool → Bool → Bool) (l : Λ) : Prop := ∃ b, B l false b ≠ B l true b

instance (A : Λ → Bool → Bool → Bool) (l : Λ) : Decidable (ToLeft A l) := by unfold ToLeft; infer_instance
instance (B : Λ → Bool → Bool → Bool) (l : Λ) : Decidable (ToRight B l) := by unfold ToRight; infer_instance

/-- total chance of the hidden values with property `P` -/
def share (μ : Λ → ℝ) (P : Λ → Prop) [DecidablePred P] : ℝ := ∑ l, if P l then μ l else 0

theorem abs_four (A B : Λ → Bool → Bool → Bool) (l : Λ) : |four A B l| ≤ if ToLeft A l ∨ ToRight B l then 4 else 2 := by
  have h4 : |four A B l| ≤ 4 := by
    unfold four
    generalize A l false false = a1; generalize A l false true = a2; generalize A l true false = a3
    generalize A l true true = a4; generalize B l false false = b1; generalize B l false true = b2
    generalize B l true false = b3; generalize B l true true = b4
    rw [abs_le]
    cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;>
      norm_num [sgn]
  split_ifs with h
  · exact h4
  · have hA : ∀ a, A l a false = A l a true := fun a => by by_contra k; exact h (.inl ⟨a, k⟩)
    have hB : ∀ b, B l false b = B l true b := fun b => by by_contra k; exact h (.inr ⟨b, k⟩)
    unfold four
    rw [hA false, hA true, hB false, hB true]
    generalize A l false true = a1; generalize A l true true = a2
    generalize B l true false = b1; generalize B l true true = b2
    rw [abs_le]
    cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> norm_num [sgn]

/-- **Knowledge against signals.** The hidden values at which some result depends on the FAR setting have together at least
the chance `(|S| - 2) / 2`. Any finite set of hidden values, any chances (not depending on the settings). -/
theorem linked_share (μ : Λ → ℝ) (law : IsLaw μ) (A B : Λ → Bool → Bool → Bool) :
    (|S μ A B| - 2) / 2 ≤ share μ fun l => ToLeft A l ∨ ToRight B l := by
  have h : |S μ A B| ≤ 2 + 2 * share μ fun l => ToLeft A l ∨ ToRight B l := by
    calc |S μ A B| ≤ ∑ l, |μ l * four A B l| := abs_sum_le_sum_abs _ _
      _ ≤ ∑ l, (2 * μ l + 2 * if ToLeft A l ∨ ToRight B l then μ l else 0) := by
          refine sum_le_sum fun l _ => ?_
          rw [abs_mul, abs_of_nonneg (law.1 l)]
          have a := mul_le_mul_of_nonneg_left (abs_four A B l) (law.1 l)
          split_ifs at a ⊢ <;> linarith
      _ = _ := by rw [sum_add_distrib, ← mul_sum, ← mul_sum, law.2, mul_one, share]
  linarith
end Bell

variable {Λ R : Type*} [Fintype Λ] [Fintype R] [DecidableEq R]

/-- chance of `P` when the hidden value has the chances `μ` -/
def pr (μ : Λ → ℝ) (P : Λ → Prop) [DecidablePred P] : ℝ := ∑ l, if P l then μ l else 0

/-- **No signal in the kept runs.** `X m l`: the answer here if the far setting is `m`. Keep only the runs whose earlier record
`ρ` shows `r`; the chance of each answer mustn't depend on `m`. -/
def Quiet (μ : Λ → ℝ) (ρ : Λ → R) (X : Bool → Λ → Bool) : Prop :=
  ∀ r v, pr μ (fun l => ρ l = r ∧ X false l = v) = pr μ (fun l => ρ l = r ∧ X true l = v)

/-! ## 1. Records and links -/

/-- split the runs by their record -/
theorem split (μ : Λ → ℝ) (ρ : Λ → R) (h : R → Bool) (x : Λ → Bool) :
    pr μ (fun l => x l ≠ h (ρ l)) = ∑ r, pr μ (fun l => ρ l = r ∧ x l = !h r) := by
  unfold pr
  rw [sum_comm]
  refine sum_congr rfl fun l _ => ?_
  rw [Finset.sum_eq_single (ρ l)]
  · cases u : h (ρ l) <;> cases w : x l <;> simp [u, w]
  · intro r _ hr; simp [Ne.symm hr]
  · simp

/-- the signal in the kept runs, over all records: how much the far setting changes the chance of the answer the record doesn't expect -/
def signal (μ : Λ → ℝ) (ρ : Λ → R) (X : Bool → Λ → Bool) (h : R → Bool) : ℝ :=
  ∑ r, |pr μ (fun l => ρ l = r ∧ X true l = !h r) - pr μ (fun l => ρ l = r ∧ X false l = !h r)|

/-- **What a record knows about an answer turns the link into a signal.** The record guesses the answer (far setting 0) with
error `e`. Then the far setting matters with chance at most `2e` + signal in the kept runs. `X` may be the answer of
the pair AFTER the reader has acted on it, so any disturbance is allowed. -/
theorem link_error_signal (μ : Λ → ℝ) (pos : ∀ l, 0 ≤ μ l) (ρ : Λ → R) (X : Bool → Λ → Bool) (h : R → Bool) :
    pr μ (fun l => X false l ≠ X true l) ≤ 2 * pr μ (fun l => X false l ≠ h (ρ l)) + signal μ ρ X h := by
  have e : pr μ (fun l => X true l ≠ h (ρ l)) ≤ pr μ (fun l => X false l ≠ h (ρ l)) + signal μ ρ X h := by
    rw [split, split, signal, ← sum_add_distrib]
    exact sum_le_sum fun r _ => by linarith [le_abs_self (pr μ (fun l => ρ l = r ∧ X true l = !h r) - pr μ (fun l => ρ l = r ∧ X false l = !h r))]
  have s : pr μ (fun l => X false l ≠ X true l) ≤ pr μ (fun l => X false l ≠ h (ρ l)) + pr μ (fun l => X true l ≠ h (ρ l)) := by
    unfold pr
    rw [← sum_add_distrib]
    refine sum_le_sum fun l _ => ?_
    have := pos l
    cases u : h (ρ l) <;> cases v : X false l <;> cases w : X true l <;> simp [u, v, w, this]
  linarith

/-- without signals in the kept runs the link is at most twice the record's error -/
theorem record_limits_link (μ : Λ → ℝ) (pos : ∀ l, 0 ≤ μ l) (ρ : Λ → R) (X : Bool → Λ → Bool) (q : Quiet μ ρ X) (h : R → Bool) :
    pr μ (fun l => X false l ≠ X true l) ≤ 2 * pr μ (fun l => X false l ≠ h (ρ l)) := by
  have z : signal μ ρ X h = 0 := sum_eq_zero fun r _ => by rw [q r, sub_self, abs_zero]
  linarith [link_error_signal μ pos ρ X h]

/-- the four single questions together bound the Bell value -/
theorem four_questions (μ : Λ → ℝ) (law : IsLaw μ) (A B : Λ → Bool → Bool → Bool) :
    (|S μ A B| - 2) / 2 ≤ pr μ (fun l => A l false false ≠ A l false true) + pr μ (fun l => A l true false ≠ A l true true)
      + pr μ (fun l => B l false false ≠ B l true false) + pr μ (fun l => B l false true ≠ B l true true) := by
  refine (linked_share μ law A B).trans ?_
  unfold share pr
  rw [← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_le_sum fun l _ => ?_
  have := law.1 l
  unfold ToLeft ToRight
  simp only [Bool.exists_bool]
  by_cases a : A l false false = A l false true <;> by_cases b : A l true false = A l true true <;>
    by_cases c : B l false false = B l true false <;> by_cases d : B l false true = B l true true <;> simp [a, b, c, d] <;> linarith

/-- **One answer per plan is enough.** Four separate plans, one for each question of each side; none contains two answers.
Each leaves a record that guesses that answer with error `e`, and leaves the pair as it was. If no kept runs show a signal, the
errors add up to at least `(|S| - 2) / 4`. -/
theorem one_answer_each (μ : Λ → ℝ) (law : IsLaw μ) (A B : Λ → Bool → Bool → Bool) (ρ σ : Bool → Λ → R) (h k : Bool → R → Bool)
    (qA : ∀ a, Quiet μ (ρ a) fun m l => A l a m) (qB : ∀ b, Quiet μ (σ b) fun m l => B l m b) :
    (|S μ A B| - 2) / 4 ≤ pr μ (fun l => A l false false ≠ h false (ρ false l)) + pr μ (fun l => A l true false ≠ h true (ρ true l))
      + pr μ (fun l => B l false false ≠ k false (σ false l)) + pr μ (fun l => B l false true ≠ k true (σ true l)) := by
  have f := four_questions μ law A B
  have a := record_limits_link μ law.1 _ _ (qA false) (h false); have b := record_limits_link μ law.1 _ _ (qA true) (h true)
  have c := record_limits_link μ law.1 _ _ (qB false) (k false); have d := record_limits_link μ law.1 _ _ (qB true) (k true)
  linarith

/-- **A noted answer that leaves the link alone.** The record is just the answer of the run itself. Then nothing above 2. -/
theorem clean_note (μ : Λ → ℝ) (law : IsLaw μ) (A B : Λ → Bool → Bool → Bool)
    (qA : ∀ a, Quiet μ (fun l => A l a false) fun m l => A l a m) (qB : ∀ b, Quiet μ (fun l => B l false b) fun m l => B l m b) :
    |S μ A B| ≤ 2 := by
  have h := one_answer_each μ law A B (fun a l => A l a false) (fun b l => B l false b) (fun _ => id) (fun _ => id) qA qB
  simp [pr] at h
  linarith

/-- **Repeatable means unlinked.** If the pair, whatever the note did to it (`X` = answers afterwards), gives the noted answer again
when the far side does what it did, then it gives it whatever the far side does. So noting must break the link. -/
theorem repeatable_unlinked (μ : Λ → ℝ) (pos : ∀ l, 0 ≤ μ l) (ρ : Λ → Bool) (X : Bool → Λ → Bool) (q : Quiet μ ρ X)
    (again : ∀ l, X false l = ρ l) : pr μ (fun l => X false l ≠ X true l) = 0 := by
  have h := record_limits_link μ pos ρ X q id
  have z : pr μ (fun l => X false l ≠ id (ρ l)) = 0 := by simp [pr, again]
  have p : 0 ≤ pr μ (fun l => X false l ≠ X true l) := sum_nonneg fun l _ => by split_ifs; exacts [pos l, le_rfl]
  linarith

/-! ## 2. The start -/

/-- move the share `t` of the start to the single hidden value `l₀` -/
def moved [DecidableEq Λ] (μ : Λ → ℝ) (t : ℝ) (l₀ : Λ) (l : Λ) : ℝ := (1 - t) * μ l + if l = l₀ then t else 0

theorem pr_moved [DecidableEq Λ] (μ : Λ → ℝ) (t : ℝ) (l₀ : Λ) (P : Λ → Prop) [DecidablePred P] :
    pr (moved μ t l₀) P = (1 - t) * pr μ P + if P l₀ then t else 0 := by
  unfold pr moved
  have : ∀ l, (if P l then (1 - t) * μ l + (if l = l₀ then t else 0) else 0)
      = (1 - t) * (if P l then μ l else 0) + if l = l₀ then (if P l₀ then t else 0) else 0 := fun l => by
    by_cases e : l = l₀
    · subst e; by_cases p : P l <;> simp [p]
    · by_cases p : P l <;> simp [p, e]
  rw [sum_congr rfl fun l _ => this l, sum_add_distrib, ← mul_sum]; simp

/-- **A signal exactly as big as the change of the start.** Above 2 there is always a hidden value and a question for which
moving the share `t` of the start there gives a signal of size `t`, however well balanced the start was. -/
theorem signal_from_change [DecidableEq Λ] (μ : Λ → ℝ) (law : IsLaw μ) (A B : Λ → Bool → Bool → Bool) (above : 2 < |S μ A B|)
    (nsA : ∀ a v, pr μ (fun l => A l a false = v) = pr μ (fun l => A l a true = v))
    (nsB : ∀ b v, pr μ (fun l => B l false b = v) = pr μ (fun l => B l true b = v)) :
    ∃ l₀, ∀ t, 0 ≤ t →
      (∃ a, ∀ v, |pr (moved μ t l₀) (fun l => A l a false = v) - pr (moved μ t l₀) (fun l => A l a true = v)| = t) ∨
      (∃ b, ∀ v, |pr (moved μ t l₀) (fun l => B l false b = v) - pr (moved μ t l₀) (fun l => B l true b = v)| = t) := by
  have sh := linked_share μ law A B
  obtain ⟨l₀, h⟩ : ∃ l, ToLeft A l ∨ ToRight B l := by
    by_contra no
    push Not at no
    have : (share μ fun l => ToLeft A l ∨ ToRight B l) = 0 := by unfold share; exact sum_eq_zero fun l _ => by simp [no l]
    linarith
  refine ⟨l₀, fun t ht => ?_⟩
  rcases h with ⟨a, h⟩ | ⟨b, h⟩
  · refine .inl ⟨a, fun v => ?_⟩
    rw [pr_moved, pr_moved, nsA a v]
    revert h
    cases A l₀ a false <;> cases A l₀ a true <;> cases v <;> simp [abs_of_nonneg ht]
  · refine .inr ⟨b, fun v => ?_⟩
    rw [pr_moved, pr_moved, nsB b v]
    revert h
    cases B l₀ false b <;> cases B l₀ true b <;> cases v <;> simp [abs_of_nonneg ht]

/-! ## 3. Which law lets a cell read a link digit? Laws of second order, links depending on the state in any way -/
section Law
variable {I G : Type*} [AddCommGroup G]

/-- state: digits one tick ago and digits now. `F` is arbitrary, so who reads whom may depend on the state -/
def step (F : (I → G) → I → G) (s : (I → G) × (I → G)) : (I → G) × (I → G) := (s.2, fun i => F s.2 i - s.1 i)

theorem step_reversible (F : (I → G) → I → G) : Function.Bijective (step F) := by
  refine ⟨fun s t h => ?_, fun t => ⟨(fun i => F t.1 i - t.2 i, t.1), ?_⟩⟩
  · have a : s.2 = t.2 := congrArg Prod.fst h
    have b := congrArg Prod.snd h
    refine Prod.ext (funext fun i => ?_) a
    have := congrFun b i
    simp only [step, a] at this
    exact sub_right_injective this
  · simp [step]

/-- **What acts can be read.** If the digit of cell `i` makes any difference to cell `j` in some surrounding `c`, then a reader who
prepares that surrounding and the old digit of `j` finds the difference at `j` after one tick, while the digit itself
still stands at `i`. -/
theorem acts_then_read [DecidableEq I] (F : (I → G) → I → G) (i j : I) (c : I → G) (u v : G)
    (acts : F (Function.update c i u) j ≠ F (Function.update c i v) j) (p : I → G) :
    (step F (p, Function.update c i u)).2 j ≠ (step F (p, Function.update c i v)).2 j ∧
      (step F (p, Function.update c i u)).1 i = u ∧ (step F (p, Function.update c i v)).1 i = v :=
  ⟨fun h => acts (sub_left_injective h), by simp [step], by simp [step]⟩

/-- **The only pad.** If the old digit of `j` is even and unknown, `j` shows every value equally often whatever stands elsewhere. -/
theorem pad (F : (I → G) → I → G) (j : I) (c : I → G) (g : G) : ∃! x : G, F c j - x = g :=
  ⟨F c j - g, by simp, fun y h => by simp [← h]⟩

/-- **A digit comes back.** After two ticks every cell holds minus its own old digit plus what its surroundings now give -/
theorem returns (F : (I → G) → I → G) (s : (I → G) × (I → G)) (i : I) :
    (step F (step F s)).2 i = F (step F s).2 i - s.2 i := rfl

/-- **The third question to the same link is a signal.** Cell `b` answers `link digit h + L (far setting x) (own setting y)`; the rest
of the law is arbitrary. Twice the answer at tick 1 plus the answer at tick 3 no longer contains the hidden digit: what is
left is the far setting's effect plus `f`, the influence on `h` from its surroundings at tick 1, and Bob's own old digit. -/
theorem third_round {K : Type*} [CommRing K] (F : (I → K) → I → K) (h x y b : I) (L : K → K → K)
    (link : ∀ c, F c b = c h + L (c x) (c y)) (s : (I → K) × (I → K)) :
    (step F (step F (step F s))).2 b + 2 * (step F s).2 b =
      L ((step F (step F s)).2 x) ((step F (step F s)).2 y) + L (s.2 x) (s.2 y) + F (step F s).2 h - s.1 b := by
  have e1 : (step F s).2 b = s.2 h + L (s.2 x) (s.2 y) - s.1 b := by simp [step, link]
  have e3 : (step F (step F (step F s))).2 b = (step F (step F s)).2 h
      + L ((step F (step F s)).2 x) ((step F (step F s)).2 y) - (step F s).2 b := by rw [returns, link]
  rw [e3, returns, e1]; ring
end Law

/-- **Undoing by going on.** In a finite world an act that can be repeated can be undone. -/
theorem undo_by_repeating {W : Type*} [Fintype W] [DecidableEq W] (g : Equiv.Perm W) : ∃ n, g ^ n * g = 1 :=
  ⟨orderOf g - 1, by rw [← pow_succ, Nat.sub_add_cancel (orderOf_pos g), pow_orderOf_eq_one]⟩

/-! ## 4. Controls -/
/-- hidden: the digit the pair uses, and a spare one; all four equally likely -/
noncomputable def even (_ : Bool × Bool) : ℝ := 1 / 4
def left_ (l : Bool × Bool) (_ _ : Bool) : Bool := l.1
def right_ (l : Bool × Bool) (a b : Bool) : Bool := xor l.1 (a && b)

/-- **Premises can be met, and "leaves the link alone" is needed:** if the note comes with an exchange of the used digit for the spare
one, the pair still has value 4, every record shows the old answer, and no kept runs show a signal. -/
theorem control_exchange : IsLaw even ∧ S even (left_ ∘ Prod.swap) (right_ ∘ Prod.swap) = 4 ∧
    (∀ a, Quiet even (fun l => left_ l a false) fun m l => left_ l.swap a m) ∧
    (∀ b, Quiet even (fun l => right_ l false b) fun m l => right_ l.swap m b) := by
  refine ⟨⟨fun _ => by norm_num [even], by norm_num [even, Fintype.sum_prod_type]⟩, ?_, ?_, ?_⟩
  · norm_num [S, four, Fintype.sum_prod_type, even, left_, right_, sgn]
  · intro a r v; rfl
  · intro b r v; cases b <;> cases r <;> cases v <;> norm_num [pr, Fintype.sum_prod_type, even, right_]

/-- **"No signal in kept runs" is needed, not only "no signal":** without the exchange there is no signal as long as all runs are
counted, the value is 4, and the kept runs with record 0 show the far choice with certainty. -/
theorem control_kept : S even left_ right_ = 4 ∧
    (∀ b v, pr even (fun l => right_ l false b = v) = pr even (fun l => right_ l true b = v)) ∧
    pr even (fun l => right_ l false true = false ∧ right_ l false true = false) = 1 / 2 ∧
    pr even (fun l => right_ l false true = false ∧ right_ l true true = false) = 0 := by
  refine ⟨?_, fun b v => ?_, ?_, ?_⟩
  · norm_num [S, four, Fintype.sum_prod_type, even, left_, right_, sgn]
  · cases b <;> cases v <;> norm_num [pr, Fintype.sum_prod_type, even, right_]
  · norm_num [pr, Fintype.sum_prod_type, even, right_]
  · norm_num [pr, Fintype.sum_prod_type, even, right_]
end NotesAndLinks

#print axioms NotesAndLinks.link_error_signal
#print axioms NotesAndLinks.record_limits_link
#print axioms NotesAndLinks.one_answer_each
#print axioms NotesAndLinks.clean_note
#print axioms NotesAndLinks.repeatable_unlinked
#print axioms NotesAndLinks.signal_from_change
#print axioms NotesAndLinks.step_reversible
#print axioms NotesAndLinks.acts_then_read
#print axioms NotesAndLinks.pad
#print axioms NotesAndLinks.undo_by_repeating
#print axioms NotesAndLinks.control_exchange
#print axioms NotesAndLinks.control_kept
#print axioms NotesAndLinks.returns
#print axioms NotesAndLinks.third_round
