/-! O2. Core Lean, no Mathlib. In every balanced colouring some neighbouring cells hold each other wrong.
`bal6`: 2, 3 or 4 of the six neighbours are 1. A cell reacts to neighbour i if flipping that one neighbour breaks its balance. -/
namespace O2
def n (b : Bool) : Nat := if b then 1 else 0
def bal6 (a b c d e f : Bool) : Bool := decide (2 ≤ n a + n b + n c + n d + n e + n f ∧ n a + n b + n c + n d + n e + n f ≤ 4)

/-- 1 if the cell with neighbours a..f reacts to neighbour number i, else 0 -/
def re (a b c d e f : Bool) (i : Nat) : Nat := n (!bal6 (a ^^ (i == 0)) (b ^^ (i == 1)) (c ^^ (i == 2)) (d ^^ (i == 3)) (e ^^ (i == 4)) (f ^^ (i == 5)))

/-- A balanced cell reacts to at most two of its neighbours (to none if the sum is 3, to two if it is 2 or 4). -/
theorem at_most_two : ∀ a b c d e f : Bool, bal6 a b c d e f = true →
    re a b c d e f 0 + re a b c d e f 1 + re a b c d e f 2 + re a b c d e f 3 + re a b c d e f 4 + re a b c d e f 5 ≤ 2 := by decide

/-- does the cell (x,y,z) of the colouring s react to its neighbour in direction i = +x, −x, +y, −y, +z, −z ? -/
def R (s : Int → Int → Int → Bool) (x y z : Int) (i : Nat) : Nat :=
  re (s (x+1) y z) (s (x-1) y z) (s x (y+1) z) (s x (y-1) z) (s x y (z+1)) (s x y (z-1)) i
def Bal (s : Int → Int → Int → Bool) (x y z : Int) : Prop :=
  bal6 (s (x+1) y z) (s (x-1) y z) (s x (y+1) z) (s x (y-1) z) (s x y (z+1)) (s x y (z-1)) = true

/-- the two neighbours (x,y,z) and its +x / +y / +z neighbour do not react to each other -/
def Hold (s : Int → Int → Int → Bool) (x y z : Int) : Prop :=
  (R s x y z 0 = 0 ∧ R s (x+1) y z 1 = 0) ∨ (R s x y z 2 = 0 ∧ R s x (y+1) z 3 = 0) ∨ (R s x y z 4 = 0 ∧ R s x y (z+1) 5 = 0)

/-- sum over the four heights -/
def A (w : Nat → Nat → Nat → Nat → Nat) (x y i : Nat) : Nat := w x y 0 i + w x y 1 i + w x y 2 i + w x y 3 i

