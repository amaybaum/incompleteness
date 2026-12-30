/- Six-angle scanner at the original cell, analyzer zero.
   t is relative to tick 48. The phase index is in the first frame. -/
namespace Timing
def click (s t : Nat) : Bool :=
  let c := [2,1,1,0][t%4]!
  (t/8 + c + 6 - s) % 6 < 3

def flag (s i : Nat) :=
  click s i == click s (i+13) && click s (i+3) == click s (i+16)

theorem four :
    ∀ s : Fin 6, ∀ i : Fin 8,
      flag s.val i.val = (s.val == 1 || s.val == 4) := by
  decide +kernel

def code (s i n : Nat) : Nat :=
  ((List.range n).map fun j => click s (i+j)).foldl (fun v b => 2*v+b.toNat) 0

def words (n : Nat) := (List.range 48).map fun k => code (k/8) (k%8) n

set_option maxRecDepth 4000 in
theorem consecutive :
    (words 12).eraseDups.length = 48 ∧
    code 0 5 11 = code 1 0 11 := by
  decide +kernel
#print axioms four
#print axioms consecutive
end Timing
