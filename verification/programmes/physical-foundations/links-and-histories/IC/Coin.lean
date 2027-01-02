/-! WORLD "COIN".  Own contents, one-to-one, no names, no calls.  Written by IC (AI participant).  Core Lean.
A body holds one mark m (place 60·m degrees); it says yes along 60·t if the mark is at most 60 degrees away. "Prepared yes along 60·t": mark at t (2 of 4), t+1, t-1 (1 of 4 each).
A device holds a pointer z (blank: false) and a hidden fair digit c; the crosswise look shows c.
Contact along 60: the pointer notes the way; if c is set, the mark is mirrored about 60 degrees. -/
namespace Coin
def yes (m t : Nat) : Bool := (m + 6 - t + 1) % 6 ≤ 2
def prep (t : Nat) : List Nat := [t % 6, t % 6, (t+1) % 6, (t+5) % 6]
structure W where (m : Nat) (z c : Bool) deriving DecidableEq
def C (w : W) : W := ⟨if w.c then (8 - w.m) % 6 else w.m, w.z != !(yes w.m 1), w.c⟩
def all : List W := (List.range 6).flatMap fun m => [false,true].flatMap fun z => [false,true].map fun c => ⟨m,z,c⟩
/-- the contact is its own reverse, for all 24 contents -/
theorem undo : ∀ w ∈ all, C (C w) = w ∧ C w ∈ all := by decide +kernel
def start (t : Nat) : List W := (prep t).flatMap fun m => [false,true].map fun c => ⟨m,false,c⟩
def s (b : Bool) : Int := if b then 1 else -1
def sum (l : List W) (f : W → Int) : Int := (l.map f).foldl (·+·) 0
def met : List W := (start 0).map C
/-- body alone: averages 1/4, 1/2, 1/4 (of 8) along 0, 60, 120; pointer "up" in 3/4; pointer = way in every run -/
theorem one_body : [0,1,2].map (fun t => sum met fun w => s (yes w.m t)) = [2,4,2] ∧ (met.filter (!·.z)).length = 6 ∧ ∀ w ∈ met, yes w.m 1 = !w.z := by decide +kernel
/-- with the crosswise look c: each answer in half the runs; the body is then sure along 0 or sure along 120 (as prepared) -/
theorem names_direction : (met.filter (!·.c)).map (·.m) = prep 0 ∧ ∀ w ∈ met, (w.c = true → yes w.m 2 = true) ∧ (w.c = false → yes w.m 0 = true) := by decide +kernel
/-- return: every run, for each crosswise answer (p = p' = 1), from both starts "yes" and "no" -/
theorem full_return : (∀ w ∈ met, yes (C w).m 0 = true) ∧ ∀ w ∈ (start 3).map C, yes (C w).m 0 = false := by decide +kernel
/-- pointer copied, the copier redrawing c: 10 of 16 = 5/8 -/
theorem copied : ((met.flatMap fun w => [false,true].map fun r => C {w with c := w.c != r}).filter fun w => yes w.m 0).length = 10 ∧ (met.flatMap fun w => [w,w]).length = 16 := by decide +kernel
/-- averages with the pointer: 2 of 8 = 1/4 and 1/4 (quantum 1/2, 1/2); with the crosswise answer 3/4, -3/4 (quantum the same) -/
theorem pointer : sum met (fun w => s (yes w.m 0) * s (!w.z)) = 2 ∧ sum met (fun w => s (yes w.m 2) * s (!w.z)) = 2
  ∧ sum met (fun w => s (yes w.m 0) * s (!w.c)) = 6 ∧ sum met (fun w => s (yes w.m 2) * s (!w.c)) = -6 := by decide +kernel
/-- used device on a fresh body, sure along 0 and asked along 0: sum over 32 -/
def H (t : Nat) : Int := (met.map fun w => ((prep 0).map fun k => s (yes w.m t) * s (yes (C ⟨k, w.z, w.c⟩).m 0)).foldl (·+·) 0).foldl (·+·) 0
/-- 20/32 = 5/8 and -16/32 = -1/2: both as in quantum theory. So S = 1/4+1/4+5/8+1/2 = 13/8; with the crosswise answer itself S = 2. -/
theorem used : H 0 = 20 ∧ H 2 = -16 := by decide +kernel
end Coin
#print axioms Coin.undo
#print axioms Coin.names_direction
#print axioms Coin.full_return
#print axioms Coin.copied
#print axioms Coin.pointer
#print axioms Coin.used
