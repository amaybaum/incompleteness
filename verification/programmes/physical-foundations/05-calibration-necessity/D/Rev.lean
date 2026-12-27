/- Reversal symmetry gives an exact pairing of i->j and j->i steps on ANY type (no finiteness; hr and hΘ already make φ one-to-one). -/
theorem rev_pair {X I : Type} (φ Θ : X → X) (v : X → I) (θ : I → I)
  (hΘ : ∀ x, Θ (Θ x) = x) (hr : ∀ x, φ (Θ (φ x)) = Θ x) (hv : ∀ x, v (Θ x) = θ (v x))
  (hθ : ∀ i, θ (θ i) = i) :
  (∀ x, Θ (φ (Θ (φ x))) = x) ∧
  (∀ x i j, v x = i → v (φ x) = j → v (Θ (φ x)) = θ j ∧ v (φ (Θ (φ x))) = θ i) := by
  refine ⟨fun x => by rw [hr, hΘ], fun x i j hi hj => ⟨by rw [hv, hj], by rw [hr, hv, hi]⟩⟩
/- An energy label is even, so it pairs without assuming even coarse states. -/
theorem rev_pair_energy {X E : Type} (φ Θ : X → X) (e : X → E)
  (hr : ∀ x, φ (Θ (φ x)) = Θ x) (he : ∀ x, e (Θ x) = e x) (x : X) :
  e (Θ (φ x)) = e (φ x) ∧ e (φ (Θ (φ x))) = e x := by
  refine ⟨he _, by rw [hr, he]⟩
/- A merging map with balanced flows: four states, classes {0,1},{2,3}; 0→2,1→0,2→0,3→2. -/
def f : Fin 4 → Fin 4 := fun x => if x = 0 then 2 else if x = 1 then 0 else if x = 2 then 0 else 2
def cls (x : Fin 4) : Bool := decide (x.val < 2)
def flow (a b : Bool) : Nat := ((List.finRange 4).filter (fun x => cls x == a && cls (f x) == b)).length
theorem merging_balanced : flow true false = 1 ∧ flow false true = 1 ∧ f 1 = f 2 := by decide
#print axioms rev_pair
#print axioms rev_pair_energy
#print axioms merging_balanced
