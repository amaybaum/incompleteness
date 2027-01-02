/-! TWO COUNTER-WORLDS.  Core Lean, exact whole numbers.  Written by DX (an AI participant).
PART 1, "ACQUAINTED": real quantum contacts plus one unseen note, "these two have met before".
Amplitudes are a + b*sqrt3, written (a, b); every turn multiplies the true amplitude by 2, so the plain number 4^turns is the total weight.
Three bodies, all start yes along 0.  Axis k means k*60 degrees. -/
namespace Acquainted
abbrev N := Int × Int
def ad (x y : N) : N := (x.1 + y.1, x.2 + y.2)
def ml (x y : N) : N := (x.1*y.1 + 3*(x.2*y.2), x.1*y.2 + x.2*y.1)
def ng (x : N) : N := (-x.1, -x.2)
structure St where (a0 a1 a2 a3 a4 a5 a6 a7 : N)        -- index = bit0 + 2*bit1 + 4*bit2; bit = 1 means "no"
def get (s : St) : Nat → N
  | 0 => s.a0 | 1 => s.a1 | 2 => s.a2 | 3 => s.a3 | 4 => s.a4 | 5 => s.a5 | 6 => s.a6 | _ => s.a7
def mk (f : Nat → N) : St := ⟨f 0, f 1, f 2, f 3, f 4, f 5, f 6, f 7⟩
def flip (t i : Nat) : Nat := if t.testBit i then t - 2^i else t + 2^i
/-- 2cos, 2sin of k*30 degrees, k = 0..11 -/
def c (k : Nat) : N := ([(2,0),(0,1),(1,0),(0,0),(-1,0),(0,-1),(-2,0),(0,-1),(-1,0),(0,0),(1,0),(0,1)] : List N).getD (k % 12) (0,0)
def sn (k : Nat) : N := c (k + 9)
/-- turn body i by k*60 degrees (amplitudes times 2) -/
def turn (i k : Nat) (s : St) : St := mk fun t =>
  if t.testBit i then ad (ml (sn k) (get s (flip t i))) (ml (c k) (get s t)) else ad (ml (c k) (get s t)) (ng (ml (sn k) (get s (flip t i))))
/-- one law for all pairs: body i, device j, axis k.  `met`: these two have met before; then the body also gets a sign along the axis (a half turn). Amplitudes times 4. -/
def contact (met : Bool) (i j k : Nat) (s : St) : St :=
  let u := turn i (12 - k) s
  turn i k (mk fun t => let x := get u (if t.testBit i then flip t j else t); if met && t.testBit i then ng x else x)
def start : St := ⟨(1,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)⟩
def sq (x : N) : N := ml x x
def sum (f : Nat → N) : N := ad (ad (ad (f 0) (f 1)) (ad (f 2) (f 3))) (ad (ad (f 4) (f 5)) (ad (f 6) (f 7)))
/-- weight of the runs in which body i, asked along 0, says yes -/
def yes (i : Nat) (s : St) : N := sum fun t => if t.testBit i then (0,0) else sq (get s t)
/-- summed product of the answers of i and j, both asked along 0 -/
def prod (i j : Nat) (s : St) : N := sum fun t => if t.testBit i == t.testBit j then sq (get s t) else ng (sq (get s t))
def U : St := contact false 0 1 1 start                 -- body 0 meets blank device 1 along 60 degrees
def UH : St := contact false 2 1 1 U                    -- device 1, uncopied, used as a device on the fresh body 2
/-- body asked along 0 or 120 (turned back by 0 or 2 steps first) -/
def ask0 (k : Nat) (s : St) : St := turn 0 (12 - k) s
/-- **S = 17/8 exactly** (weights: 4^3 after U and one turn, 4^5 after UH and one turn) -/
theorem uncopied : ad (ad (ml (16,0) (prod 0 1 (ask0 0 U))) (ml (16,0) (prod 0 1 (ask0 2 U)))) (ad (prod 0 2 (ask0 0 UH)) (ng (prod 0 2 (ask0 2 UH)))) = (17 * 4^5 / 8, 0) := by decide
/-- same pair, same contact again: without the note yes for certain (weight 4^4), with the note only 1/4 -/
theorem again_quantum : yes 0 (contact false 0 1 1 U) = (4^4, 0) := by decide
theorem again_met : yes 0 (contact true 0 1 1 U) = (4^4 / 4, 0) := by decide
/-- a stranger finds 5/8 in both worlds -/
theorem stranger : yes 0 (contact false 0 2 1 U) = (5 * 4^4 / 8, 0) := by decide
#print axioms uncopied
#print axioms again_met
#print axioms again_quantum
#print axioms stranger
end Acquainted
/-! PART 2: in D2's world "names and calls" (law as in ../D2/calls.py) records or a closed loop give messages although no pair meets twice. -/
namespace Calls
structure B where (name : Nat) (r h : Bool) (s : Nat)   -- s: 0 open, 1 locked, 2 spent
abbrev W := List B
def nil : B := ⟨0, false, false, 2⟩
def setAt (w : W) (i : Nat) (b : B) : W := w.set i b
def meet (nm i j : Nat) (w : W) : W :=
  let x := w.getD i nil; let y := w.getD j nil; let z : B := ⟨nm, x.r ^^ y.r, x.h ^^ y.h, 0⟩; (w.set i z).set j z
/-- i is asked a: shows r + a*h; all others hear (name, a) -/
def shown (w : W) (i : Nat) (a : Bool) : Bool := let x := w.getD i nil; if x.s == 2 then x.r else x.r ^^ (a && x.h)
def ask (i : Nat) (a : Bool) (w : W) : W :=
  let x := w.getD i nil
  if x.s == 2 then w else
  (w.map fun y => if y.s == 0 then ⟨y.name, y.r ^^ (a && y.h), a, if y.name == x.name then 1 else 0⟩ else y).set i ⟨x.name, x.r ^^ (a && x.h), x.h, 2⟩
def w0 (p q u v f : Bool) : W := [⟨1,p,false,0⟩, ⟨2,q,false,0⟩, ⟨3,u,false,0⟩, ⟨4,v,false,0⟩, ⟨5,f,false,0⟩]
/-- couples 0-1 and 2-3; ask 0 and 2, keep both answers; 1 meets 3 (first meeting); body 4 far away is asked a; then 1 is asked. -/
def readA (w : W) (a : Bool) : Bool :=
  let w := meet 12 2 3 (meet 11 0 1 w)
  let x := shown w 0 false; let w := ask 0 false w
  let y := shown w 2 false; let w := ask 2 false w
  shown (ask 4 a (meet 13 1 3 w)) 1 true ^^ x ^^ y
/-- no asking before: meetings 0-1, 2-3, 0-2, 1-3, 0-3, all different pairs -/
def readB (w : W) (a : Bool) : Bool :=
  shown (ask 4 a (meet 15 0 3 (meet 14 1 3 (meet 13 0 2 (meet 12 2 3 (meet 11 0 1 w)))))) 0 true
/-- **The far choice is read in every run, whatever the hidden digits**; body 4 never met any of the others. -/
theorem records_read : ∀ p q u v f a : Bool, readA (w0 p q u v f) a = a := by decide
theorem loop_reads : ∀ p q u v f a : Bool, readB (w0 p q u v f) a = a := by decide
#print axioms records_read
#print axioms loop_reads
end Calls
