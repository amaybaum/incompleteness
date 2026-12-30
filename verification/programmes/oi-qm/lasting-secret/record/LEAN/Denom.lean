import Mathlib.Analysis.Real.Sqrt
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! # Never exact for ever: two cells, each deciding about the other
Amplitudes of the pictures 01, 10, 11 (00 never occurs). `A`: if cell 1 shows 1, turn cell 2. `B`: if cell 2 shows 1, turn cell 1. -/
namespace Denom
open Finset
abbrev V := ℝ × ℝ × ℝ
noncomputable def A (v : V) : V := (v.1, (v.2.1 + v.2.2) / √2, (v.2.1 - v.2.2) / √2)
noncomputable def B (v : V) : V := ((v.1 + v.2.2) / √2, v.2.1, (v.1 - v.2.2) / √2)
noncomputable def step (v : V) : V := B (A v)
theorem two : √2 * √2 = (2 : ℝ) := Real.mul_self_sqrt (by norm_num)
theorem div2 (x : ℝ) : x / √2 = x * √2 / 2 := by
  have h : √2 ≠ (0 : ℝ) := by positivity
  rw [div_eq_div_iff h two_ne_zero, mul_assoc, two]
theorem A_A (v : V) : A (A v) = v := by
  obtain ⟨x, y, z⟩ := v; simp only [A, div2, Prod.mk.injEq]; have t := two
  refine ⟨trivial, ?_, ?_⟩
  · linear_combination y / 2 * t
  · linear_combination z / 2 * t
/-- quantum chance to see the start picture 01 after n double acts -/
noncomputable def chance (n : ℕ) : ℝ := (step^[n] (1, 0, 0)).1 ^ 2

