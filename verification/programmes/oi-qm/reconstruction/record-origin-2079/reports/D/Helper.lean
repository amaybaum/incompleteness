/- Real bits, three cells. J = quarter turn of the amplitude plane = 180-degree turn of the disc.
Five controlled J (each has no blank sharp start) = controlled Z on cells 1,2; helper cell 3 untouched.
Matrices are lists of rows of integers; index = 4*cell1 + 2*cell2 + cell3. -/
abbrev M := List (List Int)
def bit (i n : Nat) : Nat := (n / 2 ^ (2 - i)) % 2
/-- entry of "control i, matrix v on cell j" -/
def C (v : Nat → Nat → Int) (i j : Nat) : M :=
  (List.range 8).map fun p => (List.range 8).map fun q =>
    if (List.range 3).all (fun k => k == j || bit k p == bit k q) then
      (if bit i p == 0 then (if bit j p == bit j q then 1 else 0) else v (bit j p) (bit j q))
    else 0
def ent (A : M) (p q : Nat) : Int := (A.getD p []).getD q 0
def mul (A B : M) : M :=
  (List.range 8).map fun p => (List.range 8).map fun q =>
    (List.range 8).foldl (fun s k => s + ent A p k * ent B k q) 0
def tr (A : M) : M := (List.range 8).map fun p => (List.range 8).map fun q => ent A q p
def J (p q : Nat) : Int := if p == q then 0 else if p == 0 then 1 else -1
def Z (p q : Nat) : Int := if p == q then (if p == 0 then 1 else -1) else 0
def X (p q : Nat) : Int := if p == q then 0 else 1
def one : M := (List.range 8).map fun p => (List.range 8).map fun q => if p == q then 1 else 0
def word (v : Nat → Nat → Int) : M :=
  mul (C v 1 2) (mul (tr (C v 0 1)) (mul (tr (C v 1 2)) (mul (C v 0 1) (C v 0 2))))
set_option maxRecDepth 100000
/-- real bits: the word is controlled Z on cells 1 and 2 -/
theorem real_word : word J = C Z 0 1 := by decide +kernel
/-- classical bits (X in place of J): the same word does nothing -/
theorem classical_word : word X = one := by decide +kernel
theorem not_trivial : C Z 0 1 ≠ one := by decide +kernel
#print axioms real_word
#print axioms classical_word
#print axioms not_trivial
