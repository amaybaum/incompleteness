import Mathlib
/-! Opponent's statements about "late pairs, four exits". -/
open Finset
namespace Exits

/-- **Resetting can't be free in a one-to-one law.** `step`: everything between A's question and tick s, as a map from the start
`Q × R` (question and answer of A, all the rest) to (half, all else). If all else ends at one fixed content `w0` whatever the start,
the half alone fixes A's question: the message is there before any S is measured. -/
theorem reset_tells {Q R H W : Type*} (step : Q × R → H × W) (inj : Function.Injective step) (w0 : W)
    (reset : ∀ s, (step s).2 = w0) : ∃ read : H → Q → Prop, ∀ s, read (step s).1 s.1 ∧ ∀ q, read (step s).1 q → q = s.1 := by
  refine ⟨fun h q => ∃ r, (step (q, r)).1 = h, fun s => ⟨⟨s.2, rfl⟩, ?_⟩⟩
  rintro q ⟨r, hr⟩
  have : (q, r) = s := inj (Prod.ext hr ((reset _).trans (reset _).symm))
  exact congrArg Prod.fst this

/-- **No act after the question reaches a link that asks for the past.** `after`: any one-to-one development (acts of all inhabitants
included) from the state just after A's question. The link computes `past z`. Nothing done later changes what it finds. -/
theorem past_stays {Z X : Type*} (after : Z ≃ Z) (question : Z → X) :
    ∃ past : Z → X, ∀ z, past (after z) = question z := ⟨fun z => question (after.symm z), fun z => by simp⟩

/-- the link "add g(state with the answer cell blank) to the answer cell" is one-to-one, whatever `g` is -/
theorem link_one_to_one {Z : Type*} (g : Z → Bool) : Function.Injective fun s : Z × Bool => (s.1, xor s.2 (g s.1)) := by
  rintro ⟨z, u⟩ ⟨z', u'⟩ h
  simp only [Prod.mk.injEq] at h
  obtain ⟨rfl, h⟩ := h
  cases u <;> cases u' <;> cases hg : g z <;> simp_all

/-- **Rewritten records are silent.** The start is spread evenly (or in any way that `flip` keeps); the link replaces the present state
by the one that would have come from the flipped start. Every average of everything visible is unchanged. -/
theorem rewrite_silent {Z : Type*} [Fintype Z] (p : Z → ℝ) (flip : Z ≃ Z) (keep : ∀ z, p (flip z) = p z) (after : Z ≃ Z) (Φ : Z → ℝ) :
    ∑ z, p z * Φ (after (flip (after.symm (after z)))) = ∑ z, p z * Φ (after z) := by
  simp only [Equiv.symm_apply_apply]
  calc _ = ∑ z, p (flip z) * Φ (after (flip z)) := by simp_rw [keep]
    _ = _ := Equiv.sum_comp flip fun z => p z * Φ (after z)

/-- **Bounded reading repairs the theorem.** The answer to content `h` with surroundings `w` uses only the cells `R h w`, at most k of
them. With the pattern `w0` on at most `|H| * k` cells the answer depends on `h` only, whatever stands elsewhere (notes, versions, x, a). -/
theorem bounded_reading {H I V : Type*} [Fintype H] [DecidableEq I] (R : H → (I → V) → Finset I) (b : H → (I → V) → Bool)
    (uses : ∀ h w w', (∀ i ∈ R h w, w i = w' i) → b h w = b h w') (k : ℕ) (few : ∀ h w, (R h w).card ≤ k) (w0 : I → V) :
    ∃ C : Finset I, C.card ≤ Fintype.card H * k ∧ ∀ h w, (∀ i ∈ C, w i = w0 i) → b h w = b h w0 := by
  refine ⟨univ.biUnion fun h => R h w0, ?_, fun h w hw => ?_⟩
  · exact card_biUnion_le_card_mul _ _ _ fun h _ => few h w0
  · exact (uses h w0 w fun i hi => (hw i (mem_biUnion.2 ⟨h, mem_univ _, hi⟩)).symm).symm
end Exits
#print axioms Exits.reset_tells
#print axioms Exits.past_stays
#print axioms Exits.link_one_to_one
#print axioms Exits.rewrite_silent
#print axioms Exits.bounded_reading
