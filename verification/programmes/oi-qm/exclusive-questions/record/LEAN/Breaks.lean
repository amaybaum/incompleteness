import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
set_option linter.unusedVariables false

/-! # Rounded rule, q = 2, infinite cubic lattice: "one digit known per cell" doesn't protect
The law is the one of `Worlds.lean` and `Reads.lean`. The record is the cell at the origin: x = its digit "now", p = its digit "before". -/
namespace Breaks
abbrev Site := ℤ × ℤ × ℤ
abbrev State (V K : Type*) := (V → K) × (V → K)
def step {V K : Type*} [Sub K] (f : V → (V → K) → K) (z : State V K) : State V K := (fun n => f n z.1 - z.2 n, z.1)
def run {V K : Type*} [Sub K] (f : V → (V → K) → K) : ℕ → State V K → State V K
  | 0, z => z
  | t + 1, z => step f (run f t z)
def six {M : Type*} [Add M] (h : Site → M) (n : Site) : M :=
  h (n.1 + 1, n.2.1, n.2.2) + h (n.1 - 1, n.2.1, n.2.2) + h (n.1, n.2.1 + 1, n.2.2) + h (n.1, n.2.1 - 1, n.2.2)
    + h (n.1, n.2.1, n.2.2 + 1) + h (n.1, n.2.1, n.2.2 - 1)
def additive (q : ℕ) (n : Site) (u : Site → ZMod q) : ZMod q := six u n
/-- floor((sum + 1) / 3); the sum is taken with values 0..q-1 -/
def rounded (q : ℕ) (n : Site) (u : Site → ZMod q) : ZMod q := ((six (fun m => (u m).val) n + 1) / 3 : ℕ)

/-- true: the digit "now" of cell `n` is prescribed; false: the digit "before".
First coordinate >= 1: "now" for even, "before" for odd cells; elsewhere the other way round. -/
def knows (n : Site) : Bool := decide (1 ≤ n.1) == decide ((n.1 + n.2.1 + n.2.2) % 2 = 0)
/-- the prescribed value: 1 at three cells, 0 at all others -/
def value (n : Site) : ZMod 2 := if n = (2,0,0) ∨ n = (3,0,0) ∨ n = (-2,0,0) then 1 else 0
/-- **The class:** of each cell outside the record exactly ONE digit is prescribed; the other one, and the whole record, are arbitrary. -/
def Start (z : State Site (ZMod 2)) : Prop := ∀ n, n ≠ (0,0,0) → (if knows n then z.1 n else z.2 n) = value n

theorem sum6 (n : Site) (u : Site → ZMod 2) {a b c d e f : ZMod 2} (h1 : u (n.1 + 1, n.2.1, n.2.2) = a) (h2 : u (n.1 - 1, n.2.1, n.2.2) = b)
    (h3 : u (n.1, n.2.1 + 1, n.2.2) = c) (h4 : u (n.1, n.2.1 - 1, n.2.2) = d) (h5 : u (n.1, n.2.1, n.2.2 + 1) = e) (h6 : u (n.1, n.2.1, n.2.2 - 1) = f) :
    rounded 2 n u = ((a.val + b.val + c.val + d.val + e.val + f.val + 1) / 3 : ℕ) := by
  unfold rounded six; simp only [h1, h2, h3, h4, h5, h6]

