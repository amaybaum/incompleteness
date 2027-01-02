import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity

/-! # Two independent pairs, not alike, A's answers not even: a change that depends only on the compared digits can't help
`w s a x p`: chance, after A's question `s`, that A's answer is `a` and B's half holds the digits `x`, `p`. -/
open Finset
namespace Span
abbrev Pair := Bool → Bool → Bool → Bool → ℝ
def sg (b : Bool) : ℝ := if b then -1 else 1

/-- chances; and a single question of B doesn't show `s` -/
structure Good (w : Pair) : Prop where
  pos : ∀ s a x p, 0 ≤ w s a x p
  one : ∀ s, ∑ a, ∑ x, ∑ p, w s a x p = 1
  silx : ∀ x, ∑ a, ∑ p, w false a x p = ∑ a, ∑ p, w true a x p
  silp : ∀ p, ∑ a, ∑ x, w false a x p = ∑ a, ∑ x, w true a x p

/-- Bell's value -/
def S (w : Pair) : ℝ := ∑ s, ∑ a, ∑ x, ∑ p, w s a x p * (sg a * (sg x + sg s * sg p))

def ro : Fin 4 → Bool × Bool := ![(false, false), (false, true), (true, false), (true, true)]
def co : Fin 4 → Bool × Bool := ![(false, false), (true, true), (false, true), (true, false)]
/-- the four rows: question and answer of A; the four columns: B's digits -/
def M (w : Pair) : Matrix (Fin 4) (Fin 4) ℝ := fun i j => w (ro i).1 (ro i).2 (co j).1 (co j).2

set_option maxRecDepth 20000 in
set_option maxHeartbeats 2000000 in
/-- all 636 terms of the determinant are nonnegative in these variables -/
theorem det_pos (t e e2 f f2 al al2 be be2 ga ga2 de de2 : ℝ) (ht : 0 < t) (_ : 0 ≤ e) (_ : 0 ≤ e2) (_ : 0 ≤ f) (_ : 0 ≤ f2)
    (_ : 0 ≤ al) (_ : 0 ≤ al2) (_ : 0 ≤ be) (_ : 0 ≤ be2) (_ : 0 ≤ ga) (_ : 0 ≤ ga2) (_ : 0 ≤ de) (_ : 0 ≤ de2) :
    0 < Matrix.det !![t + e2 + f + f2 + ga + ga2, e2, al, be; e, t + e + f + f2 + de + de2, al2, be2;
      ga, de, t + e + e2 + f2 + al + al2, f2; ga2, de2, f, t + e + e2 + f + be + be2] := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]
  ring_nf
  positivity

/-- **Above 2 A's questions and answers give every function of B's digits.** -/
theorem spans (w : Pair) (h : Good w) (above : 2 < S w) : (M w).det ≠ 0 := by
  have x0 := h.silx false; have x1 := h.silx true; have p0 := h.silp false; have p1 := h.silp true
  have n0 := h.one false; have n1 := h.one true
  unfold S at above
  simp only [Fintype.sum_bool, sg, if_true, if_false, Bool.false_eq_true] at x0 x1 p0 p1 n0 n1 above
  have q := h.pos
  have key := det_pos ((w false false false false + w false true false false - w true false false false - w true true false false)
      - w false true false false - w false false true true - w true true false true - w true false true false)
    (w false true false false) (w false false true true) (w true true false true) (w true false true false)
    (w false false false true) (w false true false true) (w false false true false) (w false true true false)
    (w true false false false) (w true true false false) (w true false true true) (w true true true true)
    (by linarith) (q ..) (q ..) (q ..) (q ..) (q ..) (q ..) (q ..) (q ..) (q ..) (q ..) (q ..) (q ..)
  intro z
  refine key.ne' ?_
  rw [← z]; congr 1
  ext i j
  fin_cases i <;> fin_cases j <;> simp [M, ro, co] <;> linarith

/-- second note together with A's questions and answers, compared with the true note. `g`: mean sign of the change (fresh chance averaged) -/
def Compatible (w v : Pair) (g : Bool → Bool → Bool → Bool → ℝ) : Prop := ∀ s a t b,
  ∑ x, ∑ p, ∑ y, ∑ q, w s a x p * v t b y q * (sg p * sg q * g x p y q) = ∑ x, ∑ p, ∑ y, ∑ q, w s a x p * v t b y q * (sg p * sg q)

/-- mean product of both notes, seen by B alone -/
def near (w v : Pair) (g : Bool → Bool → Bool → Bool → ℝ) (s t : Bool) : ℝ :=
  ∑ a, ∑ b, ∑ x, ∑ p, ∑ y, ∑ q, w s a x p * v t b y q * (sg x * sg y * (sg p * sg q) * g x p y q)

