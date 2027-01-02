/-! A deterministic one-to-one world of two-valued matter in which the way process is indivisible. Core Lean.
A body has two bits (z, x): z is the way, x is its hidden partner. Nothing is random in the law. -/
namespace E1B
abbrev Body := Bool × Bool
/-- balanced recombiner: the two bits change places -/
def rec2 (b : Body) : Body := (b.2, b.1)
/-- contact: the second body notes the way of the first; its partner bit kicks the first -/
def touch (b d : Body) : Body × Body := ((b.1, xor b.2 d.2), (xor d.1 b.1, d.2))
def two : List Bool := [false, true]
/-- out of 2, 4 or 8 starts with known ways and evenly unknown partners: how often is the last way `true`? -/
def unread (z : Bool) : Nat := (two.filter fun x => (rec2 (rec2 (z, x))).1).length
def middle (z : Bool) : Nat := (two.filter fun x => (rec2 (z, x)).1).length
def pairs : List (Bool × Bool) := [(false,false),(false,true),(true,false),(true,true)]
def read (z : Bool) : Nat := (pairs.filter fun p => (rec2 (touch (rec2 (z, p.1)) (false, p.2)).1).1).length
def undone (z : Bool) : Nat := (pairs.filter fun p =>
  let t := touch (rec2 (z, p.1)) (false, p.2); (rec2 (touch t.1 t.2).1).1).length
def triples : List (Bool × Bool × Bool) := pairs.flatMap fun p => two.map fun m => (p.1, p.2, m)
def copied (z : Bool) : Nat := (triples.filter fun p =>
  let t := touch (rec2 (z, p.1)) (false, p.2.1)
  let c := touch t.2 (false, p.2.2)            -- the note is copied onto a further body
  (rec2 (touch t.1 c.1).1).1).length
/-- Undisturbed, the last way is the first one; at the middle time the way says nothing (1 of 2);
a contact in the middle spoils the return (2 of 4); undoing the contact restores it; after copying it doesn't. -/
theorem counts : unread false = 0 ∧ unread true = 2 ∧ middle false = 1 ∧ middle true = 1 ∧
    read false = 2 ∧ read true = 2 ∧ undone false = 0 ∧ undone true = 4 ∧
    copied false = 4 ∧ copied true = 4 := by decide
/-- The law is one-to-one: both acts are their own inverse. -/
theorem one_to_one : (∀ b, rec2 (rec2 b) = b) ∧ ∀ b d, touch (touch b d).1 (touch b d).2 = (b, d) := by
  constructor
  · rintro ⟨a, b⟩; rfl
  · rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-- Two starts that have the same chances in the middle and different ones at the end: then no table
M(end | middle) whatever composes to the whole. (c: chances in the middle; g: chances at the end.) -/
theorem indivisible {R : Type _} [Lean.Grind.CommRing R] (c : Bool → Bool → R) (g : Bool → R)
    (same : ∀ m, c true m = c false m) (differ : g true ≠ g false) :
    ¬ ∃ M : Bool → R, ∀ z, g z = M false * c z false + M true * c z true := by
  rintro ⟨M, h⟩; apply differ; rw [h, h, same, same]
end E1B
#print axioms E1B.counts
#print axioms E1B.one_to_one
#print axioms E1B.indivisible
