import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! # Joint question on ONE side only. Idea: N13/OPP/REPORT-2.md, section 1.
`false` = x, `true` = p; `c P Q`: mean for question `P` at Alice, `Q` at Bob. -/
namespace OneSide
open Finset
def sgn (r : Bool) : ℝ := if r then -1 else 1
def S (c : Bool → Bool → ℝ) : ℝ := c false false + c false true + c true false - c true true

/-- results `(r, s, t)`: `r` = product of Alice's two single results, `s`, `t` = Bob's parities xx and pp, asked together -/
abbrev Res := Bool × Bool × Bool
def E (q : Res → ℝ) (f : ℝ → ℝ → ℝ → ℝ) : ℝ := ∑ w, q w * f (sgn w.1) (sgn w.2.1) (sgn w.2.2)

/-- `q P₁ P₂`: chances when Alice asks her half 1 `P₁` and her half 2 `P₂` -/
structure Premises (c c' : Bool → Bool → ℝ) (q : Bool → Bool → Res → ℝ) : Prop where
  pos : ∀ P₁ P₂ w, 0 ≤ q P₁ P₂ w
  one : ∀ P₁ P₂, ∑ w, q P₁ P₂ w = 1
  rs : ∀ P₁ P₂, E (q P₁ P₂) (fun r s _ => r * s) = c P₁ false * c' P₂ false
  rt : ∀ P₁ P₂, E (q P₁ P₂) (fun r _ t => r * t) = c P₁ true * c' P₂ true
  /-- no signals to Bob, needed only for the product of his two parities -/
  ns : ∀ P₁ P₂, E (q P₁ P₂) (fun _ s t => s * t) = E (q false false) fun _ s t => s * t

theorem choice (q : Res → ℝ) (pos : ∀ w, 0 ≤ q w) (one : ∑ w, q w = 1) (τ ρ : Bool) :
    sgn ρ * (E q (fun r s _ => r * s) + sgn τ * E q (fun r _ t => r * t)) ≤ 1 + sgn τ * E q (fun _ s t => s * t) := by
  have h : 0 ≤ E q fun r s t => 1 + sgn τ * (s * t) - sgn ρ * (r * (s + sgn τ * t)) := by
    refine sum_nonneg fun w _ => mul_nonneg (pos w) ?_
    obtain ⟨r, s, t⟩ := w
    cases r <;> cases s <;> cases t <;> cases τ <;> cases ρ <;> norm_num [sgn]
  rw [← one, ← sub_nonneg]
  refine h.trans_eq ?_
  simp only [E, mul_add, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
  exact sum_congr rfl fun w _ => by ring

/-- **Two pairs, joint question on one side** -/
theorem one_side (c c' : Bool → Bool → ℝ) (q : Bool → Bool → Res → ℝ) (h : Premises c c' q) :
    |(c false false + c true false) * (c' false false + c' true false)
      + (c false true - c true true) * (c' false true - c' true true)| ≤ 4 := by
  have key : ∀ ρ, sgn ρ * ((c false false + c true false) * (c' false false + c' true false)
      + (c false true - c true true) * (c' false true - c' true true)) ≤ 4 := by
    intro ρ
    have a := choice _ (h.pos false false) (h.one _ _) false ρ
    have b := choice _ (h.pos true true) (h.one _ _) false ρ
    have d := choice _ (h.pos false true) (h.one _ _) true ρ
    have e := choice _ (h.pos true false) (h.one _ _) true ρ
    rw [h.rs, h.rt] at a b d e
    rw [h.ns] at b d e
    clear h
    cases ρ <;> simp only [sgn, if_true, Bool.false_eq_true, if_false] at * <;> linarith
  have x := key false; have y := key true
  simp only [sgn, if_true, Bool.false_eq_true, if_false] at x y
  rw [abs_le]; constructor <;> linarith

/-- **Two equal pairs** -/
theorem equal_pairs (c : Bool → Bool → ℝ) (q : Bool → Bool → Res → ℝ) (h : Premises c c q) :
    (c false false + c true false) ^ 2 + (c false true - c true true) ^ 2 ≤ 4 ∧ |S c| ≤ 2 * √2 := by
  have p := (abs_le.1 (one_side c c q h)).2
  have k : (c false false + c true false) ^ 2 + (c false true - c true true) ^ 2 ≤ 4 := by linarith
  have r : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine ⟨k, abs_le_of_sq_le_sq ?_ (by positivity)⟩
  rw [mul_pow, r, S]
  linarith [sq_nonneg (c false false + c true false - (c false true - c true true))]

/-! ## Controls -/
def tab (r : ℝ) (P Q : Bool) : ℝ := if P && Q then -r else r
theorem S_tab (r : ℝ) : S (tab r) = 4 * r := by simp [S, tab]; ring

noncomputable def model (v : ℝ) (P₁ P₂ : Bool) (w : Res) : ℝ :=
  (1 + v * sgn w.1 * (sgn w.2.1 + sgn (xor P₁ P₂) * sgn w.2.2)) / 8

/-- the premises can be met for all pairs of this family with `|S S'| ≤ 8`; Bob's results always have chance 1/4, Alice's 1/2 -/
theorem control_reached (r r' : ℝ) (h : |r * r'| ≤ 1 / 2) : Premises (tab r) (tab r') (model (r * r')) ∧
    (∀ P₁ P₂ s t, ∑ x, model (r * r') P₁ P₂ (x, s, t) = 1 / 4) ∧ (∀ P₁ P₂ x, ∑ v, model (r * r') P₁ P₂ (x, v) = 1 / 2) := by
  obtain ⟨h1, h2⟩ := abs_le.1 h
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · rintro P₁ P₂ ⟨x, s, t⟩
    cases P₁ <;> cases P₂ <;> cases x <;> cases s <;> cases t <;>
      simp only [model, sgn, Bool.xor_false, Bool.xor_true, Bool.not_true, Bool.not_false, if_true, Bool.false_eq_true,
        if_false] <;> linarith
  all_goals intro P₁ P₂
  all_goals try intro s t
  all_goals try intro s
  all_goals cases P₁ <;> cases P₂
  all_goals simp only [E, model, tab, Fintype.sum_prod_type, Fintype.sum_bool, sgn, Bool.and_true, Bool.and_false,
    Bool.xor_false, Bool.xor_true, Bool.not_true, Bool.not_false, if_true, Bool.false_eq_true, if_false]
  all_goals ring

/-- **Control quantum:** meets all premises, with equality -/
theorem control_quantum : Premises (tab (√2 / 2)) (tab (√2 / 2)) (model (√2 / 2 * (√2 / 2))) ∧ S (tab (√2 / 2)) = 2 * √2 ∧
    (tab (√2 / 2) false false + tab (√2 / 2) true false) ^ 2 + (tab (√2 / 2) false true - tab (√2 / 2) true true) ^ 2 = 4 := by
  have q : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have e : √2 / 2 * (√2 / 2) = 1 / 2 := by linarith
  refine ⟨(control_reached _ _ (by rw [e, abs_of_pos (by norm_num)])).1, by rw [S_tab]; ring, ?_⟩
  simp only [tab, Bool.and_true, Bool.and_false, if_true, Bool.false_eq_true, if_false]
  linear_combination 2 * q

/-- **Control 4:** two pairs with value 4 have no chances that meet the premises -/
theorem four_fails (q : Bool → Bool → Res → ℝ) : S (tab 1) = 4 ∧ ¬ Premises (tab 1) (tab 1) q := by
  refine ⟨by rw [S_tab]; norm_num, fun h => ?_⟩
  have := (equal_pairs _ q h).1
  norm_num [tab] at this

noncomputable def told (P₁ P₂ : Bool) (w : Res) : ℝ := if w.2.1 = w.1 ∧ w.2.2 = xor w.1 (xor P₁ P₂) then 1 / 2 else 0
/-- **Control: "no signals" is needed.** With a signal all other premises allow 4 with 4. -/
theorem control_signal : (∀ P₁ P₂ w, 0 ≤ told P₁ P₂ w) ∧ (∀ P₁ P₂, ∑ w, told P₁ P₂ w = 1) ∧
    (∀ P₁ P₂, E (told P₁ P₂) (fun r s _ => r * s) = tab 1 P₁ false * tab 1 P₂ false ∧
      E (told P₁ P₂) (fun r _ t => r * t) = tab 1 P₁ true * tab 1 P₂ true) ∧
    E (told false false) (fun _ s t => s * t) = 1 ∧ E (told false true) (fun _ s t => s * t) = -1 := by
  refine ⟨fun P₁ P₂ w => ?_, fun P₁ P₂ => ?_, fun P₁ P₂ => ?_, ?_, ?_⟩
  · unfold told; split_ifs <;> norm_num
  · cases P₁ <;> cases P₂ <;> simp [told, Fintype.sum_prod_type] <;> norm_num
  · cases P₁ <;> cases P₂ <;> simp [told, E, tab, sgn, Fintype.sum_prod_type] <;> norm_num
  · simp [told, E, sgn, Fintype.sum_prod_type]; norm_num
  · simp [told, E, sgn, Fintype.sum_prod_type]; norm_num
end OneSide

#print axioms OneSide.choice
#print axioms OneSide.one_side
#print axioms OneSide.equal_pairs
#print axioms OneSide.control_reached
#print axioms OneSide.control_quantum
#print axioms OneSide.four_fails
#print axioms OneSide.control_signal