/-- after n+1 double acts the first amplitude is √2 (a + b√2) / 2^(n+1) with `a` odd -/
theorem form (n : ℕ) : ∃ a b c d e f : ℤ, Odd a ∧ Even c ∧ Odd e ∧ step^[n + 1] (1, 0, 0) =
    (√2 * (a + b * √2) / 2 ^ (n + 1), √2 * (c + d * √2) / 2 ^ (n + 1), √2 * (e + f * √2) / 2 ^ (n + 1)) := by
  induction n with
  | zero => exact ⟨1, 0, 0, 0, 1, 0, by decide, by decide, by decide, by simp [step, A, B, div2]⟩
  | succ n ih =>
    obtain ⟨a, b, c, d, e, f, ha, hc, he, h⟩ := ih
    refine ⟨2 * b + c - e, a + d - f, 2 * (d + f), c + e, 2 * b - c + e, a - d + f, ?_, ?_, ?_, ?_⟩
    · obtain ⟨u, rfl⟩ := hc; obtain ⟨w, rfl⟩ := he; exact ⟨b + u - w - 1, by ring⟩
    · exact ⟨d + f, by ring⟩
    · obtain ⟨u, rfl⟩ := hc; obtain ⟨w, rfl⟩ := he; exact ⟨b - u + w, by ring⟩
    · rw [Function.iterate_succ_apply', h]
      simp only [step, A, B, div2, Prod.mk.injEq]; push_cast
      have t := two
      have p : (2 : ℝ) ^ (n + 1) ≠ 0 := by positivity
      rw [pow_succ (2 : ℝ) (n + 1)]
      refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring_nf <;> simp only [show √2 ^ 2 = (2 : ℝ) by rw [pow_two, two], show √2 ^ 3 = (2 : ℝ) * √2 by rw [pow_succ, pow_two, two], show √2 ^ 4 = (4 : ℝ) by rw [show √2 ^ 4 = (√2 * √2) * (√2 * √2) by ring, two]; norm_num] <;> ring

/-- **the quantum chance never returns to 1** -/
theorem never_back (n : ℕ) : chance (n + 1) ≠ 1 := by
  obtain ⟨a, b, c, d, e, f, ha, -, -, h⟩ := form n
  intro q
  rw [chance, h] at q; dsimp only at q
  rw [div_pow, div_eq_one_iff_eq (by positivity), mul_pow, pow_two √2, two] at q
  -- 2 (a² + 2b² + 2ab√2) = 4^(n+1)
  have q' : (4 * (a * b) : ℝ) * √2 = (2 ^ (n + 1)) ^ 2 - 2 * a ^ 2 - 4 * b ^ 2 := by
    have := two; linear_combination q - 2 * b ^ 2 * this
  have ab : a * b = 0 := by
    by_contra hab
    refine irrational_sqrt_two ⟨(((2 ^ (n + 1)) ^ 2 - 2 * a ^ 2 - 4 * b ^ 2 : ℤ) : ℚ) / (4 * (a * b) : ℤ), ?_⟩
    have z : (4 * (a * b) : ℝ) ≠ 0 := by have : ((a * b : ℤ) : ℝ) ≠ 0 := by exact_mod_cast hab
                                         push_cast at this; exact mul_ne_zero (by norm_num) this
    push_cast; rw [div_eq_iff z, ← q']; ring
  have a0 : a ≠ 0 := by rintro rfl; exact absurd ha (by decide)
  have b0 : b = 0 := (mul_eq_zero.1 ab).resolve_left a0
  subst b0
  have i : (2 ^ (n + 1)) ^ 2 = 2 * a ^ 2 := by
    have : ((2 ^ (n + 1)) ^ 2 : ℝ) = 2 * a ^ 2 := by simpa using q.symm
    exact_mod_cast this
  have ev : Even (a ^ 2) := by
    refine ⟨(2 ^ n) ^ 2, ?_⟩
    have : (2 ^ (n + 1) : ℤ) ^ 2 = 4 * (2 ^ n) ^ 2 := by ring
    linarith
  exact (Int.not_even_iff_odd.2 ha.pow) ev

/-- **No finite one-to-one world is exact for ever**, whatever its size, start weights, acts and reading. -/
theorem no_finite_world {Z : Type*} [Fintype Z] [DecidableEq Z] (μ : Z → ℝ) (α β : Equiv.Perm Z) (sees : Z → Bool) :
    ¬ ∀ n, (∑ z, if sees (((β * α) ^ n) z) then μ z else 0) = chance n := by
  intro h
  obtain ⟨m, hm⟩ : ∃ m, orderOf (β * α) = m + 1 := ⟨_, (Nat.succ_pred_eq_of_pos (orderOf_pos _)).symm⟩
  have h0 := h 0
  have h1 := h (m + 1)
  rw [← hm, pow_orderOf_eq_one, hm] at h1
  rw [pow_zero] at h0
  exact never_back m (h1.symm.trans (h0.trans (by simp [chance])))

/-- control: `A` alone returns after two steps, and four hidden states follow it exactly for ever (start picture 10) -/
theorem control_returns : ∀ n, (∑ z : Bool × Bool, if (!((Equiv.prodCongr Equiv.boolNot (Equiv.refl Bool)) ^ n) z |>.1) || (((Equiv.prodCongr Equiv.boolNot (Equiv.refl Bool)) ^ n) z).2 then (if z.1 then (0:ℝ) else 1/2) else 0)
    = (A^[n] (0, 1, 0)).2.1 ^ 2 := by
  intro n
  have hA : ∀ v, A^[2] v = v := A_A
  have hs : (Equiv.prodCongr Equiv.boolNot (Equiv.refl Bool)) ^ 2 = 1 := by ext z <;> simp [pow_two]
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' n
  · rw [pow_mul, hs, one_pow, Function.iterate_mul, show A^[2] = id from funext hA, Function.iterate_id]
    simp [Fintype.sum_prod_type]; norm_num
  · rw [pow_succ, pow_mul, hs, one_pow, Function.iterate_succ_apply, Function.iterate_mul, show A^[2] = id from funext hA, Function.iterate_id]
    simp [Fintype.sum_prod_type, A, div_pow]
end Denom
#print axioms Denom.A_A
#print axioms Denom.never_back
#print axioms Denom.no_finite_world
#print axioms Denom.control_returns
