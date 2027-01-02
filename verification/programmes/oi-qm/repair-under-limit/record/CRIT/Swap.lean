import Mathlib.Logic.Function.Basic
import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-! # The repair is the spy (OPP, Theorems 1 and 2). Any types: no digits, no linearity, no law -/
namespace Swap
open Function

variable {I C R F D : Type*} [DecidableEq I]

/-- **Theorem 1.** `b`: blocks (contents of the cells `I`), `Code` the good ones, `y : R` everything else
in the world, `facts b y` all facts that the law brings about. ASSUMED: the facts of the repair fix, for
every good block and one changed cell, the difference `diff r (b i)` between the content `r` that stands
there and the right one (`name` reads it off); and `diff` with a known second entry tells the first.
THEN one rule `g`, made from the known right content `b i` alone, names every foreign content `r`. -/
theorem content_is_fact (Code : Set (I → C)) (facts : (I → C) → R → F) (diff : C → C → D)
    (hd : ∀ c, Injective fun r => diff r c) (i : I) (name : F → D)
    (repair : ∀ b ∈ Code, ∀ r y, name (facts (update b i r) y) = diff r (b i)) :
    ∃ g : C → F → C, ∀ b ∈ Code, ∀ r y, g (b i) (facts (update b i r) y) = r := by
  classical
  refine ⟨fun c f => if h : ∃ r, diff r c = name f then h.choose else c, fun b hb r y => ?_⟩
  have h : ∃ r', diff r' (b i) = name (facts (update b i r) y) := ⟨r, (repair b hb r y).symm⟩
  simp only [dif_pos h]
  exact hd _ (h.choose_spec.trans (repair b hb r y))

/-- Control: if the facts name only the place, not the amount (`diff` tells nothing), no rule exists. -/
theorem control_place_only :
    ¬ ∃ g : Bool → Unit → Bool, ∀ b : Unit → Bool, ∀ r, g (b ()) () = r := by
  rintro ⟨g, h⟩
  have a := h (fun _ => true) true; have b := h (fun _ => true) false
  exact absurd (a.symm.trans b) (by decide)

/-- **Theorem 2, the chain.** One known cell `k` goes round: at each place of the list it is put in, the
repair shows the difference to the right content and restores the block, and the cell taken out is the
next one to put in. These are the differences shown. -/
def rounds [Sub C] (b : I → C) : C → List I → List C
  | _, [] => []
  | k, i :: l => (k - b i) :: rounds b (b i) l

omit [DecidableEq I] in
/-- If a good block is fixed by its cells at the places `l` (three places for the five-cell code), then
the known cell and the shown differences fix the whole block. -/
theorem block_is_fact [AddGroup C] (Code : Set (I → C)) (l : List I)
    (fixed : ∀ b ∈ Code, ∀ b' ∈ Code, (∀ i ∈ l, b i = b' i) → b = b') (k : C) :
    ∀ b ∈ Code, ∀ b' ∈ Code, rounds b k l = rounds b' k l → b = b' := by
  have key : ∀ (b b' : I → C) (l : List I) (k : C), rounds b k l = rounds b' k l →
      ∀ i ∈ l, b i = b' i := by
    intro b b' l
    induction l with
    | nil => intro k _ i hi; exact absurd hi (by simp)
    | cons j l ih =>
      intro k h i hi
      simp only [rounds, List.cons.injEq] at h
      have e : b j = b' j := sub_right_injective h.1
      rcases List.mem_cons.1 hi with rfl | hi
      · exact e
      · exact ih (b j) (by rw [h.2, e]) i hi
  exact fun b hb b' hb' h => fixed b hb b' hb' (key b b' l k h)

end Swap

#print axioms Swap.content_is_fact
#print axioms Swap.control_place_only
#print axioms Swap.block_is_fact
