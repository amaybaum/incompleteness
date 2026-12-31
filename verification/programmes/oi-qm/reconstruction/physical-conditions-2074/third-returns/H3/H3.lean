-- Local pair rule: only eight allowed configurations are used; values in any commutative ring.
-- K = allowed configurations. The total is only assumed on K.
theorem local_pair_rule {M R : Type} [Lean.Grind.CommRing R] (add : M → M → M)
    (sw : ∀ x y z, add (add x y) z = add (add x z) y)
    (K : M → Prop) (OnlyA OnlyB : M → Prop) (g h : M → R)
    (total : ∀ c p q, OnlyA p → OnlyB q → K c → K (add c p) → K (add c q) → K (add (add c p) q) →
      (g (add (add c p) q) + h (add (add c p) q)) - (g (add c p) + h (add c p))
        - (g (add c q) + h (add c q)) + (g c + h c) = 0)
    (c d p q : M) (hp : OnlyA p) (hq : OnlyB q)
    (dark : ∀ e, K e → K (add e d) → h (add e d) = h e)
    (k0 : K c) (k1 : K (add c p)) (k2 : K (add c q)) (k3 : K (add (add c p) q))
    (k4 : K (add c d)) (k5 : K (add (add c d) p)) (k6 : K (add (add c d) q))
    (k7 : K (add (add (add c d) p) q)) :
    g (add (add (add c d) p) q) - g (add (add c d) p) - g (add (add c d) q)
      - g (add (add c p) q) + g (add c d) + g (add c p) + g (add c q) - g c = 0 := by
  have t1 := total c p q hp hq k0 k1 k2 k3
  have t2 := total (add c d) p q hp hq k4 k5 k6 k7
  have e1 : add (add (add c d) p) q = add (add (add c p) q) d := by
    rw [sw c d p, sw (add c p) d q]
  have h1 : h (add (add (add c d) p) q) = h (add (add c p) q) := by
    rw [e1]; exact dark _ k3 (e1 ▸ k7)
  have h2 : h (add (add c d) p) = h (add c p) := by
    rw [sw c d p]; exact dark _ k1 (sw c d p ▸ k5)
  have h3 : h (add (add c d) q) = h (add c q) := by
    rw [sw c d q]; exact dark _ k2 (sw c d q ▸ k6)
  have h4 := dark c k0 k4
  grind

-- On an integer shell a^2+b^2 = N0 the exceptional parity term is constant.
theorem shell_parity (a b : Int) : (a+b) % 2 = (a*a+b*b) % 2 := by
  have ha : a % 2 = 0 ∨ a % 2 = 1 := by omega
  have hb : b % 2 = 0 ∨ b % 2 = 1 := by omega
  rcases ha with ha | ha <;> rcases hb with hb | hb <;>
    simp [Int.add_emod, Int.mul_emod, ha, hb]

-- Full beams alone do not suffice: x = s^2, y = t^2, x + y = 1.
theorem full_beam_only (x y : Int) (n : Int) (h : x + y = n) :
    x*x + (2*n*y - y*y) = n*n := by subst h; grind
#print axioms local_pair_rule
#print axioms shell_parity
#print axioms full_beam_only
