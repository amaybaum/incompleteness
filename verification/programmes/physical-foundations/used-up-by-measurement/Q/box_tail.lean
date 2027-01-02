/-- line s of the table: 32 entries of 9 bits; 511 = this answer cannot come -/
def row (s : Nat) : Nat := (T >>> (288 * s)) % 2 ^ 288
def en (r q a : Nat) : Nat := (r >>> (9 * (2 * q + a))) % 512
def act (s : Nat) : Nat := (Ht >>> (9 * s)) % 512
def kk (p q : Nat) : Nat := (Kt >>> (16 * p + q)) % 2
def b2 (a : Bool) : Nat := if a then 1 else 0
def ix (q : Two) : Nat := 4 * q.1.val + q.2.val
def qs : List Two := [0,1,2,3].flatMap fun a => [0,1,2,3].map fun b => (a, b)
theorem qs_all : ∀ q : Two, q ∈ qs := by decide
theorem bs_all : ∀ b : Bool, b ∈ [false, true] := by decide
def al (n : Nat) (f : Nat → Bool) : Bool := (List.range n).all f
theorem al_spec {n f} (h : al n f = true) : ∀ i < n, f i = true := fun i hi => List.all_eq_true.mp h i (List.mem_range.mpr hi)
/-- marked preparations: a question with a certain answer changes nothing -/
def done (u : Nat) : Bool := (Rt >>> u) % 2 == 1
def c5 (s : Nat) : Bool := let r := row s
  !done s || qs.all fun q => [false, true].all fun a => en r (ix q) (b2 !a) != 511 || en r (ix q) (b2 a) == s
/-- answers, repeatable, asking twice is asking once, empty question -/
def c1 (s : Nat) : Bool := let r := row s
  en r 0 1 == 511 && en r 0 0 == s && qs.all fun q => let i := ix q
    (en r i 0 != 511 || en r i 1 != 511) && [false, true].all fun a => let t := en r i (b2 a)
      t == 511 || (decide (t < 420) && en (row t) i (b2 !a) == 511 && en (row t) i (b2 a) == t)
/-- open and order-free -/
def c2 (s : Nat) : Bool := let r := row s
  qs.all fun p => [false, true].all fun a => let t := en r (ix p) (b2 a)
    t == 511 || (let rt := row t
      qs.all fun q => if om2 p q then en rt (ix q) 0 != 511 && en rt (ix q) 1 != 511 else [false, true].all fun b =>
        let u := en rt (ix q) (b2 b); u == 511 || (!decide (Good p q) || done u) && (let v := en r (ix q) (b2 b); v != 511 && en (row v) (ix p) (b2 a) == u))
/-- lines -/
def c3 (s : Nat) : Bool := let r := row s
  qs.all fun p => en r (ix p) 0 != 511 && en r (ix p) 1 != 511 || qs.all fun q => !decide (Good p q) || [false, true].all fun a => [false, true].all fun b =>
    en r (ix p) (b2 !a) != 511 || en r (ix q) (b2 !b) != 511 || (let c := (a ^^ b) ^^ (kk (ix p) (ix q) == 1); en r (ix (addL p q)) (b2 !c) == 511)
/-- the half-step -/
def c4 (s : Nat) : Bool := let r := row s; let h := act s; let g := row h
  decide (h < 420) && ([false, true].all fun a => (en r 4 (b2 !a) != 511 || en g 8 (b2 !a) == 511) && (en r 8 (b2 !a) != 511 || en g 4 (b2 a) == 511) &&
    (en r 12 (b2 !a) != 511 || en g 12 (b2 !a) == 511)) &&
  [1,2,3].all fun q => [false, true].all fun b => let t := en g q (b2 b); t == 511 || (let u := en r q (b2 b); u != 511 && act u == t)
theorem ok1 : al 420 c1 = true := by decide +kernel
theorem ok3 : al 420 c3 = true := by decide +kernel
theorem ok4 : al 420 c4 = true := by decide +kernel
theorem ok5 : al 420 c5 = true := by decide +kernel
end Q.Box
