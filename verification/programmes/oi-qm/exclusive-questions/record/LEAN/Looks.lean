import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
set_option linter.unusedVariables false

/-! # Every law "next n = G n (whole present) - before n": what a look gives
`G n` is any function of the whole present: links that depend on the state, a term in the own value, any range. Values in any commutative group. -/
namespace Looks
variable {V K : Type*} [AddCommGroup K]
abbrev State (V K : Type*) := (V → K) × (V → K)
def step (G : V → (V → K) → K) (z : State V K) : State V K := (fun n => G n z.1 - z.2 n, z.1)
def run (G : V → (V → K) → K) : ℕ → State V K → State V K
  | 0, z => z
  | t + 1, z => step G (run G t z)
variable (G : V → (V → K) → K)

/-- **Before from two successive looks**: before = G(now) - next. Exact for every G. -/
theorem before_from_two (z : State V K) (n : V) : z.2 n = G n z.1 - (step G z).1 n := by simp [step]
/-- only the values that `G n` needs must be known: any two presents that agree there give the same answer -/
theorem before_from_part (z : State V K) (n : V) (u : V → K) (h : G n u = G n z.1) : z.2 n = G n u - (step G z).1 n := by
  rw [h]; exact before_from_two G z n
/-- the whole start follows from two successive whole looks -/
theorem start_from_two (z : State V K) : z = ((step G z).2, fun n => G n (step G z).2 - (step G z).1 n) :=
  Prod.ext rfl (funext fun n => before_from_two G z n)

variable [DecidableEq V]
/-- record cell `o`: `v` now, `w` before; everything else as in `a` -/
def cell (o : V) (v w : K) (a : State V K) : State V K := (Function.update a.1 o v, Function.update a.2 o w)

/-- **x with an instrument.** At a site `m` (not the record) whose `G m` tells the record's values apart in the known surroundings `a`, the value
one step later gives `v`; how it is read depends on `a` alone. -/
theorem reads_now (o m : V) (hm : m ≠ o) (a : State V K) (inj : Function.Injective fun v => G m (Function.update a.1 o v)) :
    ∃ g : K → K, ∀ v w, g ((run G 1 (cell o v w a)).1 m) = v := by
  classical
  have : Nonempty K := ⟨0⟩
  refine ⟨fun y => Function.invFun (fun v => G m (Function.update a.1 o v)) (y + a.2 m), fun v w => ?_⟩
  have : (run G 1 (cell o v w a)).1 m + a.2 m = G m (Function.update a.1 o v) := by
    show G m (Function.update a.1 o v) - Function.update a.2 o w m + a.2 m = _
    rw [Function.update_of_ne hm]; abel
  simp only [this]
  exact Function.leftInverse_invFun inj v

/-- **p at the record itself**: its value one step later gives `w`, if `v` and the surroundings are known (they are: `reads_now`). -/
theorem reads_before (o : V) (a : State V K) (v w : K) : G o (Function.update a.1 o v) - (run G 1 (cell o v w a)).1 o = w := by
  show _ - (G o (Function.update a.1 o v) - Function.update a.2 o w o) = w
  rw [Function.update_self]; abel

/-- **Both digits, for every G**, in one run after one step, from the values at `m` and at the record. -/
theorem reads_both (o m : V) (hm : m ≠ o) (a : State V K) (inj : Function.Injective fun v => G m (Function.update a.1 o v)) :
    ∃ g : K → K → K × K, ∀ v w, g ((run G 1 (cell o v w a)).1 m) ((run G 1 (cell o v w a)).1 o) = (v, w) := by
  obtain ⟨g, hg⟩ := reads_now G o m hm a inj
  exact ⟨fun y y' => (g y, G o (Function.update a.1 o (g y)) - y'), fun v w => by simp only [hg v w, reads_before]⟩

/-- **p at a neighbour, one step later** (the record itself isn't looked at). After one step the record holds `r = G o - w`. If `G m` tells the values of
the record apart in the surroundings `s v` that then exist (`s v`: the present after one step outside the record; it must not depend on `w`, which
always holds), the value at `m` after two steps gives `w`, given `v`. -/
theorem reads_before_away (o m : V) (hm : m ≠ o) (a : State V K) (v : K)
    (inj : Function.Injective fun r => G m (Function.update (run G 1 (cell o v 0 a)).1 o r)) :
    ∃ g : K → K, ∀ w, g ((run G 2 (cell o v w a)).1 m) = w := by
  classical
  have : Nonempty K := ⟨0⟩
  have e : ∀ w, (run G 1 (cell o v w a)).1 = Function.update (run G 1 (cell o v 0 a)).1 o (G o (Function.update a.1 o v) - w) := fun w => by
    funext n
    by_cases h : n = o
    · subst h; rw [Function.update_self]
      show G n (Function.update a.1 n v) - Function.update a.2 n w n = _
      rw [Function.update_self]
    · rw [Function.update_of_ne h]
      show G n (Function.update a.1 o v) - Function.update a.2 o w n = G n (Function.update a.1 o v) - Function.update a.2 o 0 n
      rw [Function.update_of_ne h, Function.update_of_ne h]
  refine ⟨fun y => G o (Function.update a.1 o v) - Function.invFun (fun r => G m (Function.update (run G 1 (cell o v 0 a)).1 o r)) (y + a.1 m), fun w => ?_⟩
  have k : (run G 2 (cell o v w a)).1 m + a.1 m = G m (Function.update (run G 1 (cell o v 0 a)).1 o (G o (Function.update a.1 o v) - w)) := by
    show G m (run G 1 (cell o v w a)).1 - Function.update a.1 o v m + a.1 m = _
    rw [e w, Function.update_of_ne hm]; abel
  simp only [k]
  rw [Function.leftInverse_invFun inj (G o (Function.update a.1 o v) - w)]; abel

/-- control: without a contact (`G m` doesn't see the record) nothing is read -/
example : ¬ ∃ g : ZMod 2 → ZMod 2, ∀ v w, g ((run (fun _ _ => 0) 1 (cell (0 : Fin 2) v w (0, 0))).1 1) = v := by
  rintro ⟨g, h⟩
  have a := h 0 0; have b := h 1 0
  have : (0 : ZMod 2) = 1 := a.symm.trans b
  revert this; decide
end Looks
#print axioms Looks.before_from_two
#print axioms Looks.start_from_two
#print axioms Looks.reads_both
#print axioms Looks.reads_before_away
