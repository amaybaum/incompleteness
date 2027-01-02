/-! Raw rounded rule on ℤ³, two values per cell.  A closed ring of stripe columns is a perfect wall for ever, whatever stands on either side. -/
namespace Wall
abbrev World := Nat → Int → Int → Int → Int
def S6 (X : World) (t : Nat) (x y z : Int) : Int := X t (x-1) y z + X t (x+1) y z + X t x (y-1) z + X t x (y+1) z + X t x y (z-1) + X t x y (z+1)
def Rule (X : World) : Prop := ∀ t x y z, X (t+2) x y z = ((S6 X (t+1) x y z + 1) / 3 - X t x y z) % 2
def Bit (X : World) : Prop := ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1
def str : World := fun t x y _ => ((t:Int) / 2 + x + y) % 2
theorem s01 (t x y z) : str t x y z = 0 ∨ str t x y z = 1 := by unfold str; omega
theorem side (t : Nat) (x y z : Int) : str t (x-1) y z = 1 - str t x y z ∧ str t (x+1) y z = 1 - str t x y z ∧ str t x (y-1) z = 1 - str t x y z ∧ str t x (y+1) z = 1 - str t x y z := by
  unfold str; omega
theorem st2 (t x y z) : str (t+2) x y z = 1 - str t x y z := by unfold str; omega

/-- a cell with two clean side neighbours and clean z neighbours counts 2, 3 or 4 ones, whatever the other two side neighbours are -/
theorem arith (c1 c2 c3 c4 x1 x2 x3 x4 s : Int) (h1 : c1 = 0 ∨ c1 = 1) (h2 : c2 = 0 ∨ c2 = 1) (h3 : c3 = 0 ∨ c3 = 1) (h4 : c4 = 0 ∨ c4 = 1)
    (r : 2 ≤ c1 + c2 + c3 + c4) (d1 : c1 = 1 → x1 = 1 - s) (d2 : c2 = 1 → x2 = 1 - s) (d3 : c3 = 1 → x3 = 1 - s) (d4 : c4 = 1 → x4 = 1 - s)
    (b1 : x1 = 0 ∨ x1 = 1) (b2 : x2 = 0 ∨ x2 = 1) (b3 : x3 = 0 ∨ x3 = 1) (b4 : x4 = 0 ∨ x4 = 1) (b : s = 0 ∨ s = 1) :
    2 ≤ x1 + x2 + x3 + x4 + s + s ∧ x1 + x2 + x3 + x4 + s + s ≤ 4 := by
  rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl <;> rcases h3 with rfl | rfl <;> rcases h4 with rfl | rfl <;> simp at r d1 d2 d3 d4 <;> omega
