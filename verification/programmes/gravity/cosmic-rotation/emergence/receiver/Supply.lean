import Mathlib

/-!
# What must arrive ready when a reversible device copies and the signal goes on

One whole episode (any number of rounds) is a reversible map
`U : Dev × Sig × Car → Dev × Sig × Car` (device, passing signal, everything else that enters or leaves).
`A` is the set of auxiliary arrivals for which the device must work.
-/

open Fintype

namespace Supply
variable {Dev Sig Car B : Type*} [Fintype Dev] [Fintype Car] [Fintype B] [DecidableEq B]

/-- **Supply bound.** The device starts in `d₀`.  For every signal `s` and every admitted arrival `c ∈ A`
the signal leaves as it came, and a readout `g` of device and other outgoing carriers returns `f s`.
If `f` takes all values in `B`, then `|A| · |B| ≤ |Dev| · |Car|`. -/
theorem supply (U : Dev × Sig × Car → Dev × Sig × Car) (hU : Function.Injective U) (d₀ : Dev)
    (A : Finset Car) (f : Sig → B) (hf : Function.Surjective f) (g : Dev → Car → B)
    (keep : ∀ s, ∀ c ∈ A, (U (d₀, s, c)).2.1 = s)
    (read : ∀ s, ∀ c ∈ A, g (U (d₀, s, c)).1 (U (d₀, s, c)).2.2 = f s) :
    A.card * card B ≤ card Dev * card Car := by
  classical
  choose s hs using hf
  let φ : A × B → Dev × Car := fun x => ((U (d₀, s x.2, x.1)).1, (U (d₀, s x.2, x.1)).2.2)
  have hφ : Function.Injective φ := by
    rintro ⟨⟨c, hc⟩, b⟩ ⟨⟨c', hc'⟩, b'⟩ h
    simp only [φ, Prod.mk.injEq] at h
    have hb : b = b' := by
      rw [← hs b, ← hs b', ← read (s b) c hc, ← read (s b') c' hc', h.1, h.2]
    subst hb
    have e := @hU (d₀, s b, c) (d₀, s b, c') (Prod.ext h.1 (Prod.ext
      ((keep _ c hc).trans (keep _ c' hc').symm) h.2))
    simp only [Prod.mk.injEq, true_and] at e
    simp [e]
  have := card_le_of_injective φ hφ
  simpa using this

/-- With nothing prepared among the arrivals the device can copy at most its own size, ever. -/
theorem unready (U : Dev × Sig × Car → Dev × Sig × Car) (hU : Function.Injective U) (d₀ : Dev) [Nonempty Car]
    (f : Sig → B) (hf : Function.Surjective f) (g : Dev → Car → B)
    (keep : ∀ s c, (U (d₀, s, c)).2.1 = s)
    (read : ∀ s c, g (U (d₀, s, c)).1 (U (d₀, s, c)).2.2 = f s) : card B ≤ card Dev := by
  have := supply U hU d₀ Finset.univ f hf g (fun s c _ => keep s c) (fun s c _ => read s c)
  rw [Finset.card_univ, mul_comm] at this
  exact Nat.le_of_mul_le_mul_right this card_pos

/-- If the device is also back in its starting state, the outgoing carriers alone pay. -/
theorem reset (U : Dev × Sig × Car → Dev × Sig × Car) (hU : Function.Injective U) (d₀ : Dev)
    (A : Finset Car) (f : Sig → B) (hf : Function.Surjective f) (g : Dev → Car → B)
    (keep : ∀ s, ∀ c ∈ A, (U (d₀, s, c)).2.1 = s) (back : ∀ s, ∀ c ∈ A, (U (d₀, s, c)).1 = d₀)
    (read : ∀ s, ∀ c ∈ A, g (U (d₀, s, c)).1 (U (d₀, s, c)).2.2 = f s) :
    A.card * card B ≤ card Car := by
  classical
  choose s hs using hf
  let φ : A × B → Car := fun x => (U (d₀, s x.2, x.1)).2.2
  have hφ : Function.Injective φ := by
    rintro ⟨⟨c, hc⟩, b⟩ ⟨⟨c', hc'⟩, b'⟩ h
    simp only [φ] at h
    have hb : b = b' := by
      rw [← hs b, ← hs b', ← read (s b) c hc, ← read (s b') c' hc', back _ c hc, back _ c' hc', h]
    subst hb
    have e := @hU (d₀, s b, c) (d₀, s b, c') (Prod.ext ((back _ c hc).trans (back _ c' hc').symm)
      (Prod.ext ((keep _ c hc).trans (keep _ c' hc').symm) h))
    simp only [Prod.mk.injEq, true_and] at e
    simp [e]
  simpa using card_le_of_injective φ hφ

/-- Tight: one blank carrier bit per copied bit, device untouched. -/
theorem tight : ∃ U : Unit × Bool × Bool → Unit × Bool × Bool, Function.Injective U ∧
    ∀ s, U ((), s, false) = ((), s, s) :=
  ⟨fun x => ((), x.2.1, xor x.2.1 x.2.2), by decide, by decide⟩

#print axioms supply
#print axioms unready
#print axioms reset
#print axioms tight
end Supply
