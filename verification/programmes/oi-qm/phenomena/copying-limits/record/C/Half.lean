/-! C.  Rounded rule, q = 2, on Z^3.  Every apparatus cell has at most ONE known slot; every other slot in the world is arbitrary.
At tick 2 two disjoint pairs of cells both hold the complete two-slot state (a, b) of the cell (0,0,0), as raw values.
No axiom beyond the listed ones; no assumption about the unknown slots at all (not even randomness). -/
namespace Half
abbrev Slice := Int → Int → Int → Bool
def n (b : Bool) : Nat := if b then 1 else 0
/-- a cell toggles its older value iff 2, 3 or 4 of its six neighbours are 1 now; equal to floor((m+1)/3) mod 2 for m ≤ 6 -/
def thr (m : Nat) : Bool := (m+1)/3 % 2 == 1
def step (p c : Slice) : Slice := fun x y z =>
  Bool.xor (p x y z) (thr (n (c (x-1) y z) + n (c (x+1) y z) + n (c x (y-1) z) + n (c x (y+1) z) + n (c x y (z-1)) + n (c x y (z+1))))

/-- cells whose OLDER slot is known (value 1 at three of them, 0 at the others) -/
def olderCells : List (Int × Int × Int × Bool) :=
  [(-2,0,0,true), (-1,-1,0,false), (-1,1,0,false), (-1,0,-1,false), (-1,0,1,false),
   (1,0,0,true),
   (3,0,0,true), (2,-1,0,false), (2,1,0,false), (2,0,-1,false), (2,0,1,false)]
/-- cells whose NEWER slot is known (value 1 only at (2,0,0)) -/
def newerCells : List (Int × Int × Int × Bool) :=
  [(-1,0,0,false),
   -- second neighbours of (-1,0,0)
   (-3,0,0,false), (-2,-1,0,false), (-2,1,0,false), (-2,0,-1,false), (-2,0,1,false),
   (0,-1,0,false), (0,1,0,false), (0,0,-1,false), (0,0,1,false),
   (-1,-2,0,false), (-1,2,0,false), (-1,0,-2,false), (-1,0,2,false),
   (-1,-1,-1,false), (-1,-1,1,false), (-1,1,-1,false), (-1,1,1,false),
   (2,0,0,true),
   -- second neighbours of (2,0,0)
   (4,0,0,false), (3,-1,0,false), (3,1,0,false), (3,0,-1,false), (3,0,1,false),
   (1,-1,0,false), (1,1,0,false), (1,0,-1,false), (1,0,1,false),
   (2,-2,0,false), (2,2,0,false), (2,0,-2,false), (2,0,2,false),
   (2,-1,-1,false), (2,-1,1,false), (2,1,-1,false), (2,1,1,false)]

/-- no apparatus cell has both slots known, and the source is not among them -/
theorem one_slot : (olderCells.all fun a => newerCells.all fun b => (a.1, a.2.1, a.2.2.1) != (b.1, b.2.1, b.2.2.1)) = true ∧
    ((olderCells ++ newerCells).all fun a => (a.1, a.2.1, a.2.2.1) != (0,0,0)) = true := by decide

theorem copied (p c : Slice) (hp : ∀ a ∈ olderCells, p a.1 a.2.1 a.2.2.1 = a.2.2.2) (hc : ∀ a ∈ newerCells, c a.1 a.2.1 a.2.2.1 = a.2.2.2) :
    let s1 := step p c        -- tick 1
    let s2 := step c s1       -- tick 2
    -- first pair of cells: (-1,0,0) and (1,0,0)
    (s2 (-1) 0 0 = p 0 0 0 ∧ s1 1 0 0 = !(c 0 0 0)) ∧
    -- second pair: the source cell (0,0,0) and (2,0,0)
    (s1 0 0 0 = p 0 0 0 ∧ s2 2 0 0 = c 0 0 0) := by
  simp only [olderCells, newerCells, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true] at hp hc
  obtain ⟨p1,p2,p3,p4,p5,p6,p7,p8,p9,p10,p11⟩ := hp
  obtain ⟨c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c32,c33,c34,c35,c36⟩ := hc
  have a0 : step p c 0 0 0 = p 0 0 0 := by
    simp [step, c1, c7, c8, c9, c10]; cases c 1 0 0 <;> cases p 0 0 0 <;> decide
  have a1 : step p c 1 0 0 = !(c 0 0 0) := by
    simp [step, p6, c19, c25, c26, c27, c28]; cases c 0 0 0 <;> decide
  refine ⟨⟨?_, a1⟩, a0, ?_⟩
  · have b1 : step p c (-2) 0 0 = true := by simp [step, *]; decide
    have b2 : step p c (-1) (-1) 0 = false := by simp [step, *]; decide
    have b3 : step p c (-1) 1 0 = false := by simp [step, *]; decide
    have b4 : step p c (-1) 0 (-1) = false := by simp [step, *]; decide
    have b5 : step p c (-1) 0 1 = false := by simp [step, *]; decide
    show Bool.xor _ _ = _
    simp only [Int.reduceSub, Int.reduceAdd, Int.reduceNeg, c1, b1, b2, b3, b4, b5, a0]
    cases p 0 0 0 <;> decide
  · have b1 : step p c 3 0 0 = true := by simp [step, *]; decide
    have b2 : step p c 2 (-1) 0 = false := by simp [step, *]; decide
    have b3 : step p c 2 1 0 = false := by simp [step, *]; decide
    have b4 : step p c 2 0 (-1) = false := by simp [step, *]; decide
    have b5 : step p c 2 0 1 = false := by simp [step, *]; decide
    show Bool.xor _ _ = _
    simp only [Int.reduceSub, Int.reduceAdd, c19, b1, b2, b3, b4, b5, a1]
    cases c 0 0 0 <;> decide
end Half
#print axioms Half.one_slot
#print axioms Half.copied
