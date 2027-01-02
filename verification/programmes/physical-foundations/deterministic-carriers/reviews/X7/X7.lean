import Mathlib
/-! X7. Tables ctxs, fTab, toTab, shTab copied from CO/Coexist.lean (law of CO, n = 2). New: slots, two rooms, inert records, twins, slot counting. -/
namespace X7
/-- **Twins.** Any room (contents S, any answers, any reaction that depends on the pointer's test and hidden digit only).
Two rooms with equal contents, met by the same unread pointers: every record is 0 (false), for every list of tests. -/
def twin {S P H : Type} (ans : S → P → Bool) (step : S → P → H → S) : S → S → List (P × H) → List Bool
  | _, _, [] => []
  | a, b, (p, h) :: r => ((false ^^ ans a p) ^^ ans b p) :: twin ans step (step a p h) (step b p h) r
theorem twins {S P H : Type} (ans : S → P → Bool) (step : S → P → H → S) (s : S) (l : List (P × H)) :
    ∀ r ∈ twin ans step s s l, r = false := by
  induction l generalizing s with
  | nil => simp [twin]
  | cons x r ih =>
    intro y hy
    simp only [twin, List.mem_cons] at hy
    rcases hy with rfl | hy
    · cases ans s x.1 <;> rfl
    · exact ih _ y hy
/-- quantum side: XX, ZZ, YY multiply to -1, so the records 0,0,0 never occur. Matrices over Gaussian integers written as X, Z, iY. -/
theorem pauli_pairs : let X : Matrix (Fin 2) (Fin 2) ℤ := !![0,1;1,0]; let Z : Matrix (Fin 2) (Fin 2) ℤ := !![1,0;0,-1]
    let W : Matrix (Fin 2) (Fin 2) ℤ := !![0,1;-1,0]  -- W = iY, so Y⊗Y = -(W⊗W)
    (Matrix.kronecker X X) * (Matrix.kronecker Z Z) * (-(Matrix.kronecker W W)) = -1 := by decide +kernel
/-- **Slots.** A one-to-one contact that must send every room context to its new context whatever the slot holds needs an
infinite slot, if tests join contexts: `nxt` not one-to-one and slots finite is impossible. -/
theorem slot_must_be_ready {C E : Type} [Finite E] [Nonempty E] [Finite C] (nxt : C → C) (f : C × E → C × E)
    (hf : Function.Injective f) (h : ∀ c e, (f (c, e)).1 = nxt c) : Function.Surjective nxt := by
  have hs : Function.Surjective f := Finite.surjective_of_injective hf
  intro c
  obtain ⟨⟨c', e⟩, hx⟩ := hs (c, Classical.arbitrary E)
  exact ⟨c', by rw [← h c' e, hx]⟩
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
/-- old contexts that a test p sends to j; the slot value is the place in this list (place 0 = j itself) -/
def pre (p j : Nat) : List Nat := j :: (List.range 15).filter (fun i => i != j && next i p == j)
/-- reversible contact of CO: room (i,a), pointer (p,m,h,e) -/
def contact (i a p : Nat) (m h : Bool) (e : Nat) : (Nat × Nat) × (Bool × Bool × Nat) :=
  let j := next i p; let k := (pre p j).getD e 0
  ((k, ((a ^^^ sh i p) ^^^ sh k p) ^^^ (if h then p else 0)), (m ^^ ans i a p, h, (pre p j).idxOf i))
/-- slots of three ready pointers p,q,p after room A in context i -/
def slots (i p q : Nat) : List Nat :=
  let i1 := next i p; let i2 := next i1 q
  [(pre p i1).idxOf i, (pre q i2).idxOf i1, (pre p (next i2 p)).idxOf i2]
def third_equals_first (iA b h : Nat) : Bool :=
  let e := slots iA 10 14
  let r1 := contact 0 b 10 false (h.testBit 0) (e.getD 0 0)
  let r2 := contact r1.1.1 r1.1.2 14 false (h.testBit 1) (e.getD 1 0)
  let r3 := contact r2.1.1 r2.1.2 10 false (h.testBit 2) (e.getD 2 0)
  r1.2.1 == r3.2.1
/-- **Read between two rooms.** Room B in context 0 = {XI, IX, XX}; tests IY, ZY, IY by pointers that met room A before (their
partner digits at B are arbitrary, so reading in between changes nothing). A in context 0: third answer = first, always.
A in context 4: third answer ≠ first, always. The tests do not disturb each other and A's digits play no part. -/
theorem slot_tells_context : (List.range 16).all (fun b => (List.range 8).all (fun h =>
    third_equals_first 0 b h == true && third_equals_first 4 b h == false)) = true := by decide +kernel
/-- **Records are inert.** Room, partner digit and slot after a contact do not depend on the record m. -/
theorem record_inert (i a p e : Nat) (m m' h : Bool) :
    (contact i a p m h e).1 = (contact i a p m' h e).1 ∧ (contact i a p m h e).2.2 = (contact i a p m' h e).2.2 := ⟨rfl, rfl⟩
end X7
#print axioms X7.twins
#print axioms X7.pauli_pairs
#print axioms X7.slot_must_be_ready
#print axioms X7.slot_tells_context
#print axioms X7.record_inert
