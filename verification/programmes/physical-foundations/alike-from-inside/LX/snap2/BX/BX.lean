/- Opponent of line B.  Repairs and stronger versions. Lean with Mathlib, real weights. -/
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
namespace BX
open Finset
set_option linter.unusedSectionVars false
variable {W : Type} [Fintype W]
def Ch (μ : W → ℝ) (A : W → Prop) [DecidablePred A] : ℝ := ∑ w, if A w then μ w else 0

/-! 1. The numbers of 0, 45, 90 degrees can't be met by rational weights, so a theorem over ℚ says nothing about them. -/
theorem no_rational_45 (μ : W → ℚ) (A : W → Prop) [DecidablePred A] : ((∑ w, if A w then μ w else 0 : ℚ) : ℝ) ≠ (2 - √2) / 4 := by
  intro h
  apply irrational_sqrt_two
  exact ⟨2 - 4 * (∑ w, if A w then μ w else 0 : ℚ), by push_cast at h ⊢; linarith⟩

/-! 2. `undo` with real weights.  U: the contact; r, q: pointers.  Kept: answer of U, after n further contacts the answer of V. -/
theorem undo_real (U V : Equiv.Perm W) (r q : W → Bool) (μ ν : W → ℝ) (hμ : ∀ w, 0 ≤ μ w) (hν : ∀ w, 0 ≤ ν w) (s s' : W → Bool) (p01 p02 p12 : ℝ)
    (a : Ch μ (fun w => s w ≠ r (U w)) = p01) (b : Ch μ (fun w => s w ≠ q (V w)) = p02)
    (c : Ch ν (fun w => s' w ≠ r (U w)) = 0) (d : Ch ν (fun w => s' w ≠ q (V w)) = p12) :
    ∃ n : ℕ, p02 - p01 ≤ Ch μ (fun w => r (U w) ≠ q (V ((U ^ n) (U w)))) ∧ Ch ν (fun w => r (U w) ≠ q (V ((U ^ n) (U w)))) = p12 := by
  refine ⟨orderOf U - 1, ?_⟩
  have home : ∀ w, (U ^ (orderOf U - 1)) (U w) = w := by
    intro w; rw [← Equiv.Perm.mul_apply, ← pow_succ, Nat.sub_add_cancel (orderOf_pos U), pow_orderOf_eq_one]; rfl
  simp only [home]
  constructor
  · have : p02 ≤ p01 + Ch μ (fun w => r (U w) ≠ q (V w)) := by
      rw [← a, ← b]; unfold Ch; rw [← sum_add_distrib]; apply sum_le_sum; intro w _
      have := hμ w
      cases e1 : s w <;> cases e2 : r (U w) <;> cases e3 : q (V w) <;> simp [e1, e2, e3, this]
    linarith
  · rw [← d]; unfold Ch at c ⊢; apply sum_congr rfl; intro w _
    have z := (sum_eq_zero_iff_of_nonneg (by intro w _; split_ifs <;> [exact hν w; exact le_refl _])).1 c w (mem_univ w)
    by_cases e : s' w = r (U w)
    · simp [e]
    · have : ν w = 0 := by simpa [e] using z
      simp [this]

/-! 3. The price when the act may also touch the LATER device (e before, e' after): body or later device must change. -/
theorem price_real {B E : Type} [DecidableEq B] [DecidableEq E] (μ : W → ℝ) (hμ : ∀ w, 0 ≤ μ w) (b b' : W → B) (e e' : W → E) (q : B → E → Bool)
    (s a : W → Bool) (p01 p02 p12 : ℝ) (h1 : Ch μ (fun w => s w ≠ a w) = p01) (h2 : Ch μ (fun w => s w ≠ q (b w) (e w)) = p02)
    (h3 : Ch μ (fun w => a w ≠ q (b' w) (e' w)) = p12) : p02 - p01 - p12 ≤ Ch μ (fun w => b w ≠ b' w ∨ e w ≠ e' w) := by
  have : p02 ≤ p01 + p12 + Ch μ (fun w => b w ≠ b' w ∨ e w ≠ e' w) := by
    rw [← h1, ← h2, ← h3]; unfold Ch; rw [← sum_add_distrib, ← sum_add_distrib]; apply sum_le_sum; intro w _
    have := hμ w
    by_cases k : b w = b' w ∧ e w = e' w
    · cases e1 : s w <;> cases e2 : a w <;> cases e3 : q (b' w) (e' w) <;> simp [k.1, k.2, e1, e2, e3, this]
    · have k' : b w ≠ b' w ∨ e w ≠ e' w := by by_contra n; push Not at n; exact k n
      rw [if_pos k']; split_ifs <;> linarith
  linarith

/-! 4. Read-and-wipe, now also with the body handed on or turned (the body used as a DEVICE), which the original plan type leaves out. -/
inductive Plan (R T Γ : Type) where
  | stop (f : R → ℝ) : Plan R T Γ
  | rest (k : R → R) (next : R → Plan R T Γ) : Plan R T Γ
  | turn (g : R → Γ) (k : R → R) (next : R → Plan R T Γ) : Plan R T Γ
  | read (t : T) (F : Bool → R → ℝ) : Plan R T Γ
def val {B R T Γ : Type} (ans : T → B → Bool) (act : Γ → B → B) : Plan R T Γ → B → R → ℝ
  | .stop f, _, r => f r
  | .rest k next, b, r => val ans act (next r) b (k r)
  | .turn g k next, b, r => val ans act (next r) (act (g r) b) (k r)
  | .read t F, b, r => F (ans t b) r
theorem split (μ : W → ℝ) (a : W → Bool) (F : Bool → ℝ) :
    ∑ b, μ b * F (a b) = Ch μ (fun b => a b = true) * F true + (∑ b, μ b - Ch μ (fun b => a b = true)) * F false := by
  unfold Ch; rw [sub_mul, sum_mul, sum_mul, sum_mul, ← sum_sub_distrib, ← sum_add_distrib]; apply sum_congr rfl; intro b _
  cases e : a b <;> simp [e]
theorem wipe_turn {R T Γ : Type} (ans : T → W → Bool) (act : Γ → W → W) (μ ν : W → ℝ) (tot : ∑ b, μ b = ∑ b, ν b)
    (closed : ∀ g t, ∃ t' s, ∀ b, ans t (act g b) = xor s (ans t' b)) (P : Plan R T Γ) (φ : W → W)
    (one : ∀ t, Ch μ (fun b => ans t (φ b) = true) = Ch ν (fun b => ans t (φ b) = true)) (r : R) :
    ∑ b, μ b * val ans act P (φ b) r = ∑ b, ν b * val ans act P (φ b) r := by
  induction P generalizing r φ with
  | stop f => simp only [val, ← sum_mul, tot]
  | rest k next ih => simp only [val]; exact ih r φ one (k r)
  | turn g k next ih =>
    simp only [val]
    refine ih r (fun b => act (g r) (φ b)) (fun t => ?_) (k r)
    obtain ⟨t', s, e⟩ := closed (g r) t
    simp only [e]
    cases s
    · simpa using one t'
    · have n : ∀ m : W → ℝ, Ch m (fun b => (xor true (ans t' (φ b))) = true) = ∑ b, m b - Ch m (fun b => ans t' (φ b) = true) := by
        intro m; unfold Ch; rw [← sum_sub_distrib]; apply sum_congr rfl; intro b _; cases z : ans t' (φ b) <;> simp [z]
      rw [n, n, tot, one t']
  | read t F => simp only [val]; rw [split μ (fun b => ans t (φ b)) (fun x => F x r), split ν (fun b => ans t (φ b)) (fun x => F x r), tot, one t]

/-! 5. Rich control: UNORDERED pairs are enough, and the mean square over all acts is an identity. -/
section pairs
variable {Ω G : Type} [Fintype Ω] [DecidableEq Ω] [Group G] [Fintype G] [MulAction G Ω]
def Dq (q : Ω → ℝ) (v w : Ω) : ℝ := ∑ g : G, (q (g • v) - q (g • w)) ^ 2
theorem Dq_inv (q : Ω → ℝ) (k : G) (v w : Ω) : Dq (G := G) q (k • v) (k • w) = Dq (G := G) q v w := by
  unfold Dq; exact Fintype.sum_equiv (Equiv.mulRight k) _ _ (by intro g; simp [mul_smul])
theorem Dq_symm (q : Ω → ℝ) (v w : Ω) : Dq (G := G) q v w = Dq (G := G) q w v := by
  unfold Dq; exact sum_congr rfl fun g _ => by ring
/-- mean square of all differences = (D/2) · Σ δ², when unordered pairs form one class -/
theorem mean_square (two : ∀ u v u' v' : Ω, u ≠ v → u' ≠ v' → ∃ g : G, (g • u = u' ∧ g • v = v') ∨ (g • u = v' ∧ g • v = u'))
    (q : Ω → ℝ) (δ : Ω → ℝ) (tot : ∑ w, δ w = 0) (a b : Ω) (hab : a ≠ b) :
    ∑ g : G, (∑ w, δ w * q (g • w)) ^ 2 = Dq (G := G) q a b / 2 * ∑ w, δ w ^ 2 := by
  have same : ∀ v w, v ≠ w → Dq (G := G) q v w = Dq (G := G) q a b := by
    intro v w h; obtain ⟨g, ⟨p, r⟩ | ⟨p, r⟩⟩ := two a b v w hab h
    · rw [← p, ← r, Dq_inv]
    · rw [Dq_symm, ← p, ← r, Dq_inv]
  have one : ∀ f : Ω → ℝ, (∑ w, δ w * f w) ^ 2 = - (1/2) * ∑ v, ∑ w, δ v * δ w * (f v - f w) ^ 2 := by
    intro f
    have e : ∑ v, ∑ w, δ v * δ w * (f v - f w) ^ 2
        = (∑ v, δ v * f v ^ 2) * (∑ w, δ w) + (∑ v, δ v) * (∑ w, δ w * f w ^ 2) - 2 * ((∑ v, δ v * f v) * (∑ w, δ w * f w)) := by
      rw [sum_mul_sum, sum_mul_sum, sum_mul_sum, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
      refine sum_congr rfl fun v _ => ?_
      rw [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]; exact sum_congr rfl fun w _ => by ring
    rw [e, tot]; ring
  simp only [one (fun w => q (_ • w))]
  rw [← mul_sum, sum_comm]
  have inner : ∀ v, ∑ g : G, ∑ w, δ v * δ w * (q (g • v) - q (g • w)) ^ 2 = - Dq (G := G) q a b * δ v ^ 2 := by
    intro v; rw [sum_comm]
    have : ∀ w, ∑ g : G, δ v * δ w * (q (g • v) - q (g • w)) ^ 2 = δ v * Dq (G := G) q a b * (δ w - if w = v then δ v else 0) := by
      intro w; rw [← mul_sum]; change δ v * δ w * Dq (G := G) q v w = _
      by_cases h : w = v
      · subst h; simp [Dq]
      · rw [same v w (Ne.symm h)]; simp [h]; ring
    simp only [this]; rw [← mul_sum, sum_sub_distrib, tot]; simp; ring
  simp only [inner]; rw [← mul_sum]; ring
/-- so: if any two contents can be taken to any other two IN SOME ORDER, every non-constant look sees every difference -/
theorem unordered_control_sees_all (two : ∀ u v u' v' : Ω, u ≠ v → u' ≠ v' → ∃ g : G, (g • u = u' ∧ g • v = v') ∨ (g • u = v' ∧ g • v = u'))
    (q : Ω → ℝ) (nc : ∃ a b, q a ≠ q b) (δ : Ω → ℝ) (tot : ∑ w, δ w = 0) (h : ∀ g : G, ∑ w, δ w * q (g • w) = 0) : δ = 0 := by
  obtain ⟨a, b, n⟩ := nc
  have hab : a ≠ b := fun e => n (by rw [e])
  have m := mean_square two q δ tot a b hab
  simp only [h] at m
  have D0 : 0 < Dq (G := G) q a b := by
    unfold Dq; refine sum_pos' (fun g _ => sq_nonneg _) ⟨1, mem_univ _, ?_⟩
    simp only [one_smul]; exact pow_pos_of_ne (sub_ne_zero.2 n)
  have z : ∑ w, δ w ^ 2 = 0 := by
    have : Dq (G := G) q a b / 2 * ∑ w, δ w ^ 2 = 0 := by rw [← m]; simp
    rcases mul_eq_zero.1 this with p | p; linarith; exact p
  funext w; have := (sum_eq_zero_iff_of_nonneg (fun w _ => sq_nonneg (δ w))).1 z w (mem_univ w); simpa using this
where
  pow_pos_of_ne {x : ℝ} (h : x ≠ 0) : 0 < x ^ 2 := by positivity
end pairs
#print axioms no_rational_45
#print axioms undo_real
#print axioms price_real
#print axioms wipe_turn
#print axioms mean_square
#print axioms unordered_control_sees_all
end BX
