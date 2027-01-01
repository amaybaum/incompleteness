import Std

/- Exact late perturbation on the four-by-four cylinder.
Index k = 4 + axial offset within the radius-four cone. -/
namespace Junction
abbrev Field := Nat → Nat → Nat → Nat

def old : Field := fun i j k =>
  if (i+j)%4 = 0 ∧ (k = 1 ∨ k = 7) then
    if j%2 = 0 then 1 else 5
  else 3

def now (x y pick flip : Bool) : Field := fun i j k =>
  if (i+j)%4 = 0 ∧ (k = 0 ∨ k = 2 ∨ k = 6 ∨ k = 8) then
    let bit := if k < 4 then x.toNat else y.toNat
    let plus := if pick then (k == 2 || k == 8) else (k == 0 || k == 6)
    let switched := (flip && i == 0 && j == 0 && k == 6)
    let amp := bit + (if plus ^^ switched then 2 else 0)
    if j%2 = 0 then 1+amp else 5-amp
  else 3

def next (a b : Field) : Field := fun i j k =>
  let t := b ((i+1)%4) j k + b ((i+3)%4) j k +
    b i ((j+1)%4) k + b i ((j+3)%4) k + b i j (k+1) + b i j (k-1)
  ((t+1)/3 + 8 - a i j k)%8

def port (x y pick flip : Bool) : Nat :=
  let u := now x y pick flip
  let v := next old u
  let w := next u v
  let z := next v w
  next w z 0 0 4

set_option maxRecDepth 5000 in
set_option maxHeartbeats 4000000 in
theorem outputs (x y : Bool) :
    port x y false false = 4-x.toNat ∧
    port x y true false = 4-y.toNat ∧
    port x y false true = 4-(x || !y).toNat := by
  cases x <;> cases y <;> decide +kernel

def flat : Field := fun _ _ _ => 3

/-- The four fixed stripes just after applying the tick −4 drive.
Here k = 8 + axial offset. -/
def markers : Field := fun i j k =>
  if (i+j)%4 = 0 ∧ (k = 4 ∨ k = 6 ∨ k = 10 ∨ k = 12) then
    if j%2 = 0 then 4 else 2
  else 3

def load (x y : Bool) (b : Field) : Field := fun i j k =>
  if (i+j)%4 = 0 ∧ (k = 5 ∨ k = 11) then
    let bit := if k = 5 then x.toNat else y.toNat
    (b i j k + (if j%2 = 0 then 1-bit else 7+bit))%8
  else b i j k

def request (pick flip : Bool) (b : Field) : Field := fun i j k =>
  if (i+j)%4 = 0 ∧ (k = 4 ∨ k = 6 ∨ k = 10 ∨ k = 12) then
    let plus := if pick then (k == 6 || k == 12) else (k == 4 || k == 10)
    let single := flip && i == 0 && j == 0 && k == 10
    let up := (plus ^^ single) ^^ (j%2 == 1)
    (b i j k + if up then 1 else 7)%8
  else b i j k

def installed (x y pick flip : Bool) : Nat :=
  let u := load x y (next flat markers)
  let v := next markers u
  let w := next u v
  let a := request pick flip (next v w)
  let b := next w a
  let c := next a b
  let d := next b c
  next c d 0 0 8

set_option maxRecDepth 8000 in
set_option maxHeartbeats 4000000 in
theorem complete_cone (x y : Bool) :
    installed x y false false = 4-x.toNat ∧
    installed x y true false = 4-y.toNat ∧
    installed x y false true = 4-(x || !y).toNat := by
  cases x <;> cases y <;> decide +kernel

#print axioms complete_cone

#print axioms outputs
end Junction
