import Native

namespace OE.Native

private theorem through (u : Field) (w : Wave u) (t i : Int) :
    u (t-1) i = (u (t+1) i ^^ (u t (i+1) ^^ u t (i-1))) := by
  rw [← w]
  cases u (t+1) i <;> cases u (t-1) i <;> rfl

/-- Response to R1. The actual history uses u up to the tick-2 cut.
    v is the passive continuation of the modified state, extended
    mathematically backwards. v 1 0 is the newly set previous slot,
    not a change to earlier events. Admitting this operation differs
    from granting the same additive kick on every trial. -/
theorem overwrite {u v : Field} (a : Wave u) (b : Wave v)
    (period : ∀ t j, v t (j+12) = v t j) (wrap : ∀ t j, u t (j+12) = u t j)
    (q : ∀ j, v 2 j = u 2 j)
    (p : ∀ j, 1 ≤ j → j ≤ 11 → v 1 j = u 1 j)
    (k : Bool) (set : v 1 0 = k) (e6 : u 0 6 = false) (e7 : u 0 7 = false) :
    (v 3 9 ^^ v 9 9) = u 0 0 ∧
    ((v 2 9 ^^ v 10 9) ^^ k) = (u (-1) 0 ^^ u 0 1) := by
  have d3 : (v 3 9 ^^ v (-3) 9) = (v 0 12 ^^ v 0 6) := diamond b 9 3 0
  have d2 : (v 2 9 ^^ v (-2) 9) = (v 0 11 ^^ v 0 7) := diamond b 9 2 0
  have same (j : Int) (lo : 2 ≤ j) (hi : j ≤ 10) : v 0 j = u 0 j := by
    have c := through v b 1 j
    have d := through u a 1 j
    change v 0 j = (v 2 j ^^ (v 1 (j+1) ^^ v 1 (j-1))) at c
    rw [c, q, p (j+1) (by omega) (by omega), p (j-1) (by omega) (by omega)]
    exact d.symm
  have cycle (j : Int) : v (j+12) 9 = v j 9 := recurrence b 6 period j 9
  constructor
  · rw [show v 9 9 = v (-3) 9 by simpa using cycle (-3), d3, same 6 (by decide) (by decide), e6,
      Bool.xor_false, show v 0 12 = v 0 0 from period 0 0]
    have c : v 0 0 = (v 2 0 ^^ (v 1 1 ^^ v 1 (-1))) := through v b 1 0
    have h : v 1 (-1) = u 1 (-1) := by
      rw [← period 1 (-1), ← wrap 1 (-1)]
      exact p _ (by decide) (by decide)
    rw [c, q, p 1 (by decide) (by decide), h]
    exact (through u a 1 0).symm
  · rw [show v 10 9 = v (-2) 9 by simpa using cycle (-2), d2, same 7 (by decide) (by decide), e7,
      Bool.xor_false]
    have c : v 0 11 = (v 2 11 ^^ (v 1 12 ^^ v 1 10)) := through v b 1 11
    have d : u 2 11 = (u 0 11 ^^ (u 1 12 ^^ u 1 10)) :=
      (by decide : ∀ x y z : Bool, (x ^^ y) = z → x = (y ^^ z)) _ _ _ (a 1 11)
    have g : u 1 0 = (u (-1) 0 ^^ (u 0 1 ^^ u 0 (-1))) :=
      (by decide : ∀ x y z : Bool, (x ^^ y) = z → x = (y ^^ z)) _ _ _ (a 0 0)
    rw [c, q, p 10 (by decide) (by decide), show v 1 12 = v 1 0 from period 1 0,
        set, d, show u 1 12 = u 1 0 from wrap 1 0, g,
        show u 0 11 = u 0 (-1) by simpa using wrap 0 (-1)]
    cases u 0 (-1) <;> cases u (-1) 0 <;> cases u 0 1 <;> cases u 1 10 <;> cases k <;> rfl

end OE.Native
#print axioms OE.Native.overwrite
