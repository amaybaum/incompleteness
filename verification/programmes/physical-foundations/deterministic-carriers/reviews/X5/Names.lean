import Mathlib
/-! X5: what `linked_gentle_breaks_exclusion` (B3) rests on.
All its hypotheses except `rich` hold in a finite reversible model with definite digits and true comparison,
and its conclusion fails: a content may carry, besides the digits, the name of the start it came from.
h = (name, x₁, x₂, p₁, p₂, spare digit). -/
theorem names_escape : ∃ (Ω : Type) (_ : Fintype Ω) (x₁ x₂ p₁ p₂ : Ω → Bool) (T : Ω → Ω) (A L C : Bool → Set Ω),
    (∀ h, T (T h) = h) ∧ (∀ h, x₁ (T h) = x₁ h ∧ x₂ (T h) = x₂ h) ∧
    (∀ u, ∀ h ∈ A u, x₂ h = false ∧ p₁ h = u ∧ T h = h) ∧
    (∀ v, ∀ h ∈ L v, xor (x₁ h) (x₂ h) = true ∧ xor (p₁ h) (p₂ h) = v ∧ T h = h) ∧
    (∀ w, ∀ h ∈ C w, x₁ h = true ∧ p₂ h = w) ∧
    (∀ w v, ∃ h ∈ C w, x₂ h = false ∧ p₂ (T h) = v) := by
  refine ⟨Fin 3 × Bool × Bool × Bool × Bool × Bool, inferInstance, fun h => h.2.1, fun h => h.2.2.1,
    fun h => h.2.2.2.1, fun h => h.2.2.2.2.1,
    fun h => if h.1 = 2 then (h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2, h.2.2.2.2.1) else h,
    fun u => {h | h.1 = 0 ∧ h.2.2.1 = false ∧ h.2.2.2.1 = u},
    fun v => {h | h.1 = 1 ∧ xor h.2.1 h.2.2.1 = true ∧ xor h.2.2.2.1 h.2.2.2.2.1 = v},
    fun w => {h | h.1 = 2 ∧ h.2.1 = true ∧ h.2.2.2.2.1 = w}, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro ⟨n, a, b, c, d, e⟩; dsimp; split_ifs <;> simp_all
  · intro h; dsimp; split_ifs <;> simp
  · rintro u h ⟨a, b, c⟩; exact ⟨b, c, by simp [a]⟩
  · rintro u h ⟨a, b, c⟩; exact ⟨b, c, by simp [a]⟩
  · rintro w h ⟨a, b, c⟩; exact ⟨b, c⟩
  · intro w v; exact ⟨(2, true, false, false, w, v), ⟨rfl, rfl, rfl⟩, rfl, by simp⟩
#print axioms names_escape
