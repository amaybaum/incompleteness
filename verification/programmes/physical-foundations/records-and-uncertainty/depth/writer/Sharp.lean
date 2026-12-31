import Std
namespace Sharp
abbrev Pair := (Bool × Bool) × (Bool × Bool)
def H₁ (x : Pair) : Pair := ((x.1.2,x.1.1),x.2)
def H₂ (x : Pair) : Pair := (x.1,(x.2.2,x.2.1))
def C₁₂ (x : Pair) : Pair := ((x.1.1,x.1.2 ^^ x.2.2),(x.2.1 ^^ x.1.1,x.2.2))
def C₂₁ (x : Pair) : Pair := ((x.1.1 ^^ x.2.1,x.1.2),(x.2.1,x.2.2 ^^ x.1.2))
def Q (x : Pair) := (x.1.1 && x.1.2) ^^ (x.2.1 && x.2.2)
def B (x y : Pair) := ((x.1.1 && y.1.2) ^^ (x.1.2 && y.1.1)) ^^
  ((x.2.1 && y.2.2) ^^ (x.2.2 && y.2.1))
def F (x : Pair) : Pair :=
  ((x.1.1,x.1.2 ^^ x.1.1 ^^ x.2.1),(x.2.1,x.2.2 ^^ x.2.1))

theorem reciprocal : ∀ a u v : Bool,
    H₁ (C₁₂ (H₁ ((a,u),(false,v)))) = ((a ^^ v,u),(u,v)) := by decide

theorem wrongOrder :
    let v : Pair := ((true,true),(true,true))
    H₁ (C₂₁ (C₁₂ v)) = ((false,true),(false,true)) ∧
    C₂₁ (H₁ (C₁₂ v)) = ((false,true),(false,false)) := by decide

theorem defect (x : Pair) :
    F (F x) = x ∧ (Q (F x) ^^ Q x) = (x.1.1 || x.2.1) := by
  rcases x with ⟨⟨a,u⟩,⟨b,v⟩⟩
  revert a u b v
  decide

theorem radical (x y : Pair) :
    Q (F x) = Q x → B (F x) (F y) = B x y := by
  rcases x with ⟨⟨a,u⟩,⟨b,v⟩⟩
  rcases y with ⟨⟨c,w⟩,⟨d,t⟩⟩
  revert a u b v c w d t
  decide

def two (x : Pair) := C₁₂ (H₁ (F (C₂₁ (H₂ (F (H₁ x))))))
theorem prepare : ∀ u v : Bool,
    two ((false,u),(false,v)) = ((false,false),(v,u ^^ v)) := by decide


/-- The binary relation used in the one-use test. -/
theorem rows {X : Type} (δ : X → X → Bool)
    (refl : ∀ x, δ x x = false) (sym : ∀ x y, δ x y = δ y x) :
    Equivalence (fun x y => δ x y = false) ↔
    (∀ x y z, δ x y = false → δ x z = δ y z) := by
  constructor
  · intro eq x y z e
    have h : δ x z = false ↔ δ y z = false :=
      ⟨fun a => eq.trans (eq.symm e) a, fun b => eq.trans e b⟩
    revert h
    cases δ x z <;> cases δ y z <;> decide
  · intro h
    exact ⟨refl,fun {x y} e => (sym y x).trans e,
      fun {x y z} e f => (h x y z e).trans f⟩

def add (x y : Pair) : Pair :=
  ((x.1.1 ^^ y.1.1,x.1.2 ^^ y.1.2),(x.2.1 ^^ y.2.1,x.2.2 ^^ y.2.2))

theorem defectPair (x y : Pair) :
    (Q (add (F x) (F y)) ^^ Q (add x y)) =
      ((x.1.1 ^^ y.1.1) || (x.2.1 ^^ y.2.1)) := by
  rcases x with ⟨⟨a,u⟩,⟨b,v⟩⟩
  rcases y with ⟨⟨c,w⟩,⟨d,t⟩⟩
  revert a u b v c w d t
  decide

abbrev Triple := Bool × Bool × Bool
def g (a b c : Bool) : Triple :=
  (a ^^ b ^^ c ^^ (b && c), b ^^ c ^^ (a && c), c ^^ (a && b))
def dotDiff (a b c : Bool) (x y : Triple) :=
  (a && (x.1 ^^ y.1)) ^^ (b && (x.2.1 ^^ y.2.1)) ^^ (c && (x.2.2 ^^ y.2.2))

theorem nonlinear : ∀ a b c u v w : Bool,
    dotDiff (a ^^ u) (b ^^ v) (c ^^ w) (g a b c) (g u v w) =
    ((a ^^ u) || (b ^^ v) || (c ^^ w)) := by decide

#print axioms rows
#print axioms defectPair
#print axioms nonlinear
#print axioms reciprocal
#print axioms wrongOrder
#print axioms defect
#print axioms radical
#print axioms prepare
end Sharp
