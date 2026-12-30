import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
set_option linter.unusedSectionVars false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false

/-! # One clean note is enough
A *clean* note: copying adds a shown digit onto the note cell and changes nothing else. The note is part of the world;
it is read once, at the end. Nothing is remembered outside. -/
namespace Note
open Finset
def sgn (r : Bool) : ℚ := if r then -1 else 1
theorem sgn_xor (a b : Bool) : sgn (xor a b) = sgn a * sgn b := by cases a <;> cases b <;> simp [sgn]
theorem sgn_abs (a : Bool) : sgn a = 1 ∨ sgn a = -1 := by cases a <;> simp [sgn]

/-! ## Bell's experiment: three acts, with numbers -/
section bell
variable {Z : Type*} [Fintype Z]
/-- world with one note cell: state, note -/
def copy (d : Z → Bool) (w : Z × Bool) : Z × Bool := (w.1, xor w.2 (d w.1))
def turn (t : Z → Z) (w : Z × Bool) : Z × Bool := (t w.1, w.2)
/-- chance that the note says "yes" after A's act `x` and B's copy, turn, copy -/
def noteYes (μ : Z → ℚ) (g : Bool → Z → Z) (t : Z → Z) (d : Z → Bool) (x : Bool) : ℚ :=
  ∑ z, if (copy d (turn t (copy d (g x z, false)))).2 = true then μ z else 0
/-- Bell's value: A's results `s`, B reads his cell at once or after his turn -/
def S (μ : Z → ℚ) (g : Bool → Z → Z) (s : Bool → Z → Bool) (t : Z → Z) (d : Z → Bool) : ℚ :=
  ∑ x, ∑ y, sgn (x && y) * ∑ z, μ z * (sgn (s x z) * sgn (d (if y then t (g x z) else g x z)))

theorem cell : ∀ b0 b1 c0 c1 s1 s0 : Bool, (0 : ℚ) ≤ 2
    + 2 * ((if xor (xor false b0) b1 = true then 1 else 0) - (if xor (xor false c0) c1 = true then 1 else 0))
    - (sgn s1 * sgn b0 - sgn s1 * sgn b1 + sgn s0 * sgn c0 + sgn s0 * sgn c1) := by decide +kernel

