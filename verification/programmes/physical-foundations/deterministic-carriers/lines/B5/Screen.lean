import Mathlib
/-! Bounded dependence: a screen between the wings, and mixing of many sources. -/
open Finset
namespace Screen

/-- `|S| ≤ 2` for one table of means. -/
theorem table (a a' b b' : ℝ) (h1 : |a| ≤ 1) (h2 : |a'| ≤ 1) (h3 : |b| ≤ 1) (h4 : |b'| ≤ 1) :
    |a * b + a * b' + a' * b - a' * b'| ≤ 2 := by
  have h5 : |b + b'| + |b - b'| ≤ 2 := by
    rcases abs_cases (b + b') with h | h <;> rcases abs_cases (b - b') with h' | h' <;>
    rcases abs_le.1 h3 with ⟨_, _⟩ <;> rcases abs_le.1 h4 with ⟨_, _⟩ <;> linarith
  calc |a * b + a * b' + a' * b - a' * b'| = |a * (b + b') + a' * (b - b')| := by ring_nf
    _ ≤ |a| * |b + b'| + |a'| * |b - b'| := by rw [← abs_mul, ← abs_mul]; exact abs_add_le _ _
    _ ≤ 1 * |b + b'| + 1 * |b - b'| := by gcongr
    _ ≤ 2 := by linarith

/-- **Screen bound.** `L` = finitely many states of a screen that separates the wings: given the screen, wing A's
data (`α x`: mean answer under setting `x`) and wing B's data (`β y`) are independent. `w x y` = law of the screen in
the runs with settings `x, y`; `w₀` = any reference law. Then CHSH exceeds 2 by at most the total dependence of the
screen on the settings. -/
theorem screen_bound {L : Type*} [Fintype L] (w₀ : L → ℝ) (w : Bool → Bool → L → ℝ) (α β : Bool → L → ℝ)
    (δ : Bool → Bool → ℝ) (p0 : ∀ l, 0 ≤ w₀ l) (p1 : ∑ l, w₀ l = 1)
    (hα : ∀ x l, |α x l| ≤ 1) (hβ : ∀ y l, |β y l| ≤ 1) (hδ : ∀ x y, ∑ l, |w x y l - w₀ l| ≤ δ x y) :
    let E := fun x y => ∑ l, w x y l * (α x l * β y l)
    |E false false + E false true + E true false - E true true|
      ≤ 2 + (δ false false + δ false true + δ true false + δ true true) := by
  intro E
  have near : ∀ x y, |E x y - ∑ l, w₀ l * (α x l * β y l)| ≤ δ x y := by
    intro x y
    refine le_trans ?_ (hδ x y)
    simp only [E]
    rw [← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun l _ => ?_)
    rw [← sub_mul, abs_mul, abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (mul_le_one₀ (hα x l) (abs_nonneg _) (hβ y l))
  have loc : |(∑ l, w₀ l * (α false l * β false l)) + (∑ l, w₀ l * (α false l * β true l))
      + (∑ l, w₀ l * (α true l * β false l)) - ∑ l, w₀ l * (α true l * β true l)| ≤ 2 := by
    rw [← sum_add_distrib, ← sum_add_distrib, ← sum_sub_distrib]
    calc _ ≤ ∑ l, w₀ l * 2 := by
          refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun l _ => ?_)
          have e : w₀ l * (α false l * β false l) + w₀ l * (α false l * β true l) + w₀ l * (α true l * β false l)
              - w₀ l * (α true l * β true l) = w₀ l * (α false l * β false l + α false l * β true l
                + α true l * β false l - α true l * β true l) := by ring
          rw [e, abs_mul, abs_of_nonneg (p0 l)]
          exact mul_le_mul_of_nonneg_left (table _ _ _ _ (hα _ l) (hα _ l) (hβ _ l) (hβ _ l)) (p0 l)
      _ = 2 := by rw [← sum_mul, p1, one_mul]
  have n1 := abs_le.1 (near false false); have n2 := abs_le.1 (near false true)
  have n3 := abs_le.1 (near true false); have n4 := abs_le.1 (near true true)
  have l := abs_le.1 loc
  exact abs_le.2 ⟨by linarith [n1.1, n2.1, n3.1, n4.2, l.1], by linarith [n1.2, n2.2, n3.2, n4.1, l.2]⟩

/-- **Mixing.** Settings that are the parity of `k` sources: if, given all that the other side can know, the sources are
independent and source `i` is known with correlation `c i` only, the parity is known with correlation `∏ c i`. -/
theorem parity_known {ι : Type*} [Fintype ι] [DecidableEq ι] (P : ι → Bool → ℝ) :
    ∑ s : ι → Bool, (∏ i, P i (s i)) * ∏ i, (if s i then (-1 : ℝ) else 1) = ∏ i, (P i false - P i true) := by
  simp_rw [← prod_mul_distrib]
  rw [← Fintype.prod_sum (fun i (b : Bool) => P i b * (if b then (-1 : ℝ) else 1))]
  refine prod_congr rfl fun i _ => ?_
  simp; ring

/-- One source that the other side does not know at all is enough. -/
theorem one_fresh_source {ι : Type*} [Fintype ι] [DecidableEq ι] (P : ι → Bool → ℝ) (i : ι) (h : P i false = P i true) :
    ∑ s : ι → Bool, (∏ i, P i (s i)) * ∏ i, (if s i then (-1 : ℝ) else 1) = 0 := by
  rw [parity_known]; exact prod_eq_zero (mem_univ i) (by rw [h, sub_self])

/-- For almost all parity devices: the squared correlations with a known law `P` of `k` bits, summed over all `2^k`
choices of the bits that enter the parity, are `2^k Σ P²`. -/
theorem parity_devices {k : Type*} [Fintype k] [DecidableEq k] (P : (k → Bool) → ℝ) :
    ∑ d : k → Bool, (∑ s, P s * ∏ i, (if d i && s i then (-1 : ℝ) else 1)) ^ 2
      = 2 ^ Fintype.card k * ∑ s, P s ^ 2 := by
  have orth : ∀ s t : k → Bool, ∑ d : k → Bool, (∏ i, (if d i && s i then (-1 : ℝ) else 1)) *
      ∏ i, (if d i && t i then (-1 : ℝ) else 1) = if s = t then 2 ^ Fintype.card k else 0 := by
    intro s t
    simp_rw [← prod_mul_distrib]
    rw [← Fintype.prod_sum (fun i (b : Bool) => (if b && s i then (-1 : ℝ) else 1) * (if b && t i then (-1 : ℝ) else 1))]
    split_ifs with h
    · subst h
      rw [Fintype.card, ← prod_const]
      refine prod_congr rfl fun i _ => ?_
      cases s i <;> (simp; try norm_num)
    · obtain ⟨i, hi⟩ := Function.ne_iff.1 h
      refine prod_eq_zero (mem_univ i) ?_
      cases h1 : s i <;> cases h2 : t i <;> simp_all
  simp_rw [sq, sum_mul_sum]
  rw [sum_comm]
  rw [mul_sum]
  refine sum_congr rfl fun s _ => ?_
  rw [sum_comm]
  have : ∀ t, ∑ d : k → Bool, (P s * ∏ i, (if d i && s i then (-1 : ℝ) else 1)) *
      (P t * ∏ i, (if d i && t i then (-1 : ℝ) else 1)) = if s = t then 2 ^ Fintype.card k * (P s * P t) else 0 := by
    intro t
    have := orth s t
    calc _ = P s * P t * ∑ d : k → Bool, (∏ i, (if d i && s i then (-1 : ℝ) else 1)) *
        ∏ i, (if d i && t i then (-1 : ℝ) else 1) := by rw [mul_sum]; exact sum_congr rfl fun d _ => by ring
      _ = _ := by rw [this]; split_ifs <;> ring
  simp_rw [this]
  simp
end Screen
#print axioms Screen.screen_bound
#print axioms Screen.parity_known
#print axioms Screen.one_fresh_source
#print axioms Screen.parity_devices
