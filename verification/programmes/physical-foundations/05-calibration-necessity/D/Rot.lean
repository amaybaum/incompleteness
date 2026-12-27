/- Two transitions (w,0) and (w',n) of a portable probe at three horizons with different O_i; a_i free at each horizon. -/
theorem quad (A B C x y z : Rat) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
  (h1 : A*x*x + B*x + C = 0) (h2 : A*y*y + B*y + C = 0) (h3 : A*z*z + B*z + C = 0) :
  A = 0 ∧ B = 0 ∧ C = 0 := by
  have p : (x-y)*(A*(x+y)+B) = 0 := by grind
  have q : (x-z)*(A*(x+z)+B) = 0 := by grind
  have p' : A*(x+y)+B = 0 := by grind
  have q' : A*(x+z)+B = 0 := by grind
  have r : A*(y-z) = 0 := by grind
  have a : A = 0 := by grind
  refine ⟨a, ?_, ?_⟩ <;> grind
theorem three_rotations (e l e' l' w w' n x y z a b c : Rat)
  (hw : w ≠ 0) (hn : n ≠ 0) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
  (h1 : e - x*l = a*w) (h2 : e - y*l = b*w) (h3 : e - z*l = c*w)
  (k1 : e' - x*l' = a*(w' - n*x)) (k2 : e' - y*l' = b*(w' - n*y)) (k3 : e' - z*l' = c*(w' - n*z)) :
  a = b ∧ b = c ∧ l = 0 ∧ e = a*w ∧ e' = a*w' ∧ l' = a*n := by
  have q1 : (l*n)*x*x + (w*l' - e*n - l*w')*x + (e*w' - w*e') = 0 := by grind
  have q2 : (l*n)*y*y + (w*l' - e*n - l*w')*y + (e*w' - w*e') = 0 := by grind
  have q3 : (l*n)*z*z + (w*l' - e*n - l*w')*z + (e*w' - w*e') = 0 := by grind
  obtain ⟨A, B, C⟩ := quad _ _ _ x y z hxy hxz hyz q1 q2 q3
  have hl : l = 0 := by grind
  subst hl
  have ha : (a-b)*w = 0 := by grind
  have hb : (b-c)*w = 0 := by grind
  have ab : a = b := by grind
  have bc : b = c := by grind
  refine ⟨ab, bc, rfl, by grind, ?_, ?_⟩
  · have : w*(e' - a*w') = 0 := by grind
    grind
  · have : w*(l' - a*n) = 0 := by grind
    grind
/- Two horizons don't suffice: different scales 1 and 2, same probe. -/
theorem two_not_enough : ∃ e l e' l' : Rat,
  e - 0*l = 1*1 ∧ e - 1*l = 2*1 ∧ e' - 0*l' = 1*(3 - 1*0) ∧ e' - 1*l' = 2*(3 - 1*1) := ⟨1, -1, 3, -1, by grind⟩
#print axioms three_rotations
#print axioms two_not_enough
