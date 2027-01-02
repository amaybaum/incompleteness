import Coin
/-! EX against IC's coin world: what else an inhabitant can count there. -/
namespace Coin
/-- groups sorted by the noted pointer, asked along 0°: yes in 4 of 6 and in 1 of 2 (a prepared yes/no along 60°: 3/4 and 1/4) -/
theorem second_reading : ((met.filter (!·.z)).filter fun w => yes w.m 0).length = 4 ∧ (met.filter (!·.z)).length = 6 ∧
    ((met.filter (·.z)).filter fun w => yes w.m 0).length = 1 ∧ (met.filter (·.z)).length = 2 ∧ ((prep 1).filter fun m => yes m 0).length = 3 := by decide +kernel
/-- groups sorted by the crosswise answer ARE prepared bodies: along 0° and along 120°, mark by mark -/
theorem cross_groups : ((met.filter (!·.c)).map (·.m)).Perm (prep 0) ∧ ((met.filter (·.c)).map (·.m)).Perm (prep 2) := by decide +kernel
/-- **Record AND full return.** Look crosswise at B (c known, pointer kept, as `names_direction` and `full_return` use it). Let the body meet ANOTHER blank device with the same digit:
it is back in every run, and B still shows the way. -/
theorem record_and_return : ∀ w ∈ met, yes (C ⟨w.m, false, w.c⟩).m 0 = true ∧ yes w.m 1 = !w.z := by decide +kernel
/-- the look built with a helper (yes along 0°, meets B, asked along 0°): all 32 runs as (body and B, helper's mark) -/
def helped : List (W × Nat) := met.flatMap fun w => (prep 0).map fun k => (w, k)
def no (p : W × Nat) : Bool := !yes (C ⟨p.2, p.1.z, p.1.c⟩).m 0
/-- "no" in 12 of 32 = 3/8; then c = 1 for sure, the body comes back after B in every run; but B's pointer still tells the way in 8 of the 12 (quantum theory: in half) -/
theorem helper : (helped.filter no).length = 12 ∧ (∀ p ∈ helped, no p = true → p.1.c = true ∧ yes (C ⟨p.1.m, (C ⟨p.2, p.1.z, p.1.c⟩).z, p.1.c⟩).m 0 = true) ∧
    ((helped.filter no).filter fun p => (C ⟨p.2, p.1.z, p.1.c⟩).z == p.1.z).length = 8 := by decide +kernel
/-- exact copy and full return: the copier M has digit r, B's digit becomes c+r. Whoever sees r lets the body also meet a device with digit 1 if r = 1: back in all runs, M keeps the way -/
theorem copy_and_return : ∀ w ∈ met, ∀ r : Bool, let b := (C ⟨w.m, w.z, w.c != r⟩).m; yes (if r then (C ⟨b, false, true⟩).m else b) 0 = true := by decide +kernel
end Coin
#print axioms Coin.second_reading
#print axioms Coin.cross_groups
#print axioms Coin.record_and_return
#print axioms Coin.helper
#print axioms Coin.copy_and_return
