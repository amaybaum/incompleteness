/-! S2. The rounded rule, q = 2, infinite Z^3, core Lean.
    A. quiet surroundings: a box is closed and nothing is lost in it.   B. stripes: wholly unknown columns run by a rule of their own (Rule 54)
    and send their unknown content away; nothing else in the world is touched.   C. using one known relation. -/
namespace World
def fire (n : Nat) : Bool := decide (2 ≤ n) && decide (n ≤ 4)
abbrev Sl := Int → Int → Int → Bool
def cnt (C : Sl) (x y z : Int) : Nat :=
  (C (x+1) y z).toNat + (C (x-1) y z).toNat + (C x (y+1) z).toNat + (C x (y-1) z).toNat + (C x y (z+1)).toNat + (C x y (z-1)).toNat
/-- `X n` is the slice at tick n-1; X 0 and X 1 are the two starting slices -/
def Rule (X : Nat → Sl) : Prop := ∀ n x y z, X (n+2) x y z = xor (X n x y z) (fire (cnt (X (n+1)) x y z))

/-! A -/
theorem le1 (b : Bool) : b.toNat ≤ 1 := by cases b <;> decide
theorem no_fire {n : Nat} (h : n ≤ 1) : fire n = false := by unfold fire; simp; omega
/-- outside a box everything stays 0 for ever, whatever is inside -/
theorem box_closed (X : Nat → Sl) (h : Rule X) (a b c a' b' c' : Int) (Out : Int → Int → Int → Prop)
    (hO : ∀ x y z, Out x y z ↔ (x < a ∨ a' < x ∨ y < b ∨ b' < y ∨ z < c ∨ c' < z))
    (h0 : ∀ x y z, Out x y z → X 0 x y z = false) (h1 : ∀ x y z, Out x y z → X 1 x y z = false) :
    ∀ n x y z, Out x y z → X n x y z = false := by
  have two : ∀ n, (∀ x y z, Out x y z → X n x y z = false) ∧ (∀ x y z, Out x y z → X (n+1) x y z = false) := by
    intro n; induction n with
    | zero => exact ⟨h0, h1⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y z o => ?_⟩
      rw [h n, ih.1 x y z o]
      have q := fun x y z o => ih.2 x y z ((hO x y z).mpr o)
      have : cnt (X (n+1)) x y z ≤ 1 := by
        unfold cnt
        have k1 := le1 (X (n+1) (x+1) y z); have k2 := le1 (X (n+1) (x-1) y z); have k3 := le1 (X (n+1) x (y+1) z)
        have k4 := le1 (X (n+1) x (y-1) z); have k5 := le1 (X (n+1) x y (z+1)); have k6 := le1 (X (n+1) x y (z-1))
        rcases (hO x y z).mp o with o | o | o | o | o | o
        · rw [q (x-1) y z (by omega), q x (y+1) z (by omega), q x (y-1) z (by omega), q x y (z+1) (by omega), q x y (z-1) (by omega)]; simpa using k1
        · rw [q (x+1) y z (by omega), q x (y+1) z (by omega), q x (y-1) z (by omega), q x y (z+1) (by omega), q x y (z-1) (by omega)]; simpa using k2
        · rw [q (x+1) y z (by omega), q (x-1) y z (by omega), q x (y-1) z (by omega), q x y (z+1) (by omega), q x y (z-1) (by omega)]; simpa using k3
        · rw [q (x+1) y z (by omega), q (x-1) y z (by omega), q x (y+1) z (by omega), q x y (z+1) (by omega), q x y (z-1) (by omega)]; simpa using k4
        · rw [q (x+1) y z (by omega), q (x-1) y z (by omega), q x (y+1) z (by omega), q x (y-1) z (by omega), q x y (z-1) (by omega)]; simpa using k5
        · rw [q (x+1) y z (by omega), q (x-1) y z (by omega), q x (y+1) z (by omega), q x (y-1) z (by omega), q x y (z+1) (by omega)]; simpa using k6
      rw [no_fire this]; rfl
  exact fun n => (two n).1
/-- two worlds that agree on two successive slices at some tick agreed at the start: ignorance is never lost, only moved -/
theorem nothing_lost (X Y : Nat → Sl) (hX : Rule X) (hY : Rule Y) (n : Nat) (h : X n = Y n) (h' : X (n+1) = Y (n+1)) : X 0 = Y 0 ∧ X 1 = Y 1 := by
  induction n with
  | zero => exact ⟨h, h'⟩
  | succ n ih =>
    refine ih ?_ h
    funext x y z
    have a := hX n x y z; have b := hY n x y z
    rw [h] at a; rw [h', b] at a
    revert a; cases X n x y z <;> cases Y n x y z <;> cases fire (cnt (Y (n+1)) x y z) <;> simp

/-! B. Stripes: two ticks 0, two ticks 1, checkerboard in x,y, constant along z -/
def bg (n : Nat) (x y : Int) : Bool := decide (((n/2 : Nat) + x + y) % 2 = 1)
theorem bg_lat (n : Nat) (x y : Int) : bg n (x+1) y = !bg n x y ∧ bg n (x-1) y = !bg n x y ∧ bg n x (y+1) = !bg n x y ∧ bg n x (y-1) = !bg n x y := by
  unfold bg; simp only [← decide_not]; refine ⟨?_, ?_, ?_, ?_⟩ <;> (apply decide_eq_decide.mpr; omega)
theorem bg_two (n : Nat) (x y : Int) : bg (n+2) x y = !bg n x y := by
  unfold bg; simp only [← decide_not]; apply decide_eq_decide.mpr; omega
theorem active_cell (w a b : Bool) :
    fire ((!w).toNat + (!w).toNat + (!w).toNat + (!w).toNat + (xor w a).toNat + (xor w b).toNat) = !(a || b) := by
  cases w <;> cases a <;> cases b <;> decide
theorem side_cell : ∀ w a b c d : Bool, a.toNat + b.toNat + c.toNat + d.toNat ≤ 2 →
    fire ((xor (!w) a).toNat + (xor (!w) b).toNat + (xor (!w) c).toNat + (xor (!w) d).toNat + (xor w false).toNat + (xor w false).toNat) = true := by decide
/-- the rule along one column: the wrongness of a cell changes iff a neighbour above or below is wrong (Rule 54) -/
def R54 (d : Nat → Int → Bool) : Prop := ∀ n z, d (n+2) z = xor (d n z) (d (n+1) (z+1) || d (n+1) (z-1))
/-- **Unknown columns on stripes.** Active columns: no two adjacent, and at most two beside any other column.  Whatever their contents on both slices
(all cells of the column may be unknown), each runs by Rule 54 alone, independently of the others, and the rest of the world is exactly the stripes, for ever. -/
theorem columns (Act : Int → Int → Bool) (d : Int → Int → Nat → Int → Bool) (hd : ∀ x y, R54 (d x y))
    (apart : ∀ x y, Act x y = true → Act (x+1) y = false ∧ Act (x-1) y = false ∧ Act x (y+1) = false ∧ Act x (y-1) = false)
    (few : ∀ x y, (Act (x+1) y).toNat + (Act (x-1) y).toNat + (Act x (y+1)).toNat + (Act x (y-1)).toNat ≤ 2) :
    Rule (fun n x y z => xor (bg n x y) (Act x y && d x y n z)) := by
  intro n x y z
  obtain ⟨b1, b2, b3, b4⟩ := bg_lat (n+1) x y
  show xor (bg (n+2) x y) (Act x y && d x y (n+2) z) = xor (xor (bg n x y) (Act x y && d x y n z)) (fire (cnt _ x y z))
  unfold cnt; simp only [b1, b2, b3, b4, bg_two]
  cases k : Act x y with
  | true =>
    obtain ⟨a1, a2, a3, a4⟩ := apart x y k
    simp only [a1, a2, a3, a4, Bool.false_and, Bool.true_and, Bool.xor_false]
    rw [active_cell, hd x y n z]
    cases bg n x y <;> cases d x y n z <;> cases d x y (n+1) (z+1) <;> cases d x y (n+1) (z-1) <;> rfl
  | false =>
    simp only [Bool.false_and]
    rw [side_cell]
    · cases bg n x y <;> rfl
    · have f := few x y
      have m : ∀ a b : Bool, (a && b).toNat ≤ a.toNat := by decide
      have m1 := m (Act (x+1) y) (d (x+1) y (n+1) z); have m2 := m (Act (x-1) y) (d (x-1) y (n+1) z)
      have m3 := m (Act x (y+1)) (d x (y+1) (n+1) z); have m4 := m (Act x (y-1)) (d x (y-1) (n+1) z)
      omega
/-- **Ignorance does not spread.** Let the active columns do ANYTHING at any tick (noise, tampering, unknown contents); only the other columns must follow the rule.
If at most two active columns stand beside any other column, all other columns are exactly the stripes for ever. -/
theorem others_exact (Act : Int → Int → Bool) (few : ∀ x y, (Act (x+1) y).toNat + (Act (x-1) y).toNat + (Act x (y+1)).toNat + (Act x (y-1)).toNat ≤ 2)
    (X : Nat → Sl) (h : ∀ n x y z, Act x y = false → X (n+2) x y z = xor (X n x y z) (fire (cnt (X (n+1)) x y z)))
    (h0 : ∀ x y z, Act x y = false → X 0 x y z = bg 0 x y) (h1 : ∀ x y z, Act x y = false → X 1 x y z = bg 1 x y) :
    ∀ n x y z, Act x y = false → X n x y z = bg n x y := by
  have m : ∀ n, (∀ x y z, Act x y = false → X n x y z = bg n x y) ∧ (∀ x y z, Act x y = false → X (n+1) x y z = bg (n+1) x y) := by
    intro n; induction n with
    | zero => exact ⟨h0, h1⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y z a => ?_⟩
      have e : ∀ x' y', X (n+1) x' y' z = xor (bg (n+1) x' y') (Act x' y' && xor (X (n+1) x' y' z) (bg (n+1) x' y')) := by
        intro x' y'; cases k : Act x' y' with
        | false => rw [ih.2 x' y' z k]; simp
        | true => cases X (n+1) x' y' z <;> cases bg (n+1) x' y' <;> rfl
      have le : ∀ a b : Bool, (a && b).toNat ≤ a.toNat := by decide
      obtain ⟨b1, b2, b3, b4⟩ := bg_lat (n+1) x y
      have s := side_cell (bg (n+1) x y) _ _ _ _ (Nat.le_trans (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add
        (le (Act (x+1) y) (xor (X (n+1) (x+1) y z) (bg (n+1) (x+1) y))) (le (Act (x-1) y) (xor (X (n+1) (x-1) y z) (bg (n+1) (x-1) y))))
        (le (Act x (y+1)) (xor (X (n+1) x (y+1) z) (bg (n+1) x (y+1))))) (le (Act x (y-1)) (xor (X (n+1) x (y-1) z) (bg (n+1) x (y-1))))) (few x y))
      rw [h n x y z a, ih.1 x y z a, bg_two]
      unfold cnt
      rw [ih.2 x y (z+1) a, ih.2 x y (z-1) a, e (x+1) y, e (x-1) y, e x (y+1), e x (y-1)]
      simp only [b1, b2, b3, b4, Bool.xor_false] at s ⊢
      rw [s]; cases bg n x y <;> rfl
  exact fun n => (m n).1
/-- a set that qualifies: every second column in x and in y, a quarter of all cells -/
def quarter (x y : Int) : Bool := decide (x % 2 = 0 ∧ y % 2 = 0)
theorem quarter_ok : (∀ x y, quarter x y = true → quarter (x+1) y = false ∧ quarter (x-1) y = false ∧ quarter x (y+1) = false ∧ quarter x (y-1) = false) ∧
    (∀ x y, (quarter (x+1) y).toNat + (quarter (x-1) y).toNat + (quarter x (y+1)).toNat + (quarter x (y-1)).toNat ≤ 2) := by
  constructor
  · intro x y; unfold quarter; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
  · intro x y; unfold quarter
    rcases (show x % 2 = 0 ∨ x % 2 = 1 by omega) with h | h <;> rcases (show y % 2 = 0 ∨ y % 2 = 1 by omega) with g | g <;>
      simp [h, g, show (x+1)%2 = 1 - x%2 by omega, show (x-1)%2 = 1 - x%2 by omega, show (y+1)%2 = 1 - y%2 by omega, show (y-1)%2 = 1 - y%2 by omega]

/-- explicit content of one column whose cell z = h was completely unknown (older value p, newer value c): four signals running away -/
def sent (p c : Bool) (h : Int) (n : Nat) (z : Int) : Bool :=
  (p && decide ((n = 0 ∧ z = h) ∨ (2 ≤ n ∧ (z = h + ((n:Int)-2) ∨ z = h - ((n:Int)-2))))) ||
  (c && decide (1 ≤ n ∧ (z = h + ((n:Int)-1) ∨ z = h - ((n:Int)-1))))
theorem dec (A B C D : Prop) [Decidable A] [Decidable B] [Decidable C] [Decidable D] (h : A ↔ ((B ∧ ¬(C ∨ D)) ∨ (¬B ∧ (C ∨ D)))) :
    decide A = xor (decide B) (decide C || decide D) := by
  by_cases b : B <;> by_cases c : C <;> by_cases d : D <;> simp_all
def one (h : Int) (n : Nat) (z : Int) : Prop := (n = 0 ∧ z = h) ∨ (2 ≤ n ∧ (z = h + ((n:Int)-2) ∨ z = h - ((n:Int)-2)))
def two (h : Int) (n : Nat) (z : Int) : Prop := 1 ≤ n ∧ (z = h + ((n:Int)-1) ∨ z = h - ((n:Int)-1))
instance (h n z) : Decidable (one h n z) := by unfold one; infer_instance
instance (h n z) : Decidable (two h n z) := by unfold two; infer_instance
theorem sent_rule (p c : Bool) (h : Int) : R54 (sent p c h) := by
  intro n z
  have a := dec (one h (n+2) z) (one h n z) (one h (n+1) (z+1)) (one h (n+1) (z-1)) (by unfold one; omega)
  have b := dec (two h (n+2) z) (two h n z) (two h (n+1) (z+1)) (two h (n+1) (z-1)) (by unfold two; omega)
  have ab := dec (one h (n+2) z ∨ two h (n+2) z) (one h n z ∨ two h n z) (one h (n+1) (z+1) ∨ two h (n+1) (z+1)) (one h (n+1) (z-1) ∨ two h (n+1) (z-1))
    (by unfold one two; omega)
  show (p && decide (one h (n+2) z) || c && decide (two h (n+2) z)) = xor (p && decide (one h n z) || c && decide (two h n z))
    ((p && decide (one h (n+1) (z+1)) || c && decide (two h (n+1) (z+1))) || (p && decide (one h (n+1) (z-1)) || c && decide (two h (n+1) (z-1))))
  simp only [Bool.decide_or] at ab
  cases p <;> cases c <;> simp only [Bool.false_and, Bool.true_and, Bool.or_false, Bool.false_or, Bool.xor_false]
  · exact b
  · exact a
  · exact ab
/-- **Any number of completely unknown cells sets itself in order.**  One cell in each active column, at any height h, with any contents p (older) and c (newer).
The world follows the rule; its two starting slices are the stripes with exactly these cells altered; from slice 3 on every one of these cells, on every slice,
has the known stripe value, for all contents. -/
theorem self_reset (Act : Int → Int → Bool)
    (apart : ∀ x y, Act x y = true → Act (x+1) y = false ∧ Act (x-1) y = false ∧ Act x (y+1) = false ∧ Act x (y-1) = false)
    (few : ∀ x y, (Act (x+1) y).toNat + (Act (x-1) y).toNat + (Act x (y+1)).toNat + (Act x (y-1)).toNat ≤ 2)
    (p c : Int → Int → Bool) (h : Int → Int → Int) :
    ∃ X : Nat → Sl, Rule X ∧
      (∀ x y z, X 0 x y z = xor (bg 0 x y) (Act x y && (p x y && decide (z = h x y)))) ∧
      (∀ x y z, X 1 x y z = xor (bg 1 x y) (Act x y && (c x y && decide (z = h x y)))) ∧
      (∀ n x y, 3 ≤ n → X n x y (h x y) = bg n x y) := by
  refine ⟨_, columns Act (fun x y => sent (p x y) (c x y) (h x y)) (fun x y => sent_rule _ _ _) apart few, ?_, ?_, ?_⟩
  · intro x y z; simp [sent]
  · intro x y z
    have : ((z = h x y ∨ z = h x y) ↔ z = h x y) := by simp
    simp [sent]
  · intro n x y hn
    have e1 : ¬((n = 0 ∧ h x y = h x y) ∨ (2 ≤ n ∧ (h x y = h x y + ((n:Int)-2) ∨ h x y = h x y - ((n:Int)-2)))) := by omega
    have e2 : ¬(1 ≤ n ∧ (h x y = h x y + ((n:Int)-1) ∨ h x y = h x y - ((n:Int)-1))) := by omega
    have s0 : sent (p x y) (c x y) (h x y) n (h x y) = false := by unfold sent; rw [decide_eq_false e1, decide_eq_false e2]; simp
    simp [s0]

/-- Layers in different vacua: if every layer of the pattern v is at least two cells thick, nothing happens, for ever. The flips cost nothing at a flat wall. -/
theorem layers (v : Int → Bool) (thick : ∀ x, v x = v (x+1) ∨ v x = v (x-1)) :
    Rule (fun n x y z => v x && decide (n % 2 = 0 ∧ (x+y+z) % 2 = 0)) := by
  intro n x y z
  have q : fire (cnt (fun x y z => v x && decide ((n+1) % 2 = 0 ∧ (x+y+z) % 2 = 0)) x y z) = false := by
    unfold cnt
    by_cases k : (n+1) % 2 = 0 ∧ (x+y+z+1) % 2 = 0
    · simp only [show ((n+1) % 2 = 0 ∧ (x+1+y+z) % 2 = 0) = True by simp; omega, show ((n+1) % 2 = 0 ∧ (x-1+y+z) % 2 = 0) = True by simp; omega,
        show ((n+1) % 2 = 0 ∧ (x+(y+1)+z) % 2 = 0) = True by simp; omega, show ((n+1) % 2 = 0 ∧ (x+(y-1)+z) % 2 = 0) = True by simp; omega,
        show ((n+1) % 2 = 0 ∧ (x+y+(z+1)) % 2 = 0) = True by simp; omega, show ((n+1) % 2 = 0 ∧ (x+y+(z-1)) % 2 = 0) = True by simp; omega]
      rcases thick x with t | t <;> rw [← t] <;> cases v x <;> cases v (x+1) <;> cases v (x-1) <;> decide
    · simp only [show ((n+1) % 2 = 0 ∧ (x+1+y+z) % 2 = 0) = False by simp; omega, show ((n+1) % 2 = 0 ∧ (x-1+y+z) % 2 = 0) = False by simp; omega,
        show ((n+1) % 2 = 0 ∧ (x+(y+1)+z) % 2 = 0) = False by simp; omega, show ((n+1) % 2 = 0 ∧ (x+(y-1)+z) % 2 = 0) = False by simp; omega,
        show ((n+1) % 2 = 0 ∧ (x+y+(z+1)) % 2 = 0) = False by simp; omega, show ((n+1) % 2 = 0 ∧ (x+y+(z-1)) % 2 = 0) = False by simp; omega]
      simp [fire]
  show (v x && decide ((n+2) % 2 = 0 ∧ (x+y+z) % 2 = 0)) = xor (v x && decide (n % 2 = 0 ∧ (x+y+z) % 2 = 0)) (fire (cnt (fun x y z => v x && decide ((n+1) % 2 = 0 ∧ (x+y+z) % 2 = 0)) x y z))
  rw [q, Bool.xor_false, show (n+2) % 2 = n % 2 by omega]

/-! C -/
/-- one tick turns the relation "older slot of the cell = newer slot a of a neighbour" into the raw value 0, if the other five neighbours are known: one 1, four 0 -/
theorem use_relation : ∀ a : Bool, xor a (fire (a.toNat + 1 + 0 + 0 + 0 + 0)) = false := by decide
/-- one unknown among the other five neighbours spoils it: no known values k of the remaining four help -/
theorem five_needed : ∀ k < 5, ¬ ∃ c, ∀ a u : Bool, xor a (fire (a.toNat + u.toNat + k)) = c := by decide
end World
#print axioms World.box_closed
#print axioms World.nothing_lost
#print axioms World.columns
#print axioms World.quarter_ok
#print axioms World.five_needed
#print axioms World.self_reset
#print axioms World.layers
#print axioms World.others_exact
