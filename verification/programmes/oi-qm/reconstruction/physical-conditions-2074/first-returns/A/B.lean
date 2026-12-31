/-- LINEARITY IS A CONSEQUENCE: V any type with an addition, q : V → Bool with polar form b bi-additive (left) and non-degenerate.
A surjective f that keeps q of differences (in characteristic 2: sums) and fixes 0 is additive. No finiteness, no linearity assumed of f. -/
theorem additive_of_q {V : Type} (add : V → V → V) (z : V) (q : V → Bool) (f : V → V)
    (hz : ∀ x, add x z = x)
    (bl : ∀ x y w, (q (add (add x y) w) ^^ q (add x y) ^^ q w)
        = ((q (add x w) ^^ q x ^^ q w) ^^ (q (add y w) ^^ q y ^^ q w)))
    (nd : ∀ x y, (∀ w, (q (add x w) ^^ q x ^^ q w) = (q (add y w) ^^ q y ^^ q w)) → x = y)
    (sur : ∀ y, ∃ x, f x = y) (f0 : f z = z)
    (pres : ∀ x y, q (add (f x) (f y)) = q (add x y)) (x y : V) :
    f (add x y) = add (f x) (f y) := by
  have hq : ∀ x, q (f x) = q x := fun x => by have := pres x z; rwa [f0, hz, hz] at this
  apply nd; intro w; obtain ⟨u, rfl⟩ := sur w
  rw [bl (f x) (f y) (f u), pres, pres, pres, hq, hq, hq, hq, bl x y u]

/- one cell, states 0..3 = (x,p); all 256 maps -/
def sx (n : Nat) : Int := if n < 2 then 1 else -1
def sp (n : Nat) : Int := if n % 2 = 0 then 1 else -1
def sy (n : Nat) : Int := sx n * sp n
def ev (a b c d n : Nat) : Nat := if n = 0 then a else if n = 1 then b else if n = 2 then c else d
def pair (g h : Nat → Int) : Int := g 0 * h 0 + g 1 * h 1 + g 2 * h 2 + g 3 * h 3
def allowed (a b c d : Nat) : Bool :=
  let f := ev a b c d
  pair (fun n => sx (f n)) sy == 0 && pair (fun n => sp (f n)) sy == 0 &&
  pair (fun n => sy (f n)) (fun _ => 1) == 0 && pair (fun n => sy (f n)) sx == 0 && pair (fun n => sy (f n)) sp == 0
def inj (a b c d : Nat) : Bool := a != b && a != c && a != d && b != c && b != d && c != d
set_option maxRecDepth 100000 in
/-- hidden relation with spectator: one-cell deterministic maps are exactly injective maps sending the pair {00,11} to {00,11} or {01,10} -/
theorem one_cell : ∀ a, a < 4 → ∀ b, b < 4 → ∀ c, c < 4 → ∀ d, d < 4 →
    allowed a b c d = (inj a b c d && (sy a == sy d) && (sy b == sy c)) := by decide
#print axioms additive_of_q
#print axioms one_cell
