/-- d=3: p,q,r = squares of the three coefficients of J⊗B, B⊗J, J⊗J -/
theorem d3 (p q r : Int) (hr : 0 ≤ r) (h1 : 0 ≤ p - q - r) (h2 : 0 ≤ q - p - r) : r = 0 ∧ p = q := by omega
#print axioms d3
