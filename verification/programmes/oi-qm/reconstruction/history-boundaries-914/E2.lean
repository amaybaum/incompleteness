import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# History certificates for the five-setting exterior record

The H calculation uses integer coordinates in units of 1/20, with
probabilities in units of 1/40. Indices 0, 1 on g mean guesses 3, 1.
Indices 0, 1 on wing mean Alice, Bob. Word 2 is the residual.
The R calculation assumes the expanded real quadratic inequalities.
-/

namespace HistoryCertificate
set_option autoImplicit false

structure V where
  l : Int
  r : Int
  u : Int
  a : Int
  d : Int
  b : Int
  c : Int

def ip (x y : V) : Int :=
  8*x.l*y.l + 8*x.r*y.r + 4*x.u*y.u + 14*x.a*y.a +
  x.d*y.d + 3*x.b*y.b + 15*x.c*y.c

def word (i : Fin 3) : V :=
  if i = 0 then ⟨20, 0, 0, 0, 0, 0, 0⟩
  else if i = 1 then ⟨0, 20, 0, 0, 0, 0, 0⟩
  else ⟨0, 0, 20, 0, 0, 0, 0⟩

def mass (i : Fin 3) : Int := if i = 2 then 4 else 8

/-- The positive outcome on one new setting, split by word. -/
def piece (g wing : Fin 2) (i : Fin 3) : V :=
  let k : Int := if g = wing then 5 else -5
  let d : Int := if wing = 0 then 1 else -1
  if i = 0 then ⟨10+k, 0, 0, 4, 4*d, 10, 2⟩
  else if i = 1 then ⟨0, 10+k, 0, 4, 4*d, -10, 2⟩
  else ⟨0, 0, 10-k, 2, 2*d, 0, -4⟩

def plusMass (g wing : Fin 2) (i : Fin 3) : Int :=
  if i = 2 then (if g = wing then 1 else 3)
  else (if g = wing then 6 else 2)

/-- Diagonal word Gram matrices and both same-wing splits. -/
theorem mixed : ∀ g wing : Fin 2, ∀ i j : Fin 3,
    ip (word i) (word j) = (if i = j then 400 * mass i else 0) ∧
    ip (piece g wing i) (word j) = (if i = j then 400 * plusMass g wing i else 0) ∧
    ip (piece g wing i) (piece g wing j) =
      (if i = j then 400 * plusMass g wing i else 0) ∧
    0 ≤ plusMass g wing i ∧ plusMass g wing i ≤ mass i := by
  decide +kernel

def add (x y : V) : V :=
  ⟨x.l+y.l, x.r+y.r, x.u+y.u, x.a+y.a, x.d+y.d, x.b+y.b, x.c+y.c⟩

def total (f : Fin 3 → V) : V := add (add (f 0) (f 1)) (f 2)

/-- The two new positive marginal vectors are sums of the very
pieces in mixed. Their inner product is the joint positive mass. -/
theorem newPair : ∀ g : Fin 2,
    let q := total word
    let x := total (piece g 0)
    let y := total (piece g 1)
    ip q q = 400 * 20 ∧
    ip x x = ip q x ∧ ip y y = ip q y ∧
    ip q x = 400 * (if g = 0 then 13 else 7) ∧
    ip q y = 400 * (if g = 0 then 7 else 13) ∧
    ip x y = 400 * 7 := by
  decide +kernel

/-- In R, a and b are overlaps of the agreement vector with T and V.
The last two assumptions are nine times the two expanded forms. -/
theorem error_floor (t h k a b δ G : ℝ)
    (ht : t = 4/5 - δ) (hd : δ = 4/5 * (1-G))
    (hh : 2/5 - δ ≤ h) (hk : k ≤ 3/10) (hab : a+b = 7/10)
    (hm : 0 ≤ 81*t + 36*(1-t) + 64*(a+b) - 48*(3*a+2*b) - (81*h+36*(k-h)))
    (hp : 0 ≤ 9*t + 324*(1-t) + 64*(a+b) - 48*(a+6*b) + (9*h+324*(k-h))) :
    2/105 ≤ 1-G := by
  linarith only [ht, hd, hh, hk, hab, hm, hp]

#print axioms mixed
#print axioms newPair
#print axioms error_floor

end HistoryCertificate
