/-! # Two worlds of one matter in which likeness is genuine and the memory is a body (core Lean, everything by finite check)
World L4: a body has two bits q, p. One contact: the read body's q and the reader's p are written into both.  (q₁,p₁),(q₂,p₂) ↦ (q₁,p₂),(q₁,p₂).
World M6: a ball has a mark at one of six places. Contact of ball i with ball j along t: A = side of i's mark; i takes j's mark, turned by half if A = no; j gets the mark t (A = yes) or opposite t.
`V`: the counts 1 and one answer of one body. What is shown: every product of answers, asked of both bodies after a contact, is ± a product of answers,
at most one per body, before it. So whatever agrees in all tables of single answers before agrees after: likeness is kept by contacts, for any number of bodies, links and helpers. -/
namespace JT
abbrev Body := Fin 4                             -- two bits
def q (x : Body) : Bool := decide (x.val % 2 = 1)
def p (x : Body) : Bool := decide (2 ≤ x.val)
def mk (a b : Bool) : Body := match a, b with | false, false => 0 | true, false => 1 | false, true => 2 | true, true => 3
def J (x y : Body) : Body × Body := (mk (q x) (p y), mk (q x) (p y))
/-- the counts of one body: 1, q, p as signs (false = +) -/
def cnt : Fin 3 → Body → Bool := fun i x => if i = 0 then false else if i = 1 then q x else p x
/-- after the contact every pair of counts is a pair of counts from before -/
theorem L4_closed : ∀ f g : Fin 3, ∃ f' g' : Fin 3, ∀ x y : Body, xor (cnt f (J x y).1) (cnt g (J x y).2) = xor (cnt f' x) (cnt g' y) := by decide
/-- a turn exchanges q and p -/
theorem L4_turn : ∀ f : Fin 3, ∃ f' : Fin 3, ∀ x : Body, cnt f (mk (p x) (q x)) = cnt f' x := by decide
/-- a fact decides: the memory's q says whether y gets the contact's q or keeps its own; consulting wipes the memory's p. Counts after = half sum of counts before. Stated by cases of the memory's q. -/
def D (m y : Body) : Body × Body := (mk (q m) false, if q m then mk (p y) (q y) else y)
theorem L4_decide : ∀ f g : Fin 3, ∃ u v : Fin 3, ∀ m y : Body, xor (cnt f (D m y).1) (cnt g (D m y).2) = (if q m then xor (f = 1) (cnt v y) else cnt u y) := by decide
/-- record: the reader shows the answer; it still does after it has itself been read by a third body, which then shows it too -/
theorem L4_record : ∀ x y z : Body, q (J x y).2 = q x ∧ q (J (J x y).2 z).1 = q x ∧ q (J (J x y).2 z).2 = q x := by decide
/-- genuine: any two different contents differ in a count, yet {q = p} and {q ≠ p} give equal counts -/
theorem L4_genuine : (∀ x y : Body, x ≠ y → ∃ f, cnt f x ≠ cnt f y) ∧
    ∀ f, ((cnt f 0).toNat + (cnt f 3).toNat) = (cnt f 2).toNat + (cnt f 1).toNat := by decide

/-- M6: side of a mark as seen along direction t = 0, 1, 2 (0°, 60°, 120°); false = yes -/
def side (t : Fin 3) (m : Fin 6) : Bool := !decide ((m.val + 7 - t.val) % 6 ≤ 2)
def half (a : Bool) (m : Fin 6) : Fin 6 := if a then ⟨(m.val + 3) % 6, Nat.mod_lt _ (by decide)⟩ else m
def R (t : Fin 3) (x y : Fin 6) : Fin 6 × Fin 6 := (half (side t x) y, half (side t x) ⟨t.val, by omega⟩)
def ask : Fin 4 → Fin 6 → Bool := fun i m => if h : i.val = 0 then false else side ⟨i.val - 1, by omega⟩ m
/-- every pair of counts after is ± a pair of counts before -/
theorem M6_closed : ∀ t : Fin 3, ∀ f g : Fin 4, ∃ f' g' : Fin 4, ∃ s : Bool, ∀ x y, xor (ask f (R t x y).1) (ask g (R t x y).2) = xor s (xor (ask f' x) (ask g' y)) := by decide
/-- the record sits in a ball, can be copied and read again -/
theorem M6_record : ∀ t x y z, side t (R t x y).2 = side t x ∧ (side t z = false → side t (R t (R t x y).2 z).1 = side t x) ∧ side t (R t (R t x y).2 z).2 = side t x := by decide
/-- no two single marks are alike -/
theorem M6_single : ∀ x y : Fin 6, x ≠ y → ∃ f, ask f x ≠ ask f y := by decide
end JT
#print axioms JT.L4_closed
#print axioms JT.L4_decide
#print axioms JT.L4_genuine
#print axioms JT.M6_closed
#print axioms JT.M6_record
