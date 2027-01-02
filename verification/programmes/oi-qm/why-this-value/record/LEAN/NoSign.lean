import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two pairs without a sign rule: `|S S'| ≤ 8`
Idea and paper proof: N13/REUSE/REPORT.md, section 3. Questions: `false` = x, `true` = p.
`c P Q`: mean of the product for question `P` left, `Q` right. -/
namespace NoSign
open Finset

def sgn (r : Bool) : ℝ := if r then -1 else 1
def S (c : Bool → Bool → ℝ) : ℝ := c false false + c false true + c true false - c true true

/-- results `(s, t, s', t')`: Alice's two parities, Bob's two parities -/
abbrev Res := Bool × Bool × Bool × Bool
def E (q : Res → ℝ) (f : ℝ → ℝ → ℝ → ℝ → ℝ) : ℝ := ∑ w, q w * f (sgn w.1) (sgn w.2.1) (sgn w.2.2.1) (sgn w.2.2.2)

/-- Plan `false`: ask (xx, pp) of the two halves together; plan `true`: (xp, px). In plan `al` Alice's first parity belongs to
the questions (x, al), the second to (p, not al); the same for Bob. `q al be`: chances of the four results. -/
structure Premises (c c' : Bool → Bool → ℝ) (q : Bool → Bool → Res → ℝ) : Prop where
  pos : ∀ al be w, 0 ≤ q al be w
  one : ∀ al be, ∑ w, q al be w = 1
  /-- one parity of Alice times one of Bob: independent pairs, same mean as from single questions -/
  ss : ∀ al be, E (q al be) (fun s _ s' _ => s * s') = c false false * c' al be
  st : ∀ al be, E (q al be) (fun s _ _ t' => s * t') = c false true * c' al !be
  ts : ∀ al be, E (q al be) (fun _ t s' _ => t * s') = c true false * c' (!al) be
  tt : ∀ al be, E (q al be) (fun _ t _ t' => t * t') = c true true * c' (!al) !be
  /-- no signals, needed only for the product of one side's two results -/
  nsA : ∀ al, E (q al false) (fun s t _ _ => s * t) = E (q al true) fun s t _ _ => s * t
  nsB : ∀ be, E (q false be) (fun _ _ s' t' => s' * t') = E (q true be) fun _ _ s' t' => s' * t'

/-- one plan; `σ τ ρ` any signs -/
theorem plan (q : Res → ℝ) (pos : ∀ w, 0 ≤ q w) (one : ∑ w, q w = 1) (σ τ ρ : Bool) :
    sgn ρ * (E q (fun s _ s' _ => s * s') + sgn τ * E q (fun s _ _ t' => s * t') + sgn σ * E q (fun _ t s' _ => t * s')
      + sgn σ * sgn τ * E q (fun _ t _ t' => t * t'))
    ≤ 1 + sgn σ * E q (fun s t _ _ => s * t) + sgn τ * E q (fun _ _ s' t' => s' * t')
      + sgn σ * sgn τ * E q (fun s t s' t' => s * t * (s' * t')) := by
  have h : 0 ≤ E q fun s t s' t' =>
      (1 + sgn σ * (s * t)) * (1 + sgn τ * (s' * t')) - sgn ρ * ((s + sgn σ * t) * (s' + sgn τ * t')) := by
    refine sum_nonneg fun w _ => mul_nonneg (pos w) ?_
    obtain ⟨s, t, s', t'⟩ := w
    cases s <;> cases t <;> cases s' <;> cases t' <;> cases σ <;> cases τ <;> cases ρ <;>
      simp only [sgn, if_true, Bool.false_eq_true, if_false] <;> norm_num
  rw [← one, ← sub_nonneg]
  refine h.trans_eq ?_
  simp only [E, mul_add, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
  exact sum_congr rfl fun w _ => by ring

/-- the mean of a sign lies between -1 and 1 -/
theorem four_signs (q : Res → ℝ) (pos : ∀ w, 0 ≤ q w) (one : ∑ w, q w = 1) :
    |E q fun s t s' t' => s * t * (s' * t')| ≤ 1 := by
  rw [← one, E]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun w _ => ?_)
  obtain ⟨s, t, s', t'⟩ := w
  rw [abs_mul, abs_of_nonneg (pos _)]
  cases s <;> cases t <;> cases s' <;> cases t' <;> simp [sgn]

/-- **Two pairs, no sign rule** -/
theorem product_limit (c c' : Bool → Bool → ℝ) (q : Bool → Bool → Res → ℝ) (h : Premises c c' q) : |S c * S c'| ≤ 8 := by
  have key : ∀ ρ, sgn ρ * (S c * S c') ≤ 8 := by
    intro ρ
    have a := plan _ (h.pos false false) (h.one _ _) false false ρ
    have b := plan _ (h.pos true false) (h.one _ _) false true ρ
    have d := plan _ (h.pos false true) (h.one _ _) true false ρ
    have e := plan _ (h.pos true true) (h.one _ _) true true !ρ
    have a' := abs_le.1 (four_signs _ (h.pos false false) (h.one _ _))
    have b' := abs_le.1 (four_signs _ (h.pos true false) (h.one _ _))
    have d' := abs_le.1 (four_signs _ (h.pos false true) (h.one _ _))
    have e' := abs_le.1 (four_signs _ (h.pos true true) (h.one _ _))
    have n1 := h.nsA false; have n2 := h.nsA true; have n3 := h.nsB false; have n4 := h.nsB true
    rw [h.ss, h.st, h.ts, h.tt] at a b d e
    clear h
    cases ρ <;> simp only [sgn, S, Bool.not_true, Bool.not_false, if_true, Bool.false_eq_true, if_false] at * <;>
      linarith [a'.1, a'.2, b'.1, b'.2, d'.1, d'.2, e'.1, e'.2]
  have x := key false; have y := key true
  simp only [sgn, if_true, Bool.false_eq_true, if_false] at x y
  rw [abs_le]; constructor <;> linarith

/-- **Two equal pairs: the quantum limit** -/
theorem equal_limit (c : Bool → Bool → ℝ) (q : Bool → Bool → Res → ℝ) (h : Premises c c q) : |S c| ≤ 2 * √2 := by
  have p := (abs_le.1 (product_limit c c q h)).2
  have r : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine abs_le_of_sq_le_sq ?_ (by positivity)
  rw [mul_pow, r]; linarith

/-! ## Controls -/
/-- xx = xp = px = r, pp = -r -/
def tab (r : ℝ) (P Q : Bool) : ℝ := if P && Q then -r else r
theorem S_tab (r : ℝ) : S (tab r) = 4 * r := by simp [S, tab]; ring

/-- chances for two such pairs, `v = r r'` -/
noncomputable def model (v : ℝ) (al be : Bool) (w : Res) : ℝ :=
  (1 + sgn (al && be) * v * ((sgn w.1 + sgn be * sgn w.2.1) * (sgn w.2.2.1 + sgn al * sgn w.2.2.2))
    + sgn al * sgn be * (sgn w.1 * sgn w.2.1 * (sgn w.2.2.1 * sgn w.2.2.2))) / 16

/-- All premises can be met whenever `|S S'| ≤ 8` (this family), with no signal at all: each side's results always have chance
1/4. So 8 is reached and the premises aren't contradictory. -/
theorem control_reached (r r' : ℝ) (h : |r * r'| ≤ 1 / 2) : Premises (tab r) (tab r') (model (r * r')) ∧
    (∀ al be s t, ∑ v, model (r * r') al be (s, t, v) = 1 / 4) ∧
    (∀ al be s' t', ∑ s, ∑ t, model (r * r') al be (s, t, s', t') = 1 / 4) := by
  obtain ⟨h1, h2⟩ := abs_le.1 h
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · rintro al be ⟨s, t, s', t'⟩
    cases al <;> cases be <;> cases s <;> cases t <;> cases s' <;> cases t' <;>
      simp only [model, sgn, Bool.and_true, Bool.and_false, if_true, Bool.false_eq_true, if_false] <;> linarith
  all_goals intro al
  all_goals try intro be
  all_goals try intro s t
  all_goals cases al
  all_goals try cases be
  all_goals try (cases s <;> cases t)
  all_goals simp only [E, model, tab, Fintype.sum_prod_type, Fintype.sum_bool, sgn, Bool.and_true, Bool.and_false,
    Bool.not_true, Bool.not_false, if_true, Bool.false_eq_true, if_false]
  all_goals ring

/-- **Control quantum** -/
theorem control_quantum : Premises (tab (√2 / 2)) (tab (√2 / 2)) (model (√2 / 2 * (√2 / 2))) ∧ S (tab (√2 / 2)) = 2 * √2 := by
  have : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have e : √2 / 2 * (√2 / 2) = 1 / 2 := by linarith
  exact ⟨(control_reached _ _ (by rw [e, abs_of_pos (by norm_num)])).1, by rw [S_tab]; ring⟩

/-- 4 beside 2 -/
theorem control_four_two : Premises (tab 1) (tab (1 / 2)) (model (1 * (1 / 2))) ∧ S (tab 1) * S (tab (1 / 2)) = 8 :=
  ⟨(control_reached _ _ (by rw [one_mul, abs_of_pos (by norm_num)])).1, by rw [S_tab, S_tab]; ring⟩

/-- 4 beside 4: no chances meet the premises -/
theorem four_four_fails (q : Bool → Bool → Res → ℝ) : ¬ Premises (tab 1) (tab 1) q := by
  intro h
  have := (abs_le.1 (product_limit _ _ q h)).2
  rw [S_tab] at this; linarith

/-- chances with a signal: one result `s` by coin, the others follow -/
noncomputable def told (al be : Bool) (w : Res) : ℝ :=
  if w.2.1 = xor w.1 be ∧ w.2.2.1 = xor w.1 (al && be) ∧ w.2.2.2 = xor w.1 (al && !be) then 1 / 2 else 0

/-- **"No signals" is really used:** without it all other premises allow 4 beside 4, although no single result signals. -/
theorem control_signal : (∀ al be w, 0 ≤ told al be w) ∧ (∀ al be, ∑ w, told al be w = 1) ∧
    (∀ al be, E (told al be) (fun s _ s' _ => s * s') = tab 1 false false * tab 1 al be ∧
      E (told al be) (fun s _ _ t' => s * t') = tab 1 false true * tab 1 al !be ∧
      E (told al be) (fun _ t s' _ => t * s') = tab 1 true false * tab 1 (!al) be ∧
      E (told al be) (fun _ t _ t' => t * t') = tab 1 true true * tab 1 (!al) !be) ∧
    (∀ al be, E (told al be) (fun s _ _ _ => s) = 0 ∧ E (told al be) (fun _ t _ _ => t) = 0 ∧
      E (told al be) (fun _ _ s' _ => s') = 0 ∧ E (told al be) (fun _ _ _ t' => t') = 0) ∧
    E (told false false) (fun s t _ _ => s * t) = 1 ∧ E (told false true) (fun s t _ _ => s * t) = -1 := by
  refine ⟨fun al be w => ?_, fun al be => ?_, fun al be => ?_, fun al be => ?_, ?_, ?_⟩
  · unfold told; split_ifs <;> norm_num
  · cases al <;> cases be <;> simp [told, Fintype.sum_prod_type] <;> norm_num
  · cases al <;> cases be <;> simp [told, E, tab, sgn, Fintype.sum_prod_type] <;> norm_num
  · cases al <;> cases be <;> simp [told, E, sgn, Fintype.sum_prod_type]
  · simp [told, E, sgn, Fintype.sum_prod_type]; norm_num
  · simp [told, E, sgn, Fintype.sum_prod_type]; norm_num

/-- Every half asked only ONE question: `P₁ P₂` (Alice), `Q₁ Q₂` (Bob), results `(a₁, a₂, b₁, b₂)`; the pairs are independent -/
noncomputable def single (c c' : Bool → Bool → ℝ) (P₁ P₂ Q₁ Q₂ : Bool) (w : Res) : ℝ :=
  (1 + sgn w.1 * sgn w.2.2.1 * c P₁ Q₁) / 4 * ((1 + sgn w.2.1 * sgn w.2.2.2 * c' P₂ Q₂) / 4)

/-- **The joint question is needed:** asked singly, two pairs with ANY tables between -1 and 1 have chances ≥ 0, together 1, the
right mean of the product of the parities, and no signals (each side's results always have chance 1/4). -/
theorem control_single (c c' : Bool → Bool → ℝ) (h : ∀ P Q, |c P Q| ≤ 1) (h' : ∀ P Q, |c' P Q| ≤ 1) (P₁ P₂ Q₁ Q₂ : Bool) :
    (∀ w, 0 ≤ single c c' P₁ P₂ Q₁ Q₂ w) ∧ ∑ w, single c c' P₁ P₂ Q₁ Q₂ w = 1 ∧
    E (single c c' P₁ P₂ Q₁ Q₂) (fun a₁ a₂ b₁ b₂ => a₁ * a₂ * (b₁ * b₂)) = c P₁ Q₁ * c' P₂ Q₂ ∧
    (∀ a₁ a₂, ∑ v, single c c' P₁ P₂ Q₁ Q₂ (a₁, a₂, v) = 1 / 4) ∧
    (∀ b₁ b₂, ∑ a₁, ∑ a₂, single c c' P₁ P₂ Q₁ Q₂ (a₁, a₂, b₁, b₂) = 1 / 4) := by
  obtain ⟨h1, h2⟩ := abs_le.1 (h P₁ Q₁)
  obtain ⟨h3, h4⟩ := abs_le.1 (h' P₂ Q₂)
  refine ⟨?_, ?_, ?_, fun a b => ?_, fun a b => ?_⟩
  · rintro ⟨a, a', b, b'⟩
    refine mul_nonneg ?_ ?_
    · cases a <;> cases b <;> simp only [sgn, if_true, Bool.false_eq_true, if_false] <;> linarith
    · cases a' <;> cases b' <;> simp only [sgn, if_true, Bool.false_eq_true, if_false] <;> linarith
  all_goals try (cases a <;> cases b)
  all_goals simp only [E, single, Fintype.sum_prod_type, Fintype.sum_bool, sgn, if_true, Bool.false_eq_true, if_false]
  all_goals ring

/-- in particular for two pairs with value 4 -/
theorem control_single_four : S (tab 1) = 4 ∧ ∀ P Q, |tab 1 P Q| ≤ 1 := by
  refine ⟨by rw [S_tab]; norm_num, fun P Q => ?_⟩
  cases P <;> cases Q <;> simp [tab]
end NoSign

#print axioms NoSign.plan
#print axioms NoSign.four_signs
#print axioms NoSign.product_limit
#print axioms NoSign.equal_limit
#print axioms NoSign.control_reached
#print axioms NoSign.control_quantum
#print axioms NoSign.control_four_two
#print axioms NoSign.four_four_fails
#print axioms NoSign.control_signal
#print axioms NoSign.control_single
#print axioms NoSign.control_single_four
