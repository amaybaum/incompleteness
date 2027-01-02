import Mathlib.Data.Finite.Defs
/-! Why `untouched_means_no_loss` needs "onto" and not only "one-to-one" when the second sector has endlessly many contents:
a one-to-one law on (one bit) x (natural numbers) whose second part never acts on the bit, and the bit is lost all the same. -/
theorem one_to_one_is_not_enough : ∃ (F : Bool × Nat → Bool × Nat) (f : Bool → Bool),
    Function.Injective F ∧ (∀ m e, (F (m, e)).1 = f m) ∧ ¬ Function.Injective f := by
  refine ⟨fun p => (false, 2 * p.2 + p.1.toNat), fun _ => false, ?_, fun _ _ => rfl, fun h => by simpa using @h true false rfl⟩
  rintro ⟨a, m⟩ ⟨b, n⟩ h
  simp only [Prod.mk.injEq, true_and] at h
  cases a <;> cases b <;> simp at h ⊢ <;> omega
#print axioms one_to_one_is_not_enough
