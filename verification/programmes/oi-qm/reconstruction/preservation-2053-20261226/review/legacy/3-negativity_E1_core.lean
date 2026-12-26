/- 1. Parity core. p_st = weight of one hidden state under the start with a=s, b=t (known with certainty).
 x,y = the answers this hidden state gives to a and to b.  Equal mixtures (a+b invisible) force weight 0. -/
theorem parity_core (p00 p01 p10 p11 x y : Nat)
  (h00 : p00 ≠ 0 → x = 0 ∧ y = 0) (h01 : p01 ≠ 0 → x = 0 ∧ y = 1)
  (h10 : p10 ≠ 0 → x = 1 ∧ y = 0) (h11 : p11 ≠ 0 → x = 1 ∧ y = 1)
  (eqv : p00 + p11 = p01 + p10) : p00 = 0 ∧ p01 = 0 ∧ p10 = 0 ∧ p11 = 0 := by omega
/- assumptions other than the equivalence are met with non-zero weight -/
example : ∃ p00 p01 p10 p11 x y : Nat, (p00 ≠ 0 → x = 0 ∧ y = 0) ∧ (p01 ≠ 0 → x = 0 ∧ y = 1) ∧
  (p10 ≠ 0 → x = 1 ∧ y = 0) ∧ (p11 ≠ 0 → x = 1 ∧ y = 1) ∧ p00 + p11 ≠ p01 + p10 :=
  ⟨1,0,0,0,0,0, by omega⟩
/- 2. Noisy form, pointwise: a,b known with bias; x,y = ±1. Score ≤ mass. -/
theorem score_core (p00 p01 p10 p11 : Nat) (x y : Int) (hx : x = 1 ∨ x = -1) (hy : y = 1 ∨ y = -1)
  (eqv : p00 + p11 = p01 + p10) :
  2 * (p00*(x+y) + p01*(x-y) + p10*(y-x) - p11*(x+y)) ≤ 2 * (p00 + p01 + p10 + p11) := by
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> omega
/- 3. Two cells, q=3: values additive on commuting pairs, zero on the four axes, vanish on cell 1. -/
def w (u v : Int × Int × Int × Int) : Int := u.1*v.2.1 - u.2.1*v.1 + u.2.2.1*v.2.2.2 - u.2.2.2*v.2.2.1
theorem two_cells (f : Int → Int → Int → Int → Int)
  (add : ∀ a b c d a' b' c' d', w (a,b,c,d) (a',b',c',d') = 0 →
     (f (a+a') (b+b') (c+c') (d+d') - f a b c d - f a' b' c' d') % 3 = 0)
  (e1 : ∀ a, f a 0 0 0 % 3 = 0) (f1 : ∀ b, f 0 b 0 0 % 3 = 0)
  (e2 : ∀ c, f 0 0 c 0 % 3 = 0) (f2 : ∀ d, f 0 0 0 d % 3 = 0) (a b : Int) : f a b 0 0 % 3 = 0 := by
  have A := add a 0 a 0 0 b 0 (-b) (by simp [w]; grind)
  have B := add a 0 (-a) 0 0 b 0 b (by simp [w]; grind)
  have A1 := add a 0 0 0 0 0 a 0 (by simp [w])
  have A2 := add 0 b 0 0 0 0 0 (-b) (by simp [w])
  have B1 := add a 0 0 0 0 0 (-a) 0 (by simp [w])
  have B2 := add 0 b 0 0 0 0 0 b (by simp [w])
  have C := add a b 0 0 0 0 a (-b) (by simp [w])
  have D := add a b 0 0 0 0 (-a) b (by simp [w])
  have E := add 0 0 a (-b) 0 0 (-a) b (by simp [w]; grind)
  have := e1 a; have := f1 b; have := e2 a; have := e2 (-a); have := f2 b; have := f2 (-b); have := e1 0
  simp at *
  have z : a + -a = 0 := by omega
  have z' : -b + b = 0 := by omega
  rw [z, z'] at E
  omega
example : ∃ f : Int → Int → Int → Int → Int, (∀ a b c d a' b' c' d', w (a,b,c,d) (a',b',c',d') = 0 →
     (f (a+a') (b+b') (c+c') (d+d') - f a b c d - f a' b' c' d') % 3 = 0) ∧ (∀ a, f a 0 0 0 % 3 = 0) :=
  ⟨fun _ b _ _ => b, by intros; simp; omega, by simp⟩
#print axioms parity_core
#print axioms score_core
#print axioms two_cells
