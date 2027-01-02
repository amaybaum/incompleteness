import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! # An even start hides links; an in-between question. Idea of part 1: N13/CRIT/REPORT.md, section 2 -/
namespace EvenStart
open Finset
def sgn (r : Bool) : ℝ := if r then -1 else 1

/-! ## 1. Definite world: hidden states `Z`, chances `μ`, A's acts `g a` (they may change anything, also far away), A's results
`r a z`, B's answers `q b` read after A's act -/
section
variable {Z : Type*} [Fintype Z] (μ : Z → ℝ) (g : Bool → Z → Z) (r q : Bool → Z → Bool)

def corr (a b : Bool) : ℝ := ∑ z, μ z * (sgn (r a z) * sgn (q b (g a z)))
def S : ℝ := corr μ g r q false false + corr μ g r q false true + corr μ g r q true false - corr μ g r q true true
/-- chance that B's two answers are equal after the act `a` -/
def eqc (a : Bool) : ℝ := ∑ z, μ z * if q false (g a z) = q true (g a z) then 1 else 0

theorem point (u v x y x' y' : Bool) : |sgn u * (sgn x + sgn y) + sgn v * (sgn x' - sgn y')| ≤
    2 + 2 * ((if x = y then 1 else 0) - if x' = y' then 1 else 0) := by
  cases u <;> cases v <;> cases x <;> cases y <;> cases x' <;> cases y' <;> norm_num [sgn, abs_le]

theorem value_needs_shift (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) :
    |S μ g r q| ≤ 2 + 2 * (eqc μ g q false - eqc μ g q true) := by
  have e : S μ g r q = ∑ z, μ z * (sgn (r false z) * (sgn (q false (g false z)) + sgn (q true (g false z)))
      + sgn (r true z) * (sgn (q false (g true z)) - sgn (q true (g true z)))) := by
    simp only [S, corr, ← sum_add_distrib, ← sum_sub_distrib]; exact sum_congr rfl fun z _ => by ring
  have f : 2 + 2 * (eqc μ g q false - eqc μ g q true) = ∑ z, μ z * (2 + 2 * ((if q false (g false z) = q true (g false z)
      then 1 else 0) - if q false (g true z) = q true (g true z) then 1 else 0)) := by
    have : (2 : ℝ) = ∑ z, μ z * 2 := by rw [← sum_mul, one, one_mul]
    rw [eqc, eqc, ← sum_sub_distrib, mul_sum]
    nth_rw 1 [this]
    rw [← sum_add_distrib]; exact sum_congr rfl fun z _ => by ring
  rw [e, f]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun z _ => ?_)
  rw [abs_mul, abs_of_nonneg (pos z)]
  exact mul_le_mul_of_nonneg_left (point _ _ _ _ _ _) (pos z)

