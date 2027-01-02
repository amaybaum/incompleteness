/- Stage 2. Twists in units in which a quarter turn is 1 after scaling; whole numbers stand for fine steps. -/
/-- Like bodies, one weight w ≠ 0 each. If a pair contact keeps the weighted total, the two twists are opposite. -/
theorem like_weights (w k k' : Int) (hw : w ≠ 0) (h : w*k + w*k' = 0) : k' = -k := by
  have e : w * (k + k') = 0 := by rw [Int.mul_add]; exact h
  rcases Int.mul_eq_zero.mp e with h | h
  · exact absurd h hw
  · omega

/-- Three bodies. d1, d2: remainders, at most Q (a quarter turn) in size. A share l/n of each goes to the partner, 2l ≥ n.
    The last body then misses its exact place by less than or at most a quarter turn, so its answer is right (at the edge: a tie). -/
theorem half_is_enough (Q d1 d2 l n : Int) (a : -Q ≤ d1) (b : d1 ≤ Q) (c : -Q ≤ d2) (d : d2 ≤ Q) (hl : l ≤ n) (h : n ≤ 2*l) :
    -(n*Q) ≤ (n-l)*(d1+d2) ∧ (n-l)*(d1+d2) ≤ n*Q := by
  have hk : 0 ≤ n - l := by omega
  have hQ : 0 ≤ Q := by omega
  have u := Int.mul_le_mul_of_nonneg_left (show d1+d2 ≤ 2*Q by omega) hk
  have v := Int.mul_le_mul_of_nonneg_left (show -(2*Q) ≤ d1+d2 by omega) hk
  have w := Int.mul_le_mul_of_nonneg_right (show 2*(n-l) ≤ n by omega) hQ
  have e : (n-l)*(2*Q) = 2*(n-l)*Q := by grind
  have f : (n-l)*(-(2*Q)) = -(2*(n-l)*Q) := by grind
  omega

/-- A pair whose settled single answers give XX·YY·ZZ = -1. A contact reads XZ rightly and leaves XZ·YY·ZX = +1, as the odd sign
    demands. Then in this very run YY or ZX is changed. -/
theorem must_change (x1 y1 z1 x2 y2 z2 b c : Int) (h : (x1*x2)*(y1*y2)*(z1*z2) = -1) (k : (x1*z2)*b*c = 1) :
    b ≠ y1*y2 ∨ c ≠ z1*x2 := by
  by_cases hb : b = y1*y2
  · right; intro hc; subst hb; subst hc
    have : (x1*z2)*(y1*y2)*(z1*x2) = (x1*x2)*(y1*y2)*(z1*z2) := by grind
    omega
  · exact Or.inl hb
#print axioms like_weights
#print axioms half_is_enough
#print axioms must_change
