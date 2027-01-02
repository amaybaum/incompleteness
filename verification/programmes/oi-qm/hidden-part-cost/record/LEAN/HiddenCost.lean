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

/-! # What hidden digits cost: knowledge against signals, supply, linked pairs
Self-contained. Results and settings are `Bool`; `sgn` turns a result into `+1` or `-1`. -/
namespace HiddenCost
open Finset

/-- `μ` is a distribution of chances -/
def IsLaw {Λ : Type*} [Fintype Λ] (μ : Λ → ℝ) : Prop := (∀ l, 0 ≤ μ l) ∧ ∑ l, μ l = 1

/-- the chance that `f` gives `c` when the hidden value has the chances `μ` -/
def chance {Λ C : Type*} [Fintype Λ] [DecidableEq C] (μ : Λ → ℝ) (f : Λ → C) (c : C) : ℝ := ∑ l, if f l = c then μ l else 0

/-! ## 1. Knowledge against signals -/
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

/-- the better of the two directions alone: at least `(|S| - 2) / 4` -/
theorem one_direction (μ : Λ → ℝ) (law : IsLaw μ) (A B : Λ → Bool → Bool → Bool) :
    (|S μ A B| - 2) / 4 ≤ share μ (ToLeft A) ∨ (|S μ A B| - 2) / 4 ≤ share μ (ToRight B) := by
  have h := linked_share μ law A B
  have u : (share μ fun l => ToLeft A l ∨ ToRight B l) ≤ share μ (ToLeft A) + share μ (ToRight B) := by
    simp only [share, ← sum_add_distrib]
    refine sum_le_sum fun l _ => ?_
    have := law.1 l
    by_cases a : ToLeft A l <;> by_cases b : ToRight B l <;> simp [a, b, this]
  by_contra no
  push Not at no
  linarith [no.1, no.2]

/-- **Who knows such a hidden value sends one bit without error**: with the right setting `b` fixed, the left side
chooses its setting `m`, and the right result is `m` (or always its opposite). -/
theorem sends_a_bit_right (B : Λ → Bool → Bool → Bool) (l : Λ) (h : ToRight B l) : ∃ b c, ∀ m, xor (B l m b) c = m := by
  obtain ⟨b, h⟩ := h
  refine ⟨b, B l false b, fun m => ?_⟩
  revert h
  cases m <;> cases B l false b <;> cases B l true b <;> simp

/-- the other direction: the right side sends to the left -/
theorem sends_a_bit (A : Λ → Bool → Bool → Bool) (l : Λ) (h : ToLeft A l) : ∃ a c, ∀ m, xor (A l a m) c = m := by
  obtain ⟨a, h⟩ := h
  refine ⟨a, A l a false, fun m => ?_⟩
  revert h
  cases m <;> cases A l a false <;> cases A l a true <;> simp

/-- **no signals** when the hidden value isn't known: the chances of each result don't depend on the far setting -/
def NoSignal (μ : Λ → ℝ) (A B : Λ → Bool → Bool → Bool) : Prop :=
  (∀ a b b' r, chance μ (fun l => A l a b) r = chance μ (fun l => A l a b') r) ∧
  (∀ a a' b r, chance μ (fun l => B l a b) r = chance μ (fun l => B l a' b) r)
end Bell

/-! ### Controls: the bound is reached at every value from 2 to 4, without signals -/
/-- hidden: a fair digit `l.1`, and whether the pair is linked `l.2` (chance `t`) -/
noncomputable def mixed (t : ℝ) (l : Bool × Bool) : ℝ := (if l.2 then t else 1 - t) / 2
def left_ (l : Bool × Bool) (_ _ : Bool) : Bool := l.1
/-- the right result is the opposite of the left one if the pair is linked and both settings are 1; else the same -/
def right_ (l : Bool × Bool) (a b : Bool) : Bool := xor l.1 (l.2 && (a && b))

