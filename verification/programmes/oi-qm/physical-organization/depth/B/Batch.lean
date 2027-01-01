/-
Exact finite *packed* circuit, 128 lanes of 16 bits. See the accompanying
paper proof for the link to the raw scalar law and the coordinate bounds.
-/
namespace Batch
abbrev Field := Nat → Nat
def atSite (x y z : Nat) := x + 32*y + 1024*z
def one : Nat := (65536^128 - 1) / 65535
def block (k : Nat) := 65536^k * one / (65536^k+1)
def step (u v : Field) : Field
  | 0 => 0
  | k+1 =>
    let s := v k + v (k+2) + v (k-31) + v (k+33) + v (k-1023)
       + v (k+1025) + one
    let div := (s * 171 / 512) &&& (127*one)
    (div + 8*one - u (k+1)) &&& (7*one)
def init : Field := fun q =>
  if q == atSite 10 8 10 then 3*one - block 4 else
  if q == atSite 8 10 10 then 3*one - block 2 else
  if q == atSite 9 9 10 then 4*one else
  if q == atSite 9 11 10 then 3*one + 4*block 1 else
  if q == atSite 11 9 10 then 3*one + 4*(one-block 1) else
  if q == atSite 6 8 8 then 3*one + block 32 else
  if q == atSite 8 6 8 then 3*one + block 16 else
  if q == atSite 7 6 7 || q == atSite 6 7 7 then 2*one else
  if q == atSite 8 6 6 then 3*(one-block 8) else
  if q == atSite 6 8 6 then 3*block 8 else
  if q == atSite 8 8 4 then 5*one else 3*one
def seed : Field := fun q =>
  if q == atSite 8 8 7 then 3*one + block 64 else
  if q == atSite 9 8 6 || q == atSite 8 9 6 then 2*one else 3*one
def t0 := step init seed
def t1 := step seed t0
def t2 := step t0 t1
def t3 := step t1 t2
def t4 := step t2 t3
def t5 := step t3 t4
def t6 := step t4 t5
def pick (x y j : Nat) := (x &&& (one-j)) + (y &&& j)
def a := pick (block 32) (block 16) (block 8)
def b := pick (block 4) (block 2) (block 1)
theorem pair :
    t4 (atSite 8 8 8) = 3*one+a ∧
    t6 (atSite 8 8 10) = 3*one+(a &&& b) := by
  decide +kernel
#print axioms pair
end Batch

namespace Batch
def blank (d : Nat) := 3*one + d
def earlier (x y z : Nat) : Nat :=
  if x == 9 && y == 8 && z == 10 then blank ((one-block 1) &&& (one-b)) else
  if x == 8 && y == 9 && z == 10 then blank (block 1 &&& (one-b)) else
  3*one
def later (x y z : Nat) : Nat :=
  if x == 8 && y == 8 && z == 8 then blank a else
  if x == 9 && y == 8 && (z == 9 || z == 11) then blank (one-block 1) else
  if x == 8 && y == 9 && (z == 9 || z == 11) then blank (block 1) else
  if x == 10 && y == 8 && z == 10 then blank ((block 1) &&& (block 4)) else
  if x == 8 && y == 10 && z == 10 then blank ((one-block 1) &&& (block 2)) else
  3*one
def radius (x y z : Nat) :=
  (x-8)+(8-x)+(y-8)+(8-y)+(z-10)+(10-z)
theorem lastCone : ∀ x : Fin 5, ∀ y : Fin 5, ∀ z : Fin 5,
    let i := 6+x.val
    let j := 6+y.val
    let k := 8+z.val
    (radius i j k ≤ 1 → t3 (atSite i j k) = earlier i j k) ∧
    (radius i j k ≤ 2 → t4 (atSite i j k) = later i j k) := by
  decide +kernel

/-- Raw scalar implication on the last two steps in the two horizontal frames.
    Coordinates have already been rotated so that X is the selected gate.
    r is the selected bit, s the unselected one, z the link bit after any clamp. -/
def raw (prev a b c d e f : Nat) := ((a+b+c+d+e+f+1)/3+8-prev)%8

theorem terminal : ∀ r s z : Bool,
    let chosen := raw (4-r.toNat) 3 3 3 3 4 4
    let other := raw 3 3 3 3 (3+s.toNat) 3 3
    let below := raw 3 3 4 3 3 (3+z.toNat) 3
    let above := raw 3 3 4 3 3 3 3
    let quiet := raw 3 3 3 3 3 3 3
    chosen = 3+r.toNat ∧ other = 3 ∧ below = 3+z.toNat ∧ above = 3 ∧
    quiet = 3 ∧ raw 3 quiet chosen quiet other below above = 3+(r && z).toNat := by
  decide +kernel
#print axioms lastCone
#print axioms terminal
end Batch

namespace Batch.Mixed
/- Strong second launcher, live two-tick first input. The second
   programmed marker remains on the older slice in this computation. -/
def start : Field := fun q =>
  if q == atSite 8 8 7 then 3*one + block 64 else
  if q == atSite 9 8 6 || q == atSite 7 8 6 then 2*one else 3*one
def prior : Field := fun q =>
  if q == atSite 8 8 4 then 5*one else
  if q == atSite 10 8 10 then 3*one - block 4 else
  if q == atSite 8 10 10 then 3*one - block 2 else
  if q == atSite 9 9 10 then 4*one else
  if q == atSite 9 11 10 then 3*one + 4*block 1 else
  if q == atSite 11 9 10 then 3*one + 4*(one-block 1) else 3*one
def beforeData := step prior start
def data : Field := fun q => beforeData q -
  (if q == atSite 6 8 8 then block 32 else if q == atSite 8 6 8 then block 16 else 0)
def held := step start data
def beforeCmd := step data held
def cmd : Field := fun q => beforeCmd q +
  (if q == atSite 7 8 7 then one-block 8 else if q == atSite 8 7 7 then block 8 else 0)
def m3 := step held cmd
def m4 := step cmd m3
def m5 := step m3 m4
def m6 := step m4 m5

theorem ports :
    beforeData (atSite 6 8 8) = 3*one ∧ beforeData (atSite 8 6 8) = 3*one ∧
    beforeData (atSite 8 8 6) = 2*one + block 64 ∧
    beforeCmd (atSite 7 8 7) = 3*one ∧ beforeCmd (atSite 8 7 7) = 3*one := by
  decide +kernel
theorem pair :
    m4 (atSite 8 8 8) = 3*one+a ∧
    m6 (atSite 8 8 10) = 3*one+(a &&& b) := by
  decide +kernel
theorem lastCone : ∀ x : Fin 5, ∀ y : Fin 5, ∀ z : Fin 5,
    let i := 6+x.val
    let j := 6+y.val
    let k := 8+z.val
    (radius i j k ≤ 1 → m3 (atSite i j k) = earlier i j k) ∧
    (radius i j k ≤ 2 → m4 (atSite i j k) = later i j k) := by
  decide +kernel
#print axioms ports
#print axioms pair
#print axioms lastCone
end Batch.Mixed
