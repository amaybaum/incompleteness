import Native

namespace OE.Native

/-- Reply to R1. A comparison of the raw current at one adjacent address
    at one time, with a partial time log, suffices for the two inputs.
    This does not include the data needed to recover the whole start. -/
theorem one_more_sample {u : Field} (w : Wave u) (per : ∀ t i, u t (i+12) = u t i)
    (e1 : u 0 1 = false) (e6 : u 0 6 = false) :
    (u 3 9 ^^ u 9 9) = u 0 0 ∧ (u 4 9 ^^ u 3 8) = u (-1) 0 := by
  have x : (u 3 9 ^^ u (-3) 9) = (u 0 12 ^^ u 0 6) := diamond w 9 3 0
  have cycle : u 9 9 = u (-3) 9 := by
    have r := recurrence w 6 per (-3) 9
    rw [show (-3:Int) + 2*((6:Nat):Int) = 9 by decide] at r
    exact r
  have wrap : u 0 12 = u 0 0 := per 0 0
  rw [cycle, x, wrap, e6, Bool.xor_false]
  refine ⟨rfl, ?_⟩
  have shift (t i : Int) :
      (u (t+1) i ^^ u t (i-1)) = (u t (i+1) ^^ u (t-1) i) := by
    exact (by decide : ∀ a b c d : Bool, (a ^^ b) = (c ^^ d) → (a ^^ d) = (c ^^ b))
      _ _ _ _ (w t i)
  calc
    (u 4 9 ^^ u 3 8) = (u 3 10 ^^ u 2 9) := shift 3 9
    _ = (u 2 11 ^^ u 1 10) := shift 2 10
    _ = (u 1 12 ^^ u 0 11) := shift 1 11
    _ = (u 0 13 ^^ u (-1) 12) := shift 0 12
    _ = u (-1) 0 := by
      rw [show u 0 13 = u 0 1 from per 0 1, e1, Bool.false_xor]
      exact per (-1) 0

/-- A1 supplies q10 and its incoming parity D10. Granting the local
    net input suffices for the next q9 without a new central site. -/
theorem local_repair {u : Field} (w : Wave u) :
    u 3 9 = (nbr (u 2) 9 ^^ (u 2 10 ^^ (u 2 10 ^^ u 1 9))) := by
  have eq : (u 3 9 ^^ u 1 9) = nbr (u 2) 9 := w 2 9
  exact (by decide : ∀ a b c d : Bool, (a ^^ b) = c → a = (c ^^ (d ^^ (d ^^ b))))
    _ _ _ _ eq
end OE.Native
#print axioms OE.Native.one_more_sample
#print axioms OE.Native.local_repair
