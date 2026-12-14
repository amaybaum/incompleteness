import Std

/-!
# A late contact with a prior joint signal

These are local equations, using the centered integer update of L4.
The support and timing of every term are justified separately in B.md.
A true polarity bit means negative. A true target bit means marked.
-/

namespace LaterContact

def center (x : Int) : Int := (x + 32768) % 65536 - 32768
def drive (s : Int) : Int := (s + 1) / 3
def step (s p : Int) : Int := center (drive s - p)

/-- Test an additional unit with all competing current inputs and the lag held fixed. -/
theorem additional_unit (s p : Int) :
    step (s + 1) p ≠ step s p ↔ s % 3 = 1 := by
  unfold step center drive
  omega

theorem lost_unit (s p : Int) :
    step (s - 1) p ≠ step s p ↔ s % 3 = 2 := by
  unfold step center drive
  omega

def bit (a : Bool) : Int := if a then 1 else 0
def pulse (n a : Bool) : Int := if n then -bit a else bit a

/- The first meeting, with X positive and Z of polarity n. -/
def joint (n x z : Bool) : Bool := x && z && !n
def bridge (n x z : Bool) : Int := step (bit x + pulse n z) 0
def sideX (n x z : Bool) : Int := step (bridge n x z + bit x) 0
def sideZ (n x z : Bool) : Int := step (bridge n x z + pulse n z) 0
def diagonal (n x z : Bool) : Int := step (sideX n x z + sideZ n x z) 0
def further (n x z : Bool) : Int :=
  step (diagonal n x z + step (sideX n x z + bit x) 0) 0

theorem meeting (n x z : Bool) :
    bridge n x z = bit (joint n x z) ∧ sideX n x z = bridge n x z ∧
    sideZ n x z = bridge n x z ∧ diagonal n x z = bridge n x z ∧
    further n x z = bridge n x z := by
  cases n <;> cases x <;> cases z <;> decide

/- One late channel. n is now its own polarity. m is its mark,
o indicates an earlier wave, a is seed activation.
The receiver sums omit exactly cancelling pairs. -/
def front (n o a : Bool) : Int :=
  step (pulse n true + pulse n a - pulse n o) 0

def nextFront (n o a : Bool) : Int :=
  step (pulse n true + front n o a - pulse n o) 0

def receiver (n m o a : Bool) : Int :=
  step (pulse n m + front n o a - pulse n o) (-pulse n o)

def relay (n m o a : Bool) : Int :=
  step (receiver n m o a + nextFront n o a - pulse n o) (-pulse n o)

/-- Exact output with and without the requested probe. -/
theorem transfer (n m o a : Bool) :
    (o = true → m = true) →
    front n o a = pulse n (a && !o) ∧ nextFront n o a = front n o a ∧
    receiver n m o a = pulse n (o || (m && a)) ∧
    relay n m o a = receiver n m o a := by
  cases n <;> cases m <;> cases o <;> cases a <;> decide

/-- A correct code can coexist with loss of the front, absence of an
activation effect, and insensitivity to each designated incoming parent. -/
theorem local_tests (n m o : Bool) :
    (o = true → m = true) →
    (relay n m o true ≠ 0 ↔ m = true) ∧
    (front n o true ≠ front n o false ↔ o = false) ∧
    (receiver n m o true ≠ receiver n m o false ↔ m = true ∧ o = false) ∧
    (relay n m o true ≠ relay n m o false ↔ m = true ∧ o = false) ∧
    (receiver n m o true ≠ step (pulse n m - pulse n o) (-pulse n o) ↔
      m = true ∧ o = false) ∧
    (receiver n m o true ≠ step (front n o true - pulse n o) (-pulse n o) ↔
      m = true ∧ o = false) ∧
    (relay n m o true ≠ step (nextFront n o true - pulse n o) (-pulse n o) ↔
      m = true ∧ o = false) := by
  cases n <;> cases m <;> cases o <;> decide

/-- A nonzero bridge precludes both scheduled arrivals, even considered singly. -/
theorem incompatibility (n x z a c : Bool) :
    bridge n x z ≠ 0 →
      front false (joint n x z) a = 0 ∧ front n (joint n x z) c = 0 := by
  intro h
  have he : joint n x z = true := by
    rw [(meeting n x z).1] at h
    cases hq : joint n x z with
    | true => rfl
    | false => rw [hq] at h
               exact False.elim (h rfl)
  rw [he]
  cases n <;> cases a <;> cases c <;> decide

/- Doubly marked, positive joint action. One activated or inactive probe.
C is one site before the scheduled front. E and F feed the cell
one writer step upstream of the first receiver. -/
def c34 (a : Bool) : Int :=
  step (-1 - bit a + front false true a) (bit a)
def j35 (a : Bool) : Int :=
  step (-1 + receiver false true true a + c34 a) (front false true a)
def r36 (a : Bool) : Int :=
  step (-1 + relay false true true a + j35 a) (receiver false true true a)
def s35 (a : Bool) : Int := step (c34 a) 0
def e36 (a : Bool) : Int := step (-1 + j35 a + s35 a) 0
def f36 (a : Bool) : Int := step (-1 + s35 a) 0
def upstream37 (a : Bool) : Int := step (e36 a + f36 a) (-1)

theorem return_path (a : Bool) :
    c34 a = -2 * bit a ∧ j35 a = -bit a ∧ r36 a = -1 ∧
    s35 a = -bit a ∧ e36 a = -bit a ∧ f36 a = -bit a ∧
    upstream37 a = 1 - bit a := by
  cases a <;> decide

#print axioms additional_unit
#print axioms lost_unit
#print axioms meeting
#print axioms transfer
#print axioms local_tests
#print axioms incompatibility
#print axioms return_path

end LaterContact
