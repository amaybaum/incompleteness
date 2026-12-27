/-! Third-order term vanishes, for responses with values in ANY commutative ring (so also the reals).
Sources live in any type with an operation `add` that can be reordered. No Mathlib. -/
open Lean.Grind
variable {R : Type} [CommRing R] {M : Type}

/-- Field version. Ports: field at g is u a + v b, at h it is w a + z b; `S` is any commutative ring of field values.
`r` with u r + v s = C, w r + z s = 0 is obtained from invertibility and given here as data. -/
theorem pair_rule_ring {S : Type} [CommRing S] (u v w z : S) (g h k l : S → R)
    (cons : ∀ a b, g (u*a + v*b) + h (w*a + z*b) = k a + l b)
    (a b r s : S) (dark : w*r + z*s = 0) :
    let A := u*a; let B := v*b; let C := u*r + v*s
    g (A+B+C) - g (A+B) - g (A+C) - g (B+C) + g A + g B + g C - g 0 = 0 := by
  intro A B C
  have e1 := cons (a + r) (b + s)
  have e2 := cons a b
  have e3 := cons (a + r) s
  have e4 := cons r (b + s)
  have e5 := cons a 0
  have e6 := cons 0 b
  have e7 := cons r s
  have e8 := cons 0 0
  have g1 : u*(a+r) + v*(b+s) = A+B+C := by grind
  have g3 : u*(a+r) + v*s = A+C := by grind
  have g4 : u*r + v*(b+s) = B+C := by grind
  have g5 : u*a + v*0 = A := by grind
  have g6 : u*0 + v*b = B := by grind
  have g8 : u*0 + v*0 = (0:S) := by grind
  have h1 : w*(a+r) + z*(b+s) = w*a + z*b := by grind
  have h3 : w*(a+r) + z*s = w*a + z*0 := by grind
  have h4 : w*r + z*(b+s) = w*0 + z*b := by grind
  have h7 : w*r + z*s = w*0 + z*0 := by grind
  rw [g1, h1] at e1; rw [g3, h3] at e3; rw [g4, h4] at e4; rw [g5] at e5; rw [g6] at e6
  rw [h7] at e7; rw [g8] at e8
  have e2' : g (A+B) + h (w*a + z*b) = k a + l b := e2
  have e7' : g C + h (w*0+z*0) = k r + l s := e7
  -- every pair subtracts h
  have d1 : g (A+B+C) - g (A+B) = k (a+r) + l (b+s) - k a - l b := by grind
  have d3 : g (A+C) - g A = k (a+r) + l s - k a - l 0 := by grind
  have d4 : g (B+C) - g B = k r + l (b+s) - k 0 - l b := by grind
  have d7 : g C - g 0 = k r + l s - k 0 - l 0 := by grind
  grind

/-- Source version without fields: D is the difference; responses in any commutative ring. -/
def D (add : M → M → M) (s : M) (F : M → R) : M → R := fun c => F (add c s) - F c

theorem operational_ring (add : M → M → M) (comm : ∀ c s t, add (add c s) t = add (add c t) s)
    (g h : M → R) (r s t p q d : M)
    (total : ∀ c, D add p (D add q (fun c => g c + h c)) c = 0)
    (dark : ∀ c, h (add c d) = h c)
    (ir : ∀ c, g (add c r) = g (add c d)) (is : ∀ c, g (add c s) = g (add c p))
    (it : ∀ c, g (add c t) = g (add c q)) :
    ∀ c, D add r (D add s (D add t g)) c = 0 := by
  intro c
  have T1 := total (add c d)
  have T0 := total c
  simp only [D] at *
  have a1 : h (add (add (add c d) p) q) = h (add (add c p) q) := by
    rw [comm c d p, comm (add c p) d q, dark]
  have a2 : h (add (add c d) p) = h (add c p) := by rw [comm c d p, dark]
  have a3 : h (add (add c d) q) = h (add c q) := by rw [comm c d q, dark]
  have a4 := dark c
  -- rewrite g with imitators
  have b1 : g (add (add (add c r) s) t) = g (add (add (add c d) p) q) := by
    rw [it, comm (add c r) s q, is, comm (add c r) q p, comm c r p, comm (add c p) r q, ir,
        comm (add c p) q d, comm c p d]
  have b2 : g (add (add c r) s) = g (add (add c d) p) := by
    rw [is, comm c r p, ir, comm c p d]
  have b3 : g (add (add c r) t) = g (add (add c d) q) := by
    rw [it, comm c r q, ir, comm c q d]
  have b4 : g (add (add c s) t) = g (add (add c p) q) := by
    rw [it, comm c s q, is, comm c q p]
  have b5 := ir c
  have b6 := is c
  have b7 := it c
  rw [b1, b2, b3, b4, b5, b6, b7]
  rw [a1, a2, a3, a4] at T1
  grind
#print axioms pair_rule_ring
#print axioms operational_ring
