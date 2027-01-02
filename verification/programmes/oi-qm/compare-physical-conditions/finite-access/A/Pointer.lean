import Std

/- Finite line reduction. Bit i+2 is the site at i on -2 through 14.
   Off-line sites and sites beyond the ends have at most one live
   neighbour. The q=2 rule thus reduces to the shifts below. -/
namespace AccessPointer
abbrev Line := BitVec 17
abbrev Pair := Line × Line

def mark (i : Nat) (b : Bool) : Line := if b then 1#17 <<< i else 0#17

def seed (z x r s k : Bool) : Pair :=
  (mark 0 k ||| mark 2 (!z) ||| mark 4 (!s) ||| mark 6 x |||
   mark 8 ((!r) ^^ x) ||| mark 10 (!k) ||| mark 12 k ||| mark 16 r,
   554#17 ||| mark 7 x ||| mark 11 k)

def step (p : Pair) : Pair :=
  (p.2,p.1 ^^^ ((p.2 <<< 1) &&& (p.2 >>> 1)))

def runs (p : Pair) : Nat → Pair
  | 0 => p
  | n+1 => step (runs p n)

def start (z x r s k : Bool) : Pair :=
  (554#17 ||| mark 7 x ||| mark 11 k,
   mark 0 k ||| mark 2 z ||| mark 4 s ||| mark 8 (!r) |||
   1024#17 ||| mark 12 k ||| mark 16 r)

def read (s : Pair) (n i : Nat) := (runs s n).2.getLsbD i

set_option maxRecDepth 12000 in
set_option maxHeartbeats 4000000 in
theorem pointer (z x r s k : Bool) :
    let init := start z x r s k
    step (seed z x r s k) = init ∧
    read init (if k then 12 else 6) 4 = (z ^^ (s && x)) ∧
    (s = true → (read init 2 4,read init 2 6,read init 3 5) =
      (z,x,!(z && x))) ∧
    (k = true → (read init 1 1, read init 11 11) = (!z,!x)) := by
  cases z <;> cases x <;> cases r <;> cases s <;> cases k <;> decide +kernel
end AccessPointer
#print axioms AccessPointer.pointer
