import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
/-! THE FIRST TEST, ONE BODY.  Written by B2; weights are real numbers.
`price` and `wipe_turn` in the form of the opponent BX.
`Ch μ A` is the chance of A when the contents (or runs) w come with weights μ w. -/
namespace First
open Finset
noncomputable def Ch {W : Type} [Fintype W] (μ : W → ℝ) (A : W → Prop) [DecidablePred A] : ℝ := ∑ w, if A w then μ w else 0

/-! ### 1. Undo.  `W`: complete contents of body and devices, finite. `U`, `V`: one-to-one contacts for directions 60 and 120.
`r`, `q`: the pointers that show the answers. Two blank memory bits; copying a pointer touches nothing but the memory. -/
section undo
variable {W : Type} [Fintype W] [DecidableEq W]
def meet (U : Equiv.Perm W) (s : W × Bool × Bool) : W × Bool × Bool := (U s.1, s.2)
def copy1 (r : W → Bool) (s : W × Bool × Bool) : W × Bool × Bool := (s.1, xor s.2.1 (r s.1), s.2.2)
def copy2 (q : W → Bool) (s : W × Bool × Bool) : W × Bool × Bool := (s.1, s.2.1, xor s.2.2 (q s.1))
/-- meet, copy the answer, let the SAME body and device meet again and again until all is as before, then the other reading. No inverse contact is assumed. -/
noncomputable def plan (U V : Equiv.Perm W) (r q : W → Bool) (w : W) : W × Bool × Bool :=
  copy2 q (meet V ((meet U)^[orderOf U - 1] (copy1 r (meet U (w, false, false)))))
omit [Fintype W] [DecidableEq W] in
theorem meet_iter (U : Equiv.Perm W) (n : ℕ) (s : W × Bool × Bool) : (meet U)^[n] s = ((U ^ n) s.1, s.2) := by
  induction n generalizing s with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply, ih]; simp [meet, pow_succ, Equiv.Perm.mul_apply]
omit [DecidableEq W] in
theorem plan_eq (U V : Equiv.Perm W) (r q : W → Bool) (w : W) : plan U V r q w = (V w, r (U w), q (V w)) := by
  have h : (U ^ (orderOf U - 1)) (U w) = w := by
    rw [← Equiv.Perm.mul_apply, ← pow_succ, Nat.sub_add_cancel (orderOf_pos U), pow_orderOf_eq_one]; rfl
  simp [plan, meet_iter, copy1, copy2, meet, h]
