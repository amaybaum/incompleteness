-- Pair rule without fields, amplitudes or a merging rule.
-- M: source configurations, + : switching on together (order-free). g,h arbitrary.
theorem operational_pair_rule_ring {M V : Type} [Lean.Grind.CommRing V] (add : M → M → M)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (comm : ∀ a b, add a b = add b a)
    (g h : M → V) (OnlyA OnlyB : M → Prop)
    (total : ∀ c p q, OnlyA p → OnlyB q →
      (g (add (add c p) q) + h (add (add c p) q)) - (g (add c p) + h (add c p))
        - (g (add c q) + h (add c q)) + (g c + h c) = 0)
    (viaA : ∀ s, ∃ p, OnlyA p ∧ ∀ c, g (add c s) = g (add c p))
    (viaB : ∀ s, ∃ q, OnlyB q ∧ ∀ c, g (add c s) = g (add c q))
    (viaDark : ∀ s, ∃ d, (∀ c, h (add c d) = h c) ∧ ∀ c, g (add c s) = g (add c d))
    (c r s t : M) :
    g (add (add (add c r) s) t) - g (add (add c r) s) - g (add (add c r) t)
      - g (add (add c s) t) + g (add c r) + g (add c s) + g (add c t) - g c = 0 := by
  obtain ⟨d, hd, gd⟩ := viaDark r
  obtain ⟨p, hp, gp⟩ := viaA s
  obtain ⟨q, hq, gq⟩ := viaB t
  have sw : ∀ x y z, add (add x y) z = add (add x z) y := by
    intro x y z; rw [assoc, comm y z, ← assoc]
  have t1 := total c p q hp hq
  have t2 := total (add c d) p q hp hq
  have h1 : h (add (add (add c d) p) q) = h (add (add c p) q) := by
    rw [sw c d p, sw (add c p) d q, hd]
  have h2 : h (add (add c d) p) = h (add c p) := by rw [sw c d p, hd]
  have h3 : h (add (add c d) q) = h (add c q) := by rw [sw c d q, hd]
  have h4 := hd c
  have g1 : g (add (add (add c r) s) t) = g (add (add (add c d) p) q) := by
    rw [gq, sw (add c r) s q, gp, sw (add c r) q p, sw c r p, sw (add c p) r q, gd,
        sw (add c p) q d, sw c p d]
  have g2 : g (add (add c r) s) = g (add (add c d) p) := by
    rw [gp, sw c r p, gd, sw c p d]
  have g3 : g (add (add c r) t) = g (add (add c d) q) := by
    rw [gq, sw c r q, gd, sw c q d]
  have g4 : g (add (add c s) t) = g (add (add c p) q) := by
    rw [gq, sw c s q, gp, sw c q p]
  have g5 := gd c
  have g6 := gp c
  have g7 := gq c
  clear viaA viaB viaDark total hd gd gp gq sw assoc comm
  grind
-- H1: eight-point theorem. Fields in any commutative ring, responses in Int, no regularity.
theorem no_third_order_ring {R V : Type} [Lean.Grind.CommRing R] [Lean.Grind.CommRing V]
    (g h k l : R → V) (u v w z : R)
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
  clear cons
  grind

-- H1': with u, v and the determinant invertible: every third-order term vanishes.
theorem pair_rule_ring {R V : Type} [Lean.Grind.CommRing R] [Lean.Grind.CommRing V]
    (g h k l : R → V) (u v w z u' v' d' : R)
    (hu : u*u' = 1) (hv : v*v' = 1) (hd : (u*z-v*w)*d' = 1)
    (cons : ∀ a b, g (u*a+v*b) + h (w*a+z*b) = k a + l b) (a b c : R) :
    g (a+b+c) - g (a+b) - g (a+c) - g (b+c) + g a + g b + g c - g 0 = 0 := by
  have t := no_third_order_ring g h k l u v w z cons (d'*a) (u'*b) (v'*c)
  rw [show (u*z-v*w)*(d'*a) = a by grind, show u*(u'*b) = b by grind,
      show v*(v'*c) = c by grind] at t
  exact t

#print axioms operational_pair_rule_ring
#print axioms pair_rule_ring
