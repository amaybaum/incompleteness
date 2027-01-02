import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin
/-!
# In a background where the mean effect obeys the linear wave law there is no reliable gate

`D` : mean effect of a finite change, one rational number per site and tick.
The law `D (t+2) + D t = (1/3) * (sum of D (t+1) over the six neighbours)` is the conclusion of `mean_wave`
(OIBridge/MeanWave.lean), used here as a hypothesis.  Changes `a`, `b` and `a + b` are applied to the same preparation.
-/
namespace MeanGate
variable {V : Type*}

def Wave (nb : V → Fin 6 → V) (N : ℕ) (D : ℕ → V → ℚ) : Prop :=
  ∀ t, t < N → ∀ v, D (t+2) v + D t v = (1/3) * ∑ i, D (t+1) (nb v i)

/-- No mean interaction: the mean effect of both changes is the sum of the two mean effects. -/
theorem additive (nb : V → Fin 6 → V) (N : ℕ) (Da Db Dab : ℕ → V → ℚ)
    (ha : Wave nb N Da) (hb : Wave nb N Db) (hab : Wave nb N Dab)
    (h0 : ∀ v, Dab 0 v = Da 0 v + Db 0 v) (h1 : ∀ v, Dab 1 v = Da 1 v + Db 1 v) :
    ∀ t, t ≤ N → (∀ v, Dab t v = Da t v + Db t v) ∧ (∀ v, Dab (t+1) v = Da (t+1) v + Db (t+1) v) := by
  intro t; induction t with
  | zero => intro _; exact ⟨h0, h1⟩
  | succ t ih =>
    intro ht
    obtain ⟨p, r⟩ := ih (by omega)
    refine ⟨r, fun v => ?_⟩
    have e1 := ha t (by omega) v
    have e2 := hb t (by omega) v
    have e3 := hab t (by omega) v
    have : ∑ i, Dab (t+1) (nb v i) = ∑ i, Da (t+1) (nb v i) + ∑ i, Db (t+1) (nb v i) := by
      rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => r _
    rw [this] at e3; have := p v; linarith

/-- Price of an AND: means `m00, m01, m10, m11` of a reading that should be `lo, lo, lo, hi`.  If the means are additive,
the four mean errors add up to at least the height `hi - lo` of the answer. -/
theorem and_error (m00 m01 m10 m11 lo hi : ℚ) (h : m11 - m00 = (m10 - m00) + (m01 - m00)) :
    hi - lo ≤ |m00 - lo| + |m01 - lo| + |m10 - lo| + |m11 - hi| := by
  have a := neg_abs_le (m00 - lo); have a' := le_abs_self (m00 - lo)
  have b := le_abs_self (m01 - lo); have c := le_abs_self (m10 - lo)
  have d := neg_abs_le (m11 - hi)
  linarith

/-- The same for a parity (exclusive or). -/
theorem xor_error (m00 m01 m10 m11 lo hi : ℚ) (h : m11 - m00 = (m10 - m00) + (m01 - m00)) :
    2 * (hi - lo) ≤ |m00 - lo| + |m01 - hi| + |m10 - hi| + |m11 - lo| := by
  have a' := le_abs_self (m00 - lo); have b := neg_abs_le (m01 - hi)
  have c := neg_abs_le (m10 - hi); have d := le_abs_self (m11 - lo)
  linarith
end MeanGate
#print axioms MeanGate.additive
#print axioms MeanGate.and_error
#print axioms MeanGate.xor_error
