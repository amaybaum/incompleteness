import Graph

/- Direct obstruction to implementing the two settings of a recorder
   by a target-independent translation of the same stock. -/
namespace PC.Partner
open PC.Graph
variable {V : Type}

theorem difference (g : Graph V) (n : Nat) (v : V) (left right drift : State V) :
    (delivered g n v (add left drift) ^^ delivered g n v (add right drift)) =
    (delivered g n v left ^^ delivered g n v right) := by
  rw [signal,signal,exchange]
  simp

theorem separating (g : Graph V) (n : Nat) (v : V) (left right drift : State V)
    (yes : delivered g n v left = true) (no : delivered g n v right = false) :
    delivered g n v (add left drift) ≠ delivered g n v (add right drift) := by
  intro eq
  have h := difference g n v left right drift
  simp [eq,yes,no] at h

/-- The same offset for all inputs and all hidden launch values cannot
    turn perfect direct recording into an indifferent setting. -/
theorem translated (g : Graph V) (n : Nat) (v : V)
    (left right : I → State V) (drift : State V)
    (yes : ∀ i, delivered g n v (left i) = true)
    (no : ∀ i, delivered g n v (right i) = false) :
    ∃ b : Bool, (∀ i, delivered g n v (add (left i) drift) = b) ∧
                (∀ i, delivered g n v (add (right i) drift) = !b) := by
  refine ⟨!(delivered g n v drift),?_,?_⟩
  · intro i
    simp [signal,yes]
  · intro i
    simp [signal,no]

#print axioms difference
#print axioms separating
#print axioms translated
end PC.Partner
