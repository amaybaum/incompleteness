import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Matrix.Diagonal
import Mathlib.Data.Real.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Order.ConditionallyCompleteLattice.Indexed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

/-! # Control: the premises of `Classify.classify` are met by ordinary digits
The definitions are copied word for word from Classify.lean. -/
namespace Classify
open Finset Matrix
abbrev Q := Fin 4 × Fin 4

/-- the exchange of questions: x2-x1x2, p1-p1p2, y1-y1p2, y2-x1y2, y1x2-p1y2, p1x2-y1y2; the others stay -/
def pi (r : Q) : Q := (![![(0,0),(1,1),(0,2),(1,3)], ![(1,0),(0,1),(1,2),(0,3)], ![(2,2),(3,3),(2,0),(3,1)], ![(3,2),(2,3),(3,0),(2,1)]] : Fin 4 → Fin 4 → Q) r.1 r.2
/-- flips of one cell: 0 nothing; 1: p and y; 2: x and y; 3: x and p -/
def ch (a k : Fin 4) : ℤ := (![![1,1,1,1], ![1,1,-1,-1], ![1,-1,1,-1], ![1,-1,-1,1]] : Fin 4 → Fin 4 → ℤ) a k
def chi (g r : Q) : ℤ := ch g.1 r.1 * ch g.2 r.2
/-- the 16 questions behave in 16 different ways -/
theorem ortho : ∀ c d : Q, ∑ g, chi g c * chi g d = if c = d then 16 else 0 := by decide +kernel
theorem orthoR (c d : Q) : ∑ g, (chi g c : ℝ) * chi g d = if c = d then 16 else 0 := by exact_mod_cast ortho c d
/-- flip as an act -/
def D (g : Q) : Matrix Q Q ℝ := diagonal fun r => (chi g r : ℝ)

/-- one cell: question k has answer s (as a start), or: question k is asked and answer s looked for -/
def cs (k : Fin 4) (s : ℝ) (q : Fin 4) : ℝ := if q = 0 then 1 else if q = k then s else 0
/-- 4 times the chance of answers s, t to the questions k, l after the act W, for the start "i has answer a, j has answer b" -/
def val (W : Matrix Q Q ℝ) (k : Fin 4) (s : ℝ) (l : Fin 4) (t : ℝ) (i : Fin 4) (a : ℝ) (j : Fin 4) (b : ℝ) : ℝ :=
  ∑ q : Q, ∑ c : Q, cs k s q.1 * cs l t q.2 * W q c * (cs i a c.1 * cs j b c.2)
def pm (s : ℝ) : Prop := s = 1 ∨ s = -1
/-- **no negative chance**, for all 36 starts with one definite question per cell -/
def Good (W : Matrix Q Q ℝ) : Prop := ∀ k l i j : Fin 4, k ≠ 0 → l ≠ 0 → i ≠ 0 → j ≠ 0 → ∀ s t a b, pm s → pm t → pm a → pm b → 0 ≤ val W k s l t i a j b

/-- **Premises of the classification** (named) -/
structure Premises (G : Set (Matrix Q Q ℝ)) (C : Matrix Q Q ℝ) : Prop where
  /-- acts can be done one after the other -/
  mul : ∀ W ∈ G, ∀ V ∈ G, W * V ∈ G
  /-- and undone -/
  inv : ∀ W ∈ G, ∃ V ∈ G, W * V = 1
  /-- no negative chance, for any word -/
  good : ∀ W ∈ G, Good W
  /-- the constant stays -/
  const : ∀ W ∈ G, ∀ c, W (0,0) c = if c = (0,0) then 1 else 0
  /-- copy: x1 stays, x2 and x1x2 change places -/
  hC : C ∈ G
  x1 : ∀ c, C (1,0) c = if c = (1,0) then 1 else 0
  x2 : ∀ c, C (0,1) c = if c = (1,1) then 1 else 0
  xx : ∀ c, C (1,1) c = if c = (0,1) then 1 else 0
  /-- Z1: p2 stays, p1 and p1p2 change places -/
  p2 : ∀ c, C (0,2) c = if c = (0,2) then 1 else 0
  p1 : ∀ c, C (2,0) c = if c = (2,2) then 1 else 0
  pp : ∀ c, C (2,2) c = if c = (2,0) then 1 else 0
  /-- FLIPS: exchanging yes and no of x is an act and reverses y, too; the same for p; on both cells -/
  flips : ∀ g, D g ∈ G
  /-- Y1, Y2: beside a definite p2 (x1) the copy doesn't erase y1 (y2) -/
  y1 : |C (3,0) (3,2)| = 1
  y2 : |C (0,3) (1,3)| = 1

