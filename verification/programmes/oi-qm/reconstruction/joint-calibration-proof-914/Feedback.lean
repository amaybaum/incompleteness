import Exchange

/-!
# What uniform intermediate clearing does to the archive

The calculation is pointwise. A local swap of the two operand sums
requires only an involutive drive, symmetric addition and lag subtraction.
No archive read before the deadline enters the argument.
-/

namespace A3

theorem Nine.feedback (n : Nine) (x : K) : n.H₇ x = n.B x ↔ n.z = n.v := by
  calc
    n.H₇ x = n.B x ↔ g (n.γ x + n.j x) - n.L x = n.T x :=
      exchange g g_g _ (n.j x) (n.B x) (n.T x)
    _ ↔ n.γ x = n.h x := exchange g g_g _ (n.L x) (n.T x) (n.h x)
    _ ↔ n.Z x = n.P₂ x := exchange g g_g _ (n.α x) (n.h x) (n.P₂ x)
    _ ↔ n.β x = n.r x := exchange' _ (n.V₂ x) (n.P₂ x) (n.r x)
    _ ↔ n.Q₂ x = x := exchange'' _ (n.s x) (n.r x) x
    _ ↔ n.z = n.v := exchange'' _ n.q x n.v

theorem feedback (c : Cal) (x y : K) :
    cur c .H 7 x y = cur c .F 5 x y ↔ (extract c).z = (extract c).v := by
  rw [cur_H7, cur_F5, Nine.feedback]

/-- Alignment makes the archive constant. Misalignment omits D.
    By the slot criterion the lag cannot repair either failure. -/
theorem t7 (c : Cal) (clear : ∀ x y, cur c .F 5 x y = (extract c).D) :
    ¬ R c .H 7 X := by
  intro h
  have bij := (R_H7_iff c).mp h
  have eq (x : K) : (extract c).H₇ x = (extract c).D ↔ (extract c).z = (extract c).v := by
    rw [← clear x 0, ← cur_H7 c x 0, feedback]
  obtain ⟨a, ha⟩ := bij.2 (extract c).D
  have align := (eq a).mp ha
  have same := ((eq 0).mpr align).trans ((eq 1).mpr align).symm
  exact (by decide : (0 : K) ≠ 1) (bij.1 same)

#print axioms Nine.feedback
#print axioms feedback
#print axioms t7

end A3
