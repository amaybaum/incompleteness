import Mathlib
/-! Additive evolutions cannot undo a fault at an unknown place.
`ι`: places; `V`: content of one place; `f`: any additive read-out of the state after any additive evolution. -/
variable {ι V W : Type*} [Fintype ι] [DecidableEq ι] [AddCommGroup V] [AddCommGroup W]

/-- If an additive read-out is unchanged by an arbitrary change at any ONE place, it is constant. -/
theorem no_linear_repair (f : (ι → V) →+ W)
    (h : ∀ (v : ι → V) (i : ι) (a : V), f (v + Pi.single i a) = f v) : ∀ v, f v = 0 := by
  intro v
  have hs : ∀ i a, f (Pi.single i a) = 0 := fun i a => by simpa using h 0 i a
  rw [← Finset.univ_sum_single v, map_sum]
  exact Finset.sum_eq_zero fun i _ => hs i _

/-- Weaker demand: only on the coded states `C` (any set containing two states with different answers and one
common fault pattern space). If the faults at every place are harmless on one state, the read-out is blind to every change. -/
theorem no_linear_repair_on (f : (ι → V) →+ W) (v₀ : ι → V)
    (h : ∀ (i : ι) (a : V), f (v₀ + Pi.single i a) = f v₀) : ∀ v w, f v = f w := by
  have hs : ∀ i a, f (Pi.single i a) = 0 := fun i a => by simpa using h i a
  have hz : ∀ v, f v = 0 := fun v => by
    rw [← Finset.univ_sum_single v, map_sum]; exact Finset.sum_eq_zero fun i _ => hs i _
  intro v w; rw [hz v, hz w]

/-- Control: a non-additive read-out (majority of three) does reject any single fault and still tells 0 from 1. -/
theorem majority_repairs : ∃ f : (Fin 3 → Bool) → Bool, (∀ b i a, f (Function.update (fun _ => b) i a) = b) :=
  ⟨fun v => (v 0 && v 1) || (v 1 && v 2) || (v 0 && v 2), by decide⟩
#print axioms no_linear_repair
#print axioms no_linear_repair_on
#print axioms majority_repairs
