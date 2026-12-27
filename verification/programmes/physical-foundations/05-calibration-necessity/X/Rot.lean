/- X7: one transition at two rotating horizons. eta-side slope b/k, thermal slope a*b/k, cancelled already. -/
theorem rotation_splits (a e l w n O₁ O₂ : Rat) (hO : O₁ ≠ O₂)
    (h₁ : e - O₁ * l = a * (w - n * O₁)) (h₂ : e - O₂ * l = a * (w - n * O₂)) :
    e = a * w ∧ l = a * n := by
  have h : (O₁ - O₂) * (l - a * n) = 0 := by grind
  have hl : l = a * n := by grind
  exact ⟨by grind, hl⟩
/-- One horizon alone doesn't split them. -/
theorem one_horizon_not_enough : ∃ a e l w n O : Rat, e - O * l = a * (w - n * O) ∧ l ≠ a * n :=
  ⟨1, 3, 1, 2, 0, 1, by grind, by grind⟩
#print axioms rotation_splits
#print axioms one_horizon_not_enough
