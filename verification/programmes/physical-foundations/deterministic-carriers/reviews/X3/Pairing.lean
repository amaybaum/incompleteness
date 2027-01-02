import Mathlib
open Finset
namespace X3
/-- **No unmatched click: the recorded runs have one local model, for any number of settings and answers** (so every Bell inequality holds).
`none` = silence.  Hypothesis: for each pair of settings the runs in which exactly one side clicks have weight 0.  Joint silence is allowed.
The setting `x` labels the whole run; it is not chosen by the carrier. -/
theorem all_bell {Ω X Y α β : Type*} [Fintype Ω] [Nonempty X] [Nonempty Y] [Inhabited α] [Inhabited β] [DecidableEq α] [DecidableEq β]
    (w : Ω → ℝ) (hw : ∀ o, 0 ≤ w o) (A : X → Ω → Option α) (B : Y → Ω → Option β)
    (h : ∀ x y, ∑ o, (if (A x o).isSome = (B y o).isSome then 0 else w o) = 0) :
    ∃ (v : Ω → ℝ) (A' : X → Ω → α) (B' : Y → Ω → β), (∀ o, 0 ≤ v o) ∧
      (∀ x y, ∑ o, (if (A x o).isSome ∧ (B y o).isSome then w o else 0) = ∑ o, v o) ∧
      ∀ x y a b, ∑ o, (if A x o = some a ∧ B y o = some b then w o else 0) = ∑ o, (if A' x o = a ∧ B' y o = b then v o else 0) := by
  obtain ⟨x0⟩ := ‹Nonempty X›
  obtain ⟨y0⟩ := ‹Nonempty Y›
  have key : ∀ x y o, w o = 0 ∨ (A x o).isSome = (B y o).isSome := by
    intro x y o
    have := (sum_eq_zero_iff_of_nonneg (fun o _ => by split_ifs <;> simp [hw o])).1 (h x y) o (mem_univ o)
    by_cases e : (A x o).isSome = (B y o).isSome
    · exact .inr e
    · left; simpa [e] using this
  refine ⟨fun o => if (A x0 o).isSome then w o else 0, fun x o => (A x o).getD default, fun y o => (B y o).getD default, ?_, ?_, ?_⟩
  · intro o; dsimp only; split_ifs <;> simp [hw o]
  · intro x y
    refine sum_congr rfl fun o _ => ?_
    rcases key x y o with z | e
    · simp [z]
    rcases key x0 y o with z | e0
    · simp [z]
    dsimp only; rw [e, e0]; simp
  · intro x y a b
    refine sum_congr rfl fun o _ => ?_
    rcases key x y o with z | e
    · simp [z]
    rcases key x0 y o with z | e0
    · simp [z]
    dsimp only; rw [e0]
    by_cases c : (B y o).isSome
    · obtain ⟨q, hb⟩ := Option.isSome_iff_exists.1 c
      obtain ⟨p, ha⟩ := Option.isSome_iff_exists.1 (e.trans c)
      simp [ha, hb]
    · have hb := Option.not_isSome_iff_eq_none.1 c
      simp [hb]

/-! ### Carriers that wait: no silence, right partners, lasting records, free settings, and yet S = 4 -/
/-- each side offers its two settings in turn; the phase φ is free -/
def offered (φ t : Bool) : Bool := xor φ t
/-- the carrier waits for the setting it wants; it clicks at tick 0 or 1 -/
def tick (φ want : Bool) : Bool := if offered φ false = want then false else true
/-- hidden start: wanted settings p, q and one common bit r; answers r and r xor (p and q) -/
theorem waiting : ∀ φA φB p q r : Bool,
    let x := offered φA (tick φA p); let y := offered φB (tick φB q)   -- the settings written into the records
    x = p ∧ y = q ∧ xor r (xor r (p && q)) = (x && y) := by decide
end X3
#print axioms X3.all_bell
#print axioms X3.waiting