/-- **A start that A's one-to-one acts leave as it is hides every link** -/
theorem kept_start (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (inj : ∀ a, Function.Injective (g a))
    (kept : ∀ a z, μ (g a z) = μ z) : |S μ g r q| ≤ 2 := by
  have e : ∀ a, eqc μ g q a = ∑ z, μ z * if q false z = q true z then 1 else 0 := fun a => by
    rw [← (Finite.injective_iff_bijective.1 (inj a)).sum_comp]
    exact sum_congr rfl fun z _ => by rw [kept]
  have h := value_needs_shift μ g r q pos one
  rw [e, e] at h; linarith

/-- **Completely even start, one-to-one acts: at most 2** -/
theorem even_start (inj : ∀ a, Function.Injective (g a)) [Nonempty Z] :
    |S (fun _ => 1 / (Fintype.card Z : ℝ)) g r q| ≤ 2 :=
  kept_start _ g r q (fun _ => by positivity) (by simp) inj fun _ _ => rfl
end

/-- Control: state = (digit, blank cell). A's act writes her setting into the far blank cell. -/
def act (a : Bool) (z : Bool × Bool) : Bool × Bool := (z.1, xor z.2 a)
def answer (b : Bool) (z : Bool × Bool) : Bool := xor z.1 (z.2 && b)
noncomputable def blank (z : Bool × Bool) : ℝ := if z.2 then 0 else 1 / 2
theorem control_blank : (∀ a, Function.Injective (act a)) ∧ (∀ z, 0 ≤ blank z) ∧ ∑ z, blank z = 1 ∧
    S blank act (fun _ z => z.1) answer = 4 ∧ S (fun _ => 1 / 4) act (fun _ z => z.1) answer = 2 := by
  refine ⟨by decide, fun z => ?_, ?_, ?_, ?_⟩
  · unfold blank; split_ifs <;> norm_num
  · simp [blank, Fintype.sum_prod_type]
  · simp [S, corr, blank, act, answer, sgn, Fintype.sum_prod_type]; norm_num
  · simp [S, corr, act, answer, sgn, Fintype.sum_prod_type]; norm_num

/-- control: even start but an act that isn't one-to-one ("write the setting") reaches 4 -/
theorem control_not_one_to_one : S (fun _ => 1 / 4) (fun a z => (z.1, a)) (fun _ (z : Bool × Bool) => z.1) answer = 4 := by
  simp [S, corr, answer, sgn, Fintype.sum_prod_type]; norm_num

/-! ## 2. One pair and the two diagonal questions; `false` = x, `true` = p -/
def value (T : Bool → Bool → ℝ) : ℝ := T false false + T false true + T true false - T true true
/-- mean for the in-between question (x + p)/√2 (`u = false`) or (x - p)/√2 (`u = true`) on B's side -/
noncomputable def tilt (T : Bool → Bool → ℝ) (P u : Bool) : ℝ := √2 / 2 * (T P false + sgn u * T P true)
/-- all chances with the in-between questions are ≥ 0; `aL`, `bR`: one-sided means -/
def Between (T : Bool → Bool → ℝ) (aL bR : Bool → ℝ) : Prop :=
  ∀ P u s t, 0 ≤ (1 + sgn s * aL P + sgn t * bR u + sgn s * sgn t * tilt T P u) / 4

theorem between_limit (T : Bool → Bool → ℝ) (aL bR : Bool → ℝ) (h : Between T aL bR) : |value T| ≤ 2 * √2 := by
  have r : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have e : value T = √2 * (tilt T false false + tilt T true true) := by
    simp only [tilt, value, sgn, if_true, Bool.false_eq_true, if_false]
    linear_combination (-(T false false + T false true + T true false - T true true) / 2) * r
  have b : |tilt T false false + tilt T true true| ≤ 2 := by
    have a1 := h false false false false; have a2 := h false false false true
    have a3 := h false false true false; have a4 := h false false true true
    have b1 := h true true false false; have b2 := h true true false true
    have b3 := h true true true false; have b4 := h true true true true
    simp only [sgn, if_true, Bool.false_eq_true, if_false] at a1 a2 a3 a4 b1 b2 b3 b4
    rw [abs_le]; constructor <;> linarith
  rw [e, abs_mul, abs_of_nonneg (Real.sqrt_nonneg 2), mul_comm]
  exact mul_le_mul_of_nonneg_right b (Real.sqrt_nonneg 2)

def tab (r : ℝ) (P Q : Bool) : ℝ := if P && Q then -r else r
theorem value_tab (r : ℝ) : value (tab r) = 4 * r := by simp [value, tab]; ring

/-- **Controls:** quantum passes and reaches the limit; 4 passes the plain questions and fails the in-between ones, whatever the
one-sided means. -/
theorem controls : Between (tab (√2 / 2)) 0 0 ∧ value (tab (√2 / 2)) = 2 * √2 ∧ value (tab 1) = 4 ∧
    (∀ P Q s t, 0 ≤ (1 + sgn s * sgn t * tab 1 P Q) / 4) ∧ ∀ aL bR, ¬ Between (tab 1) aL bR := by
  have r : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  refine ⟨fun P u s t => ?_, by rw [value_tab]; ring, by rw [value_tab]; ring, fun P Q s t => ?_, fun aL bR h => ?_⟩
  · have k : tilt (tab (√2 / 2)) P u = if P = u then 1 else 0 := by
      cases P <;> cases u <;> simp only [tilt, tab, sgn, Bool.and_true, Bool.and_false, if_true, Bool.false_eq_true,
        Bool.true_eq_false, if_false] <;> linarith
    rw [k]; cases P <;> cases u <;> cases s <;> cases t <;> norm_num [sgn]
  · cases P <;> cases Q <;> cases s <;> cases t <;> norm_num [sgn, tab]
  · have b := (abs_le.1 (between_limit _ _ _ h)).2
    rw [value_tab] at b
    nlinarith [Real.sqrt_nonneg 2]
end EvenStart

#print axioms EvenStart.value_needs_shift
#print axioms EvenStart.kept_start
#print axioms EvenStart.even_start
#print axioms EvenStart.control_blank
#print axioms EvenStart.control_not_one_to_one
#print axioms EvenStart.between_limit
#print axioms EvenStart.controls
