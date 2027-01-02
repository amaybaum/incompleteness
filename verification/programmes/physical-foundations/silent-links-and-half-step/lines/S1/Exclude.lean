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
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Tactic.Module

/-! Part 1 (namespace `Span`: `spans`, `par_moves`) is copied unchanged from the record of #2126. Part 2 (`Excl`) is new. -/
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

end Span

/-! # Exclusion: B compares a linked half (state `k`, any hidden marks) with a probe cell (state `g`, any hidden marks) -/
namespace Excl
open Span
variable {G K : Type*} [Fintype G] [Fintype K]

/-- chances of the two notes, for each content of the probe and each state of the linked half; anything else that acts is averaged -/
structure Table (t : G → K → Bool → Bool → ℝ) : Prop where
  pos : ∀ g k m n, 0 ≤ t g k m n
  one : ∀ g k, ∑ m, ∑ n, t g k m n = 1
def N1 (t : G → K → Bool → Bool → ℝ) (g : G) (k : K) : ℝ := ∑ m, ∑ n, t g k m n * sg m
def N2 (t : G → K → Bool → Bool → ℝ) (g : G) (k : K) : ℝ := ∑ m, ∑ n, t g k m n * sg n
def N12 (t : G → K → Bool → Bool → ℝ) (g : G) (k : K) : ℝ := ∑ m, ∑ n, t g k m n * (sg m * sg n)

/-- the linked pair: `r s a k` = chance, after A's question `s`, of her answer `a` and of the state `k` of B's half -/
structure Link (r : Bool → Bool → K → ℝ) : Prop where
  pos : ∀ s a k, 0 ≤ r s a k
  one : ∀ s, ∑ a, ∑ k, r s a k = 1
/-- Bell's value; `x k`, `p k`: what separate questions would show on the half -/
def Bell (r : Bool → Bool → K → ℝ) (x p : K → Bool) : ℝ := ∑ s, ∑ a, ∑ k, r s a k * (sg a * (sg (x k) + sg s * sg (p k)))

/-- A comparison is right for the (signed) start `nu` of the probe: its note has with A's answers the same joint chances as the
product of two separate answers. `N`: mean note, `u`: digit of the probe, `x`: digit of the half -/
def Right (r : Bool → Bool → K → ℝ) (N : G → K → ℝ) (u : G → Bool) (x : K → Bool) (nu : G → ℝ) : Prop :=
  ∀ s a, ∑ g, nu g * ∑ k, r s a k * N g k = (∑ g, nu g * sg (u g)) * ∑ k, r s a k * sg (x k)
/-- mean product of B's two notes after A's question `s` -/
def both (r : Bool → Bool → K → ℝ) (t : G → K → Bool → Bool → ℝ) (nu : G → ℝ) (s : Bool) : ℝ :=
  ∑ g, nu g * ∑ a, ∑ k, r s a k * N12 t g k

theorem right_span (r : Bool → Bool → K → ℝ) (N : G → K → ℝ) (u : G → Bool) (x : K → Bool) (P : Set (G → ℝ))
    (h : ∀ nu ∈ P, Right r N u x nu) : ∀ nu ∈ Submodule.span ℝ P, Right r N u x nu := by
  intro nu hn
  induction hn using Submodule.span_induction with
  | mem v hv => exact h v hv
  | zero => intro s a; simp
  | add v w _ _ hv hw => intro s a; have := hv s a; have := hw s a; simp only [Pi.add_apply, add_mul, sum_add_distrib]; linarith
  | smul c v _ hv => intro s a; have := hv s a; simp only [Pi.smul_apply, smul_eq_mul, mul_assoc, ← mul_sum]; rw [this]

theorem both_add (r : Bool → Bool → K → ℝ) (t : G → K → Bool → Bool → ℝ) (v w : G → ℝ) (s) : both r t (v + w) s = both r t v s + both r t w s := by
  simp [both, add_mul, sum_add_distrib]
theorem both_smul (r : Bool → Bool → K → ℝ) (t : G → K → Bool → Bool → ℝ) (c : ℝ) (v : G → ℝ) (s) : both r t (c • v) s = c * both r t v s := by
  simp [both, mul_assoc, ← mul_sum]