theorem one_cell (k : Fin 4) (hk : k ≠ 0) (e : ℝ) (g : Fin 4 → ℝ) : ∑ x, cs k e x * g x = g 0 + e * g k := by
  have : ∀ x, cs k e x * g x = (if x = 0 then g x else 0) + if x = k then e * g x else 0 := by
    intro x; unfold cs
    by_cases h0 : x = 0
    · subst h0; simp [hk.symm]
    · by_cases h1 : x = k <;> simp [h0, h1, hk]
  simp only [this, sum_add_distrib, sum_ite_eq', mem_univ, if_true]

/-! ## Ordinary digits: every rearrangement of the 16 pairs of definite digits -/
theorem rows : ∀ g h : Q, ∑ r, chi g r * chi h r = if g = h then 16 else 0 := by decide +kernel
theorem rowsR (g h : Q) : ∑ r, (chi g r : ℝ) * chi h r = if g = h then 16 else 0 := by exact_mod_cast rows g h
/-- the act that rearranges the digits by `f`: chi d r is the answer to question r if the digits are d -/
noncomputable def R (f : Equiv.Perm Q) : Matrix Q Q ℝ := fun r c => (1/16) * ∑ d, (chi (f d) r : ℝ) * chi d c
theorem R_mul (f h : Equiv.Perm Q) : R f * R h = R (f * h) := by
  funext r c; rw [Matrix.mul_apply]
  calc ∑ k, R f r k * R h k c = ∑ k, ∑ d, ∑ e, (1/256) * ((chi (f d) r : ℝ) * chi e c) * ((chi d k : ℝ) * chi (h e) k) := by
        refine sum_congr rfl fun k _ => ?_
        simp only [R]; rw [mul_mul_mul_comm, sum_mul_sum, mul_sum]
        refine sum_congr rfl fun d _ => ?_
        rw [mul_sum]; exact sum_congr rfl fun e _ => by ring
    _ = ∑ d, ∑ e, ∑ k, (1/256) * ((chi (f d) r : ℝ) * chi e c) * ((chi d k : ℝ) * chi (h e) k) := by
        rw [sum_comm]; exact sum_congr rfl fun d _ => sum_comm
    _ = ∑ e, ∑ d, (1/256) * ((chi (f d) r : ℝ) * chi e c) * ∑ k, (chi d k : ℝ) * chi (h e) k := by
        rw [sum_comm]; exact sum_congr rfl fun e _ => sum_congr rfl fun d _ => by rw [mul_sum]
    _ = R (f * h) r c := by
        simp only [rowsR, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true, R, mul_sum]
        exact sum_congr rfl fun e _ => by rw [Equiv.Perm.mul_apply]; ring
/-- an act whose digits answer r as the old digits answer `t r`, with sign `e r` -/
theorem R_of (f : Equiv.Perm Q) (t : Q → Q) (e : Q → ℤ) (h : ∀ d r, chi (f d) r = e r * chi d (t r)) (r c : Q) : R f r c = if t r = c then (e r : ℝ) else 0 := by
  have : ∑ d, (chi (f d) r : ℝ) * chi d c = e r * ∑ d, (chi d (t r) : ℝ) * chi d c := by
    rw [mul_sum]; exact sum_congr rfl fun d _ => by rw [h]; push_cast; ring
  simp only [R]; rw [this, orthoR]; split_ifs <;> ring
theorem R_one : R 1 = 1 := by
  funext r c; rw [R_of 1 id (fun _ => 1) (fun d r => by simp) r c, Matrix.one_apply]; simp
theorem one_digit (k a : Fin 4) (s : ℝ) (hk : k ≠ 0) (hs : pm s) : 0 ≤ ∑ x, cs k s x * (ch a x : ℝ) := by
  have h0 : ch a 0 = 1 := by revert a; decide
  have h1 : ch a k = 1 ∨ ch a k = -1 := by revert a k; decide
  rw [one_cell k hk s fun x => (ch a x : ℝ)]
  rcases hs with rfl | rfl <;> rcases h1 with h | h <;> simp only [h0, h] <;> norm_num
theorem two_digits (k l : Fin 4) (s t : ℝ) (hk : k ≠ 0) (hl : l ≠ 0) (hs : pm s) (ht : pm t) (d : Q) : 0 ≤ ∑ q : Q, cs k s q.1 * cs l t q.2 * (chi d q : ℝ) := by
  have : ∑ q : Q, cs k s q.1 * cs l t q.2 * (chi d q : ℝ) = (∑ x, cs k s x * (ch d.1 x : ℝ)) * ∑ y, cs l t y * (ch d.2 y : ℝ) := by
    rw [Fintype.sum_prod_type, sum_mul_sum]
    exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => by simp only [chi]; push_cast; ring
  rw [this]; exact mul_nonneg (one_digit _ _ _ hk hs) (one_digit _ _ _ hl ht)
/-- no negative chance: a start is a mixture of definite digits, an answer has chance 0 or 1 for definite digits -/
theorem R_good (f : Equiv.Perm Q) : Good (R f) := by
  intro k l i j hk hl hi hj s t a b hs ht ha hb
  have : val (R f) k s l t i a j b = ∑ d, (1/16) * ((∑ q : Q, cs k s q.1 * cs l t q.2 * (chi (f d) q : ℝ)) * ∑ c : Q, cs i a c.1 * cs j b c.2 * (chi d c : ℝ)) := by
    simp only [val, R, mul_sum, sum_mul]; symm; rw [sum_comm]; conv_rhs => rw [sum_comm]
    refine sum_congr rfl fun c _ => ?_
    rw [sum_comm]; exact sum_congr rfl fun q _ => sum_congr rfl fun d _ => by ring
  rw [this]; exact sum_nonneg fun d _ => mul_nonneg (by norm_num) (mul_nonneg (two_digits _ _ _ _ hk hl hs ht _) (two_digits _ _ _ _ hi hj ha hb _))
/-- adding digits (0 none, 1 p, 2 x, 3 both) -/
def ad (a b : Fin 4) : Fin 4 := (![![0,1,2,3], ![1,0,3,2], ![2,3,0,1], ![3,2,1,0]] : Fin 4 → Fin 4 → Fin 4) a b
/-- the copy: x2 := x1 + x2, p1 := p1 + p2 -/
def cp (d : Q) : Q := (if d.2 = 1 ∨ d.2 = 3 then ad d.1 1 else d.1, if d.1 = 2 ∨ d.1 = 3 then ad d.2 2 else d.2)
def cpP : Equiv.Perm Q := ⟨cp, cp, by unfold Function.LeftInverse; decide +kernel, by unfold Function.RightInverse Function.LeftInverse; decide +kernel⟩
theorem ad_ad : ∀ a b, ad a (ad a b) = b := by decide +kernel
def flP (g : Q) : Equiv.Perm Q := ⟨fun d => (ad g.1 d.1, ad g.2 d.2), fun d => (ad g.1 d.1, ad g.2 d.2), fun d => by simp only [ad_ad], fun d => by simp only [ad_ad]⟩
theorem cp_chi : ∀ d r, chi (cp d) r = 1 * chi d (pi r) := by decide +kernel
theorem fl_chi : ∀ g d r : Q, chi (ad g.1 d.1, ad g.2 d.2) r = chi g r * chi d r := by decide +kernel
theorem cp_ok (r c : Q) : R cpP r c = if pi r = c then 1 else 0 := by
  rw [R_of cpP pi (fun _ => 1) cp_chi r c]; simp
theorem fl_ok (g : Q) : R (flP g) = D g := by
  funext r c; rw [R_of (flP g) id (chi g) (fl_chi g) r c, D, Matrix.diagonal_apply]; rfl
theorem row (r r' : Q) (h : pi r = r') (c : Q) : R cpP r c = if c = r' then 1 else 0 := by
  rw [cp_ok, h]; simp only [eq_comm]
/-- **The premises aren't empty: ordinary digits meet them.** -/
theorem ordinary : Premises (Set.range R) (R cpP) where
  mul := by rintro _ ⟨f, rfl⟩ _ ⟨h, rfl⟩; exact ⟨f * h, (R_mul f h).symm⟩
  inv := by rintro _ ⟨f, rfl⟩; exact ⟨R f⁻¹, ⟨_, rfl⟩, by rw [R_mul, mul_inv_cancel, R_one]⟩
  good := by rintro _ ⟨f, rfl⟩; exact R_good f
  const := by
    rintro _ ⟨f, rfl⟩ c
    have h : ∀ d d' : Q, chi d (0,0) = chi d' (0,0) := by decide +kernel
    have : R f (0,0) c = R 1 (0,0) c := by
      simp only [R]; congr 1; exact sum_congr rfl fun d _ => by rw [h (f d) ((1 : Equiv.Perm Q) d)]
    rw [this, R_one, Matrix.one_apply]; simp only [eq_comm]
  hC := ⟨_, rfl⟩
  x1 := row _ _ rfl
  x2 := row _ _ rfl
  xx := row _ _ rfl
  p2 := row _ _ rfl
  p1 := row _ _ rfl
  pp := row _ _ rfl
  flips g := ⟨flP g, fl_ok g⟩
  y1 := by rw [row _ (3,2) rfl, if_pos rfl, abs_one]
  y2 := by rw [row _ (1,3) rfl, if_pos rfl, abs_one]
end Classify
#print axioms Classify.ordinary