/-- **Then the second note is true too** -/
theorem both_true (w v : Pair) (hw : (M w).det ≠ 0) (hv : (M v).det ≠ 0) (g : Bool → Bool → Bool → Bool → ℝ)
    (c : Compatible w v g) (x p y q : Bool) : g x p y q = 1 := by
  let G : Matrix (Fin 4) (Fin 4) ℝ := fun i j => sg (co i).2 * sg (co j).2 * (g (co i).1 (co i).2 (co j).1 (co j).2 - 1)
  have hG : ∀ i j, G i j = sg (co i).2 * sg (co j).2 * (g (co i).1 (co i).2 (co j).1 (co j).2 - 1) := fun _ _ => rfl
  have z : M w * G * (M v).transpose = 0 := by
    ext i j
    have := c (ro i).1 (ro i).2 (ro j).1 (ro j).2
    simp only [Fintype.sum_bool] at this
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four, Matrix.zero_apply, hG, M, co, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val]
    linear_combination this
  have uw : IsUnit (M w).det := isUnit_iff_ne_zero.2 hw
  have uv : IsUnit (M v).transpose.det := by rw [Matrix.det_transpose]; exact isUnit_iff_ne_zero.2 hv
  have z1 : M w * G = 0 := by
    have := congrArg (· * (M v).transpose⁻¹) z
    simpa [Matrix.mul_assoc, Matrix.mul_nonsing_inv _ uv] using this
  have z2 : G = 0 := by
    have := congrArg ((M w)⁻¹ * ·) z1
    simpa [← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ uw] using this
  have at_ : ∀ i j, sg (co i).2 * sg (co j).2 * (g (co i).1 (co i).2 (co j).1 (co j).2 - 1) = 0 := fun i j => congrFun (congrFun z2 i) j
  have ne : ∀ b, sg b ≠ 0 := by intro b; cases b <;> norm_num [sg]
  have fin : ∀ i j, g (co i).1 (co i).2 (co j).1 (co j).2 = 1 := fun i j => by
    have := (mul_eq_zero.1 (at_ i j)).resolve_left (mul_ne_zero (ne _) (ne _)); linarith
  have on : ∀ x p : Bool, ∃ i, co i = (x, p) := by decide
  obtain ⟨i, hi⟩ := on x p; obtain ⟨j, hj⟩ := on y q
  have := fin i j; rwa [hi, hj] at this

/-- mean sign of B's parity `x + p` -/
def par (w : Pair) (s : Bool) : ℝ := ∑ a, ∑ x, ∑ p, w s a x p * (sg x * sg p)

/-- the parity moves by at least `S - 2` -/
theorem par_moves (w : Pair) (h : Good w) : S w - 2 ≤ par w false - par w true := by
  have x0 := h.silx false; have x1 := h.silx true; have p0 := h.silp false; have p1 := h.silp true
  have n0 := h.one false; have n1 := h.one true
  have q := h.pos
  unfold S par
  simp only [Fintype.sum_bool, sg, if_true, if_false, Bool.false_eq_true] at *
  linarith [q false true false false, q false false true true, q true true false true, q true false true false]

theorem near_true (w v : Pair) (g : Bool → Bool → Bool → Bool → ℝ) (o : ∀ x p y q, g x p y q = 1) (s t : Bool) :
    near w v g s t = par w s * par v t := by
  unfold near par
  simp only [o, Fintype.sum_bool]; ring

/-- **General theorem.** Two independent pairs, alike or not, A's answers even or not. If the change made by a comparison depends only on the
four compared digits (and on chance not linked to A), if the second note keeps its joint chances with A's answers, and if the
two notes together don't show A's questions, then at most one of the pairs is above 2 -/
theorem one_pair_at_most (w v : Pair) (hw : Good w) (hv : Good v) (g : Bool → Bool → Bool → Bool → ℝ)
    (c : Compatible w v g) (silent : ∀ s t s' t', near w v g s t = near w v g s' t') : S w ≤ 2 ∨ S v ≤ 2 := by
  by_contra no
  push Not at no
  have o := both_true w v (spans w hw no.1) (spans v hv no.2) g c
  have a := silent false false true false; have b := silent false true true true
  rw [near_true w v g o, near_true w v g o] at a b
  have := mul_pos (sub_pos.2 no.1 |>.trans_le (par_moves w hw)) (sub_pos.2 no.2 |>.trans_le (par_moves v hv))
  nlinarith

/-- with error: true notes show A's questions; the four mean products can't all lie within `η` of each other unless `(S-2)(S'-2) ≤ 2η` -/
theorem signal_size (w v : Pair) (hw : Good w) (hv : Good v) (above : 2 < S w) (above' : 2 < S v) (g : Bool → Bool → Bool → Bool → ℝ)
    (c : Compatible w v g) (η : ℝ) (silent : ∀ s t s' t', |near w v g s t - near w v g s' t'| ≤ η) : (S w - 2) * (S v - 2) ≤ 2 * η := by
  have o := both_true w v (spans w hw above) (spans v hv above') g c
  have a := (abs_le.1 (silent false false true false)).2; have b := (abs_le.1 (silent true true false true)).2
  rw [near_true w v g o, near_true w v g o] at a b
  have := mul_le_mul (par_moves w hw) (par_moves v hv) (by linarith) (by linarith [par_moves w hw])
  nlinarith

/-- control: the strongest pair; premises of `spans` can be met -/
noncomputable def strong : Pair := fun s a x p => if x = a ∧ p = xor a s then 1 / 2 else 0
/-- a pair at exactly 2 whose chances don't span: "above 2" is needed -/
noncomputable def plain : Pair := fun _ a x p => if x = a ∧ p = a then 1 / 2 else 0
theorem controls : Good strong ∧ S strong = 4 ∧ Good plain ∧ S plain = 2 ∧ (M plain).det = 0 := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ⟨?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · intro s a x p; unfold strong; split_ifs <;> norm_num
  · intro s; cases s <;> norm_num [strong]
  · intro x; cases x <;> norm_num [strong]
  · intro x; cases x <;> norm_num [strong]
  · norm_num [S, strong, sg]
  · intro s a x p; unfold plain; split_ifs <;> norm_num
  · intro s; norm_num [plain]
  · intro x; rfl
  · intro x; rfl
  · norm_num [S, plain, sg]
  · refine Matrix.det_zero_of_row_eq (i := 0) (j := 2) (by decide) ?_
    funext j; simp [M, ro, plain]
end Span
#print axioms Span.spans
#print axioms Span.both_true
#print axioms Span.one_pair_at_most
#print axioms Span.signal_size
#print axioms Span.controls
