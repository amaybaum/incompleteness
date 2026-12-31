-- Pair rule without fields, amplitudes or a merging rule.
-- M: source configurations, + : switching on together (order-free). g,h arbitrary.
theorem operational_pair_rule {M : Type} (add : M → M → M)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (comm : ∀ a b, add a b = add b a)
    (g h : M → Int) (OnlyA OnlyB : M → Prop)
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
  omega

-- One triple, eight settings, with errors: darkness error e (4 comparisons), total error f.
theorem finite_check (g h : Bool → Bool → Bool → Int) (e f : Int)
    (dark : ∀ y z, -e ≤ h true y z - h false y z ∧ h true y z - h false y z ≤ e)
    (tot : ∀ F : Bool → Bool → Bool → Int, (∀ x y z, F x y z = g x y z + h x y z) →
      -f ≤ F true true true - F true true false - F true false true - F false true true
          + F true false false + F false true false + F false false true - F false false false ∧
      F true true true - F true true false - F true false true - F false true true
          + F true false false + F false true false + F false false true - F false false false ≤ f) :
    let D := (g true true true - g true true false - g true false true - g false true true
          + g true false false + g false true false + g false false true - g false false false);
    -(f + 4*e) ≤ D ∧ D ≤ f + 4*e := by
  have t := tot (fun x y z => g x y z + h x y z) (fun _ _ _ => rfl)
  have a := dark true true
  have b := dark true false
  have c := dark false true
  have d := dark false false
  simp only at t ⊢
  omega

-- Conserved and nonnegative but not dark: third order 36.
theorem quartic_conserved (a b : Int) :
    (a*a-b*b)*(a*a-b*b) + 2*(a*a)*(b*b) = a*a*(a*a) + b*b*(b*b) := by grind
#print axioms operational_pair_rule
#print axioms finite_check
#print axioms quartic_conserved
