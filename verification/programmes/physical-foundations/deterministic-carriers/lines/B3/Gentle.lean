import Mathlib
/-! Line B3. No quantum theory is assumed in any statement. -/
namespace B3

/-- **Definite digits cannot be asked gently on linked starts.**
Ω: complete hidden states of two carriers, recorder and surroundings. `T`: the whole act that
records "both yes". x, p: definite digits. A start is the set of hidden states it allows.
`A`: second surely no, p₁ known. `L`: exactly one yes, p₁+p₂ known. Both surely answer "not both",
so the gentle premise leaves what is known.
`C`: first surely yes, p₂ known. `rich`: a state of C with x₂ = no also occurs in starts A and L.
Conclusion: the record "not both" (which now tells x₂ = no) leaves p₂ known as well. -/
theorem linked_gentle_breaks_exclusion {Ω : Type*} (x₂ p₁ p₂ : Ω → Bool) (T : Ω → Ω)
    (A L : Bool → Set Ω) (C : Set Ω) (w : Bool)
    (gentleA : ∀ u, ∀ h ∈ A u, p₁ (T h) = u) (knownA : ∀ u, ∀ h ∈ A u, p₁ h = u)
    (gentleL : ∀ v, ∀ h ∈ L v, xor (p₁ (T h)) (p₂ (T h)) = v)
    (knownL : ∀ v, ∀ h ∈ L v, xor (p₁ h) (p₂ h) = v)
    (knownC : ∀ h ∈ C, p₂ h = w)
    (rich : ∀ h ∈ C, x₂ h = false → (∃ u, h ∈ A u) ∧ ∃ v, h ∈ L v) :
    ∀ h ∈ C, x₂ h = false → p₂ (T h) = w := by
  intro h hC h0
  obtain ⟨⟨u, hA⟩, v, hL⟩ := rich h hC h0
  have a := gentleA u h hA; have b := knownA u h hA
  have c := gentleL v h hL; have d := knownL v h hL; have e := knownC h hC
  subst e; rw [a] at c; rw [b] at d; rw [← d] at c
  exact Bool.xor_right_inj.mp c

/-- The separate starts alone can be served: a reaction by an unknown digit `a` of the recorder. -/
def react (h : Bool × Bool × Bool × Bool × Bool) : Bool × Bool × Bool × Bool × Bool :=
  let (x₁, p₁, x₂, p₂, a) := h
  (x₁, xor p₁ (x₂ && a), x₂, xor p₂ (x₁ && a), a)

theorem react_undoes : ∀ h, react (react h) = h := by decide
/-- first surely no: the second carrier is untouched, whatever it is; and the reverse -/
theorem react_gentle_separate : ∀ p₁ x₂ p₂ a,
    (react (false, p₁, x₂, p₂, a)).2.2 = (x₂, p₂, a) := by decide
/-- first surely yes: both values of p₂ are left, for each value of x₂ -/
theorem react_hides : ∀ p₁ x₂ p₂ v, ∃ a, (react (true, p₁, x₂, p₂, a)).2.2.2.1 = v := by decide

/-- **A finite carrier has finitely many fresh answers.** -/
theorem answers_bounded {Λ : Type*} [Fintype Λ] (L : ℕ) (answers : Λ → (Fin L → Bool))
    (allOpen : Function.Surjective answers) : 2 ^ L ≤ Fintype.card Λ := by
  simpa using Fintype.card_le_of_surjective _ allOpen

/-- **Exact pure starts need hidden states.** Each start i has its own question that is surely "yes"
on i and open or "no" somewhere on every other start. Then there are at most 2^|Λ| starts. -/
theorem pure_starts_bounded {Λ ι : Type*} [Fintype Λ] [Fintype ι] (start : ι → Set Λ)
    (sure : ι → Set Λ) (own : ∀ i, start i ⊆ sure i)
    (other : ∀ i j, i ≠ j → ¬ start j ⊆ sure i) : Fintype.card ι ≤ 2 ^ Fintype.card Λ := by
  classical
  have : Function.Injective start := by
    intro i j h; by_contra hn; exact other i j hn (h ▸ own i)
  simpa using Fintype.card_le_of_injective _ this

end B3
#print axioms B3.linked_gentle_breaks_exclusion
#print axioms B3.react_gentle_separate
#print axioms B3.react_hides
#print axioms B3.answers_bounded
#print axioms B3.pure_starts_bounded
