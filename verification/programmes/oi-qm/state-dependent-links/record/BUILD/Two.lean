import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Data.Real.Basic
/-- One half with two definite digits: chances q i j of (x+a, p+a); means of x, p and of the sum y. -/
theorem half (q00 q01 q10 q11 : ℝ) (h0 : 0 ≤ q00) (h1 : 0 ≤ q01) (h2 : 0 ≤ q10) (h3 : 0 ≤ q11) (hs : q00+q01+q10+q11=1) :
    (q00+q01-q10-q11)+(q00-q01+q10-q11) ≤ 1+(q00-q01-q10+q11) ∧
    (q00+q01-q10-q11)-(q00-q01+q10-q11) ≤ 1-(q00-q01-q10+q11) := by
  constructor <;> linarith
/-- E00+E01 ≤ 1+e0, E10-E11 ≤ 1-e1, joint answers of two equal independent pairs e_s * e_t. No signal: S ≤ 2. -/
theorem two_pairs (E00 E01 E10 E11 e0 e1 : ℝ) (ha : E00+E01 ≤ 1+e0) (hb : E10-E11 ≤ 1-e1)
    (n1 : e0*e0 = e0*e1) (n2 : e1*e1 = e0*e1) : E00+E01+E10-E11 ≤ 2 := by
  have : (e0-e1)^2 = 0 := by nlinarith
  have : e0-e1 = 0 := by simpa using this
  linarith
/-- With signals: one of the two differences of the joint mean is at least (S-2)^2/2 (chance: (S-2)^2/4). -/
theorem two_pairs_signal (E00 E01 E10 E11 e0 e1 d : ℝ) (ha : E00+E01 ≤ 1+e0) (hb : E10-E11 ≤ 1-e1)
    (hS : 2 ≤ E00+E01+E10-E11) (n1 : e0*e0 - e0*e1 ≤ d) (n2 : e1*e1 - e0*e1 ≤ d) :
    (E00+E01+E10-E11-2)^2 ≤ 2*d := by
  nlinarith [mul_self_nonneg (e0-e1), mul_nonneg (sub_nonneg.2 hS) (sub_nonneg.2 hS)]
#print axioms two_pairs_signal
#print axioms half
