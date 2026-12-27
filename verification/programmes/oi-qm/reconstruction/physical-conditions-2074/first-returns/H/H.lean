-- H1: eight-point theorem. Fields in any commutative ring, responses in Int, no regularity.
theorem no_third_order {R : Type} [Lean.Grind.CommRing R]
    (g h k l : R → Int) (u v w z : R)
    (cons : ∀ a b, g (u*a+v*b) + h (w*a+z*b) = k a + l b) (x y r : R) :
    g ((u*z-v*w)*x + u*y + v*r) - g ((u*z-v*w)*x + u*y) - g ((u*z-v*w)*x + v*r)
      - g (u*y + v*r) + g ((u*z-v*w)*x) + g (u*y) + g (v*r) - g 0 = 0 := by
  have e1 := cons (z*x+y) (-w*x+r)
  have e2 := cons (z*x+y) (-w*x)
  have e3 := cons (z*x) (-w*x+r)
  have e4 := cons y r
  have e5 := cons (z*x) (-w*x)
  have e6 := cons y 0
  have e7 := cons 0 r
  have e8 := cons 0 0
  rw [show u*(z*x+y)+v*(-w*x+r) = (u*z-v*w)*x+u*y+v*r by grind,
      show w*(z*x+y)+z*(-w*x+r) = w*y+z*r by grind] at e1
  rw [show u*(z*x+y)+v*(-w*x) = (u*z-v*w)*x+u*y by grind,
      show w*(z*x+y)+z*(-w*x) = w*y by grind] at e2
  rw [show u*(z*x)+v*(-w*x+r) = (u*z-v*w)*x+v*r by grind,
      show w*(z*x)+z*(-w*x+r) = z*r by grind] at e3
  rw [show u*(z*x)+v*(-w*x) = (u*z-v*w)*x by grind,
      show w*(z*x)+z*(-w*x) = 0 by grind] at e5
  rw [show u*y+v*0 = u*y by grind, show w*y+z*0 = w*y by grind] at e6
  rw [show u*0+v*r = v*r by grind, show w*0+z*r = z*r by grind] at e7
  rw [show u*0+v*0 = 0 by grind, show w*0+z*0 = 0 by grind] at e8
  omega

-- H1': with u, v and the determinant invertible: every third-order term vanishes.
theorem pair_rule {R : Type} [Lean.Grind.CommRing R]
    (g h k l : R → Int) (u v w z u' v' d' : R)
    (hu : u*u' = 1) (hv : v*v' = 1) (hd : (u*z-v*w)*d' = 1)
    (cons : ∀ a b, g (u*a+v*b) + h (w*a+z*b) = k a + l b) (a b c : R) :
    g (a+b+c) - g (a+b) - g (a+c) - g (b+c) + g a + g b + g c - g 0 = 0 := by
  have t := no_third_order g h k l u v w z cons (d'*a) (u'*b) (v'*c)
  rw [show (u*z-v*w)*(d'*a) = a by grind, show u*(u'*b) = b by grind,
      show v*(v'*c) = c by grind] at t
  exact t

-- H2: integer-field world, conserved and nonnegative, with third-order interference 4.
def gg (n : Int) : Int := n*n + n % 2
def hh (n : Int) : Int := n*n - n % 2
theorem int_conserved (a b : Int) : gg (a+b) + hh (a-b) = 2*(a*a) + 2*(b*b) := by
  unfold gg hh
  have : (a+b) % 2 = (a-b) % 2 := by omega
  grind
theorem int_third : gg 3 - 3*gg 2 + 3*gg 1 - gg 0 = 4 := by decide

-- H5: a perfect record kills the cross term when the response is a nonnegative quadratic.
theorem perfect_record (p c : Int) (pos : ∀ t : Int, 0 ≤ p + 2*t*c) : c = 0 := by
  have h1 := pos (p+1)
  have h2 := pos (-(p+1))
  have h0 := pos 0
  simp at h0
  rcases Int.lt_trichotomy c 0 with h | h | h
  · have : (p+1)*c ≤ (p+1)*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    grind
  · exact h
  · have : (p+1)*1 ≤ (p+1)*c := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    grind
#print axioms no_third_order
#print axioms pair_rule
#print axioms int_conserved
#print axioms int_third
#print axioms perfect_record
