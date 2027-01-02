import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
set_option linter.unusedSectionVars false

/-! # Finite, one-to-one, results remembered outside: then "no signals" forces classical scores.
`Z` hidden states, `μ` chances, `g x` A's act and `s x` A's result, `b y` B's act (one-to-one), `r y` B's result. -/
namespace Reversible
open Finset
variable {Z X Y O P : Type*} [Fintype Z] [DecidableEq Z] [Fintype X] [Fintype Y] [DecidableEq Y] [Fintype O] [DecidableEq O]

/-- B's list of results when B does the acts in the list one after the other -/
def record (b : Y → Equiv.Perm Z) (r : Y → Z → O) : List Y → Z → List O
  | [], _ => []
  | y :: l, z => r y z :: record b r l (b y z)

/-- state after the acts in the list -/
def after (b : Y → Equiv.Perm Z) : List Y → Z → Z
  | [], z => z
  | y :: l, z => after b l (b y z)

/-- chance of the record `t` when A did `x` first -/
def chance (μ : Z → ℚ) (g : X → Z → Z) (b : Y → Equiv.Perm Z) (r : Y → Z → O) (x : X) (l : List Y) (t : List O) : ℚ :=
  ∑ z, if record b r l (g x z) = t then μ z else 0

/-- no signals: B's chances don't depend on A's act, for any list of acts (plans that decide by results aren't even needed) -/
def NoSignal (μ : Z → ℚ) (g : X → Z → Z) (b : Y → Equiv.Perm Z) (r : Y → Z → O) : Prop :=
  ∀ l t x x', chance μ g b r x l t = chance μ g b r x' l t

omit [Fintype Z] [DecidableEq Z] [Fintype Y] [DecidableEq Y] [Fintype O] [DecidableEq O] in
theorem record_append (b : Y → Equiv.Perm Z) (r : Y → Z → O) (l m : List Y) (z : Z) :
    record b r (l ++ m) z = record b r l z ++ record b r m (after b l z) := by
  induction l generalizing z with
  | nil => rfl
  | cons y l ih => simp [record, after, ih]

omit [Fintype Z] [DecidableEq Z] [Fintype Y] [DecidableEq Y] [Fintype O] [DecidableEq O] in
theorem record_length (b : Y → Equiv.Perm Z) (r : Y → Z → O) (l : List Y) (z : Z) : (record b r l z).length = l.length := by
  induction l generalizing z with
  | nil => rfl
  | cons y l ih => simp [record, ih]

omit [Fintype Z] [DecidableEq Z] [Fintype Y] [DecidableEq Y] in
theorem after_replicate (b : Y → Equiv.Perm Z) (y : Y) (n : ℕ) (z : Z) : after b (List.replicate n y) z = (b y ^ n) z := by
  induction n generalizing z with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, after, ih, pow_succ]

omit [Fintype Y] [DecidableEq Y] [Fintype O] [DecidableEq O] in
/-- repeating every act until it is undone gives a list whose record tells ALL answers of the same state -/
theorem all_answers (b : Y → Equiv.Perm Z) (r : Y → Z → O) (l : List Y) :
    ∃ m : List Y, ∀ z z', record b r m z = record b r m z' → ∀ y ∈ l, r y z = r y z' := by
  suffices h : ∃ m : List Y, (∀ z, after b m z = z) ∧
      ∀ z z', record b r m z = record b r m z' → ∀ y ∈ l, r y z = r y z' from h.imp fun _ h => h.2
  induction l with
  | nil => exact ⟨[], fun _ => rfl, fun _ _ _ y hy => by simp at hy⟩
  | cons y l ih =>
    obtain ⟨m, h1, h2⟩ := ih
    obtain ⟨n, hn⟩ : ∃ n, Fintype.card (Equiv.Perm Z) = n + 1 := ⟨_, (Nat.succ_pred_eq_of_pos Fintype.card_pos).symm⟩
    have ret : ∀ z, after b (List.replicate (n + 1) y) z = z := fun z => by
      rw [after_replicate, ← hn, pow_card_eq_one]; rfl
    refine ⟨List.replicate (n + 1) y ++ m, fun z => ?_, fun z z' e => ?_⟩
    · have : ∀ (l m : List Y) z, after b (l ++ m) z = after b m (after b l z) := by
        intro l m; induction l with
        | nil => intro z; rfl
        | cons y l ih => intro z; simp [after, ih]
      rw [this, ret, h1]
    · rw [record_append, record_append, ret, ret] at e
      obtain ⟨e1, e2⟩ := List.append_inj e (by simp [record_length])
      intro y' hy'
      rcases List.mem_cons.1 hy' with rfl | hy'
      · simp only [List.replicate_succ, record, List.cons.injEq] at e1; exact e1.1
      · exact h2 z z' e2 y' hy'

