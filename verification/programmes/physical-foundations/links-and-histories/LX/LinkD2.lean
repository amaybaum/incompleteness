import Budget
/-! LX: D2's `carried_only` assumes that an act leaves the partner's average as it was. The report speaks of SILENCE: the partner's average doesn't show WHICH act was done.
Without dice the sentence of the report holds too. With dice it fails, even for silence from every complete configuration. -/
namespace Budget
open Finset
variable {J R : Type} [Fintype J] [Fintype R]
/-- no dice (`go a j` is the one course), silence from every complete configuration ⇒ S ≤ 2 -/
theorem silent_no_dice [DecidableEq R] (L : Law J R) (go : Bool → J → R) (det : ∀ a j r, L.K a j r = if r = go a j then 1 else 0)
    (silent : ∀ b j, L.β b (L.next (go false j)) = L.β b (L.next (go true j))) : L.S ≤ 2 := by
  have e : ∀ a b, L.E a b = ∑ j, L.w j * (L.s (go a j) * L.β b (L.next (go false j))) := fun a b => by
    unfold Law.E; refine sum_congr rfl fun j _ => ?_
    simp only [det, ite_mul, one_mul, zero_mul, sum_ite_eq', mem_univ, if_true]
    cases a
    · rfl
    · rw [silent]
  unfold Law.S; simp only [e]; rw [← sum_add_distrib, ← sum_add_distrib, ← sum_sub_distrib, ← mul_one (2:ℝ), ← L.w1, mul_sum]
  refine sum_le_sum fun j _ => ?_
  have := mul_le_mul_of_nonneg_left (Law.point (L.sb (go false j)).1 (L.sb (go false j)).2 (L.sb (go true j)).1 (L.sb (go true j)).2
    (L.βb false (L.next (go false j))).1 (L.βb false (L.next (go false j))).2 (L.βb true (L.next (go false j))).1 (L.βb true (L.next (go false j))).2) (L.w0 j)
  linarith
/-- dice allowed: one single starting configuration, silent, S = 4. So "no dice" can't be dropped. -/
noncomputable def dice : Law (Option (Bool × Bool)) (Bool × Bool) where
  w j := if j = none then 1 else 0
  w0 j := by split_ifs <;> norm_num
  w1 := by simp
  K a _ r := if r.2 = a then 1/2 else 0
  K0 _ _ r := by split_ifs <;> norm_num
  K1 a _ := by cases a <;> simp [Fintype.sum_prod_type]
  s r := if r.1 then -1 else 1
  sb r := by split_ifs <;> norm_num
  next r := some r
  β b j := match j with | none => 0 | some (r, a) => if (r ^^ (a && b)) then -1 else 1
  βb b j := by rcases j with _ | ⟨r, a⟩ <;> dsimp only <;> [norm_num; split_ifs] <;> norm_num
theorem dice_four : dice.S = 4 ∧ ∀ a b j, ∑ r, dice.K a j r * dice.β b (dice.next r) = 0 := by
  constructor
  · simp only [Law.S, Law.E, dice, Fintype.sum_option, Fintype.sum_prod_type, Fintype.sum_bool]; simp; norm_num
  · intro a b j; cases a <;> cases b <;> simp only [dice, Fintype.sum_prod_type, Fintype.sum_bool] <;> norm_num
end Budget
#print axioms Budget.silent_no_dice
#print axioms Budget.dice_four
