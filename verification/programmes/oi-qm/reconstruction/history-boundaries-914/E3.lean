import Std

/-!
# A perfect early guess under conditional no-signalling

Every entry counts units of 1/40, including the guess. True denotes B for
Alice, zero for Bob, or the positive sign on the new setting of either wing.
-/

namespace EarlyGuess

inductive Guess where
  | g3 | g1

inductive Setting where
  | s0 | s1 | s2 | s3 | fresh

def index : Setting → Nat
  | .s0 => 0
  | .s1 => 1
  | .s2 => 2
  | .s3 => 3
  | .fresh => 4

-- Used on old settings only. The condition is j ∈ {-t, 3-t} modulo four.
def memberJ (t j : Setting) : Int :=
  match (index t + index j) % 4 with
  | 0 | 3 => 1
  | _ => 0

def alice : Guess → Setting → Int
  | .g3, .s3 | .g1, .s1 => 16
  | .g3, .s1 | .g1, .s3 => 0
  | .g1, .fresh => 12
  | _, _ => 8

def bob : Guess → Setting → Int
  | .g3, .s0 | .g3, .s1 | .g1, .s2 | .g1, .s3 => 8
  | .g3, .fresh => 8
  | .g1, .fresh => 12
  | _, _ => 0

def both : Guess → Setting → Setting → Int
  | .g3, .fresh, .fresh => 5
  | .g1, .fresh, .fresh => 9
  | .g3, .fresh, j => if bob .g3 j = 8 then 6 else 0
  | .g1, .fresh, j => if bob .g1 j = 8 then 2 else 0
  | .g3, t, .fresh => if alice .g3 t = 0 then 0 else 4
  | .g1, t, .fresh => if alice .g1 t = 16 then 12 else if alice .g1 t = 8 then 4 else 0
  | g, t, j => memberJ t j * bob g j

def cell (g : Guess) (x y : Setting) (a b : Bool) : Int :=
  let k := both g x y
  match a, b with
  | true, true => k
  | true, false => alice g x - k
  | false, true => bob g y - k
  | false, false => 20 - alice g x - bob g y + k

set_option maxHeartbeats 1200000 in
theorem conditionalNS (g : Guess) (x y : Setting) :
    let p := cell g x y
    0 ≤ p true true ∧ 0 ≤ p true false ∧ 0 ≤ p false true ∧ 0 ≤ p false false ∧
    p true true + p true false + p false true + p false false = 20 ∧
    p true true + p true false = alice g x ∧
    p false true + p false false = 20 - alice g x ∧
    p true true + p false true = bob g y ∧
    p true false + p false false = 20 - bob g y := by
  cases g <;> cases x <;> cases y <;> decide

-- Positive-positive target counts. In the mixed rows 2*d is (+1,+1,-1,-1).
def target : Setting → Setting → Int
  | .fresh, .fresh => 14
  | .fresh, j => 4 + 2 * (if index j < 2 then 1 else -1)
  | t, .fresh => 8 - 2 * (memberJ t .s0 + memberJ t .s1 - memberJ t .s2 - memberJ t .s3)
  | t, j => 8 * memberJ t j

theorem calibrated (x y : Setting) :
    alice .g3 x + alice .g1 x = (if index x < 4 then 16 else 20) ∧
    bob .g3 y + bob .g1 y = (if index y < 4 then 8 else 20) ∧
    cell .g3 x y true true + cell .g1 x y true true = target x y := by
  cases x <;> cases y <;> decide

theorem perfect :
    alice .g3 .s3 = 16 ∧ alice .g1 .s3 = 0 ∧
    alice .g1 .s1 = 16 ∧ alice .g3 .s1 = 0 := by
  decide

#print axioms conditionalNS
#print axioms calibrated
#print axioms perfect

end EarlyGuess