theorem count (w : Nat → Nat → Nat → Nat → Nat)
    (h : ∀ x y z, x < 3 → y < 3 → z < 4 → w x y z 0 + w x y z 1 + w x y z 2 + w x y z 3 + w x y z 4 + w x y z 5 ≤ 2)
    (ex : ∀ x y z, x < 2 → y < 3 → z < 4 → 1 ≤ w x y z 0 + w (x+1) y z 1)
    (ey : ∀ x y z, x < 3 → y < 2 → z < 4 → 1 ≤ w x y z 2 + w x (y+1) z 3)
    (ez : ∀ x y z, x < 3 → y < 3 → z < 3 → 1 ≤ w x y z 4 + w x y (z+1) 5) : False := by
  -- 36 cells give at most 72 reactions, but the box has 75 neighbour pairs
  have c : ∀ x y, x < 3 → y < 3 → A w x y 0 + A w x y 1 + A w x y 2 + A w x y 3 ≤ 5 := by
    intro x y a b
    have a0 := h x y 0 a b (by decide); have a1 := h x y 1 a b (by decide)
    have a2 := h x y 2 a b (by decide); have a3 := h x y 3 a b (by decide)
    have b0 := ez x y 0 a b (by decide); have b1 := ez x y 1 a b (by decide); have b2 := ez x y 2 a b (by decide)
    simp only [Nat.zero_add, Nat.reduceAdd] at b0 b1 b2
    unfold A; omega
  have p : ∀ x y, x < 2 → y < 3 → 4 ≤ A w x y 0 + A w (x+1) y 1 := by
    intro x y a b
    have a0 := ex x y 0 a b (by decide); have a1 := ex x y 1 a b (by decide)
    have a2 := ex x y 2 a b (by decide); have a3 := ex x y 3 a b (by decide)
    unfold A; omega
  have q : ∀ x y, x < 3 → y < 2 → 4 ≤ A w x y 2 + A w x (y+1) 3 := by
    intro x y a b
    have a0 := ey x y 0 a b (by decide); have a1 := ey x y 1 a b (by decide)
    have a2 := ey x y 2 a b (by decide); have a3 := ey x y 3 a b (by decide)
    unfold A; omega
  clear h ex ey ez
  have c00 := c 0 0 (by decide) (by decide)
  have c01 := c 0 1 (by decide) (by decide)
  have c02 := c 0 2 (by decide) (by decide)
  have c10 := c 1 0 (by decide) (by decide)
  have c11 := c 1 1 (by decide) (by decide)
  have c12 := c 1 2 (by decide) (by decide)
  have c20 := c 2 0 (by decide) (by decide)
  have c21 := c 2 1 (by decide) (by decide)
  have c22 := c 2 2 (by decide) (by decide)
  have p00 := p 0 0 (by decide) (by decide)
  have p01 := p 0 1 (by decide) (by decide)
  have p02 := p 0 2 (by decide) (by decide)
  have p10 := p 1 0 (by decide) (by decide)
  have p11 := p 1 1 (by decide) (by decide)
  have p12 := p 1 2 (by decide) (by decide)
  have q00 := q 0 0 (by decide) (by decide)
  have q01 := q 0 1 (by decide) (by decide)
  have q10 := q 1 0 (by decide) (by decide)
  have q11 := q 1 1 (by decide) (by decide)
  have q20 := q 2 0 (by decide) (by decide)
  have q21 := q 2 1 (by decide) (by decide)
  simp only [Nat.zero_add, Nat.reduceAdd] at p00 p01 p02 p10 p11 p12 q00 q01 q10 q11 q20 q21
  clear c p q
  omega

/-- **Every 3×3×4 box of every balanced colouring contains two neighbouring cells that do not react to each other.** -/
theorem holding_pair (s : Int → Int → Int → Bool) (hb : ∀ x y z, Bal s x y z) (X Y Z : Int) :
    ∃ x y z : Nat, x < 3 ∧ y < 3 ∧ z < 4 ∧ Hold s (X+x) (Y+y) (Z+z) := by
  apply Classical.byContradiction
  intro H
  have H' : ∀ x y z : Nat, x < 3 → y < 3 → z < 4 → ¬ Hold s (X+x) (Y+y) (Z+z) := fun x y z a b c k => H ⟨x, y, z, a, b, c, k⟩
  refine count (fun x y z i => R s (X+x) (Y+y) (Z+z) i) ?_ ?_ ?_ ?_
  · intro x y z _ _ _; exact at_most_two _ _ _ _ _ _ (hb _ _ _)
  · intro x y z a b c
    have k := H' x y z (by omega) b c
    have e : X + ((x+1 : Nat) : Int) = X + x + 1 := by omega
    unfold Hold at k; simp only [e]; omega
  · intro x y z a b c
    have k := H' x y z a (by omega) c
    have e : Y + ((y+1 : Nat) : Int) = Y + y + 1 := by omega
    unfold Hold at k; simp only [e]; omega
  · intro x y z a b c
    have k := H' x y z a b (by omega)
    have e : Z + ((z+1 : Nat) : Int) = Z + z + 1 := by omega
    unfold Hold at k; simp only [e]; omega
end O2
#print axioms O2.at_most_two
#print axioms O2.holding_pair