/-- **Undo tells the even mixtures apart.** μ: body prepared yes or no along 0 (sign `s`), devices spread in any way; ν: along 60 (sign `s'`).
Only ordinary single chances are assumed. Then the two memory bits differ at least p02 − p01 of the time for μ, and exactly p12 for ν. -/
theorem undo (U V : Equiv.Perm W) (r q : W → Bool) (μ ν : W → ℝ) (hμ : ∀ w, 0 ≤ μ w) (s s' : W → Bool) (p01 p02 p12 : ℝ)
    (a : Ch μ (fun w => s w ≠ r (U w)) = p01) (b : Ch μ (fun w => s w ≠ q (V w)) = p02)
    (hν : ∀ w, 0 ≤ ν w) (c : Ch ν (fun w => s' w ≠ r (U w)) = 0) (d : Ch ν (fun w => s' w ≠ q (V w)) = p12) :
    p02 - p01 ≤ Ch μ (fun w => (plan U V r q w).2.1 ≠ (plan U V r q w).2.2) ∧
    Ch ν (fun w => (plan U V r q w).2.1 ≠ (plan U V r q w).2.2) = p12 := by
  simp only [plan_eq]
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
/-- 0°, 60°, 120°: at least 1/2 against exactly 1/4. -/
theorem undo_rational (U V : Equiv.Perm W) (r q : W → Bool) (μ ν : W → ℝ) (hμ : ∀ w, 0 ≤ μ w) (hν : ∀ w, 0 ≤ ν w) (s s' : W → Bool)
    (a : Ch μ (fun w => s w ≠ r (U w)) = 1/4) (b : Ch μ (fun w => s w ≠ q (V w)) = 3/4)
    (c : Ch ν (fun w => s' w ≠ r (U w)) = 0) (d : Ch ν (fun w => s' w ≠ q (V w)) = 1/4) :
    Ch ν (fun w => (plan U V r q w).2.1 ≠ (plan U V r q w).2.2) + 1/4 ≤ Ch μ (fun w => (plan U V r q w).2.1 ≠ (plan U V r q w).2.2) := by
  have h := undo U V r q μ ν hμ s s' _ _ _ a b hν c d; rw [h.2]; linarith [h.1]
/-- 0°, 45°, 90° (here `U` is the contact for 45, `V` for 90): at least √2/4 = 0.354 against (2 − √2)/4 = 0.146. -/
theorem undo_45 (U V : Equiv.Perm W) (r q : W → Bool) (μ ν : W → ℝ) (hμ : ∀ w, 0 ≤ μ w) (hν : ∀ w, 0 ≤ ν w) (s s' : W → Bool)
    (a : Ch μ (fun w => s w ≠ r (U w)) = (2 - √2)/4) (b : Ch μ (fun w => s w ≠ q (V w)) = 1/2)
    (c : Ch ν (fun w => s' w ≠ r (U w)) = 0) (d : Ch ν (fun w => s' w ≠ q (V w)) = (2 - √2)/4) :
    √2/4 ≤ Ch μ (fun w => (plan U V r q w).2.1 ≠ (plan U V r q w).2.2) ∧ Ch ν (fun w => (plan U V r q w).2.1 ≠ (plan U V r q w).2.2) = (2 - √2)/4 := by
  have h := undo U V r q μ ν hμ s s' _ _ _ a b hν c d; exact ⟨by linarith [h.1], h.2⟩
end undo

/-! ### 2. The price, for every law, with or without chance. `W`: runs; `b`, `b'`: body before and after an act that leaves a kept answer `a`;
`e`, `e'`: the device of the later reading `q`, before and after the act. (Form of BX: the act may reach the later device too.) -/
theorem price {W B E : Type} [Fintype W] [DecidableEq B] [DecidableEq E] (μ : W → ℝ) (hμ : ∀ w, 0 ≤ μ w) (b b' : W → B) (e e' : W → E) (q : B → E → Bool)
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

/-! ### 3. Read and wipe is enough. `W`: contents of the body; `R`: everything else: devices in any state (sharp too), other bodies, records, chance digits.
Before its first reading the body may also be turned or handed on, as a device hands on its mark (form of BX). A reading hands on its one answer and
nothing else of the old contents, so all that follows is a function `F` of answer and rest. The body isn't linked with the rest beforehand. -/
inductive Plan (R T Γ : Type) where
  | stop (f : R → ℝ) : Plan R T Γ
  | rest (k : R → R) (next : R → Plan R T Γ) : Plan R T Γ
  | turn (g : R → Γ) (k : R → R) (next : R → Plan R T Γ) : Plan R T Γ
  | read (t : T) (F : Bool → R → ℝ) : Plan R T Γ
noncomputable def val {B R T Γ : Type} (ans : T → B → Bool) (act : Γ → B → B) : Plan R T Γ → B → R → ℝ
  | .stop f, _, r => f r
  | .rest k next, b, r => val ans act (next r) b (k r)
  | .turn g k next, b, r => val ans act (next r) (act (g r) b) (k r)
  | .read t F, b, r => F (ans t b) r
theorem split {W : Type} [Fintype W] (μ : W → ℝ) (a : W → Bool) (F : Bool → ℝ) :
    ∑ b, μ b * F (a b) = Ch μ (fun b => a b = true) * F true + (∑ b, μ b - Ch μ (fun b => a b = true)) * F false := by
  unfold Ch; rw [sub_mul, sum_mul, sum_mul, sum_mul, ← sum_sub_distrib, ← sum_add_distrib]; apply sum_congr rfl; intro b _
  cases e : a b <;> simp [e]
theorem wipe_turn {W R T Γ : Type} [Fintype W] (ans : T → W → Bool) (act : Γ → W → W) (μ ν : W → ℝ) (tot : ∑ b, μ b = ∑ b, ν b)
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

/-! ### 4. The mark world: six places; `yes x t`: the mark lies on the side facing direction 60·t. -/
def yes (t : Fin 3) (x : Fin 6) : Bool := decide (((x.val + 6 - t.val) % 6) ∈ [0, 1, 5])
/-- spread after "yes" along 60·c, in eighths; for "no" take c + 3 -/
def after (c x : ℕ) : ℕ := if (x + 6 - c) % 6 = 0 then 4 else if (x + 6 - c) % 6 = 1 ∨ (x + 6 - c) % 6 = 5 then 2 else 0
def evenMix (c x : ℕ) : ℕ := (after c x + after (c + 3) x)
theorem marks_chances : ∀ c t : Fin 3, 4 * ((List.finRange 6).map fun x => if yes t x then after c.val x.val else 0).sum
    = 8 * (if c = t then 4 else if c.val + 1 = t.val ∨ t.val + 1 = c.val then 3 else 1) := by decide
theorem marks_alike_but_different : (∀ c t : Fin 3, ((List.finRange 6).map fun x => if yes t x then evenMix c.val x.val else 0).sum = 8) ∧
    (∀ c c' : Fin 3, c ≠ c' → ∃ x : Fin 6, evenMix c.val x.val ≠ evenMix c'.val x.val) := by decide
/-- **Forgetting is forced.** K x y: chance that a mark at place x on the yes side (0,1,2) of direction 60 is at y afterwards.
If the bodies prepared yes along 0, 60 and 120 (their parts on that side: (2,1,0), (1,2,1), (0,1,2) quarters) all come out with the only spread that has the right chances, (1,2,1) quarters, then K doesn't depend on x. -/
theorem forced (K : Fin 3 → Fin 3 → ℝ) (v : Fin 3 → ℝ)
    (h0 : ∀ y, 2 * K 0 y + K 1 y = 3 * v y) (h1 : ∀ y, K 0 y + 2 * K 1 y + K 2 y = 4 * v y) (h2 : ∀ y, K 1 y + 2 * K 2 y = 3 * v y) :
    ∀ x y, K x y = v y := by
  intro x y; have a := h0 y; have b := h1 y; have c := h2 y; match x with
  | 0 => linarith
  | 1 => linarith
  | 2 => linarith

/-! ### 5. Chance is a stock. Finitely many equally likely contents, a law without chance: `h` gives the kept record of a fixed plan of n alternating readings. -/
theorem stock {S H : Type} [Fintype S] [Nonempty S] [DecidableEq H] (h : S → H) (n : ℕ)
    (q : ∀ x : S, 4 ^ n * (univ.filter fun y => h y = h x).card ≤ 3 ^ n * Fintype.card S) : 4 ^ n ≤ 3 ^ n * Fintype.card S := by
  obtain ⟨x⟩ := ‹Nonempty S›
  have : 0 < (univ.filter fun y => h y = h x).card := card_pos.2 ⟨x, by simp⟩
  exact le_trans (Nat.le_mul_of_pos_right _ this) (q x)
#print axioms undo
#print axioms undo_rational
#print axioms undo_45
#print axioms price
#print axioms wipe_turn
#print axioms marks_chances
#print axioms marks_alike_but_different
#print axioms forced
#print axioms stock
end First
