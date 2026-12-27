/-- zero-sum triples give the same total => additive (heart of Theorem A) -/
theorem additive_of_triples {V W : Type} [Lean.Grind.CommRing V] [Lean.Grind.CommRing W] (F : V → W)
  (h0 : F 0 = 0) (h : ∀ u v w : V, u + v + w = 0 → F u + F v + F w = 0) (u v : V) :
  F (u + v) = F u + F v := by
  have h1 := h u v (-(u+v)) (by grind)
  have h2 := h (u+v) (-(u+v)) 0 (by grind)
  grind
/-- joint record of both Bob readings: CHSH <= 2 pointwise -/
theorem joint_record : ∀ a0 a1 b0 b1 : Bool,
  let s := fun p q : Bool => if p = q then (1:Int) else -1
  s a0 b0 + s a0 b1 + s a1 b0 - s a1 b1 ≤ 2 := by decide
/-- hexagon coset (values doubled): pairs and regular triples silent -/
def hx : Fin 6 → Int := fun i => [2,1,-1,-2,-1,1][i.val]!
theorem hexagon : ∀ j : Fin 6, hx j + hx (j+3) = 0 ∧ hx j + hx (j+2) + hx (j+4) = 0 := by decide
#print axioms additive_of_triples
#print axioms joint_record
#print axioms hexagon