/-- **S - 2 is at most twice the signal in one digit after three acts.** Nothing has to be one-to-one or repeated. -/
theorem bell_note (μ : Z → ℚ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (g : Bool → Z → Z) (s : Bool → Z → Bool) (t : Z → Z) (d : Z → Bool) :
    S μ g s t d ≤ 2 + 2 * (noteYes μ g t d true - noteYes μ g t d false) := by
  have e : 2 + 2 * (noteYes μ g t d true - noteYes μ g t d false) - S μ g s t d = ∑ z, μ z * (2
      + 2 * ((if (copy d (turn t (copy d (g true z, false)))).2 = true then 1 else 0) - (if (copy d (turn t (copy d (g false z, false)))).2 = true then 1 else 0))
      - (sgn (s true z) * sgn (d (g true z)) - sgn (s true z) * sgn (d (t (g true z)))
        + sgn (s false z) * sgn (d (g false z)) + sgn (s false z) * sgn (d (t (g false z))))) := by
    have two : (2 : ℚ) = ∑ z, μ z * 2 := by rw [← sum_mul, one, one_mul]
    simp only [S, noteYes, Fintype.sum_bool, Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and, if_true, Bool.false_eq_true, if_false]
    conv_lhs => rw [show (2 : ℚ) + 2 * ((∑ z, if (copy d (turn t (copy d (g true z, false)))).2 = true then μ z else 0) - ∑ z, if (copy d (turn t (copy d (g false z, false)))).2 = true then μ z else 0) = (∑ z, μ z * 2) + 2 * ((∑ z, if (copy d (turn t (copy d (g true z, false)))).2 = true then μ z else 0) - ∑ z, if (copy d (turn t (copy d (g false z, false)))).2 = true then μ z else 0) by rw [← two]]
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    refine sum_congr rfl fun z _ => ?_
    simp only [sgn, if_true, Bool.false_eq_true, if_false]
    split_ifs <;> ring
  have : 0 ≤ 2 + 2 * (noteYes μ g t d true - noteYes μ g t d false) - S μ g s t d := by
    rw [e]; refine sum_nonneg fun z _ => mul_nonneg (pos z) ?_
    exact cell (d (g true z)) (d (t (g true z))) (d (g false z)) (d (t (g false z))) (s true z) (s false z)
  linarith

/-- the eight-state example: (A's setting, B's setting, link digit) -/
abbrev E := Bool × Bool × Bool
def eμ : E → ℚ := fun z => if z.1 = false ∧ z.2.1 = false then 1/2 else 0
def eg : Bool → E → E := fun x z => (xor z.1 x, z.2)
def et : E → E := fun z => (z.1, !z.2.1, z.2.2)
def ed : E → Bool := fun z => xor z.2.2 (z.1 && z.2.1)
/-- **Control: without a note cell nothing follows.** S = 4 and B's cell shows nothing, turned or not (turning twice is nothing). -/
theorem control_no_note : S eμ eg (fun _ z => z.2.2) et ed = 4 ∧ (∀ z, et (et z) = z) ∧
    ∀ x, (∑ z, if ed (eg x z) then eμ z else 0) = 1/2 ∧ (∑ z, if ed (et (eg x z)) then eμ z else 0) = 1/2 := by decide +kernel
/-- and with one clean note the same world shows A's act with certainty; the bound is reached -/
theorem control_reached : noteYes eμ eg et ed true = 1 ∧ noteYes eμ eg et ed false = 0 := by decide +kernel
end bell

/-! ## Any game: still ONE two-valued note cell -/
section game
variable {Z X Y J P : Type*} [Fintype Z] [DecidableEq Z] [Fintype X] [Fintype Y] [DecidableEq Y] [Fintype J] [DecidableEq J] [Fintype P] [Nonempty P]
/-- B's acts: turn to question `y`, turn back, copy cell `j` onto the note -/
inductive Step (Y J : Type*) | go (y : Y) | back (y : Y) | copy (j : J)
/-- turning back is only repetition -/
theorem back_is_repeat (p : Equiv.Perm Z) : p⁻¹ = p ^ (Fintype.card (Equiv.Perm Z) - 1) := by
  rw [inv_eq_iff_mul_eq_one, ← pow_succ', Nat.sub_add_cancel Fintype.card_pos, pow_card_eq_one]
def step (t : Y → Equiv.Perm Z) (d : Z → J → Bool) : Step Y J → Z × Bool → Z × Bool
  | .go y, w => (t y w.1, w.2)
  | .back y, w => ((t y)⁻¹ w.1, w.2)
  | .copy j, w => (w.1, xor w.2 (d w.1 j))
def after (t : Y → Equiv.Perm Z) (d : Z → J → Bool) : List (Step Y J) → Z × Bool → Z × Bool
  | [], w => w
  | a :: l, w => after t d l (step t d a w)
/-- chance that the note says "yes" at the end of the list -/
def yes (μ : Z → ℚ) (g : X → Z → Z) (t : Y → Equiv.Perm Z) (d : Z → J → Bool) (l : List (Step Y J)) (x : X) : ℚ :=
  ∑ z, if (after t d l (g x z, false)).2 = true then μ z else 0
/-- collects the sum of the listed answers on the note -/
def collect : List (Y × J) → List (Step Y J)
  | [] => []
  | p :: l => .go p.1 :: .copy p.2 :: .back p.1 :: collect l
theorem collect_sgn (t : Y → Equiv.Perm Z) (d : Z → J → Bool) (l : List (Y × J)) (z : Z) (n : Bool) :
    sgn (after t d (collect l) (z, n)).2 = sgn n * (l.map fun p => sgn (d (t p.1 z) p.2)).prod := by
  induction l generalizing n with
  | nil => simp [collect, after]
  | cons p l ih => simp [collect, after, step, ih, sgn_xor, mul_assoc]

theorem sheet_formula (f T : Y × J → Bool) : (if f = T then 1 else 0 : ℚ) =
    (1/2)^(Fintype.card (Y × J)) * ∑ k ∈ (univ : Finset (Y × J)).powerset, (∏ p ∈ k, sgn (T p)) * ∏ p ∈ k, sgn (f p) := by
  have h : ∀ p, (1/2 : ℚ) * (1 + sgn (T p) * sgn (f p)) = if f p = T p then 1 else 0 := by
    intro p; cases f p <;> cases T p <;> norm_num [sgn]
  simp only [← prod_mul_distrib]
  rw [← prod_one_add, ← card_univ, ← prod_const, ← prod_mul_distrib]
  simp only [h]
  by_cases e : f = T
  · simp [e]
  · obtain ⟨p, hp⟩ := Function.ne_iff.1 e
    rw [if_neg e]; exact (prod_eq_zero (mem_univ p) (by simp [hp])).symm

/-- if B's one note never shows A's act, B's whole answer sheet has fixed chances -/
theorem sheet_same (μ : Z → ℚ) (g : X → Z → Z) (t : Y → Equiv.Perm Z) (d : Z → J → Bool)
    (ns : ∀ l x x', yes μ g t d l x = yes μ g t d l x') (T : Y × J → Bool) (x x' : X) :
    (∑ z, μ z * if (fun p : Y × J => d (t p.1 (g x z)) p.2) = T then 1 else 0) = ∑ z, μ z * if (fun p : Y × J => d (t p.1 (g x' z)) p.2) = T then 1 else 0 := by
  have ex : ∀ (k : Finset (Y × J)) x, ∑ z, μ z * ∏ p ∈ k, sgn (d (t p.1 (g x z)) p.2) = ∑ z, μ z - 2 * yes μ g t d (collect k.toList) x := by
    intro k x; simp only [yes, mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun z _ => ?_
    have := collect_sgn t d k.toList (g x z) false
    rw [prod_map_toList] at this
    rw [show sgn false = 1 from rfl, one_mul] at this
    rw [← this]; simp only [sgn]; split_ifs <;> ring
  have form : ∀ x, (∑ z, μ z * if (fun p : Y × J => d (t p.1 (g x z)) p.2) = T then 1 else 0) =
      (1/2)^(Fintype.card (Y × J)) * ∑ k ∈ (univ : Finset (Y × J)).powerset, (∏ p ∈ k, sgn (T p)) * ∑ z, μ z * ∏ p ∈ k, sgn (d (t p.1 (g x z)) p.2) := by
    intro x; simp only [sheet_formula, mul_sum]; rw [sum_comm]
    exact sum_congr rfl fun k _ => sum_congr rfl fun z _ => by ring
  rw [form, form]; congr 1
  exact sum_congr rfl fun k _ => by rw [ex, ex, ns _ x x']

/-- total of a game `V` (question of A, of B, answer of A, B's shown cells) -/
def score (μ : Z → ℚ) (g : X → Z → Z) (s : X → Z → P) (t : Y → Equiv.Perm Z) (d : Z → J → Bool) (V : X → Y → P → (J → Bool) → ℚ) : ℚ :=
  ∑ x, ∑ z, μ z * ∑ y, V x y (s x z) (d (t y (g x z)))

/-- **Any game, one two-valued note cell.** Clean copying and no signal on the note, for any list of B's acts: classical score. -/
theorem one_note (μ : Z → ℚ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (g : X → Z → Z) (s : X → Z → P) (t : Y → Equiv.Perm Z) (d : Z → J → Bool)
    (ns : ∀ l x x', yes μ g t d l x = yes μ g t d l x') (V : X → Y → P → (J → Bool) → ℚ) (C : ℚ)
    (sheets : ∀ (a : X → P) (T : Y → J → Bool), ∑ x, ∑ y, V x y (a x) (T y) ≤ C) (x0 : X) : score μ g s t d V ≤ C := by
  classical
  have best : ∀ x (T : Y × J → Bool), ∃ a : P, ∀ a', ∑ y, V x y a' (fun j => T (y, j)) ≤ ∑ y, V x y a (fun j => T (y, j)) := fun x T => by
    obtain ⟨a, _, h⟩ := exists_max_image (univ : Finset P) (fun a => ∑ y, V x y a (fun j => T (y, j))) univ_nonempty
    exact ⟨a, fun a' => h a' (mem_univ _)⟩
  choose A hA using best
  let W : X → (Y × J → Bool) → ℚ := fun x T => ∑ y, V x y (A x T) (fun j => T (y, j))
  let F : X → Z → (Y × J → Bool) := fun x z p => d (t p.1 (g x z)) p.2
  let p : X → (Y × J → Bool) → ℚ := fun x T => ∑ z, μ z * if F x z = T then 1 else 0
  have expand : ∀ x, ∑ z, μ z * W x (F x z) = ∑ T, p x T * W x T := by
    intro x; simp only [p, sum_mul]; rw [sum_comm]
    refine sum_congr rfl fun z _ => ?_
    simp only [mul_ite, mul_one, mul_zero, ite_mul, zero_mul]; rw [sum_ite_eq]; simp
  have ptot : ∀ x, ∑ T, p x T = 1 := by
    intro x; simp only [p]; rw [sum_comm, ← one]
    exact sum_congr rfl fun z _ => by rw [← mul_sum, sum_ite_eq, if_pos (mem_univ _), mul_one]
  have ppos : ∀ x T, 0 ≤ p x T := fun x T => sum_nonneg fun z _ => mul_nonneg (pos z) (by split_ifs <;> norm_num)
  calc score μ g s t d V ≤ ∑ x, ∑ T, p x T * W x T := by
        refine sum_le_sum fun x _ => ?_
        rw [← expand]; exact sum_le_sum fun z _ => mul_le_mul_of_nonneg_left (hA x (F x z) (s x z)) (pos z)
    _ = ∑ x, ∑ T, p x0 T * W x T := sum_congr rfl fun x _ => sum_congr rfl fun T _ => by
        rw [show p x T = p x0 T from sheet_same μ g t d ns T x x0]
    _ = ∑ T, p x0 T * ∑ x, W x T := by rw [sum_comm]; simp only [mul_sum]
    _ ≤ ∑ T, p x0 T * C := sum_le_sum fun T _ => mul_le_mul_of_nonneg_left (sheets (fun x => A x T) fun y j => T (y, j)) (ppos _ _)
    _ = C := by rw [← sum_mul, ptot, one_mul]

/-- game of nine questions: A a row (even), B a column (odd), B's two shown digits; one two-valued note cell -/
def rowA (a : Bool × Bool) (j : Fin 3) : Bool := ![a.1, a.2, xor a.1 a.2] j
def colB (c : Bool → Bool) (i : Fin 3) : Bool := ![c false, c true, !(xor (c false) (c true))] i
theorem nine (μ : Z → ℚ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (g : Fin 3 → Z → Z) (s : Fin 3 → Z → Bool × Bool) (t : Fin 3 → Equiv.Perm Z)
    (d : Z → Bool → Bool) (ns : ∀ l x x', yes μ g t d l x = yes μ g t d l x') :
    score μ g s t d (fun i j a c => if rowA a j = colB c i then 1 else 0) ≤ 8 :=
  one_note μ pos one g s t d ns _ 8 (by
    have h : ∀ a0 a1 a2 t0 t1 t2 : Bool × Bool, (∑ i, ∑ j, if rowA (![a0,a1,a2] i) j = colB (fun b => if b then (![t0,t1,t2] j).2 else (![t0,t1,t2] j).1) i then 1 else 0 : ℕ) ≤ 8 := by
      decide +kernel
    intro a T
    have ea : a = ![a 0, a 1, a 2] := by ext i : 1; fin_cases i <;> rfl
    have eT : T = fun j b => if b then (![(T 0 false, T 0 true), (T 1 false, T 1 true), (T 2 false, T 2 true)] j).2 else (![(T 0 false, T 0 true), (T 1 false, T 1 true), (T 2 false, T 2 true)] j).1 := by
      funext j b; fin_cases j <;> cases b <;> rfl
    rw [ea, eT]; exact_mod_cast h _ _ _ _ _ _) 0
end game
end Note
#print axioms Note.bell_note
#print axioms Note.control_no_note
#print axioms Note.control_reached
#print axioms Note.back_is_repeat
#print axioms Note.one_note
#print axioms Note.nine
