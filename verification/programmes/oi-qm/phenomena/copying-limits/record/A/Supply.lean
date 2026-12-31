/- A: price of a complete copy under ANY injective finite dynamics (no locality, no rule). Mathlib.
   S = states to be copied, H = unknown part of the apparatus, V = world (parts Q₁, Q₂ and the rest E). -/
import Mathlib
open Finset
theorem supply {S H Q₁ Q₂ E : Type*} [Fintype S] [Fintype H] [Fintype Q₁] [Fintype Q₂] [Fintype E]
    (U : S × H → Q₁ × Q₂ × E) (hU : Function.Injective U) (f : Q₁ → S) (g : Q₂ → S)
    (hf : ∀ s h, f (U (s, h)).1 = s) (hg : ∀ s h, g (U (s, h)).2.1 = s) :
    Fintype.card S ^ 2 * Fintype.card H ≤ Fintype.card Q₁ * Fintype.card Q₂ * Fintype.card E := by
  classical
  set a : S → ℕ := fun s => (univ.filter fun q => f q = s).card with ha
  set b : S → ℕ := fun s => (univ.filter fun q => g q = s).card with hb
  set r := Fintype.card E with hr
  have hA : ∑ s, a s = Fintype.card Q₁ := by
    rw [← card_univ, card_eq_sum_card_fiberwise (f := f) (t := univ) (fun _ _ => by simp)]
  have hB : ∑ s, b s = Fintype.card Q₂ := by
    rw [← card_univ, card_eq_sum_card_fiberwise (f := g) (t := univ) (fun _ _ => by simp)]
  have k : ∀ s, Fintype.card H ≤ a s * b s * r := by
    intro s
    have : (univ.image fun h : H => U (s, h)) ⊆ (univ.filter fun q => f q = s) ×ˢ ((univ.filter fun q => g q = s) ×ˢ (univ : Finset E)) := by
      intro x hx
      obtain ⟨h, -, rfl⟩ := mem_image.1 hx
      simp [hf, hg]
    have c := card_le_card this
    rw [card_image_of_injective _ (fun x y e => by simpa using hU e), card_univ, card_product, card_product, card_univ] at c
    simpa [ha, hb, hr, mul_assoc] using c
  -- Cauchy–Schwarz over the reals
  have cs := Finset.sum_mul_sq_le_sq_mul_sq (univ : Finset S) (fun s => Real.sqrt (a s)) (fun s => Real.sqrt (b s * r))
  have e1 : ∑ s, Real.sqrt (a s) ^ 2 = Fintype.card Q₁ := by
    rw [← hA]; push_cast; exact sum_congr rfl fun s _ => Real.sq_sqrt (Nat.cast_nonneg _)
  have e2 : ∑ s, Real.sqrt (b s * r) ^ 2 = Fintype.card Q₂ * r := by
    rw [← hB]; push_cast; rw [sum_mul]; exact sum_congr rfl fun s _ => Real.sq_sqrt (by positivity)
  have lo : (Fintype.card S : ℝ) * Real.sqrt (Fintype.card H) ≤ ∑ s, Real.sqrt (a s) * Real.sqrt (b s * r) := by
    rw [← card_univ (α := S), ← nsmul_eq_mul]
    refine card_nsmul_le_sum _ _ _ fun s _ => ?_
    rw [← Real.sqrt_mul (Nat.cast_nonneg _)]
    apply Real.sqrt_le_sqrt
    have := k s
    calc (Fintype.card H : ℝ) ≤ ((a s * b s * r : ℕ) : ℝ) := by exact_mod_cast this
      _ = _ := by push_cast; ring
  have : ((Fintype.card S : ℝ) * Real.sqrt (Fintype.card H)) ^ 2 ≤ Fintype.card Q₁ * (Fintype.card Q₂ * r) := by
    rw [e1, e2] at cs
    exact (pow_le_pow_left₀ (by positivity) lo 2).trans cs
  rw [mul_pow, Real.sq_sqrt (Nat.cast_nonneg _), ← mul_assoc] at this
  exact_mod_cast this
#print axioms supply