theorem silent_span (r : Bool → Bool → K → ℝ) (t : G → K → Bool → Bool → ℝ) (P : Set (G → ℝ))
    (h : ∀ nu ∈ P, both r t nu false = both r t nu true) : ∀ nu ∈ Submodule.span ℝ P, both r t nu false = both r t nu true := by
  intro nu hn
  induction hn using Submodule.span_induction with
  | mem v hv => exact h v hv
  | zero => simp [both]
  | add v w _ _ hv hw => rw [both_add, both_add, hv, hw]
  | smul c v _ hv => rw [both_smul, both_smul, hv]

/-- one state of probe and half, one question of A -/
theorem cell (t : G → K → Bool → Bool → ℝ) (T : Table t) (u v : Bool) (s a : Bool) (g : G) (k : K) :
    sg a * (sg u * N1 t g k + sg s * (sg v * N2 t g k)) ≤ 1 + sg s * (sg u * sg v * N12 t g k) := by
  have o := T.one g k
  have p := T.pos g k
  have p1 := p true true; have p2 := p true false; have p3 := p false true; have p4 := p false false
  simp only [N1, N2, N12, Fintype.sum_bool, sg] at *
  cases u <;> cases v <;> cases s <;> cases a <;> simp only [if_true, if_false, Bool.false_eq_true] <;> linarith