/-- what the four cells hold after two steps, for EVERY choice of the unprescribed digits -/
theorem four_cells (z : State Site (ZMod 2)) (h : Start z) :
    (run (rounded 2) 2 z).2 (1,0,0) = z.1 (0,0,0) ∧ (run (rounded 2) 2 z).2 (0,0,0) = z.2 (0,0,0) ∧
    (run (rounded 2) 2 z).1 (2,0,0) + 1 = z.1 (0,0,0) ∧ (run (rounded 2) 2 z).1 (-1,0,0) = z.2 (0,0,0) := by
  have A : ∀ (n : Site) (y : ZMod 2), n ≠ (0,0,0) ∧ knows n = true ∧ value n = y → z.1 n = y := fun n y k => by
    have := h n k.1; rwa [k.2.1, if_pos rfl, k.2.2] at this
  have B : ∀ (n : Site) (y : ZMod 2), n ≠ (0,0,0) ∧ knows n = false ∧ value n = y → z.2 n = y := fun n y k => by
    have := h n k.1; rwa [k.2.1, if_neg (by decide), k.2.2] at this
  -- one step: value of a cell whose six neighbours have prescribed "now"
  have one : ∀ (n : Site) (r : ZMod 2), (run (rounded 2) 1 z).1 n = r ↔ rounded 2 n z.1 - z.2 n = r := fun n r => Iff.rfl
  generalize hx : z.1 (0,0,0) = x
  generalize hp : z.2 (0,0,0) = p
  have at_ : ∀ {u : Site → ZMod 2} {n m : Site} {y : ZMod 2}, u n = y → m = n → u m = y := fun h e => e ▸ h
  have c1 : (run (rounded 2) 1 z).1 (1,0,0) = x := by
    rw [one, sum6 (1,0,0) z.1 (A _ 1 (by decide)) (at_ hx (by decide)) (A _ 0 (by decide)) (A _ 0 (by decide)) (A _ 0 (by decide)) (A _ 0 (by decide)),
      B (1,0,0) 0 (by decide)]
    exact (by decide : ∀ x : ZMod 2, ((((1 : ZMod 2).val + x.val + (0 : ZMod 2).val + (0 : ZMod 2).val + (0 : ZMod 2).val + (0 : ZMod 2).val + 1) / 3 : ℕ) : ZMod 2) - 0 = x) x
  have c0 : (run (rounded 2) 1 z).1 (0,0,0) = p := by
    rw [one, sum6 (0,0,0) z.1 rfl (A _ 0 (by decide)) (A _ 0 (by decide)) (A _ 0 (by decide)) (A _ 0 (by decide)) (A _ 0 (by decide)), hp]
    -- the only unprescribed digit that enters, now(1,0,0), is rounded away
    exact (by decide : ∀ y p : ZMod 2, (((y.val + (0 : ZMod 2).val + (0 : ZMod 2).val + (0 : ZMod 2).val + (0 : ZMod 2).val + (0 : ZMod 2).val + 1) / 3 : ℕ) : ZMod 2) - p = p) _ p
  -- cells all of whose neighbours have prescribed "now": known after one step
  have quiet : ∀ n : Site, (n ≠ (0,0,0) ∧ knows n = false) ∧ ((n.1 + 1, n.2.1, n.2.2) ≠ ((0,0,0) : Site) ∧ knows (n.1 + 1, n.2.1, n.2.2) = true) ∧
      ((n.1 - 1, n.2.1, n.2.2) ≠ ((0,0,0) : Site) ∧ knows (n.1 - 1, n.2.1, n.2.2) = true) ∧ ((n.1, n.2.1 + 1, n.2.2) ≠ ((0,0,0) : Site) ∧ knows (n.1, n.2.1 + 1, n.2.2) = true) ∧
      ((n.1, n.2.1 - 1, n.2.2) ≠ ((0,0,0) : Site) ∧ knows (n.1, n.2.1 - 1, n.2.2) = true) ∧ ((n.1, n.2.1, n.2.2 + 1) ≠ ((0,0,0) : Site) ∧ knows (n.1, n.2.1, n.2.2 + 1) = true) ∧
      ((n.1, n.2.1, n.2.2 - 1) ≠ ((0,0,0) : Site) ∧ knows (n.1, n.2.1, n.2.2 - 1) = true) → (run (rounded 2) 1 z).1 n = rounded 2 n value - value n := fun n k => by
    obtain ⟨k0, k1, k2, k3, k4, k5, k6⟩ := k
    rw [one, sum6 n z.1 (A _ _ ⟨k1.1, k1.2, rfl⟩) (A _ _ ⟨k2.1, k2.2, rfl⟩) (A _ _ ⟨k3.1, k3.2, rfl⟩) (A _ _ ⟨k4.1, k4.2, rfl⟩) (A _ _ ⟨k5.1, k5.2, rfl⟩) (A _ _ ⟨k6.1, k6.2, rfl⟩),
      B n _ ⟨k0.1, k0.2, rfl⟩, sum6 n value rfl rfl rfl rfl rfl rfl]
  refine ⟨c1, c0, ?_, ?_⟩
  · show rounded 2 (2,0,0) (run (rounded 2) 1 z).1 - z.1 (2,0,0) + 1 = x
    rw [sum6 (2,0,0) _ (a := 1) (c := 0) (d := 0) (e := 0) (f := 0) ((quiet _ (by decide)).trans (by decide)) (at_ c1 (by decide)) ((quiet _ (by decide)).trans (by decide))
      ((quiet _ (by decide)).trans (by decide)) ((quiet _ (by decide)).trans (by decide)) ((quiet _ (by decide)).trans (by decide)), A (2,0,0) 1 (by decide)]
    exact (by decide : ∀ x : ZMod 2, ((((1 : ZMod 2).val + x.val + (0 : ZMod 2).val + (0 : ZMod 2).val + (0 : ZMod 2).val + (0 : ZMod 2).val + 1) / 3 : ℕ) : ZMod 2) - 1 + 1 = x) x
  · show rounded 2 (-1,0,0) (run (rounded 2) 1 z).1 - z.1 (-1,0,0) = p
    rw [sum6 (-1,0,0) _ (b := 1) (c := 0) (d := 0) (e := 0) (f := 0) (at_ c0 (by decide)) ((quiet _ (by decide)).trans (by decide)) ((quiet _ (by decide)).trans (by decide))
      ((quiet _ (by decide)).trans (by decide)) ((quiet _ (by decide)).trans (by decide)) ((quiet _ (by decide)).trans (by decide)), A (-1,0,0) 0 (by decide)]
    exact (by decide : ∀ p : ZMod 2, (((p.val + (1 : ZMod 2).val + (0 : ZMod 2).val + (0 : ZMod 2).val + (0 : ZMod 2).val + (0 : ZMod 2).val + 1) / 3 : ℕ) : ZMod 2) - 0 = p) p