/-- the chances of B's complete answer sheet don't depend on A's act -/
theorem sheet_same (μ : Z → ℚ) (g : X → Z → Z) (b : Y → Equiv.Perm Z) (r : Y → Z → O) (ns : NoSignal μ g b r)
    (t : Y → O) (x x' : X) : (∑ z, if (fun y => r y (g x z)) = t then μ z else 0) = ∑ z, if (fun y => r y (g x' z)) = t then μ z else 0 := by
  classical
  obtain ⟨m, hm⟩ := all_answers b r (univ : Finset Y).toList
  -- records of the long list that belong to the sheet t
  let T : Finset (List O) := (univ.filter fun z : Z => (fun y => r y z) = t).image (record b r m)
  have key : ∀ z, ((fun y => r y z) = t ↔ record b r m z ∈ T) := by
    intro z; constructor
    · intro h; exact mem_image.2 ⟨z, by simp [h], rfl⟩
    · intro h; obtain ⟨z', h1, h2⟩ := mem_image.1 h
      rw [← (mem_filter.1 h1).2]; funext y; exact (hm z' z h2 y (by simp)).symm
  have sum : ∀ x, (∑ z, if (fun y => r y (g x z)) = t then μ z else 0) = ∑ q ∈ T, chance μ g b r x m q := by
    intro x; unfold chance; rw [sum_comm]
    refine sum_congr rfl fun z _ => ?_
    rw [sum_ite_eq T (record b r m (g x z)) fun _ => μ z]; simp only [key]
  rw [sum, sum]; exact sum_congr rfl fun q _ => ns m q x x'

/-- total score of any game `V` (question of A, of B, answer of A, of B) -/
def score (μ : Z → ℚ) (g : X → Z → Z) (s : X → Z → P) (r : Y → Z → O) (V : X → Y → P → O → ℚ) : ℚ :=
  ∑ x, ∑ z, μ z * ∑ y, V x y (s x z) (r y (g x z))

/-- **Any game.** If fixed answer sheets reach at most `C`, so does every finite one-to-one world without signals. -/
theorem classical_score [Fintype P] [Nonempty P] (μ : Z → ℚ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (g : X → Z → Z) (s : X → Z → P)
    (b : Y → Equiv.Perm Z) (r : Y → Z → O) (ns : NoSignal μ g b r) (V : X → Y → P → O → ℚ) (C : ℚ)
    (sheets : ∀ (a : X → P) (t : Y → O), ∑ x, ∑ y, V x y (a x) (t y) ≤ C) : score μ g s r V ≤ C := by
  classical
  have best : ∀ x (t : Y → O), ∃ a : P, ∀ a', ∑ y, V x y a' (t y) ≤ ∑ y, V x y a (t y) := fun x t => by
    obtain ⟨a, _, h⟩ := exists_max_image (univ : Finset P) (fun a => ∑ y, V x y a (t y)) univ_nonempty
    exact ⟨a, fun a' => h a' (mem_univ _)⟩
  choose A hA using best
  let W : X → (Y → O) → ℚ := fun x t => ∑ y, V x y (A x t) (t y)
  let p : X → (Y → O) → ℚ := fun x t => ∑ z, if (fun y => r y (g x z)) = t then μ z else 0
  have expand : ∀ x, ∑ z, μ z * W x (fun y => r y (g x z)) = ∑ t, p x t * W x t := by
    intro x; simp only [p, sum_mul]; rw [sum_comm]
    refine sum_congr rfl fun z _ => ?_
    simp only [ite_mul, zero_mul]; rw [sum_ite_eq]; simp
  have ptot : ∀ x, ∑ t, p x t = 1 := by
    intro x; simp only [p]; rw [sum_comm, ← one]; exact sum_congr rfl fun z _ => by rw [sum_ite_eq]; simp
  have ppos : ∀ x t, 0 ≤ p x t := fun x t => sum_nonneg fun z _ => by split_ifs <;> simp [pos]
  have step : score μ g s r V ≤ ∑ x, ∑ t, p x t * W x t := by
    refine sum_le_sum fun x _ => ?_
    rw [← expand]; exact sum_le_sum fun z _ => mul_le_mul_of_nonneg_left (hA x _ _) (pos z)
  refine step.trans ?_
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x0⟩⟩
  · have : ∀ f : X → ℚ, ∑ x, f x = 0 := fun f => by simp
    rw [this]
    rcases isEmpty_or_nonempty (Y → O) with hY | ⟨⟨t⟩⟩
    · exfalso; obtain ⟨z⟩ : Nonempty Z := by
        by_contra h; rw [not_nonempty_iff] at h; simp at one
      exact hY.false fun y => r y z
    · simpa using sheets (fun x => (hX.false x).elim) t
  · have same : ∀ x t, p x t = p x0 t := fun x t => sheet_same μ g b r ns t x x0
    simp only [same]; rw [sum_comm]
    calc ∑ t, ∑ x, p x0 t * W x t = ∑ t, p x0 t * ∑ x, W x t := by simp only [mul_sum]
      _ ≤ ∑ t, p x0 t * C := sum_le_sum fun t _ => mul_le_mul_of_nonneg_left (sheets (fun x => A x t) t) (ppos _ _)
      _ = C := by rw [← sum_mul, ptot, one_mul]

def sgn (r : Bool) : ℚ := if r then -1 else 1
/-- Bell's experiment: `S <= 2` in this class -/
theorem bell_two (μ : Z → ℚ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (g : Bool → Z → Z) (s : Bool → Z → Bool)
    (b : Bool → Equiv.Perm Z) (r : Bool → Z → Bool) (ns : NoSignal μ g b r) :
    score μ g s r (fun x y a c => sgn (x && y) * (sgn a * sgn c)) ≤ 2 :=
  classical_score μ pos one g s b r ns _ 2 (by decide +kernel)

/-- game of nine questions: A answers a row (third sign fixed by even parity), B a column (odd parity) -/
def rowA (a : Bool × Bool) (j : Fin 3) : Bool := ![a.1, a.2, xor a.1 a.2] j
def colB (c : Bool × Bool) (i : Fin 3) : Bool := ![c.1, c.2, !(xor c.1 c.2)] i
theorem nine_questions (μ : Z → ℚ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (g : Fin 3 → Z → Z) (s : Fin 3 → Z → Bool × Bool)
    (b : Fin 3 → Equiv.Perm Z) (r : Fin 3 → Z → Bool × Bool) (ns : NoSignal μ g b r) :
    score μ g s r (fun i j a c => if rowA a j = colB c i then 1 else 0) ≤ 8 :=
  classical_score μ pos one g s b r ns _ 8 (by
    have : ∀ (a t : Fin 3 → Bool × Bool), (∑ i, ∑ j, if rowA (a i) j = colB (t j) i then 1 else 0 : ℕ) ≤ 8 := by
      have h : ∀ a0 a1 a2 t0 t1 t2 : Bool × Bool, (∑ i, ∑ j, if rowA (![a0,a1,a2] i) j = colB (![t0,t1,t2] j) i then 1 else 0 : ℕ) ≤ 8 := by
        decide +kernel
      intro a t
      have ea : a = ![a 0, a 1, a 2] := by ext i : 1; fin_cases i <;> rfl
      have et : t = ![t 0, t 1, t 2] := by ext i : 1; fin_cases i <;> rfl
      rw [ea, et]; exact h ..
    intro a t; exact_mod_cast this a t)

/-- control: with a signal the class does reach 4 (A's act 1 flips B's second digit; start: both digits equal, evenly mixed) -/
theorem control_signal : score (Z := Bool × Bool) (fun z => if z.1 = z.2 then 1/2 else 0)
    (fun x z => (z.1, xor z.2 x)) (fun _ z => z.1) (fun y z => if y then z.2 else z.1)
    (fun x y a c => sgn (x && y) * (sgn a * sgn c)) = 4 := by decide +kernel
/-- control: value 2 without any signal -/
theorem control_two : score (Z := Bool) (fun _ => 1/2) (fun _ z => z) (fun (_ : Bool) z => z) (fun (_ : Bool) z => z)
    (fun x y a c => sgn (x && y) * (sgn a * sgn c)) = 2 := by decide +kernel
end Reversible
#print axioms Reversible.all_answers
#print axioms Reversible.classical_score
#print axioms Reversible.bell_two
#print axioms Reversible.nine_questions
#print axioms Reversible.control_signal
#print axioms Reversible.control_two
