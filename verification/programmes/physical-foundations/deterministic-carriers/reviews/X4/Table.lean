import FiniteReach
/-! prints the exact values of numB and numC of line B1; compared entry by entry in check.py -/
def b01 (b : Bool) : String := if b then "1" else "0"
def allB : List Bool := [false, true]
#eval do
  for x in allB do for w in allB do for y in allB do for a in allB do for d in allB do for b in allB do
    let n := FiniteReach.numB (ℤ√2) ⟨0,1⟩ x w y a d b
    let m := FiniteReach.numC (ℤ√2) x w y a d b
    IO.println s!"B {b01 x} {b01 w} {b01 y} {b01 a} {b01 d} {b01 b} {n.re} {n.im}"
    IO.println s!"C {b01 x} {b01 w} {b01 y} {b01 a} {b01 d} {b01 b} {m.re} {m.im}"
