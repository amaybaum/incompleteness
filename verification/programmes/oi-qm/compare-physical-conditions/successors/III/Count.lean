import Std
namespace FiniteRead

/-- Cantor diagonal on *any* proposed code for an arc of questions. -/
abbrev Axis := Nat → Bool
theorem collision (f : Axis → Nat) : ∃ x y, x ≠ y ∧ f x = f y := by
  classical
  let g (n : Nat) : Axis := Classical.epsilon fun x => f x = n
  let d : Axis := fun n => !(g n n)
  have e : f (g (f d)) = f d :=
    Classical.epsilon_spec (p := fun x => f x = f d) ⟨d, rfl⟩
  refine ⟨g (f d), d, ?_, e⟩
  intro eq
  have t : g (f d) (f d) = !(g (f d) (f d)) := congrFun eq (f d)
  cases h : g (f d) (f d) <;> rw [h] at t <;> contradiction

/-- Primitive k occurs with positive probability when x is prepared.
    A finite mask names the primitive events permitting a pointer failure.
    The bound may vary along the arc and mask numbers need not be computable. -/
theorem impossible (occurs : Nat → Axis → Prop) (mask : Axis → Nat)
    (certain : ∀ x k, (mask x).testBit k = true → ¬ occurs k x)
    (strict : ∀ x y, x ≠ y → ∃ k, (mask x).testBit k = true ∧ occurs k y) : False := by
  obtain ⟨x,y,ne,eq⟩ := collision mask
  obtain ⟨k,b,p⟩ := strict x y ne
  rw [eq] at b
  exact certain y k b p

#print axioms collision
#print axioms impossible
end FiniteRead