/-- **Weighted start.** Let `w` be chances on the probe's contents such that the first comparison is right for the signed start `w·u`, the
second for `w·v`. Then the notes with the signed start `w·u·v` move by at least `S - 2` when A changes her question -/
theorem weighted (r : Bool → Bool → K → ℝ) (L : Link r) (x p : K → Bool) (t : G → K → Bool → Bool → ℝ) (T : Table t) (u v : G → Bool)
    (w : G → ℝ) (w0 : ∀ g, 0 ≤ w g) (w1 : ∑ g, w g = 1)
    (h1 : Right r (N1 t) u x fun g => w g * sg (u g)) (h2 : Right r (N2 t) v p fun g => w g * sg (v g)) :
    Bell r x p - 2 ≤ both r t (fun g => w g * (sg (u g) * sg (v g))) false - both r t (fun g => w g * (sg (u g) * sg (v g))) true := by
  have sq : ∀ b, sg b * sg b = 1 := by intro b; cases b <;> norm_num [sg]
  have e1 : ∀ s a, ∑ g, w g * sg (u g) * ∑ k, r s a k * N1 t g k = ∑ k, r s a k * sg (x k) := by
    intro s a; rw [h1 s a]; simp [mul_assoc, sq, w1]
  have e2 : ∀ s a, ∑ g, w g * sg (v g) * ∑ k, r s a k * N2 t g k = ∑ k, r s a k * sg (p k) := by
    intro s a; rw [h2 s a]; simp [mul_assoc, sq, w1]
  have key : ∀ s, ∑ a, ∑ k, r s a k * (sg a * (sg (x k) + sg s * sg (p k))) ≤ 1 + sg s * both r t (fun g => w g * (sg (u g) * sg (v g))) s := by
    intro s
    have le : ∑ g, w g * ∑ a, ∑ k, r s a k * (sg a * (sg (u g) * N1 t g k + sg s * (sg (v g) * N2 t g k)))
        ≤ ∑ g, w g * ∑ a, ∑ k, r s a k * (1 + sg s * (sg (u g) * sg (v g) * N12 t g k)) :=
      sum_le_sum fun g _ => mul_le_mul_of_nonneg_left (sum_le_sum fun a _ => sum_le_sum fun k _ =>
        mul_le_mul_of_nonneg_left (cell t T (u g) (v g) s a g k) (L.pos s a k)) (w0 g)
    have l : ∑ g, w g * ∑ a, ∑ k, r s a k * (sg a * (sg (u g) * N1 t g k + sg s * (sg (v g) * N2 t g k)))
        = ∑ a, ∑ k, r s a k * (sg a * (sg (x k) + sg s * sg (p k))) := by
      have c : ∀ a, ∑ k, r s a k * (sg a * (sg (x k) + sg s * sg (p k))) =
          sg a * (∑ g, w g * sg (u g) * ∑ k, r s a k * N1 t g k) + sg a * sg s * (∑ g, w g * sg (v g) * ∑ k, r s a k * N2 t g k) := by
        intro a; rw [e1, e2, mul_sum, mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun k _ => by ring
      have i : ∀ g a, ∑ k, r s a k * (sg a * (sg (u g) * N1 t g k + sg s * (sg (v g) * N2 t g k))) =
          sg a * sg (u g) * (∑ k, r s a k * N1 t g k) + sg a * sg s * sg (v g) * ∑ k, r s a k * N2 t g k := by
        intro g a; rw [mul_sum, mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun k _ => by ring
      simp only [c, i, mul_sum (s := univ (α := Bool))]
      rw [sum_comm]; refine sum_congr rfl fun a _ => ?_
      rw [mul_sum univ _ (sg a), mul_sum univ _ (sg a * sg s), ← sum_add_distrib]
      exact sum_congr rfl fun g _ => by ring
    have rr : ∑ g, w g * ∑ a, ∑ k, r s a k * (1 + sg s * (sg (u g) * sg (v g) * N12 t g k))
        = 1 + sg s * both r t (fun g => w g * (sg (u g) * sg (v g))) s := by
      have c : ∀ g, ∑ a, ∑ k, r s a k * (1 + sg s * (sg (u g) * sg (v g) * N12 t g k)) =
          1 + sg s * (sg (u g) * sg (v g)) * ∑ a, ∑ k, r s a k * N12 t g k := by
        intro g
        have o := L.one s
        calc _ = ∑ a, (∑ k, r s a k + sg s * (sg (u g) * sg (v g)) * ∑ k, r s a k * N12 t g k) := by
              refine sum_congr rfl fun a _ => ?_
              rw [mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun k _ => by ring
          _ = _ := by rw [sum_add_distrib, o, mul_sum]
      calc _ = ∑ g, (w g + sg s * (w g * (sg (u g) * sg (v g)) * ∑ a, ∑ k, r s a k * N12 t g k)) :=
            sum_congr rfl fun g _ => by rw [c]; ring
        _ = _ := by rw [sum_add_distrib, w1, both, mul_sum]
    rw [l, rr] at le; exact le
  have a := key false; have b := key true
  have : Bell r x p = (∑ a, ∑ k, r true a k * (sg a * (sg (x k) + sg true * sg (p k)))) + ∑ a, ∑ k, r false a k * (sg a * (sg (x k) + sg false * sg (p k))) := by
    simp only [Bell, Fintype.sum_bool]
  rw [this]; simp only [sg, if_true, if_false, Bool.false_eq_true] at *; linarith

/-- **Exclusion theorem.** `P`: everything B can bring about on the probe kind. Both comparisons are right and silent for all of it.
If some chances `w` exist for which `w·u`, `w·v`, `w·u·v` lie in the linear span of `P`, then `S ≤ 2` -/
theorem excluded (r : Bool → Bool → K → ℝ) (L : Link r) (x p : K → Bool) (t : G → K → Bool → Bool → ℝ) (T : Table t) (u v : G → Bool)
    (P : Set (G → ℝ)) (r1 : ∀ nu ∈ P, Right r (N1 t) u x nu) (r2 : ∀ nu ∈ P, Right r (N2 t) v p nu)
    (sil : ∀ nu ∈ P, both r t nu false = both r t nu true)
    (w : G → ℝ) (w0 : ∀ g, 0 ≤ w g) (w1 : ∑ g, w g = 1)
    (hu : (fun g => w g * sg (u g)) ∈ Submodule.span ℝ P) (hv : (fun g => w g * sg (v g)) ∈ Submodule.span ℝ P)
    (huv : (fun g => w g * (sg (u g) * sg (v g))) ∈ Submodule.span ℝ P) : Bell r x p ≤ 2 := by
  have a := weighted r L x p t T u v w w0 w1 (right_span r _ u x P r1 _ hu) (right_span r _ v p P r2 _ hv)
  rw [silent_span r t P sil _ huv] at a; linarith

/-- one completely known content in the linear span of what B can bring about is enough; it needn't itself be attainable -/
theorem one_known [DecidableEq G] (r : Bool → Bool → K → ℝ) (L : Link r) (x p : K → Bool) (t : G → K → Bool → Bool → ℝ) (T : Table t) (u v : G → Bool)
    (P : Set (G → ℝ)) (r1 : ∀ nu ∈ P, Right r (N1 t) u x nu) (r2 : ∀ nu ∈ P, Right r (N2 t) v p nu)
    (sil : ∀ nu ∈ P, both r t nu false = both r t nu true) (g0 : G) (h : Pi.single g0 1 ∈ Submodule.span ℝ P) : Bell r x p ≤ 2 := by
  have e : ∀ f : G → ℝ, (fun g => (Pi.single g0 1 : G → ℝ) g * f g) = f g0 • (Pi.single g0 1 : G → ℝ) := by
    intro f; funext g; by_cases q : g = g0
    · subst q; simp
    · simp [Pi.single_eq_of_ne q]
  refine excluded r L x p t T u v P r1 r2 sil (Pi.single g0 1) (fun g => ?_) (by simp) ?_ ?_ ?_
  · by_cases q : g = g0
    · subst q; simp
    · simp [Pi.single_eq_of_ne q]
  · rw [e fun g => sg (u g)]; exact Submodule.smul_mem _ _ h
  · rw [e fun g => sg (v g)]; exact Submodule.smul_mem _ _ h
  · rw [e fun g => sg (u g) * sg (v g)]; exact Submodule.smul_mem _ _ h

/-! ## Two pairs: the first pair is the preparation B lacks -/
/-- mean product of B's notes after A's questions `s`, `s'`; half 1 enters only by its digits, half 2 by any state -/
def notes (q : Pair) (r : Bool → Bool → K → ℝ) (t : Bool × Bool → K → Bool → Bool → ℝ) (s s' : Bool) : ℝ :=
  both r t (fun g => ∑ a, q s a g.1 g.2) s'

/-- **A mark on one half only can't help.** Pair 1: silent single questions, `S₁ > 2`; whatever half 1 carries beyond its two digits is
unlinked to A. Half 2 may carry any marks. Comparisons right for all questions and answers of A. Then the notes move by the product of the excesses -/
theorem two_pairs (q : Pair) (hq : Good q) (above : 2 < Span.S q) (r : Bool → Bool → K → ℝ) (L : Link r) (x p : K → Bool)
    (t : Bool × Bool → K → Bool → Bool → ℝ) (T : Table t)
    (r1 : ∀ s a, Right r (N1 t) Prod.fst x fun g => q s a g.1 g.2) (r2 : ∀ s a, Right r (N2 t) Prod.snd p fun g => q s a g.1 g.2)
    (big : 2 ≤ Bell r x p) :
    (Span.S q - 2) * (Bell r x p - 2) ≤ notes q r t false false - notes q r t false true - notes q r t true false + notes q r t true true := by
  classical
  have d := spans q hq above
  -- every definite content is reached
  have zero : ∀ f : Bool × Bool → ℝ, (∀ s a, ∑ g : Bool × Bool, q s a g.1 g.2 * f g = 0) → f = 0 := by
    intro f hf
    have mv : (M q).mulVec (fun j => f (co j)) = 0 := by
      funext i; have := hf (ro i).1 (ro i).2
      rw [Fintype.sum_prod_type] at this; simp only [Fintype.sum_bool] at this
      simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four, M, co, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Pi.zero_apply]
      linarith
    have z := Matrix.eq_zero_of_mulVec_eq_zero d mv
    funext g; have on : ∀ g : Bool × Bool, ∃ i, co i = g := by decide
    obtain ⟨i, rfl⟩ := on g; exact congrFun z i
  have all : ∀ (N : Bool × Bool → K → ℝ) (c : Bool × Bool → Bool) (y : K → Bool), (∀ s a, Right r N c y fun g => q s a g.1 g.2) →
      ∀ nu, Right r N c y nu := by
    intro N c y h nu s' a'
    have z := zero (fun g => ∑ k, r s' a' k * N g k - sg (c g) * ∑ k, r s' a' k * sg (y k)) (by
      intro s a; have := h s a s' a'
      simp only [mul_sub, sum_sub_distrib]; rw [this, sum_mul]; simp only [mul_assoc]; ring)
    rw [sum_mul]; refine sum_congr rfl fun g _ => ?_
    have := congrFun z g; simp only [Pi.zero_apply] at this
    rw [mul_assoc, ← sub_eq_zero.1 this]
  have W := weighted r L x p t T Prod.fst Prod.snd (fun _ => 1 / 4) (fun _ => by norm_num) (by simp) (all _ _ _ r1 _) (all _ _ _ r2 _)
  -- the two mixtures of pair 1 differ by a multiple of the parity
  have dif : ∀ g : Bool × Bool, ∑ a, q false a g.1 g.2 - ∑ a, q true a g.1 g.2 = (par q false - par q true) * (1 / 4 * (sg g.1 * sg g.2)) := by
    have x0 := hq.silx false; have x1 := hq.silx true; have p0 := hq.silp false; have p1 := hq.silp true
    simp only [Fintype.sum_bool] at x0 x1 p0 p1
    rintro ⟨a, b⟩; simp only [par, Fintype.sum_bool]
    cases a <;> cases b <;> simp only [sg, if_true, if_false, Bool.false_eq_true] <;> linarith
  have lin : ∀ s', notes q r t false s' - notes q r t true s' = (par q false - par q true) * both r t (fun g => 1 / 4 * (sg g.1 * sg g.2)) s' := by
    intro s'; unfold notes both
    rw [← sum_sub_distrib, mul_sum]; refine sum_congr rfl fun g _ => ?_
    rw [← sub_mul, dif g]; ring
  have a := lin false; have b := lin true
  have m := par_moves q hq
  have := mul_le_mul m W (by linarith) (by linarith)
  have e : notes q r t false false - notes q r t false true - notes q r t true false + notes q r t true true
     = (par q false - par q true) * (both r t (fun g => 1 / 4 * (sg g.1 * sg g.2)) false - both r t (fun g => 1 / 4 * (sg g.1 * sg g.2)) true) := by
    linear_combination a - b
  rw [e]; exact this

/-- **Exclusion for two pairs, with the size of the signal** -/
theorem two_pairs_signal (q : Pair) (hq : Good q) (r : Bool → Bool → K → ℝ) (L : Link r) (x p : K → Bool)
    (t : Bool × Bool → K → Bool → Bool → ℝ) (T : Table t)
    (r1 : ∀ s a, Right r (N1 t) Prod.fst x fun g => q s a g.1 g.2) (r2 : ∀ s a, Right r (N2 t) Prod.snd p fun g => q s a g.1 g.2)
    (η : ℝ) (sil : ∀ s s' s₁ s₁', |notes q r t s s' - notes q r t s₁ s₁'| ≤ η) (a1 : 2 < Span.S q) (a2 : 2 < Bell r x p) :
    (Span.S q - 2) * (Bell r x p - 2) ≤ 2 * η := by
  have h := two_pairs q hq a1 r L x p t T r1 r2 a2.le
  have a := (abs_le.1 (sil false false false true)).2; have b := (abs_le.1 (sil true true true false)).2
  linarith

/-! ## The condition is exact: without such a `w` a table exists -/
section Converse
/-- half 2 remembers A's question and answer; its digits fit A with mean `e` -/
noncomputable def rr (e : ℝ) (s a : Bool) (k : Bool × Bool × Bool × Bool) : ℝ :=
  if k.1 = s ∧ k.2.1 = a then (1 + e * (sg a * sg k.2.2.1)) * (1 + e * (sg a * sg s * sg k.2.2.2)) / 8 else 0
/-- the notes: means `sg a (u e + F)`, `sg a sg s (v e + H)`, mean product `sg s · Z` -/
noncomputable def tt (u v : G → Bool) (e : ℝ) (F H Z : G → ℝ) (g : G) (k : Bool × Bool × Bool × Bool) (m n : Bool) : ℝ :=
  (1 + sg m * (sg k.2.1 * (sg (u g) * e + F g)) + sg n * (sg k.2.1 * sg k.1 * (sg (v g) * e + H g)) + sg m * sg n * (sg k.1 * Z g)) / 4

/-- `F`, `H`, `Z` are balances: every start B can bring about gives them mean 0. If `u v Z - u F - v H ≥ m > 0` for every content, a linked
pair with `S = 2 + 2m` and right, silent comparisons exists -/
theorem converse (u v : G → Bool) (P : Set (G → ℝ)) (F H Z : G → ℝ) (m : ℝ) (m0 : 0 ≤ m) (m1 : m ≤ 1 / 4)
    (bF : ∀ g, |F g| ≤ 1 / 4) (bH : ∀ g, |H g| ≤ 1 / 4) (bZ : ∀ g, |Z g| ≤ 1 / 4)
    (hF : ∀ nu ∈ P, ∑ g, nu g * F g = 0) (hH : ∀ nu ∈ P, ∑ g, nu g * H g = 0) (hZ : ∀ nu ∈ P, ∑ g, nu g * Z g = 0)
    (low : ∀ g, m ≤ sg (u g) * sg (v g) * Z g - sg (u g) * F g - sg (v g) * H g) :
    let e := (1 + m) / 2
    let r := rr e; let t := tt u v e F H Z
    Link r ∧ Table t ∧ Bell r (fun k => k.2.2.1) (fun k => k.2.2.2) = 2 + 2 * m ∧
    ∀ nu ∈ P, Right r (N1 t) u (fun k => k.2.2.1) nu ∧ Right r (N2 t) v (fun k => k.2.2.2) nu ∧ ∀ s, both r t nu s = 0 := by
  intro e r t
  have he : e = (1 + m) / 2 := rfl
  have n1 : ∀ g k, N1 t g k = sg k.2.1 * (sg (u g) * e + F g) := by
    intro g k; simp only [N1, t, tt, Fintype.sum_bool, sg, if_true, if_false, Bool.false_eq_true]; ring
  have n2 : ∀ g k, N2 t g k = sg k.2.1 * sg k.1 * (sg (v g) * e + H g) := by
    intro g k; simp only [N2, t, tt, Fintype.sum_bool, sg, if_true, if_false, Bool.false_eq_true]; ring
  have n12 : ∀ g k, N12 t g k = sg k.1 * Z g := by
    intro g k; simp only [N12, t, tt, Fintype.sum_bool, sg, if_true, if_false, Bool.false_eq_true]; ring
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · rintro s a ⟨k1, k2, k3, k4⟩; simp only [r, rr]; split_ifs with q
    · refine div_nonneg (mul_nonneg ?_ ?_) (by norm_num) <;> cases a <;> cases s <;> cases k3 <;> cases k4 <;> simp only [sg, if_true, if_false, Bool.false_eq_true] <;> linarith
    · exact le_rfl
  · intro s; cases s <;> simp [r, rr, Fintype.sum_prod_type, sg] <;> ring
  · intro g k m' n'
    have a := abs_le.1 (bF g); have b := abs_le.1 (bH g); have c := abs_le.1 (bZ g); have l := low g
    simp only [t, tt]; refine div_nonneg ?_ (by norm_num)
    generalize F g = f at *; generalize H g = h at *; generalize Z g = z at *
    obtain ⟨k1, k2, _⟩ := k; dsimp only
    generalize u g = uu at *; generalize v g = vv at *
    cases k1 <;> cases k2 <;> cases m' <;> cases n' <;> cases uu <;> cases vv <;> simp only [sg, if_true, if_false, Bool.false_eq_true] at * <;> linarith
  · intro g k; simp only [t, tt, Fintype.sum_bool, sg, if_true, if_false, Bool.false_eq_true]; ring
  · simp [Bell, r, rr, Fintype.sum_prod_type, sg]; rw [he]; ring
  · intro nu hn
    have f := hF nu hn; have h := hH nu hn; have z := hZ nu hn
    have m1' : ∀ s a, ∑ k, r s a k * sg k.2.2.1 = sg a * e / 2 := by
      intro s a; cases s <;> cases a <;> simp [r, rr, Fintype.sum_prod_type, sg] <;> ring
    have m2' : ∀ s a, ∑ k, r s a k * sg k.2.2.2 = sg a * sg s * e / 2 := by
      intro s a; cases s <;> cases a <;> simp [r, rr, Fintype.sum_prod_type, sg] <;> ring
    have c : ∀ (s a : Bool) (φ : Bool → Bool → ℝ), ∑ k, r s a k * φ k.1 k.2.1 = φ s a / 2 := by
      intro s a φ; cases s <;> cases a <;> simp [r, rr, Fintype.sum_prod_type, sg] <;> ring
    refine ⟨fun s a => ?_, fun s a => ?_, fun s => ?_⟩
    · simp only [n1, m1']
      have : ∀ g, ∑ k, r s a k * (sg k.2.1 * (sg (u g) * e + F g)) = sg a * (sg (u g) * e + F g) / 2 := fun g => c s a fun _ b => sg b * (sg (u g) * e + F g)
      simp only [this]
      have q : ∑ g, nu g * (sg a * (sg (u g) * e + F g) / 2) = (∑ g, nu g * sg (u g)) * (sg a * e / 2) + sg a / 2 * ∑ g, nu g * F g := by
        rw [sum_mul, mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun g _ => by ring
      rw [q, f]; ring
    · simp only [n2, m2']
      have : ∀ g, ∑ k, r s a k * (sg k.2.1 * sg k.1 * (sg (v g) * e + H g)) = sg a * sg s * (sg (v g) * e + H g) / 2 := fun g => c s a fun d b => sg b * sg d * (sg (v g) * e + H g)
      simp only [this]
      have q : ∑ g, nu g * (sg a * sg s * (sg (v g) * e + H g) / 2) = (∑ g, nu g * sg (v g)) * (sg a * sg s * e / 2) + sg a * sg s / 2 * ∑ g, nu g * H g := by
        rw [sum_mul, mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun g _ => by ring
      rw [q, h]; ring
    · simp only [both, n12]
      have : ∀ g, ∑ a, ∑ k, r s a k * (sg k.1 * Z g) = sg s * Z g := fun g => by
        simp only [c s _ fun d _ => sg d * Z g, Fintype.sum_bool]; ring
      simp only [this]
      have q : ∑ g, nu g * (sg s * Z g) = sg s * ∑ g, nu g * Z g := by rw [mul_sum]; exact sum_congr rfl fun g _ => by ring
      rw [q, z]; ring
end Converse

/-! ## Two alike pairs and a test "are the two halves in the same hidden condition?" -/
/-- `c g`: chance of condition `g` after question 0, `d g` after question 1; the test says "same" exactly if the conditions agree.
The chance of "same" for equal and for unequal questions differs by the sum of squares -/
theorem sameness (c d : G → ℝ) (y : G → Bool) (Δ : ℝ) (h : Δ ≤ ∑ g, (c g - d g) * sg (y g)) (h0 : 0 ≤ Δ) :
    Δ ^ 2 ≤ Fintype.card G * (∑ g, c g * c g - 2 * ∑ g, c g * d g + ∑ g, d g * d g) := by
  have a := sum_mul_sq_le_sq_mul_sq univ (fun g => c g - d g) (fun g => sg (y g))
  have b : ∑ g, sg (y g) ^ 2 = Fintype.card G := by
    have : ∀ g, sg (y g) ^ 2 = 1 := fun g => by cases y g <;> norm_num [sg]
    simp [this]
  have e : ∑ g, (c g - d g) ^ 2 = ∑ g, c g * c g - 2 * ∑ g, c g * d g + ∑ g, d g * d g := by
    rw [mul_sum, ← sum_sub_distrib, ← sum_add_distrib]; exact sum_congr rfl fun g _ => by ring
  rw [b, e] at a
  have := pow_le_pow_left₀ h0 h 2
  linarith
end Excl
#print axioms Excl.weighted
#print axioms Excl.excluded
#print axioms Excl.one_known
#print axioms Excl.two_pairs
#print axioms Excl.two_pairs_signal
#print axioms Excl.converse
#print axioms Excl.sameness
