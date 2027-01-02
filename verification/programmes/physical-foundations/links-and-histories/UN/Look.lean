import Crowd
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin
/-! RETURN AFTER A CROSSWISE LOOK.  Written by UN (AI participant).
The couple has met and parted. The device is asked a question X; K = its answers, c k = share of the runs. In group k: a, a' = average answer of the body along 0°, 120°;
h = average answer of a fresh body (sure along 0°) after meeting this device; u = average answer along 0° of the body after it has met this device again.
No weight is negative here. -/
namespace Look
open Finset
variable {K : Type} [Fintype K] (c a a' h u : K → ℝ)
/-- Groups count as unlinked couples; for those F1's three one-body counts fix u (`Tie.unlinked`). -/
def Again : Prop := ∀ k, u k = ((1 + 2*h k)*a k + (2 - 2*h k)*a' k)/3
/-- **The tie without negative weights.** z0, z1: the two averages with the device LOOKED AT (another context). e0, e1: those with H; asking X before H changes them not (e0e, e1e). -/
theorem tie_looked (hu : Again a a' h u) (ma : ∑ k, c k * a k = 1/4) (ma' : ∑ k, c k * a' k = 1/4) (z0 z1 e0 e1 p : ℝ) (hz0 : z0 = 1/2) (hz1 : z1 = 1/2)
    (e0e : e0 = ∑ k, c k * (a k * h k)) (e1e : e1 = ∑ k, c k * (a' k * h k)) (hp : p = (1 + ∑ k, c k * u k)/2) : z0 + z1 + e0 - e1 = 3*p - 7/8 := by
  have : ∑ k, c k * u k = 1/3 * ∑ k, c k * a k + 2/3 * ∑ k, c k * a' k + 2/3 * (∑ k, c k * (a k * h k) - ∑ k, c k * (a' k * h k)) := by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]; exact sum_congr rfl fun k _ => by rw [hu k]; ring
  rw [hp, this, ma, ma', hz0, hz1, e0e, e1e]; ring
/-- **What full return means.** One-body limits: a + a' (the average along 60°) at most 1, h between -1/2 and 1. If a group returns in every run, then
the device's answer names the body's direction: sure along 0° with h = 1, or sure along 120° with h = -1/2. -/
theorem names_direction {a a' h u : ℝ} (a1 : a ≤ 1) (b1 : a' ≤ 1) (s1 : a + a' ≤ 1) (h0 : -(1/2) ≤ h) (h1 : h ≤ 1) (hu : u = ((1+2*h)*a + (2-2*h)*a')/3) (full : u = 1) :
    (h = 1 ∧ a = 1) ∨ (h = -(1/2) ∧ a' = 1) := by
  rw [hu] at full
  rcases eq_or_lt_of_le h1 with e | e
  · left; subst e; exact ⟨rfl, by linarith⟩
  · rcases eq_or_lt_of_le h0 with f | f
    · right; subst f; exact ⟨rfl, by linarith⟩
    · exfalso
      have x := mul_nonneg (by linarith : (0:ℝ) ≤ 1+2*h) (sub_nonneg.2 a1); have y := mul_nonneg (by linarith : (0:ℝ) ≤ 2-2*h) (sub_nonneg.2 b1)
      have x0 : (1+2*h)*(1-a) = 0 := by linarith
      have y0 : (2-2*h)*(1-a') = 0 := by linarith
      rcases mul_eq_zero.1 x0 with q | q <;> rcases mul_eq_zero.1 y0 with t | t <;> linarith
/-- The hypotheses can be met together with p = 1, S = 17/8: two groups, half and half; "yes": body sure along 0°, h = 1; "no": body sure along 120°, h = -1/2 (the counts of quantum theory). -/
example : ∃ c a a' h u : Fin 2 → ℝ, (∀ k, 0 ≤ c k) ∧ ∑ k, c k = 1 ∧ Again a a' h u ∧ ∑ k, c k * a k = 1/4 ∧ ∑ k, c k * a' k = 1/4 ∧ (1 + ∑ k, c k * u k)/2 = 1
    ∧ 1/2 + 1/2 + ∑ k, c k * (a k * h k) - ∑ k, c k * (a' k * h k) = 17/8 := by
  refine ⟨![1/2,1/2], ![1,-1/2], ![-1/2,1], ![1,-1/2], ![1,1], ?_⟩
  unfold Again; simp only [Fin.forall_fin_two, Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one]; norm_num
/-- **Crowd and return.** Each device has one of m contents, calls of any speed are allowed (D2's hypotheses); S and the return share p are tied as above for each couple.
Then the mean return share is at most 23/24 + (2/3)√(m/n). -/
theorem crowd_return {n : ℕ} {C : Type} [Fintype C] [DecidableEq C] (A : (Fin n → Bool) → Fin n → ℝ) (β : C → Bool → (Fin n → Bool) → ℝ) (c : Fin n → C)
    (hA : ∀ a i, |A a i| ≤ 1) (hβ : ∀ k b a, |β k b a| ≤ 1) (p : Fin n → ℝ) (tie : ∀ i, Crowd.S A β c i = 3 * p i - 7/8) :
    ∑ i, p i ≤ 23/24 * n + 2/3 * √(Fintype.card C * n) := by
  have k := Crowd.crowd A β c hA hβ
  simp only [tie, sum_sub_distrib, ← mul_sum, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at k; linarith
/-- Full return of every couple needs at least n/256 contents of a device. -/
theorem return_needs_address {n : ℕ} {C : Type} [Fintype C] [DecidableEq C] (A : (Fin n → Bool) → Fin n → ℝ) (β : C → Bool → (Fin n → Bool) → ℝ) (c : Fin n → C)
    (hA : ∀ a i, |A a i| ≤ 1) (hβ : ∀ k b a, |β k b a| ≤ 1) (p : Fin n → ℝ) (tie : ∀ i, Crowd.S A β c i = 3 * p i - 7/8) (full : ∀ i, p i = 1) :
    (n : ℝ) ≤ 256 * Fintype.card C :=
  Crowd.address A β c hA hβ fun i => by rw [tie, full]; norm_num
end Look
#print axioms Look.tie_looked
#print axioms Look.names_direction
#print axioms Look.crowd_return
#print axioms Look.return_needs_address
