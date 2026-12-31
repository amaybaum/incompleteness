/- D5: two rotation rates, own scale at each horizon, and a wave n = 0 that carries no angular momentum. -/
theorem two_rotations_reflection (e w e' l w' n x y a b : Rat) (hw : w ≠ 0) (hxy : x ≠ y)
    (h1 : e = a * w) (h2 : e = b * w)
    (k1 : e' - x * l = a * (w' - n * x)) (k2 : e' - y * l = b * (w' - n * y)) :
    a = b ∧ e' = a * w' ∧ l = a * n := by
  have p : (a - b) * w = 0 := by grind
  have ab : a = b := by grind
  subst ab
  have q : (x - y) * (l - a * n) = 0 := by grind
  have hl : l = a * n := by grind
  exact ⟨rfl, by grind, hl⟩
#print axioms two_rotations_reflection
