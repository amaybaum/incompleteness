import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
/-!
Many linked pairs `i : I`, any dependence between them. `H`: hidden states of everything, `m` their chances.
After A asked question `s` on pair `i`, A's answer is `a i s h`; B's half holds definite signs `x i s h`, `p i s h`.
(The half of pair `i` doesn't notice what is asked on the other pairs.) No equality and no independence of the pairs is assumed.
Idea of the argument for dependent pairs: the critic of this round.
-/
open Finset
namespace ManyPairs
variable {H I : Type*} [Fintype H] [Fintype I] [DecidableEq I]
def Sign (f : H → ℝ) : Prop := ∀ h, f h = 1 ∨ f h = -1
def E (m f : H → ℝ) : ℝ := ∑ h, m h * f h
def S (m : H → ℝ) (a x p : Bool → H → ℝ) : ℝ :=
  E m (fun h => a false h * x false h) + E m (fun h => a false h * p false h)
  + E m (fun h => a true h * x true h) - E m (fun h => a true h * p true h)
/-- shift of the parity of the far half -/
def D (x p : Bool → H → ℝ) (h : H) : ℝ := x false h * p false h - x true h * p true h
/-- mean of the comparison "do the x's of two pairs agree, and do their p's?", when A asked `s` and `t` on them -/
def joint (m : H → ℝ) (x p y q : Bool → H → ℝ) (s t : Bool) : ℝ :=
  E m (fun h => (x s h * y t h) * (p s h * q t h))

theorem value_le (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) (a x p : Bool → H → ℝ)
    (ha : ∀ s, Sign (a s)) (hx : ∀ s, Sign (x s)) (hp : ∀ s, Sign (p s)) : S m a x p - 2 ≤ E m (D x p) := by
  have h2 : (2:ℝ) = ∑ h, m h * 2 := by rw [← Finset.sum_mul, m1, one_mul]
  rw [h2]; simp only [S, E, D, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_le_sum fun h _ => ?_
  have : a false h * x false h + a false h * p false h + a true h * x true h - a true h * p true h - 2
      ≤ x false h * p false h - x true h * p true h := by
    rcases ha false h with h1 | h1 <;> rcases ha true h with h2 | h2 <;> rcases hx false h with h3 | h3 <;>
      rcases hx true h with h4 | h4 <;> rcases hp false h with h5 | h5 <;> rcases hp true h with h6 | h6 <;>
      rw [h1, h2, h3, h4, h5, h6] <;> norm_num
  nlinarith [mul_le_mul_of_nonneg_left this (m0 h)]

omit [Fintype H] in
theorem D_sq (x p : Bool → H → ℝ) (hx : ∀ s, Sign (x s)) (hp : ∀ s, Sign (p s)) (h : H) : D x p h * D x p h ≤ 4 := by
  unfold D
  rcases hx false h with h3 | h3 <;> rcases hx true h with h4 | h4 <;> rcases hp false h with h5 | h5 <;>
    rcases hp true h with h6 | h6 <;> rw [h3, h4, h5, h6] <;> norm_num

theorem cross (m : H → ℝ) (x p y q : Bool → H → ℝ) : E m (fun h => D x p h * D y q h) =
    (joint m x p y q false false - joint m x p y q false true) - (joint m x p y q true false - joint m x p y q true true) := by
  simp only [joint, E, D, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun h _ => by ring

theorem mean_sq (m f : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) : E m f ^ 2 ≤ E m (fun h => f h * f h) := by
  have h : 0 ≤ ∑ h, m h * (f h - E m f) ^ 2 := Finset.sum_nonneg fun h _ => mul_nonneg (m0 h) (sq_nonneg _)
  have e : ∑ h, m h * (f h - E m f) ^ 2 = E m (fun h => f h * f h) - 2 * E m f * E m f + E m f ^ 2 * ∑ h, m h := by
    generalize hc : E m f = c
    have h1 : 2 * c * c = ∑ h, 2 * c * (m h * f h) := by rw [← Finset.mul_sum]; congr 1; exact hc.symm
    rw [h1, Finset.mul_sum]; unfold E
    rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun h _ => by ring
  rw [e, m1] at h; nlinarith

/-- **Main inequality.** If A's choices move no comparison of two pairs by more than `d` (in its mean), the summed excess over 2 is small. -/
theorem many (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) (a x p : I → Bool → H → ℝ)
    (ha : ∀ i s, Sign (a i s)) (hx : ∀ i s, Sign (x i s)) (hp : ∀ i s, Sign (p i s)) (d : ℝ) (d0 : 0 ≤ d)
    (quiet : ∀ i j, i ≠ j → ∀ s t s' t', |joint m (x i) (p i) (x j) (p j) s t - joint m (x i) (p i) (x j) (p j) s' t'| ≤ d)
    (big : 0 ≤ ∑ i, (S m (a i) (x i) (p i) - 2)) :
    (∑ i, (S m (a i) (x i) (p i) - 2)) ^ 2 ≤ 4 * Fintype.card I + 2 * d * (Fintype.card I : ℝ) ^ 2 := by
  set T : H → ℝ := fun h => ∑ i, D (x i) (p i) h with hT
  have h1 : ∑ i, (S m (a i) (x i) (p i) - 2) ≤ E m T := by
    have : E m T = ∑ i, E m (D (x i) (p i)) := by
      simp only [E, hT, Finset.mul_sum]; exact Finset.sum_comm
    rw [this]; exact Finset.sum_le_sum fun i _ => value_le m m0 m1 _ _ _ (ha i) (hx i) (hp i)
  have h2 : E m (fun h => T h * T h) = ∑ i, ∑ j, E m (fun h => D (x i) (p i) h * D (x j) (p j) h) := by
    have : ∀ h, m h * (T h * T h) = ∑ i, ∑ j, m h * (D (x i) (p i) h * D (x j) (p j) h) := fun h => by
      simp only [hT]; rw [Finset.sum_mul_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by rw [Finset.mul_sum]
    simp only [E, this]
    rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun i _ => Finset.sum_comm
  have h3 : ∀ i j, E m (fun h => D (x i) (p i) h * D (x j) (p j) h) ≤ (if i = j then 4 else 0) + 2 * d := by
    intro i j
    by_cases hij : i = j
    · subst hij; rw [if_pos rfl]
      have : E m (fun h => D (x i) (p i) h * D (x i) (p i) h) ≤ ∑ h, m h * 4 :=
        Finset.sum_le_sum fun h _ => mul_le_mul_of_nonneg_left (D_sq _ _ (hx i) (hp i) h) (m0 h)
      rw [← Finset.sum_mul, m1] at this; linarith
    · rw [if_neg hij, cross]
      have u := (abs_le.mp (quiet i j hij false false false true)).2
      have v := (abs_le.mp (quiet i j hij true false true true)).1
      linarith
  have h4 : E m (fun h => T h * T h) ≤ 4 * Fintype.card I + 2 * d * (Fintype.card I : ℝ) ^ 2 := by
    rw [h2]
    refine (Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => h3 i j).trans (le_of_eq ?_)
    simp only [Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.mem_univ, if_true, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    ring
  have h5 := mean_sq m T m0 m1
  nlinarith

/-- **No signals at all: the mean value of `N` pairs is at most `2 + 2/√N`.** -/
theorem mean_value (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) (a x p : I → Bool → H → ℝ)
    (ha : ∀ i s, Sign (a i s)) (hx : ∀ i s, Sign (x i s)) (hp : ∀ i s, Sign (p i s)) [Nonempty I]
    (quiet : ∀ i j, i ≠ j → ∀ s t s' t', joint m (x i) (p i) (x j) (p j) s t = joint m (x i) (p i) (x j) (p j) s' t') :
    (∑ i, S m (a i) (x i) (p i)) / Fintype.card I ≤ 2 + 2 / √(Fintype.card I) := by
  have hN : (0:ℝ) < Fintype.card I := by exact_mod_cast Fintype.card_pos
  have hr : 0 < √(Fintype.card I : ℝ) := Real.sqrt_pos.mpr hN
  have hrr : √(Fintype.card I : ℝ) * √(Fintype.card I : ℝ) = Fintype.card I := Real.mul_self_sqrt hN.le
  have e : ∑ i, (S m (a i) (x i) (p i) - 2) = ∑ i, S m (a i) (x i) (p i) - 2 * Fintype.card I := by
    rw [Finset.sum_sub_distrib]; simp; ring
  have key : ∑ i, S m (a i) (x i) (p i) - 2 * Fintype.card I ≤ 2 * √(Fintype.card I : ℝ) := by
    by_cases big : 0 ≤ ∑ i, (S m (a i) (x i) (p i) - 2)
    · have := many m m0 m1 a x p ha hx hp 0 le_rfl (fun i j hij s t s' t' => by rw [quiet i j hij s t s' t']; simp) big
      rw [e] at this big
      refine abs_le_of_sq_le_sq' (by nlinarith) (by positivity) |>.2
    · rw [e] at big; push Not at big; linarith
  have h2 : 2 / √(Fintype.card I : ℝ) * Fintype.card I = 2 * √(Fintype.card I : ℝ) := by
    nth_rewrite 2 [← hrr]; field_simp
  rw [div_le_iff₀ hN, add_mul, h2]; linarith

/-- For six pairs that is below the quantum value √8. -/
theorem six_pairs (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) (a x p : Fin 6 → Bool → H → ℝ)
    (ha : ∀ i s, Sign (a i s)) (hx : ∀ i s, Sign (x i s)) (hp : ∀ i s, Sign (p i s))
    (quiet : ∀ i j, i ≠ j → ∀ s t s' t', joint m (x i) (p i) (x j) (p j) s t = joint m (x i) (p i) (x j) (p j) s' t') :
    ∃ i, S m (a i) (x i) (p i) < √8 := by
  by_contra hn; push Not at hn
  have h := many m m0 m1 a x p ha hx hp 0 le_rfl (fun i j hij s t s' t' => by rw [quiet i j hij s t s' t']; simp)
  have h8 : (2.82:ℝ) < √8 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have hs : (6 * 0.82 : ℝ) ≤ ∑ i, (S m (a i) (x i) (p i) - 2) := by
    calc (6 * 0.82 : ℝ) = ∑ _i : Fin 6, (0.82:ℝ) := by simp
      _ ≤ _ := Finset.sum_le_sum fun i _ => by linarith [hn i]
  have := h (by linarith); rw [Fintype.card_fin] at this; push_cast at this; nlinarith

/-- **Two pairs, any dependence, no signals: the two values add up to at most 6.** -/
theorem two_any (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) (a x p b y q : Bool → H → ℝ)
    (ha : ∀ s, Sign (a s)) (hx : ∀ s, Sign (x s)) (hp : ∀ s, Sign (p s)) (hb : ∀ s, Sign (b s)) (hy : ∀ s, Sign (y s)) (hq : ∀ s, Sign (q s))
    (quiet : ∀ s t s' t', joint m x p y q s t = joint m x p y q s' t') : S m a x p + S m b y q ≤ 6 := by
  have h1 := value_le m m0 m1 a x p ha hx hp
  have h2 := value_le m m0 m1 b y q hb hy hq
  have h3 : E m (fun h => D x p h * D y q h) = 0 := by
    rw [cross, quiet false false true true, quiet false true true true, quiet true false true true]; ring
  have h4 : E m (D x p) + E m (D y q) ≤ 2 * (∑ h, m h) + 1/2 * E m (fun h => D x p h * D y q h) := by
    simp only [E, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_le_sum fun h _ => ?_
    have : D x p h + D y q h ≤ 2 + 1/2 * (D x p h * D y q h) := by
      unfold D
      rcases hx false h with h3 | h3 <;> rcases hx true h with h4 | h4 <;> rcases hp false h with h5 | h5 <;>
        rcases hp true h with h6 | h6 <;> rw [h3, h4, h5, h6] <;>
        rcases hy false h with g3 | g3 <;> rcases hy true h with g4 | g4 <;> rcases hq false h with g5 | g5 <;>
        rcases hq true h with g6 | g6 <;> rw [g3, g4, g5, g6] <;> norm_num
    nlinarith [mul_le_mul_of_nonneg_left this (m0 h)]
  rw [h3, m1] at h4; linarith

/-- **It is reached** (example of the critic): a hidden digit says which of the two pairs is linked. State: (which, digit 1, digit 2, spare). -/
def sg (b : Bool) : ℝ := if b then -1 else 1
abbrev W := Bool × Bool × Bool × Bool
def far (linked : Bool) (l w s : Bool) : ℝ := sg l * (if linked then sg s else sg w)
theorem three_reached : ∃ (a x p b y q : Bool → W → ℝ), (∀ s, Sign (a s)) ∧ (∀ s, Sign (x s)) ∧ (∀ s, Sign (p s)) ∧
    (∀ s, Sign (b s)) ∧ (∀ s, Sign (y s)) ∧ (∀ s, Sign (q s)) ∧ S (fun _ => 1/16) a x p = 3 ∧ S (fun _ => 1/16) b y q = 3 ∧
    ∀ s t s' t', joint (fun _ => 1/16) x p y q s t = joint (fun _ => 1/16) x p y q s' t' := by
  have sgs : ∀ b, sg b = 1 ∨ sg b = -1 := by intro b; cases b <;> simp [sg]
  have fs : ∀ k l w s, far k l w s = 1 ∨ far k l w s = -1 := by
    intro k l w s; cases k <;> cases l <;> cases w <;> cases s <;> simp [far, sg]
  refine ⟨fun _ h => sg h.2.1, fun _ h => sg h.2.1, fun s h => far (!h.1) h.2.1 h.2.2.2 s,
    fun _ h => sg h.2.2.1, fun _ h => sg h.2.2.1, fun s h => far h.1 h.2.2.1 h.2.2.2 s,
    fun _ h => sgs _, fun _ h => sgs _, fun _ h => fs _ _ _ _, fun _ h => sgs _, fun _ h => sgs _, fun _ h => fs _ _ _ _, ?_, ?_, ?_⟩
  · simp [S, E, far, sg, Fintype.sum_prod_type]; norm_num
  · simp [S, E, far, sg, Fintype.sum_prod_type]; norm_num
  · have z : ∀ s t, joint (fun _ => (1/16:ℝ)) (fun _ (h : W) => sg h.2.1) (fun s h => far (!h.1) h.2.1 h.2.2.2 s)
        (fun _ h => sg h.2.2.1) (fun s h => far h.1 h.2.2.1 h.2.2.2 s) s t = 0 := by
      intro s t; cases s <;> cases t <;> simp [joint, E, far, sg, Fintype.sum_prod_type]
    intro s t s' t'; rw [z, z]
end ManyPairs
#print axioms ManyPairs.value_le
#print axioms ManyPairs.many
#print axioms ManyPairs.mean_value
#print axioms ManyPairs.six_pairs
#print axioms ManyPairs.two_any
#print axioms ManyPairs.three_reached