theorem last (m o : Int) (h : 2 ≤ m ∧ m ≤ 4) (a : o = 0 ∨ o = 1) : ((m + 1) / 3 - o) % 2 = 1 - o := by omega
/-- c = 1 on the columns of the wall; every wall column has at least two side neighbours in the wall.  Nothing is assumed about any other cell. -/
theorem wall (X : World) (hX : Rule X) (bX : Bit X) (c : Int → Int → Int) (c01 : ∀ x y, c x y = 0 ∨ c x y = 1)
    (ring : ∀ x y, c x y = 1 → 2 ≤ c (x-1) y + c (x+1) y + c x (y-1) + c x (y+1))
    (start : ∀ x y z, c x y = 1 → X 0 x y z = str 0 x y z ∧ X 1 x y z = str 1 x y z) :
    ∀ t x y z, c x y = 1 → X t x y z = str t x y z := by
  have key : ∀ t, (∀ x y z, c x y = 1 → X t x y z = str t x y z) ∧ (∀ x y z, c x y = 1 → X (t+1) x y z = str (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨fun x y z h => (start x y z h).1, fun x y z h => (start x y z h).2⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y z h => ?_⟩
      have r := ring x y h
      obtain ⟨s1, s2, s3, s4⟩ := side (n+1) x y z
      have d1 : c (x-1) y = 1 → X (n+1) (x-1) y z = 1 - str (n+1) x y z := fun q => (ih.2 _ _ z q).trans s1
      have d2 : c (x+1) y = 1 → X (n+1) (x+1) y z = 1 - str (n+1) x y z := fun q => (ih.2 _ _ z q).trans s2
      have d3 : c x (y-1) = 1 → X (n+1) x (y-1) z = 1 - str (n+1) x y z := fun q => (ih.2 _ _ z q).trans s3
      have d4 : c x (y+1) = 1 → X (n+1) x (y+1) z = 1 - str (n+1) x y z := fun q => (ih.2 _ _ z q).trans s4
      have b1 := bX (n+1) (x-1) y z; have b2 := bX (n+1) (x+1) y z; have b3 := bX (n+1) x (y-1) z; have b4 := bX (n+1) x (y+1) z
      have u : X (n+1) x y (z-1) = str (n+1) x y z := ih.2 x y (z-1) h
      have v : X (n+1) x y (z+1) = str (n+1) x y z := ih.2 x y (z+1) h
      have a := s01 n x y z
      show X (n+2) x y z = str (n+2) x y z
      rw [hX n x y z, ih.1 x y z h, st2]
      unfold S6; rw [u, v]
      have c1 := c01 (x-1) y; have c2 := c01 (x+1) y; have c3 := c01 x (y-1); have c4 := c01 x (y+1)
      have low := arith _ _ _ _ _ _ _ _ _ c1 c2 c3 c4 r d1 d2 d3 d4 b1 b2 b3 b4 (s01 (n+1) x y z)
      exact last _ _ low a
  exact fun t => (key t).1

/-- **What is inside the wall never learns what is outside.**  i = 1 on the inner columns; every side neighbour of an inner column is inner or wall.
Two worlds that agree inside on the two start slices, and both have the wall, agree inside for ever. -/
theorem sealed (X Y : World) (hX : Rule X) (hY : Rule Y) (bX : Bit X) (bY : Bit Y) (c : Int → Int → Int) (c01 : ∀ x y, c x y = 0 ∨ c x y = 1)
    (ring : ∀ x y, c x y = 1 → 2 ≤ c (x-1) y + c (x+1) y + c x (y-1) + c x (y+1)) (i : Int → Int → Prop)
    (nbh : ∀ x y, i x y → (i (x-1) y ∨ c (x-1) y = 1) ∧ (i (x+1) y ∨ c (x+1) y = 1) ∧ (i x (y-1) ∨ c x (y-1) = 1) ∧ (i x (y+1) ∨ c x (y+1) = 1))
    (sX : ∀ x y z, c x y = 1 → X 0 x y z = str 0 x y z ∧ X 1 x y z = str 1 x y z)
    (sY : ∀ x y z, c x y = 1 → Y 0 x y z = str 0 x y z ∧ Y 1 x y z = str 1 x y z)
    (same : ∀ x y z, i x y → X 0 x y z = Y 0 x y z ∧ X 1 x y z = Y 1 x y z) :
    ∀ t x y z, i x y → X t x y z = Y t x y z := by
  have wX := wall X hX bX c c01 ring sX
  have wY := wall Y hY bY c c01 ring sY
  have key : ∀ t, (∀ x y z, i x y → X t x y z = Y t x y z) ∧ (∀ x y z, i x y → X (t+1) x y z = Y (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨fun x y z h => (same x y z h).1, fun x y z h => (same x y z h).2⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y z h => ?_⟩
      have g : ∀ x' y', (i x' y' ∨ c x' y' = 1) → X (n+1) x' y' z = Y (n+1) x' y' z := by
        intro x' y' q; rcases q with q | q
        · exact ih.2 _ _ _ q
        · rw [wX _ _ _ _ q, wY _ _ _ _ q]
      obtain ⟨n1, n2, n3, n4⟩ := nbh x y h
      show X (n+2) x y z = Y (n+2) x y z
      rw [hX n x y z, hY n x y z, ih.1 x y z h]
      unfold S6
      rw [g _ _ n1, g _ _ n2, g _ _ n3, g _ _ n4, ih.2 x y (z-1) h, ih.2 x y (z+1) h]
  exact fun t => (key t).1

/-- a square ring around a core of a × a columns satisfies the condition -/
def sq (a : Int) (x y : Int) : Int := if 0 ≤ x ∧ x ≤ a+1 ∧ 0 ≤ y ∧ y ≤ a+1 ∧ (x = 0 ∨ x = a+1 ∨ y = 0 ∨ y = a+1) then 1 else 0
theorem sq_ring (a : Int) (ha : 0 ≤ a) : ∀ x y, sq a x y = 1 → 2 ≤ sq a (x-1) y + sq a (x+1) y + sq a x (y-1) + sq a x (y+1) := by
  intro x y h
  unfold sq at *
  split at h
  · split <;> split <;> split <;> split <;> omega
  · omega
end Wall
#print axioms Wall.wall
#print axioms Wall.sealed
#print axioms Wall.sq_ring