theorem control_reached (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    IsLaw (mixed t) ∧ S (mixed t) left_ right_ = 2 + 2 * t ∧ NoSignal (mixed t) left_ right_ ∧
      (share (mixed t) fun l => ToLeft left_ l ∨ ToRight right_ l) = (S (mixed t) left_ right_ - 2) / 2 := by
  have s : S (mixed t) left_ right_ = 2 + 2 * t := by
    simp [S, four, Fintype.sum_prod_type, mixed, left_, right_, sgn]; ring
  have k : ∀ l : Bool × Bool, (ToLeft left_ l ∨ ToRight right_ l) ↔ l.2 = true := by
    unfold ToLeft ToRight left_ right_; decide
  refine ⟨⟨fun l => ?_, ?_⟩, s, ⟨fun a b b' r => rfl, fun a a' b r => ?_⟩, ?_⟩
  · unfold mixed; split_ifs <;> linarith
  · simp [Fintype.sum_prod_type, mixed]; ring
  · cases a <;> cases a' <;> cases b <;> cases r <;> simp [chance, Fintype.sum_prod_type, mixed, right_] <;> ring
  · rw [s]; simp only [share, k]; simp [Fintype.sum_prod_type, mixed]; ring

/-- value 4: every hidden value is linked, still no signals -/
theorem control_four : S (mixed 1) left_ right_ = 4 ∧ NoSignal (mixed 1) left_ right_ ∧
    (share (mixed 1) fun l => ToLeft left_ l ∨ ToRight right_ l) = 1 := by
  obtain ⟨_, s, n, h⟩ := control_reached 1 zero_le_one le_rfl
  rw [s] at h
  exact ⟨by rw [s]; norm_num, n, by rw [h]; norm_num⟩

/-- the largest quantum value `2√2`: at least the share `√2 - 1` (more than 0.41) is linked -/
theorem quantum_value {Λ : Type*} [Fintype Λ] (μ : Λ → ℝ) (law : IsLaw μ) (A B : Λ → Bool → Bool → Bool)
    (h : S μ A B = 2 * √2) : √2 - 1 ≤ (share μ fun l => ToLeft A l ∨ ToRight B l) ∧
      0.41 < share μ fun l => ToLeft A l ∨ ToRight B l := by
  have b := linked_share μ law A B
  have r : (1.41 : ℝ) < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  rw [h, abs_of_pos (by positivity)] at b
  constructor <;> linarith

/-! ## 2. Supply -/
section Supply
variable {H X Q R : Type*} [Fintype H]

/-- A deterministic world: state `X`; asking `q` gives the result `(ask q x).1` and the new state `(ask q x).2`. The next
question may depend on all results so far (`plan`). The list of the first `K` results: the course. -/
def course (ask : Q → X → R × X) (plan : List R → Q) : ℕ → List R → X → List R
  | 0, _, _ => []
  | K + 1, past, x =>
    let a := ask (plan past) x
    a.1 :: course ask plan K (past ++ [a.1]) a.2

/-- **Supply, for any function of the start.** If no outcome has a chance above `p`, there are at least `1 / p` starts. -/
theorem enough_starts {C : Type*} [DecidableEq C] (μ : H → ℝ) (law : IsLaw μ) (f : H → C) (p : ℝ)
    (small : ∀ c, chance μ f c ≤ p) : 1 ≤ Fintype.card H * p := by
  calc (1 : ℝ) = ∑ h, μ h := law.2.symm
    _ ≤ ∑ h : H, chance μ f (f h) := sum_le_sum fun h _ => by
        have := single_le_sum (f := fun l => if f l = f h then μ l else 0) (s := univ)
          (fun l _ => by split_ifs; exacts [law.1 l, le_rfl]) (mem_univ h)
        simpa [chance] using this
    _ ≤ ∑ _h : H, p := sum_le_sum fun h _ => small _
    _ = _ := by simp

/-- **Supply.** Hidden starts `h : H` with any chances `μ`, everything else at the start fixed (`start h`: the state of the
world). If after `K` questions of an adaptive plan every course has at most the chance `2^-k`, there are at least `2^k`
hidden starts: `k` hidden digits. -/
theorem supply [DecidableEq R] (μ : H → ℝ) (law : IsLaw μ) (start : H → X) (ask : Q → X → R × X) (plan : List R → Q)
    (K k : ℕ) (small : ∀ c, chance μ (fun h => course ask plan K [] (start h)) c ≤ 1 / 2 ^ k) :
    2 ^ k ≤ Fintype.card H := by
  have h := enough_starts μ law _ _ small
  rw [mul_one_div, le_div_iff₀ (by positivity), one_mul] at h
  exact_mod_cast h

/-- **Turned round:** with `m` hidden starts some course has at least the chance `1/m`, however many questions are asked. -/
theorem supply_runs_out [Nonempty H] [DecidableEq R] (μ : H → ℝ) (law : IsLaw μ) (start : H → X) (ask : Q → X → R × X)
    (plan : List R → Q) (K : ℕ) :
    ∃ c, 1 / (Fintype.card H : ℝ) ≤ chance μ (fun h => course ask plan K [] (start h)) c := by
  by_contra no
  push Not at no
  have pos : (0 : ℝ) < Fintype.card H := Nat.cast_pos.2 Fintype.card_pos
  obtain ⟨c, _, hc⟩ := exists_max_image (univ.image fun h => course ask plan K [] (start h))
    (chance μ fun h => course ask plan K [] (start h)) (by simp)
  have b := enough_starts μ law (fun h => course ask plan K [] (start h))
    (max 0 (chance μ (fun h => course ask plan K [] (start h)) c)) fun c' => by
      by_cases e : c' ∈ univ.image fun h => course ask plan K [] (start h)
      · exact (hc c' e).trans (le_max_right _ _)
      · refine le_trans (le_of_eq (sum_eq_zero fun h _ => if_neg fun e' => e ?_)) (le_max_left _ _)
        exact mem_image.2 ⟨h, mem_univ _, e'⟩
  have s : max 0 (chance μ (fun h => course ask plan K [] (start h)) c) < 1 / Fintype.card H := max_lt (by positivity) (no c)
  have := mul_lt_mul_of_pos_left s pos
  rw [mul_one_div, div_self pos.ne'] at this
  linarith

/-- fair chances -/
noncomputable def fair (H : Type*) [Fintype H] (_ : H) : ℝ := 1 / Fintype.card H

theorem fair_law [Nonempty H] : IsLaw (fair H) := by
  have : (Fintype.card H : ℝ) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
  exact ⟨fun _ => by unfold fair; positivity, by simp [fair, this]⟩

/-- if exactly the start `h0` gives `c`, the chance of `c` is `1 / number of starts` -/
theorem fair_one {C : Type*} [DecidableEq C] (f : H → C) (c : C) (h0 : H) (one : ∀ h, f h = c ↔ h = h0) :
    chance (fair H) f c = 1 / Fintype.card H := by
  classical
  simp only [chance, one, fair, sum_ite_eq', mem_univ, if_true]
end Supply

/-- the simplest world with `k` hidden digits: each question hands out the next digit -/
def tape (_ : Unit) (x : List Bool) : Bool × List Bool := (x.headD false, x.tail)

theorem tape_course (x : List Bool) : ∀ past, course tape (fun _ => ()) x.length past x = x := by
  induction x with
  | nil => intro _; rfl
  | cons a x ih => intro past; simp only [List.length_cons, course, tape, List.headD_cons, List.tail_cons]; rw [ih]

/-- **Control: reached.** `k` digits, `k` questions: every course that occurs has exactly the chance `2^-k`, and there are
exactly `2^k` starts. -/
theorem control_supply (k : ℕ) (h : Fin k → Bool) : Fintype.card (Fin k → Bool) = 2 ^ k ∧
    chance (fair (Fin k → Bool)) (fun h => course tape (fun _ => ()) k [] (List.ofFn h)) (List.ofFn h) = 1 / 2 ^ k := by
  have card : Fintype.card (Fin k → Bool) = 2 ^ k := by simp
  refine ⟨card, ?_⟩
  rw [fair_one _ _ h fun h' => ?_, card]
  · push_cast; rfl
  · have := tape_course (List.ofFn h') []
    rw [List.length_ofFn] at this
    rw [this]; exact List.ofFn_injective.eq_iff

/-! ## 3. Linked pairs, one after the other, with observers who decide -/
/-- One hidden digit `d` per pair: left result `d`, right result `d` or its opposite if both settings are 1. The settings of
a pair are given by rules `α`, `β` from ALL visible results of the earlier pairs (and the number of the pair). -/
def pairs (α β : List (Bool × Bool) → Bool) : List Bool → List (Bool × Bool) → List (Bool × Bool)
  | [], _ => []
  | d :: h, past =>
    let x := (d, xor d (α past && β past))
    x :: pairs α β h (past ++ [x])

/-- the hidden digits that lead to the right results `y` -/
def undo (α β : List (Bool × Bool) → Bool) : List Bool → List (Bool × Bool) → List Bool
  | [], _ => []
  | y :: ys, past =>
    let d := xor y (α past && β past)
    d :: undo α β ys (past ++ [(d, y)])

theorem left_results (α β : List (Bool × Bool) → Bool) (h : List Bool) : ∀ past, (pairs α β h past).map Prod.fst = h := by
  induction h with
  | nil => intro _; rfl
  | cons d h ih => intro past; simp only [pairs, List.map_cons, ih]

theorem right_results (α β : List (Bool × Bool) → Bool) (h : List Bool) : ∀ y past,
    (pairs α β h past).map Prod.snd = y ↔ h = undo α β y past := by
  induction h with
  | nil => intro y past; cases y <;> simp [pairs, undo]
  | cons d h ih =>
    intro y past
    cases y with
    | nil => simp [pairs, undo]
    | cons y ys =>
      simp only [pairs, undo, List.map_cons, List.cons.injEq, ih]
      constructor
      · rintro ⟨rfl, e⟩
        have : xor (xor d (α past && β past)) (α past && β past) = d := by cases d <;> cases (α past && β past) <;> rfl
        rw [this]; exact ⟨rfl, e⟩
      · rintro ⟨rfl, e⟩
        have : xor (xor y (α past && β past)) (α past && β past) = y := by cases y <;> cases (α past && β past) <;> rfl
        rw [this]; exact ⟨rfl, e⟩

theorem undo_length (α β : List (Bool × Bool) → Bool) (y : List Bool) : ∀ past, (undo α β y past).length = y.length := by
  induction y with
  | nil => intro _; rfl
  | cons a y ih => intro past; simp [undo, ih]

/-- **Value 4 at every pair**: the two results differ exactly if both settings were 1. -/
theorem always_four (α β : List (Bool × Bool) → Bool) (h : List Bool) : ∀ past, ∀ (pre : List (Bool × Bool)) (x : Bool × Bool)
    (post : List (Bool × Bool)), pairs α β h past = pre ++ x :: post → xor x.1 x.2 = (α (past ++ pre) && β (past ++ pre)) := by
  induction h with
  | nil => intro past pre x post e; simp [pairs] at e
  | cons d h ih =>
    intro past pre x post e
    cases pre with
    | nil =>
      simp only [pairs, List.nil_append, List.cons.injEq] at e
      rw [← e.1, List.append_nil]; cases d <;> cases (α past && β past) <;> rfl
    | cons p pre =>
      simp only [pairs, List.cons_append, List.cons.injEq] at e
      have := ih _ pre x post e.2
      rw [e.1, List.append_assoc] at this; exact this

/-- **No signals, for all decision rules.** `n` pairs, fair hidden digits. Whatever the rules `α`, `β` are, each side's list
of results has exactly fair chances `2^-n`: neither list says anything about the rules of the other side. -/
theorem no_signal_with_decisions (α β : List (Bool × Bool) → Bool) (n : ℕ) (y : Fin n → Bool) :
    chance (fair (Fin n → Bool)) (fun h => (pairs α β (List.ofFn h) []).map Prod.fst) (List.ofFn y) = 1 / 2 ^ n ∧
    chance (fair (Fin n → Bool)) (fun h => (pairs α β (List.ofFn h) []).map Prod.snd) (List.ofFn y) = 1 / 2 ^ n := by
  have card : ((Fintype.card (Fin n → Bool) : ℕ) : ℝ) = 2 ^ n := by simp
  constructor
  · rw [fair_one _ _ y fun h => ?_, card]
    rw [left_results]; exact List.ofFn_injective.eq_iff
  · have len : (undo α β (List.ofFn y) []).length = n := by rw [undo_length, List.length_ofFn]
    rw [fair_one _ _ (fun i => (undo α β (List.ofFn y) []).get (i.cast len.symm)) fun h => ?_, card]
    rw [right_results]
    have : List.ofFn (fun i : Fin n => (undo α β (List.ofFn y) []).get (i.cast len.symm)) = undo α β (List.ofFn y) [] := by
      refine List.ext_getElem (by simp [len]) fun i h1 h2 => ?_
      simp
    exact ⟨fun e => List.ofFn_injective (e.trans this.symm), fun e => (congrArg List.ofFn e).trans this⟩

/-- **Control: with the hidden digit known the link is a telephone.** Digit 0, right setting 1: the right result IS the left
setting. -/
theorem control_known_digit (a : Bool) : (pairs (fun _ => a) (fun _ => true) [false] []).map Prod.snd = [a] := by
  cases a <;> rfl
end HiddenCost

#print axioms HiddenCost.linked_share
#print axioms HiddenCost.one_direction
#print axioms HiddenCost.sends_a_bit_right
#print axioms HiddenCost.sends_a_bit
#print axioms HiddenCost.control_reached
#print axioms HiddenCost.control_four
#print axioms HiddenCost.quantum_value
#print axioms HiddenCost.supply
#print axioms HiddenCost.supply_runs_out
#print axioms HiddenCost.control_supply
#print axioms HiddenCost.always_four
#print axioms HiddenCost.no_signal_with_decisions
#print axioms HiddenCost.control_known_digit
