/-- CHSH with A's settings c*Z+s*X, c*Z-s*X and device records e,g, for any linear pair statistic -/
theorem chsh_form {R : Type} [Lean.Grind.CommRing R] (c s Ze Xe Zg Xg : R) :
  (c*Ze+s*Xe) + (c*Ze-s*Xe) + (c*Zg+s*Xg) - (c*Zg-s*Xg) = 2*c*Ze + 2*s*Xg := by grind
/-- coins between two silent choices are silent: no new constraint -/
theorem coin {R : Type} [Lean.Grind.CommRing R] (l a b k : R) (h1 : a = k) (h2 : b = k) :
  l*a + (1-l)*b = k := by grind
/-- V=3/4, c=4/5, s=3/5: 2(c+sV)=5/2 > 2, scaled by 20 -/
theorem example_value : 2*(4*4 + 3*3) = (50:Int) ∧ (50:Int) > 2*20 := by decide
#print axioms chsh_form
#print axioms coin
#print axioms example_value
