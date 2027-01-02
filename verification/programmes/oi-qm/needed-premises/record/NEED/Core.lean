import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Cores for "which premises are unavoidable?" -/
open Finset
namespace Core
def sg (b : Bool) : ℝ := if b then -1 else 1

/-- **P4 and P6: one lemma.** `w s a u v`: chance, after A's question `s`, of A's answer `a` and of B's two notes `u`, `v`.
If B's two notes together don't show `s`, their fit to A adds up to at most 2. No definite digits are assumed (core: Fine 1982). -/
theorem two_notes (w : Bool → Bool → Bool → Bool → ℝ) (pos : ∀ s a u v, 0 ≤ w s a u v)
    (one : ∑ a, ∑ u, ∑ v, w false a u v = 1)
    (silent : ∀ u v, ∑ a, w false a u v = ∑ a, w true a u v) :
    ∑ s, ∑ a, ∑ u, ∑ v, w s a u v * (sg a * (sg u + sg s * sg v)) ≤ 2 := by
  have h1 := silent false false; have h2 := silent false true
  have h3 := silent true false; have h4 := silent true true
  simp only [Fintype.sum_bool, sg, if_true, if_false, Bool.false_eq_true] at *
  linarith [pos false false false false, pos false false false true, pos false false true false, pos false false true true,
    pos false true false false, pos false true false true, pos false true true false, pos false true true true,
    pos true false false false, pos true false false true, pos true false true false, pos true false true true,
    pos true true false false, pos true true false true, pos true true true false, pos true true true true]

/-- **P3.** One half holds digits `x`, `p`; two plans on the other halves have mean scores `c`, `d` that don't depend on what
this half is asked. Then the four fits add up to at most 2 (Clauser, Horne, Shimony, Holt). Quantum mechanics: 1 + 5√2/6. -/
theorem untouched {L : Type*} [Fintype L] (q : L → ℝ) (x p : L → Bool) (c d : L → ℝ) (q0 : ∀ l, 0 ≤ q l) (q1 : ∑ l, q l = 1)
    (hc : ∀ l, |c l| ≤ 1) (hd : ∀ l, |d l| ≤ 1) :
    ∑ l, q l * (c l * (sg (x l) + sg (p l)) + d l * (sg (x l) - sg (p l))) ≤ 2 := by
  calc _ ≤ ∑ l, q l * 2 := by
        refine sum_le_sum fun l _ => mul_le_mul_of_nonneg_left ?_ (q0 l)
        have h1 := abs_le.1 (hc l); have h2 := abs_le.1 (hd l)
        cases x l <;> cases p l <;> simp [sg] <;> linarith
    _ = 2 := by rw [← Finset.sum_mul, q1, one_mul]

/-- **P3 with certainty:** four halves, separate questions only; the four products quantum mechanics shows after
X1, X2, XX34, PP13, XP12, PP34, PX13 (notes all +). No fixed digits have them (kind: Greenberger, Horne, Zeilinger; Mermin). -/
theorem four_halves : ¬ ∃ x1 x2 x4 p1 p2 p3 p4 : Bool, xor p1 (xor x2 p4) = false ∧ xor p1 (xor p2 x4) = false ∧
    xor x1 (xor p2 (xor p3 p4)) = false ∧ xor x1 (xor x2 (xor p3 x4)) = true := by decide

/-- **P7.** `N x1 p1 x2 p2 c d`: from these digits the notes `c` of XP and then `d` of PX can occur, whatever happened before.
`k1`, `k2`: what separate questions asked before demand. `q`: what XX and PP noted before demand. They contradict each other. -/
theorem more_than_digits (N : Bool → Bool → Bool → Bool → Bool → Bool → Prop)
    (k1 : ∀ x1 p1 x2 p2 c d, N x1 p1 x2 p2 c d → c = xor x1 p2)
    (k2 : ∀ x1 p1 x2 p2 c d, N x1 p1 x2 p2 c d → d = xor p1 x2)
    (q : ∃ x1 p1 x2 p2 c d, N x1 p1 x2 p2 c d ∧ xor c d = !(xor (xor x1 x2) (xor p1 p2))) : False := by
  obtain ⟨x1, p1, x2, p2, c, d, h, e⟩ := q
  rw [k1 _ _ _ _ _ _ h, k2 _ _ _ _ _ _ h] at e
  revert e; cases x1 <;> cases p1 <;> cases x2 <;> cases p2 <;> decide
end Core
#print axioms Core.two_notes
#print axioms Core.untouched
#print axioms Core.four_halves
#print axioms Core.more_than_digits
