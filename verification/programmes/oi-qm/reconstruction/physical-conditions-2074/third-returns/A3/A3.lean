/- coordinates: 3*i+j for (1,x,p)⊗(1,x,p), 9 = Y.  J: x→p, p→-x.  B k: 1↔x (k=1) or 1↔p (k=2) -/
def J (i j : Nat) : Int := if i = 2 ∧ j = 1 then 1 else if i = 1 ∧ j = 2 then -1 else 0
def B (k i j : Nat) : Int := if (i = 0 ∧ j = k) ∨ (i = k ∧ j = 0) then 1 else 0
def one (i j : Nat) : Int := if i = j then 1 else 0
def kr (S T : Nat → Nat → Int) (i j : Nat) : Int := if i < 9 ∧ j < 9 then S (i/3) (j/3) * T (i%3) (j%3) else 0
/-- rank-one Y part: functional J w on V, and minus it back. pos m = coordinate number of basis vector m of that V -/
def yp (s : Int) (pos : Nat → Nat) (k i j : Nat) : Int :=
  let n := fun m => J m k
  if i = 9 then (if j = pos 1 then s * n 1 else if j = pos 2 then s * n 2 else 0)
  else if j = 9 then (if i = pos 1 then -s * n 1 else if i = pos 2 then -s * n 2 else 0) else 0
def Z2 (k i j : Nat) : Int := kr J (B k) i j + yp 1 (fun m => m) k i j
def Z1 (s : Int) (k i j : Nat) : Int := kr (B k) J i j + yp s (fun m => 3*m) k i j
def mul (S T : Nat → Nat → Int) (i j : Nat) : Int := (List.range 10).foldl (fun a m => a + S i m * T m j) 0
def br (S T : Nat → Nat → Int) (i j : Nat) : Int := mul S T i j - mul T S i j
set_option maxRecDepth 1000000
/-- right relative sign: the two kinds of interaction commute -/
theorem commute : ∀ i, i < 10 → ∀ j, j < 10 → br (Z2 1) (Z1 1 1) i j = 0 ∧ br (Z2 1) (Z1 1 2) i j = 0 := by decide
/-- wrong relative sign: the bracket has a non-zero entry between x1- or p1- and x2-, p2-coordinates, which no admissible generator has -/
theorem wrong_sign : ∃ i, i < 3 ∧ 0 < i ∧ ∃ j, j < 3 ∧ 0 < j ∧ br (Z2 1) (Z1 (-1) 1) (3*i) j ≠ 0 := by decide
/-- closure: the bracket of two interactions of one kind is ± the local rotation of cell 2 -/
theorem closes : (∀ i, i < 10 → ∀ j, j < 10 → br (Z2 1) (Z2 2) i j = kr one J i j) ∨
    (∀ i, i < 10 → ∀ j, j < 10 → br (Z2 1) (Z2 2) i j = - kr one J i j) := by decide
/-- J⊗J squares to +1 on x1x2: unbounded flow, no reversible bounded law -/
theorem jj_grows : mul (kr J J) (kr J J) 4 4 = 1 := by decide
#print axioms commute
#print axioms wrong_sign
#print axioms closes
