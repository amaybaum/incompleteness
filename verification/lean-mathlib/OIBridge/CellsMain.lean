import OIBridge.CellsTwo
import OIBridge.CellsRegroup
import OIBridge.CellsCounting

/-! # The main theorems of Round 5

* `two_facts_rules`: common ground, one strong link, three balanced questions and the two general rules
  leave exactly `n` quantum bits, for every number of cells; single-cell readings are enough for every
  group (`notes_of_two_facts`).
* `two_facts_covert`: the same with principle 4 in place of the two rules. -/
namespace OIBridge.Cells
namespace World
open Module Matrix
open scoped ComplexOrder
variable {W : World}

/-- What "the cells are `n` quantum bits" means: a matrix for each state of a row of `n + 1` cells and
one for each reading of a cell; different states have different matrices; the matrices of the states are
exactly the density matrices; readings follow the trace rule; readings have matrices between `0` and `1`;
the question of a sharp state has the matrix of that state. -/
def AreBits (X : W.Exact) : Prop :=
  ∃ (ρ : ∀ n, W.E (W.chain n) →ₗ[ℝ] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) ℂ)
    (eff : W.Read W.cell → Matrix (Fin 2) (Fin 2) ℂ),
    (∀ n, Function.Injective (ρ n)) ∧
    (∀ n, ρ n '' W.Ω (W.chain n) = {D | D.PosSemidef ∧ D.trace = 1}) ∧
    (∀ n (r : Fin (n + 1) → W.Read W.cell) (x : W.E (W.chain n)),
      (W.val (W.jr n r) x : ℂ) = (ρ n x * ten fun i => eff (r i)).trace) ∧
    (∀ r, (eff r).PosSemidef ∧ (1 - eff r).PosSemidef) ∧
    ∀ a, W.Sharp a → (ten fun _ : Fin 1 => eff (X.e a)) = ρ 0 a

variable {Z : W.Labels} (H : Common W Z) (hs : StrongLink Z H.X) (h3 : ThreeEven H.X)
include hs h3

/-- **With principle 4.** -/
theorem two_facts_covert (h4 : NoCovert Z H.X) : AreBits H.X := by
  obtain ⟨P, e⟩ := principles_of_two_facts H hs h3 h4
  have := six_principles P Z.regroup
  rw [e] at this
  exact this

/-- **Single-cell readings are enough for every group of cells**: a conclusion, not an assumption. -/
theorem notes_of_two_facts (h : CountAlike W Z) : W.Notes :=
  notes_of_rules H.X H.unlinked (fun ha => (blank_everywhere H hs ha).choose) (three_numbers H hs h3) h
    Z.groups.2

/-- **Two facts and two rules leave exactly `n` quantum bits.** -/
theorem two_facts_rules (h : CountAlike W Z) : AreBits H.X := by
  have N := notes_of_two_facts H hs h3 h
  obtain ⟨P, e⟩ := Full.six ⟨H.X, fun ha => (blank_everywhere H hs ha).choose, H.unlinked, N⟩
  have := six_principles P Z.regroup
  rw [e] at this
  exact this

end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.two_facts_covert
#print axioms OIBridge.Cells.World.two_facts_rules
