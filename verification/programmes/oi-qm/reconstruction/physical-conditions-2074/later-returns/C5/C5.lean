/-- a mixture that is certain has only certain parts (integer weights, bias bound N) -/
theorem certain_parts (m n a b N : Int) (hm : 0 < m) (hn : 0 < n) (ha : a ≤ N) (hb : b ≤ N)
  (h : m*a + n*b = (m+n)*N) : a = N ∧ b = N := by
  have h1 : 0 ≤ m*(N-a) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ n*(N-b) := Int.mul_nonneg (by omega) (by omega)
  have h3 : m*(N-a) + n*(N-b) = 0 := by grind
  have z1 : m*(N-a) = 0 := by omega
  have z2 : n*(N-b) = 0 := by omega
  have := Int.mul_eq_zero.mp z1
  have := Int.mul_eq_zero.mp z2
  omega
#print axioms certain_parts
