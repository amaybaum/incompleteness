/-!
One room with two carriers, one contact law, two observers (core Lean).
Room value: context i < 15 (a largest set of tests that do not disturb each other) and digits a < 16. Tests p = 1..15:
bits 0,1 = X part, bits 2,3 = Z part. A pointer (p; m, h) meets the room:
  m -> m + ans i a p,   a -> a + sh i p + h·p,   i -> to i p,   h stays.
h is the hidden digit of the pointer. Observer Q: h fair and unknown. Observer C: the same pointers, h known.
-/
def ctxs : List (List Nat) := [[0,1,2,3],
  [0,1,8,9],
  [0,1,10,11],
  [0,2,4,6],
  [0,2,5,7],
  [0,3,12,15],
  [0,3,13,14],
  [0,4,8,12],
  [0,4,10,14],
  [0,5,8,13],
  [0,5,10,15],
  [0,6,9,15],
  [0,6,11,13],
  [0,7,9,14],
  [0,7,11,12]]
def fTab : List Nat := [32768, 16384, 8192, 8192, 16384, 34304, 35328, 32768, 512, 2048, 4096, 28672, 24832, 25600, 57344]
def toTab : List (List Nat) := [[0,0,0,0,3,4,3,4,1,1,2,2,5,6,6,5],
  [1,1,0,0,7,9,11,13,1,1,2,2,7,9,13,11],
  [2,2,0,0,8,10,12,14,1,1,2,2,14,12,8,10],
  [3,0,3,0,3,4,3,4,7,11,8,12,7,12,8,11],
  [4,0,4,0,3,4,3,4,9,13,10,14,14,9,13,10],
  [5,0,0,5,7,10,11,14,7,11,10,14,5,6,6,5],
  [6,0,0,6,8,9,12,13,9,13,8,12,5,6,6,5],
  [7,1,3,5,7,9,3,14,7,1,8,14,7,9,8,5],
  [8,2,3,6,8,10,3,13,7,13,8,2,7,6,8,10],
  [9,1,4,6,7,9,12,4,9,1,10,12,7,9,6,10],
  [10,2,4,5,8,10,11,4,9,11,10,2,5,9,8,10],
  [11,1,3,5,3,10,11,13,1,11,10,12,5,12,13,11],
  [12,2,3,6,3,9,12,14,9,11,2,12,14,12,6,11],
  [13,1,4,6,8,4,11,13,1,13,8,14,14,6,13,11],
  [14,2,4,5,7,4,12,14,7,13,2,14,14,12,13,5]]
def shTab : List (List Nat) := [[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,2,2,0,0,2,2,0,0,0,0,0],
  [0,0,0,0,0,0,2,2,0,2,0,2,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,2,0,2,0,0,0,0,0,0],
  [0,0,0,0,0,0,2,0,0,0,0,2,0,0,0,0],
  [0,0,0,2,0,0,0,0,0,0,0,0,2,0,0,0],
  [0,0,0,2,0,0,0,0,0,0,0,0,2,0,0,0],
  [0,0,0,2,0,2,0,0,2,0,0,0,0,0,2,0],
  [0,0,0,2,2,0,0,0,0,0,2,0,0,2,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]]
def ctx (i : Nat) := ctxs.getD i []
def next (i p : Nat) := (toTab.getD i []).getD p 0
def sh (i p : Nat) := (shTab.getD i []).getD p 0
def cnt (n : Nat) : Nat := n % 2 + n / 2 % 2
/-- true iff the tests disturb each other -/
def omega (p q : Nat) : Bool := (cnt ((p &&& 3) &&& (q >>> 2)) + cnt ((p >>> 2) &&& (q &&& 3))) % 2 == 1
/-- sign of the product of two commuting Hermitian Pauli operators -/
def beta (p q : Nat) : Bool :=
  let y := fun r : Nat => cnt ((r &&& 3) &&& (r >>> 2))
  (y p + y q + 2 * cnt ((p >>> 2) &&& (q &&& 3)) + 3 * y (p ^^^ q)) % 4 == 2
def ans (i a p : Nat) : Bool := omega a p ^^ (fTab.getD i 0).testBit p
def room' (i a p : Nat) (h : Bool) : Nat := (a ^^^ sh i p) ^^^ (if h then p else 0)
/-- contents that Q cannot tell from (i, a): same answers to the tests of the context -/
def cell (i a : Nat) : List Nat := (List.range 16).filter (fun x => (ctx i).all (fun q => ans i x q == ans i a q))
def allC : List Nat := List.range 15
def allA : List Nat := List.range 16
def tests : List Nat := (List.range 16).drop 1

/-- **Q, part 1.** Each cell has four contents, and its certain answers follow the product rule of the Pauli operators. -/
theorem Q_states : allC.all (fun i => allA.all (fun a => (cell i a).length == 4 &&
    (ctx i).all (fun x => (ctx i).all (fun y => (ans i a x ^^ ans i a y ^^ ans i a (x ^^^ y)) == (beta x y && x != y && x != 0 && y != 0))))) = true := by
  decide +kernel
/-- **Q, part 2.** A test inside the context is certain and moves the cell to itself, for both values of h. -/
theorem Q_certain : allC.all (fun i => allA.all (fun a => tests.all (fun p => !(ctx i).contains p ||
    (next i p == i && (cell i a).all (fun x => ans i x p == ans i a p &&
      (cell i a).contains (room' i x p true) && (cell i a).contains (room' i x p false)))))) = true := by decide +kernel
