-- D3 core. One cell, q = 3, symmetric product table p ⊗ r; o = odds of a wrong x-value, b = y-sharpness.
-- Rationals written as n/d with d > 0 (no Mathlib). f(t) = (1-t)/(1+2t).
-- (1) y-agree acts on o through h = f ∘ square ∘ f, and h(n/d) = n(2d+n)/(d^2+2n^2):
theorem h_num (d n : Int) : (d+2*n)*(d+2*n) - (d-n)*(d-n) = 3*(n*(2*d+n)) := by grind
theorem h_den (d n : Int) : (d+2*n)*(d+2*n) + 2*((d-n)*(d-n)) = 3*(d*d+2*(n*n)) := by grind
-- (2) the quantum edge: largest entry p0*r0 = 1/((1+2o)) * (1+2b)/3 ; p0 r0 ≤ 1/3 iff o ≥ b (o = n/d, b = m/d):
theorem edge (d n m : Int) (hd : 0 < d) : (d + 2*m) ≤ (d + 2*n) ↔ m ≤ n := by omega
-- (3) psd of the 2x2 even block: (o+b) - 2 b^2 o^2 ≥ 0, cleared: d^3(n+m) - 2 m^2 n^2 ≥ 0 for 0 ≤ n,m ≤ d
theorem block (d n m : Int) (h1 : 0 ≤ n) (h2 : n ≤ d) (h3 : 0 ≤ m) (h4 : m ≤ d) :
    0 ≤ d*d*d*(n+m) - 2*(m*m)*(n*n) := by
  have a : m*n ≤ d*n := Int.mul_le_mul_of_nonneg_right h4 h1
  have b : m*n ≤ m*d := Int.mul_le_mul_of_nonneg_left h2 h3
  have c : 0 ≤ m*n := Int.mul_nonneg h3 h1
  have e : (m*n)*(m*n) ≤ (d*n)*(m*d) := Int.mul_le_mul a b c (by omega)
  have g : 0 ≤ d*d*(d*n + d*m - 2*(n*m)) := by
    have : 0 ≤ d*n + d*m - 2*(n*m) := by
      have := Int.mul_nonneg (show 0 ≤ d - m by omega) h1
      have := Int.mul_nonneg (show 0 ≤ d - n by omega) h3
      grind
    exact Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) this
  grind
-- example meeting the hypotheses: o = 1/5, b = 2/5 (beyond the edge, grows natively); and o = 2/5, b = 1/5 (quantum)
example : (5 + 2*2) > (5 + 2*1) := by decide
example : 0 ≤ (5:Int)*5*5*(1+2) - 2*(2*2)*(1*1) := by decide
#print axioms h_num
#print axioms block
