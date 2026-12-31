/- Second-order step of the classification theorem, any dimension. V is any type with a "scalar product" ip.
   A cell vector is (number, vector). Generators on one cell: turn A: (s,v) -> (0, A v); boost w: (s,v) -> (<w,v>, s w).
   The second application of a product generator to a product state is again a product, so readings factorise. -/
variable {V : Type}
structure Cell (V : Type) where
  s : Rat
  v : V
def turn (A : V → V) (x : Cell V) : Cell V := ⟨0, A x.v⟩
def boost (ip : V → V → Rat) (sm : Rat → V → V) (w : V) (x : Cell V) : Cell V := ⟨ip w x.v, sm x.s w⟩
/-- the reading (1 ± direction u)/2 -/
def rd (ip : V → V → Rat) (sg : Rat) (u : V) (x : Cell V) : Rat := (x.s + sg * ip u x.v) / 2
def pstate (a : V) : Cell V := ⟨1, a⟩

/-- one-sided contact: cell 1 is turned (A) by the reading w of cell 2. On the product a x b with b ⟂ w the outcome
    "a and not b" is impossible, its first-order rate is 0, and its second-order rate is -|Aa|^2 |w|^2/4. -/
theorem turn_boost (ip : V → V → Rat) (sm : Rat → V → V) (A : V → V) (a b w : V)
    (hb : ip b b = 1) (hbw : ip b w = 0) (hwb : ip w b = 0)
    (hs : ∀ t x y, ip x (sm t y) = t * ip x y)
    (hA : ip a (A (A a)) = - ip (A a) (A a)) :
    let Z1 := turn A; let Z2 := boost ip sm w
    rd ip (-1) b (pstate b) = 0 ∧
    rd ip 1 a (Z1 (pstate a)) * rd ip (-1) b (Z2 (pstate b)) = 0 ∧
    rd ip 1 a (Z1 (Z1 (pstate a))) * rd ip (-1) b (Z2 (Z2 (pstate b))) = -(ip (A a) (A a) * ip w w) / 4 := by
  simp only [turn, boost, rd, pstate, hb, hbw, hwb, hs, hA]
  refine ⟨?_, ?_, ?_⟩ <;> grind

/-- turn x turn: outcome "not a and b" on a x b: second-order rate -|Aa|^2 |Cb|^2/4 -/
theorem turn_turn (ip : V → V → Rat) (A C : V → V) (a b : V)
    (ha : ip a a = 1) (hA : ip a (A (A a)) = - ip (A a) (A a)) (hC : ip b (C (C b)) = - ip (C b) (C b)) :
    rd ip (-1) a (pstate a) = 0 ∧
    rd ip (-1) a (turn A (turn A (pstate a))) * rd ip 1 b (turn C (turn C (pstate b)))
      = -(ip (A a) (A a) * ip (C b) (C b)) / 4 := by
  simp only [turn, rd, pstate, ha, hA, hC]
  refine ⟨?_, ?_⟩ <;> grind

/-- a probability that starts at 0 with rate 0 can't have a negative second-order rate; so a and w must satisfy |Aa|=0 or |w|=0 -/
theorem excluded (q r : Rat) (hq : 0 < q) (hr : 0 < r) : ¬ 0 ≤ -(q * r) / 4 := by
  have := Rat.mul_pos hq hr
  grind

/-- action and reaction: the one-sided contact changes the mean of cell 2 at first order by the "number" part of the
    turned cell 1, which is 0 for every state of cell 1 -/
theorem no_reaction (A : V → V) (x : Cell V) : (turn A x).s = 0 := rfl
#print axioms turn_boost
#print axioms turn_turn
#print axioms excluded
