import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
set_option linter.unusedSectionVars false

/-! # An even start keeps every game at its classical score.
`Z` hidden states, `μ` start, `g x` A's act for question `x`, `s x` A's result, `r y` B's result, read after A's act. -/
namespace Even
open Finset
variable {Z X Y O P : Type*} [Fintype Z] [Fintype X] [Fintype Y]
def score (μ : Z → ℚ) (g : X → Z → Z) (s : X → Z → P) (r : Y → Z → O) (V : X → Y → P → O → ℚ) : ℚ :=
  ∑ x, ∑ z, μ z * ∑ y, V x y (s x z) (r y (g x z))

/-- **Any game.** A's acts are one-to-one and leave the start as it is (for example: all states equally likely). A's act may change
anything, also far away. Then the score is at most what fixed answer sheets reach. -/
theorem even_start [Fintype P] [Nonempty P] (μ : Z → ℚ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (g : X → Equiv.Perm Z)
    (keeps : ∀ x z, μ (g x z) = μ z) (s : X → Z → P) (r : Y → Z → O) (V : X → Y → P → O → ℚ) (C : ℚ)
    (sheets : ∀ (a : X → P) (t : Y → O), ∑ x, ∑ y, V x y (a x) (t y) ≤ C) : score μ (fun x => g x) s r V ≤ C := by
  classical
  have best : ∀ x (t : Y → O), ∃ a : P, ∀ a', ∑ y, V x y a' (t y) ≤ ∑ y, V x y a (t y) := fun x t => by
    obtain ⟨a, _, h⟩ := exists_max_image (univ : Finset P) (fun a => ∑ y, V x y a (t y)) univ_nonempty
    exact ⟨a, fun a' => h a' (mem_univ _)⟩
  choose A hA using best
  let W : X → Z → ℚ := fun x z => ∑ y, V x y (A x fun y => r y z) (r y z)
  calc score μ (fun x => g x) s r V ≤ ∑ x, ∑ z, μ (g x z) * W x (g x z) := sum_le_sum fun x _ => sum_le_sum fun z _ => by
        rw [keeps]; exact mul_le_mul_of_nonneg_left (hA x (fun y => r y (g x z)) _) (pos z)
    _ = ∑ x, ∑ z, μ z * W x z := sum_congr rfl fun x _ => Equiv.sum_comp (g x) fun z => μ z * W x z
    _ = ∑ z, μ z * ∑ x, W x z := by rw [sum_comm]; simp only [mul_sum]
    _ ≤ ∑ z, μ z * C := sum_le_sum fun z _ => mul_le_mul_of_nonneg_left (sheets (fun x => A x fun y => r y z) fun y => r y z) (pos z)
    _ = C := by rw [← sum_mul, one, one_mul]

/-- **Early asking.** B's answer is fixed before anything of A's act can arrive: any start, same limit -/
theorem early [Fintype P] [Nonempty P] (μ : Z → ℚ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (s : X → Z → P) (r : Y → Z → O)
    (V : X → Y → P → O → ℚ) (C : ℚ) (sheets : ∀ (a : X → P) (t : Y → O), ∑ x, ∑ y, V x y (a x) (t y) ≤ C) :
    score μ (fun _ z => z) s r V ≤ C := even_start μ pos one (fun _ => Equiv.refl _) (fun _ _ => rfl) s r V C sheets

/-- game of nine questions: A answers a row (even product), B a column (odd product); counted: won out of 9 -/
def rowA (a : Bool × Bool) (j : Fin 3) : Bool := ![a.1, a.2, xor a.1 a.2] j
def colB (c : Bool × Bool) (i : Fin 3) : Bool := ![c.1, c.2, !(xor c.1 c.2)] i
def nine (i j : Fin 3) (a c : Bool × Bool) : ℚ := if rowA a j = colB c i then 1 else 0
theorem nine_sheets (a t : Fin 3 → Bool × Bool) : ∑ i, ∑ j, nine i j (a i) (t j) ≤ 8 := by
  have h : ∀ a0 a1 a2 t0 t1 t2 : Bool × Bool, (∑ i, ∑ j, if rowA (![a0,a1,a2] i) j = colB (![t0,t1,t2] j) i then 1 else 0 : ℕ) ≤ 8 := by
    decide +kernel
  have ea : a = ![a 0, a 1, a 2] := by ext i : 1; fin_cases i <;> rfl
  have et : t = ![t 0, t 1, t 2] := by ext i : 1; fin_cases i <;> rfl
  rw [ea, et]; unfold nine; exact_mod_cast h (a 0) (a 1) (a 2) (t 0) (t 1) (t 2)

/-- **All states equally likely: at most 8 of 9** -/
theorem nine_even [Nonempty Z] (g : Fin 3 → Equiv.Perm Z) (s r : Fin 3 → Z → Bool × Bool) :
    score (fun _ => 1 / (Fintype.card Z : ℚ)) (fun x => g x) s r nine ≤ 8 :=
  even_start _ (fun _ => by positivity) (by
    have : (Fintype.card Z : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    simp [this]) g (fun _ _ => rfl) s r nine 8 nine_sheets
theorem nine_early (μ : Z → ℚ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (s r : Fin 3 → Z → Bool × Bool) :
    score μ (fun _ z => z) s r nine ≤ 8 := early μ pos one s r nine 8 nine_sheets

/-! ## Control: one blank link cell (state 0,1,2) and three even shared digits. A's act adds her row number to the link. -/
abbrev W := Fin 3 × Bool × Bool × Bool
def write (i : Fin 3) : Equiv.Perm W where
  toFun z := (z.1 + i, z.2)
  invFun z := (z.1 - i, z.2)
  left_inv := by revert i; decide
  right_inv := by revert i; decide
def ansA (_ : Fin 3) (z : W) : Bool × Bool := (z.2.1, z.2.2.1)
def ansB (j : Fin 3) (z : W) : Bool × Bool :=
  let a := rowA (z.2.1, z.2.2.1) j; let e := z.2.2.2
  if z.1 = 0 then (a, e) else if z.1 = 1 then (e, a) else (e, !(xor e a))
def blank (z : W) : ℚ := if z.1 = 0 then 1/8 else 0
def evenLink (_ : W) : ℚ := 1/24
/-- 9 of 9 with the blank link; B's single answer shows nothing of A's row; the same machine with an even link falls to 6 of 9 -/
theorem control_blank : score blank (fun x => write x) ansA ansB nine = 9 ∧
    (∀ i j c, (∑ z, if ansB j (write i z) = c then blank z else 0) = 1/4) ∧
    score evenLink (fun x => write x) ansA ansB nine = 6 := by decide +kernel
end Even
#print axioms Even.even_start
#print axioms Even.nine_even
#print axioms Even.nine_early
#print axioms Even.control_blank
