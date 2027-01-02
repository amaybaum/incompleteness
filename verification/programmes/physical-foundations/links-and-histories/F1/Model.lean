import Chain
import Mathlib.Data.Fintype.BigOperators
/-! WHERE THE FOUR SETTINGS SHOW NOTHING: for every coherence 0 ≤ v ≤ 8/9 contents that belong to body and device apart
reproduce the complete tables of these four settings (averages of single answers and of products).  With `chain`: possible exactly up to 8/9.  Written by F1. -/
namespace Bridge
open Finset Matrix Kronecker
noncomputable def sg (b : Bool) : ℝ := if b then 1 else -1
/-- v = 0: pointer z right with 60°; a, a' agree with z in 3/4, h is yes in 5/8, all separately -/
noncomputable def w0 (b d : Bool × Bool) : ℝ := (if d.1 then 3/4 else 1/4) * (if b.1 = d.1 then 3/4 else 1/4) * (if b.2 = d.1 then 3/4 else 1/4) * (if d.2 then 5/8 else 3/8)
/-- v = 8/9: eight contents, each of which alone gives 2 -/
noncomputable def w1 : Bool × Bool → Bool × Bool → ℝ
  | (true, true), (true, true) => 17/64
  | (true, true), (true, false) => 7/64
  | (false, false), (false, true) => 7/64
  | (false, false), (false, false) => 1/64
  | (true, false), (true, true) => 12/64
  | (true, false), (false, true) => 4/64
  | (false, true), (true, false) => 12/64
  | (false, true), (false, false) => 4/64
  | _, _ => 0
noncomputable def wv (v : ℝ) (b d : Bool × Bool) : ℝ := (1 - 9*v/8) * w0 b d + 9*v/8 * w1 b d
theorem own_model (v : ℝ) (h0 : 0 ≤ v) (h1 : v ≤ 8/9) :
    Own (wv v) (fun b => sg b.1) (fun b => sg b.2) (fun d => sg d.1) (fun d => sg d.2) ∧
    (Ex (wv v) (fun b => sg b.1) (fun _ => 1) = 1/4 ∧ Ex (wv v) (fun b => sg b.2) (fun _ => 1) = 1/4 ∧ Ex (wv v) (fun _ => 1) (fun d => sg d.1) = 1/2 ∧ Ex (wv v) (fun _ => 1) (fun d => sg d.2) = 1/4) ∧
    Ex (wv v) (fun b => sg b.1) (fun d => sg d.1) = EZ (deph v (after r3)) Q0 ∧ Ex (wv v) (fun b => sg b.2) (fun d => sg d.1) = EZ (deph v (after r3)) (Q120 r3) ∧
    Ex (wv v) (fun b => sg b.1) (fun d => sg d.2) = EH r3 (deph v (after r3)) Q0 ∧ Ex (wv v) (fun b => sg b.2) (fun d => sg d.2) = EH r3 (deph v (after r3)) (Q120 r3) := by
  have s1 : ∀ b, -1 ≤ sg b ∧ sg b ≤ 1 := by intro b; cases b <;> norm_num [sg]
  rw [EZ0 _ _ r3_sq, EZ120 _ _ r3_sq, EH0 _ _ r3_sq, EH120 _ _ r3_sq]
  refine ⟨⟨?_, ?_, fun b => s1 _, fun b => s1 _, fun b => s1 _, fun b => s1 _⟩, ⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro b d
    have a : 0 ≤ w0 b d := by unfold w0; positivity
    have c : 0 ≤ w1 b d := by obtain ⟨b1, b2⟩ := b; obtain ⟨d1, d2⟩ := d; cases b1 <;> cases b2 <;> cases d1 <;> cases d2 <;> norm_num [w1]
    exact add_nonneg (mul_nonneg (by linarith) a) (mul_nonneg (by linarith) c)
  all_goals
    simp only [Ex, Fintype.sum_prod_type, Fintype.sum_bool, wv, w0, w1, sg]; norm_num <;> ring
#print axioms own_model
end Bridge