/-- what region `R` holds after two steps: both digits of its cells -/
def look (R : Set Site) (z : State Site (ZMod 2)) : R → ZMod 2 × ZMod 2 := fun n => ((run (rounded 2) 2 z).1 n, (run (rounded 2) 2 z).2 n)

/-- **The PAIR (x, p) is a fact:** two regions without a common cell each give both digits, at one moment, for every record and every choice of
the unprescribed digits. Under the additive rule the same kind of class forbids this (`Exclude.pair_no_fact`). -/
theorem pair_is_fact : ∃ R S : Set Site, Disjoint R S ∧ ∃ (g : (R → ZMod 2 × ZMod 2) → ZMod 2 × ZMod 2) (g' : (S → ZMod 2 × ZMod 2) → ZMod 2 × ZMod 2),
    ∀ z, Start z → g (look R z) = (z.1 (0,0,0), z.2 (0,0,0)) ∧ g' (look S z) = (z.1 (0,0,0), z.2 (0,0,0)) := by
  refine ⟨{(1,0,0), (0,0,0)}, {(2,0,0), (-1,0,0)}, ?_, fun y => ((y ⟨(1,0,0), .inl rfl⟩).2, (y ⟨(0,0,0), .inr rfl⟩).2),
    fun y => ((y ⟨(2,0,0), .inl rfl⟩).1 + 1, (y ⟨(-1,0,0), .inr rfl⟩).1), fun z hz => ?_⟩
  · rw [Set.disjoint_left]; rintro n (rfl | rfl) (h | h) <;> revert h <;> decide
  · obtain ⟨a, b, c, d⟩ := four_cells z hz
    exact ⟨Prod.ext a b, Prod.ext c d⟩

/-- the class isn't empty: every choice `y` of the unprescribed digits and every record `(x, p)` occurs -/
theorem every_choice (y : Site → ZMod 2) (x p : ZMod 2) : ∃ z, Start z ∧ z.1 (0,0,0) = x ∧ z.2 (0,0,0) = p ∧
    ∀ n, n ≠ (0,0,0) → (if knows n then z.2 n else z.1 n) = y n := by
  refine ⟨(fun n => if n = (0,0,0) then x else if knows n then value n else y n, fun n => if n = (0,0,0) then p else if knows n then y n else value n), ?_, rfl, rfl, ?_⟩ <;>
    intro n hn <;> cases k : knows n <;> simp [hn, k]

/-- control: with the additive rule and this class, the record cell doesn't give p: it depends on the unprescribed digit now(1,0,0) -/
theorem additive_differs : ∃ z z' : State Site (ZMod 2), Start z ∧ Start z' ∧ z.1 (0,0,0) = z'.1 (0,0,0) ∧ z.2 (0,0,0) = z'.2 (0,0,0) ∧
    (run (additive 2) 2 z).2 (0,0,0) ≠ (run (additive 2) 2 z').2 (0,0,0) := by
  refine ⟨(fun n => if n = (0,0,0) then 0 else if knows n then value n else 0, fun n => if n = (0,0,0) then 0 else if knows n then 0 else value n),
    (fun n => if n = (0,0,0) then 0 else if knows n then value n else if n = (1,0,0) then 1 else 0, fun n => if n = (0,0,0) then 0 else if knows n then 0 else value n),
    ?_, ?_, rfl, rfl, ?_⟩
  · intro n hn; cases k : knows n <;> simp [hn, k]
  · intro n hn; cases k : knows n <;> simp [hn, k]
  · decide
end Breaks
#print axioms Breaks.four_cells
#print axioms Breaks.pair_is_fact
#print axioms Breaks.every_choice
#print axioms Breaks.additive_differs
