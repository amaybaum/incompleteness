import Mathlib
/-! X4.  What the dichotomy of W4 leaves out: nothing is ever excluded, no state functions under every arrival, and yet the device lasts for ever
with chance 1/2, because the danger fades.  And the exact general statement: the sum of the dangers decides. -/
namespace Fade
open Finset

/-- device: one bit, "intact"; arrival `true` breaks it for good. -/
def step (s i : Bool) : Bool := s && !i
def run : Bool → List Bool → Bool := List.foldl step

/-- **No state of the device functions under every word.** -/
theorem no_universal_state (s : Bool) : ∃ u : List Bool, run s u = false := ⟨[true], by cases s <;> rfl⟩

/-- danger at tick n (n ≥ 0), after n harmless arrivals -/
noncomputable def e (n : ℕ) : ℝ := 1 / (n+2)^2
/-- law of the next arrival, given everything that came before (it depends on the number of earlier arrivals only) -/
noncomputable def μ (h : List Bool) (i : Bool) : ℝ := if i then e h.length else 1 - e h.length

theorem e_pos (n : ℕ) : 0 < e n := by unfold e; positivity
theorem e_lt (n : ℕ) : e n < 1 := by
  unfold e; rw [div_lt_one (by positivity)]; nlinarith [(Nat.cast_nonneg n : (0:ℝ) ≤ n)]
theorem μ_one (h : List Bool) : ∑ i, μ h i = 1 := by simp [μ]
/-- **Nothing is ever excluded:** every arrival has positive chance after every past. -/
theorem μ_pos (h : List Bool) (i : Bool) : 0 < μ h i := by
  cases i
  · simpa [μ] using e_lt h.length
  · simpa [μ] using e_pos h.length

/-- chance that the device is still intact after n ticks = chance of n harmless arrivals -/
noncomputable def surv (n : ℕ) : ℝ := ∏ k ∈ range n, μ (List.replicate k false) false
theorem surv_eq (n : ℕ) : surv n = (n+2) / (2*(n+1)) := by
  induction n with
  | zero => simp [surv]
  | succ n ih =>
    rw [surv, prod_range_succ, ← surv, ih]
    simp only [μ, e, List.length_replicate, Bool.false_eq_true, if_false]; push_cast; field_simp; ring
/-- **It lasts for ever with chance 1/2.** -/
theorem lasts (n : ℕ) : 1/2 < surv n := by
  rw [surv_eq, div_lt_div_iff₀ (by norm_num) (by positivity)]; linarith

/-- **The sum of the dangers decides.**  Let a k be the chance to get through round k, given survival of all earlier rounds, and p k its danger 1 - a k.
If the dangers add up to B, survival is at most exp(-B); if they add up to B < 1, it is at least 1 - B. -/
theorem upper (p : ℕ → ℝ) (h1 : ∀ k, p k ≤ 1) (n : ℕ) : ∏ k ∈ range n, (1 - p k) ≤ Real.exp (-∑ k ∈ range n, p k) := by
  rw [← sum_neg_distrib, Real.exp_sum]
  exact prod_le_prod (fun k _ => by linarith [h1 k]) fun k _ => by linarith [Real.add_one_le_exp (-p k)]
theorem lower (p : ℕ → ℝ) (h0 : ∀ k, 0 ≤ p k) (h1 : ∀ k, p k ≤ 1) (n : ℕ) : 1 - ∑ k ∈ range n, p k ≤ ∏ k ∈ range n, (1 - p k) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, prod_range_succ]
    have a : ∏ k ∈ range n, (1 - p k) ≤ 1 := prod_le_one (fun k _ => by linarith [h1 k]) fun k _ => by linarith [h0 k]
    nlinarith [h0 n, mul_le_mul_of_nonneg_right a (h0 n)]

/-- **Certainty is not the point.**  A fact repeated by the outside L times, each time wrong with chance ε < 1/2 independently: the bound of `never_certain`
((|I|δ)^L with |I|δ < 1) tends to 0, so it leaves room for an error as small as one likes. -/
theorem bound_fades {a : ℝ} (h0 : 0 ≤ a) (h1 : a < 1) : Filter.Tendsto (fun L : ℕ => a^L) Filter.atTop (nhds 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one h0 h1
end Fade
#print axioms Fade.no_universal_state
#print axioms Fade.μ_pos
#print axioms Fade.lasts
#print axioms Fade.upper
#print axioms Fade.lower
