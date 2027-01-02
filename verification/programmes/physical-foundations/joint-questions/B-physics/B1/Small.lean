/- Small finite facts, core Lean only. -/
/-- the rounded rule: part of the new value that comes from the sum of six neighbours -/
def f (s : Nat) : Bool := ((s + 1) / 3) % 2 == 1

/-- No single contact of the rounded rule gives "equal or not" of two neighbours, whatever the other four hold. -/
theorem rounded_never_compares : ∀ r : Fin 5, ∀ c : Bool,
    ¬ ∀ a b : Bool, f (r.val + a.toNat + b.toNat) = (c ^^ (a ^^ b)) := by decide

/-- Parity of m ≥ 3 inputs isn't formed either: three neighbouring sums never alternate. -/
theorem rounded_no_alternation : ∀ r : Fin 5, ¬ (f r ≠ f (r+1) ∧ f (r+1) ≠ f (r+2)) := by decide

/-- Two contacts on one target do compare: the target keeps t + a + b. -/
theorem rounded_compares_in_two : ∀ t a b : Bool,
    ((t ^^ f (1 + a.toNat)) ^^ f (1 + b.toNat)) = (t ^^ (a ^^ b)) := by decide

/-- Reading without kick-back: a reader with one other raised neighbour listens; a read cell
whose other neighbours sum to 0, 2, 3 or 5 doesn't notice the reader. -/
theorem rounded_reads_without_kick :
    (∀ a b : Bool, a ≠ b → f (1 + a.toNat) ≠ f (1 + b.toNat)) ∧
    (∀ s : Fin 6, s.val ≠ 1 → s.val ≠ 4 → ∀ a b : Bool, f (s.val + a.toNat) = f (s.val + b.toNat)) := by decide

/-- Bodies with two bits. Reading and turn are reciprocal (linear); `condi` is the conditional reciprocal contact. -/
structure B where (q p : Bool)
deriving DecidableEq
def turn (a : B) : B := ⟨a.p, a.q⟩
def read (a b : B) : B × B := (⟨a.q, a.p ^^ b.p⟩, ⟨b.q ^^ a.q, b.p⟩)
def condi (a b c : B) : B × B × B :=
  (⟨a.q, a.p ^^ (b.q && c.p)⟩, ⟨b.q, b.p ^^ (a.q && c.p)⟩, ⟨c.q ^^ (a.q && b.q), c.p⟩)

/-- Plan T0 R01 C012 R01 R20 on three bodies, each with known q and unknown p. -/
def plan (a b c : B) : B × B × B :=
  let a := turn a
  let (a, b) := read a b
  let (a, b, c) := condi a b c
  let (a, b) := read a b
  let (c, a) := read c a
  (a, b, c)

/-- A conditional reciprocal contact ends the exclusion: afterwards one body has q AND p known with certainty. -/
theorem conditional_contact_breaks : ∀ x y z : Bool,
    (plan ⟨false, x⟩ ⟨false, y⟩ ⟨false, z⟩).1 = ⟨false, false⟩ := by decide

#print axioms rounded_never_compares
#print axioms rounded_no_alternation
#print axioms rounded_compares_in_two
#print axioms rounded_reads_without_kick
#print axioms conditional_contact_breaks