/-- **Q, part 3.** A test p outside the context has fair answers: 2 of the 4 contents of the cell say "1". -/
theorem Q_fair : allC.all (fun i => tests.all (fun p => (ctx i).contains p || allA.all (fun a =>
    ((cell i a).filter (fun x => ans i x p)).length == 2))) = true := by decide +kernel
/-- **Q, part 4.** Take the contents a' of one cell that give the same answer as a, and h' = 0, 1: 2 × 2 cases. They all land in
one cell of the new context, on different contents, so they fill it evenly. The new cell has the answer just given to p and
keeps every old certain answer that p does not disturb (`Q_new`). With parts 1-3: for every sequence of tests Q sees exactly
projective Pauli tests on two two-level quantum carriers. -/
theorem Q_even : allC.all (fun i => tests.all (fun p => (ctx i).contains p || allA.all (fun a => allA.all (fun a' =>
    !((ctx i).all (fun q => ans i a q == ans i a' q) && ans i a p == ans i a' p) || [true, false].all (fun h' =>
      (ctx (next i p)).all (fun q => ans (next i p) (room' i a p false) q == ans (next i p) (room' i a' p h') q) &&
      (room' i a p false != room' i a' p h' || (a == a' && h' == false)) &&
      (room' i a p true != room' i a' p h' || (a == a' && h' == true)))))))= true := by decide +kernel
theorem Q_new : allC.all (fun i => tests.all (fun p => (ctx i).contains p || allA.all (fun a => [true, false].all (fun h =>
    (ctx (next i p)).contains p && ans (next i p) (room' i a p h) p == ans i a p &&
    (ctx i).all (fun q => omega p q || ((ctx (next i p)).contains q && ans (next i p) (room' i a p h) q == ans i a q)))))) = true := by
  decide +kernel
/-- **C.** The same contacts with known hidden digits: four tests in a row (XI, IX, ZI, IZ) tell all 16 contents apart,
whatever the four known digits are. So C has one joint reading of everything. -/
def four (i a : Nat) (h : Nat) : List Bool :=
  let i1 := next i 1; let a1 := room' i a 1 (h.testBit 0)
  let i2 := next i1 2; let a2 := room' i1 a1 2 (h.testBit 1)
  let i3 := next i2 4; let a3 := room' i2 a2 4 (h.testBit 2)
  [ans i a 1, ans i1 a1 2, ans i2 a2 4, ans i3 a3 8]
theorem C_reads_all : allC.all (fun i => allA.all (fun h => allA.all (fun a => allA.all (fun a' =>
    a == a' || four i a h != four i a' h)))) = true := by decide +kernel
/-- **Square.** In every context, content and for all hidden digits the three answers of each row and column multiply as Pauli signs. -/
def run3 (i a h x y : Nat) : Bool :=
  let i1 := next i x; let a1 := room' i a x (h.testBit 0)
  let i2 := next i1 y; let a2 := room' i1 a1 y (h.testBit 1)
  ans i a x ^^ ans i1 a1 y ^^ ans i2 a2 (x ^^^ y)
theorem square_every_run : allC.all (fun i => allA.all (fun a => [0,1,2,3].all (fun h =>
    [(1,2),(8,4),(9,6),(1,8),(2,4)].all (fun l => run3 i a h l.1 l.2 == false) && run3 i a h 3 12 == true))) = true := by decide +kernel
/-- no fixed answers do this -/
theorem square_no_fixed_answers : (List.range 512).all (fun v =>
    let g := fun k => v.testBit k
    !(!(g 0 ^^ g 1 ^^ g 2) && !(g 3 ^^ g 4 ^^ g 5) && !(g 6 ^^ g 7 ^^ g 8) &&
      !(g 0 ^^ g 3 ^^ g 6) && !(g 1 ^^ g 4 ^^ g 7) && (g 2 ^^ g 5 ^^ g 8))) = true := by decide +kernel
/-- **Disturbance** (transition formula). A certain answer q that the test p disturbs is turned exactly when h = 1. So the chance of
disturbance is the chance of h = 1, for every start distribution. Hidden digit known and 0: no disturbance. -/
theorem kick_law : allC.all (fun i => allA.all (fun a => tests.all (fun p => (ctx i).contains p || (ctx i).all (fun q =>
    [true, false].all (fun h => ans (next i p) (room' i a p h) q == (ans i a q ^^ (h && omega p q))))))) = true := by decide +kernel
/-- **Where the context acts.** For compatible p, q the change of the answer to q caused by testing p is a function of the
context alone, never of a or h; it is zero if q is certain for Q; and in every context some pair changes. C can see it, Q cannot. -/
theorem hidden_change : allC.all (fun i =>
    tests.all (fun p => tests.all (fun q => omega p q || (
      let d := ans (next i p) (room' i 0 p false) q ^^ ans i 0 q
      (!(ctx i).contains q || !d) && allA.all (fun a => [true, false].all (fun h =>
        (ans (next i p) (room' i a p h) q ^^ ans i a q) == d))))) &&
    tests.any (fun p => tests.any (fun q => !omega p q && (ans (next i p) (room' i 0 p false) q != ans i 0 q)))) = true := by decide +kernel
#print axioms Q_even
#print axioms Q_new
#print axioms Q_fair
#print axioms square_every_run
#print axioms kick_law
#print axioms C_reads_all
#print axioms hidden_change
