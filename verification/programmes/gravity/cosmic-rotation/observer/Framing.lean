/- Fixed threshold clock recovery at a single site on one spacetime parity.
   A half-block has twelve observations, with offsets separated by two ticks. -/
namespace Framing

def pattern := [2,0,1,1,0,1,1,2, 1,2,0,1,1,0,2,1, 0,1,2,1,0,1,1,2]

def click (s t : Nat) : Bool := (t / 8 + pattern[t%24]! + 6 - s) % 6 < 3

def word (r s : Nat) : Nat :=
  (List.range 12).foldl (fun a i => 2*a+(click s (2*i+r)).toNat) 0

def even := [4074,3579,2239,21,516,1856]
def odd := [3952,2046,479,143,2049,3616]

theorem table :
    (List.range 6).map (word 0) = even ∧
    (List.range 6).map (word 1) = odd ∧
    (even ++ odd).eraseDups.length = 12 := by decide +kernel

theorem compare :
    ∀ r : Fin 2, ∀ s : Fin 6,
    (click s.val (18+r.val) != click s.val (22+r.val)) = (s.val%3 == 1) := by
  decide +kernel

def outside (book : List Nat) : Bool :=
  (4095::book).all fun a => (4095::book).all fun b => (List.range 11).all fun k =>
    let window := ((4096*a+b) / (2^(11-k))) % 4096
    !((even ++ odd).contains window)

set_option maxRecDepth 4000 in
set_option maxHeartbeats 1600000 in
theorem noFalseLock : outside even = true ∧ outside odd = true := by
  decide +kernel

#print axioms table
#print axioms compare
#print axioms noFalseLock

def oldClick (s t : Nat) : Bool :=
  (t / 8 + [2,1,1,0][t%4]! + 6 - s) % 6 < 3

def place (v : Nat) : List Nat → List Nat
  | [] => [v]
  | a::rest => if v ≤ a then v::a::rest else a::place v rest

def histogram (read : Nat → Nat → Bool) (s : Nat) :=
  ((List.range 8).map fun r =>
    (List.range 6).foldl (fun a j => 2*a + (read s (8*j+r)).toNat) 0).foldr place []

set_option maxRecDepth 4000 in
theorem sameLaw :
    ∀ s : Fin 6, histogram click s.val = histogram oldClick s.val := by
  decide +kernel

#print axioms sameLaw
end Framing
