/-! q = 2, the unchanged rule. A background of crossed tracks: signals run along x in some rows and along z in others.
Every one-cell error either runs off as two cells along its track, or stays one blinking cell. Lean core only. -/
namespace Crossed

/-- four slices of ten phases; the phase of a cell is (3y+5z) mod 10 -/
def g (t n : Nat) : Int :=
  match t, n with
  | 0, 2 | 0, 4 | 0, 5 | 0, 6 | 0, 8 => 1
  | 1, 0 | 1, 1 | 1, 3 | 1, 7 | 1, 9 => 1
  | 2, 0 | 2, 1 | 2, 3 | 2, 7 | 2, 9 => 1
  | 3, 2 | 3, 4 | 3, 5 | 3, 6 | 3, 8 => 1
  | _, _ => 0
def ph (y z : Int) : Nat := ((3*y+5*z) % 10).toNat
def fl (b : Bool) (v : Int) : Int := if b then 1 - v else v
def bg (t : Nat) (y z : Int) : Int := g (t%4) (ph y z)

/-- the rule: R(sum of six neighbours) - past, mod 2 -/
def Rule (X : Nat → Int → Int → Int → Int) : Prop := ∀ t x y z,
  X (t+2) x y z = ((X (t+1) (x-1) y z + X (t+1) (x+1) y z + X (t+1) x (y-1) z + X (t+1) x (y+1) z
    + X (t+1) x y (z-1) + X (t+1) x y (z+1) + 1) / 3 - X t x y z) % 2

/-- the background with the cells marked by `w` flipped -/
def field (w : Nat → Int → Int → Int → Bool) (t : Nat) (x y z : Int) : Int := fl (w t x y z) (bg t y z)

def isX (n : Nat) : Bool := n = 1 || n = 4 || n = 6 || n = 9
def isZ (n : Nat) : Bool := n = 0 || n = 5

/-- one step at a cell of phase n on slice T, with the six neighbour marks and the past mark -/
def new (T n : Nat) (a b c d e f o : Bool) : Int :=
  ((fl a (g T n) + fl b (g T n) + fl c (g T ((n+7)%10)) + fl d (g T ((n+3)%10)) + fl e (g T ((n+5)%10))
    + fl f (g T ((n+5)%10)) + 1) / 3 - fl o (g ((T+3)%4) n)) % 2

theorem ownX : ∀ (T : Fin 4) (n : Fin 10) (a b o : Bool), isX n = true →
    fl (o ^^ (a || b)) (g ((T.1+1)%4) n) = new T n a b false false false false o := by decide
theorem ownZ : ∀ (T : Fin 4) (n : Fin 10) (e f o : Bool), isZ n = true →
    fl (o ^^ (e || f)) (g ((T.1+1)%4) n) = new T n false false false false e f o := by decide
theorem quiet : ∀ (T : Fin 4) (n : Fin 10) (o : Bool),
    fl o (g ((T.1+1)%4) n) = new T n false false false false false false o := by decide
theorem sX : ∀ (T : Fin 4) (n : Fin 10) (s : Bool),
    (isX ((n.1+7)%10) = true → g ((T.1+1)%4) n = new T n false false s false false false false) ∧
    (isX ((n.1+3)%10) = true → g ((T.1+1)%4) n = new T n false false false s false false false) ∧
    (isX ((n.1+5)%10) = true → g ((T.1+1)%4) n = new T n false false false false s false false ∧
      g ((T.1+1)%4) n = new T n false false false false false s false) := by decide
theorem sZ : ∀ (T : Fin 4) (n : Fin 10) (s : Bool),
    (isZ n = true → g ((T.1+1)%4) n = new T n s false false false false false false ∧
      g ((T.1+1)%4) n = new T n false s false false false false false) ∧
    (isZ ((n.1+7)%10) = true → g ((T.1+1)%4) n = new T n false false s false false false false) ∧
    (isZ ((n.1+3)%10) = true → g ((T.1+1)%4) n = new T n false false false s false false false) := by decide
/-- cells on no track: a wrong one disturbs no neighbour -/
theorem sN : ∀ (T : Fin 4) (n : Fin 10) (s : Bool),
    (isX n = false → isZ n = false → g ((T.1+1)%4) n = new T n s false false false false false false ∧
      g ((T.1+1)%4) n = new T n false s false false false false false) ∧
    (isX ((n.1+7)%10) = false → isZ ((n.1+7)%10) = false → g ((T.1+1)%4) n = new T n false false s false false false false) ∧
    (isX ((n.1+3)%10) = false → isZ ((n.1+3)%10) = false → g ((T.1+1)%4) n = new T n false false false s false false false) ∧
    (isX ((n.1+5)%10) = false → isZ ((n.1+5)%10) = false → g ((T.1+1)%4) n = new T n false false false false s false false ∧
      g ((T.1+1)%4) n = new T n false false false false false s false) := by decide

theorem phlt (y z : Int) : ph y z < 10 := by unfold ph; omega
theorem pym (y z : Int) : ph (y-1) z = (ph y z + 7) % 10 := by unfold ph; omega
theorem pyp (y z : Int) : ph (y+1) z = (ph y z + 3) % 10 := by unfold ph; omega
theorem pzm (y z : Int) : ph y (z-1) = (ph y z + 5) % 10 := by unfold ph; omega
theorem pzp (y z : Int) : ph y (z+1) = (ph y z + 5) % 10 := by unfold ph; omega

/-- the rule for marks, cell by cell -/
theorem rule_of {w : Nat → Int → Int → Int → Bool}
    (h : ∀ t x y z, fl (w (t+2) x y z) (g (((t+1)%4+1)%4) (ph y z)) =
      new ((t+1)%4) (ph y z) (w (t+1) (x-1) y z) (w (t+1) (x+1) y z) (w (t+1) x (y-1) z) (w (t+1) x (y+1) z)
        (w (t+1) x y (z-1)) (w (t+1) x y (z+1)) (w t x y z)) : Rule (field w) := by
  intro t x y z
  have h1 := h t x y z
  have e1 : ((t+1)%4+1)%4 = (t+2)%4 := by omega
  have e2 : ((t+1)%4+3)%4 = t%4 := by omega
  rw [e1] at h1
  unfold new at h1
  rw [e2] at h1
  simp only [field, bg, pym, pyp, pzm, pzp]
  exact h1

/-- the background itself is an exact solution -/
theorem bg_rule : Rule (field fun _ _ _ _ => false) := by
  apply rule_of
  intro t x y z
  exact quiet ⟨(t+1)%4, by omega⟩ ⟨ph y z, phlt y z⟩ false

def LineRule (w : Nat → Int → Bool) : Prop := ∀ t x, w (t+2) x = (w t x ^^ (w (t+1) (x-1) || w (t+1) (x+1)))

/-- **x-tracks**: any errors in one row of phase 1, 4, 6 or 9 stay in this row and obey the soluble line rule. -/
theorem track_x {w} (hw : LineRule w) (y0 z0 : Int) (hp : isX (ph y0 z0) = true) :
    Rule (field fun t x y z => decide (y = y0 ∧ z = z0) && w t x) := by
  apply rule_of
  intro t x y z
  let T : Fin 4 := ⟨(t+1)%4, by omega⟩
  let n : Fin 10 := ⟨ph y z, phlt y z⟩
  by_cases h0 : y = y0 ∧ z = z0
  · obtain ⟨rfl, rfl⟩ := h0
    have a1 : ¬ (y-1 = y) := by omega
    have a2 : ¬ (y+1 = y) := by omega
    have a3 : ¬ (z-1 = z) := by omega
    have a4 : ¬ (z+1 = z) := by omega
    simp only [a1, a2, a3, a4, hw t x, and_self, false_and, and_false, decide_true, decide_false, Bool.true_and, Bool.false_and]
    exact ownX T n _ _ _ hp
  · by_cases h1 : y-1 = y0 ∧ z = z0
    · have b2 : ¬ (y+1 = y0 ∧ z = z0) := by omega
      have b3 : ¬ (y = y0 ∧ z-1 = z0) := by omega
      have b4 : ¬ (y = y0 ∧ z+1 = z0) := by omega
      rw [← h1.1, ← h1.2, pym] at hp
      simp only [h0, b2, b3, b4, decide_false, Bool.false_and]
      exact (sX T n _).1 hp
    · by_cases h2 : y+1 = y0 ∧ z = z0
      · have b3 : ¬ (y = y0 ∧ z-1 = z0) := by omega
        have b4 : ¬ (y = y0 ∧ z+1 = z0) := by omega
        rw [← h2.1, ← h2.2, pyp] at hp
        simp only [h0, h1, b3, b4, decide_false, Bool.false_and]
        exact (sX T n _).2.1 hp
      · by_cases h3 : y = y0 ∧ z-1 = z0
        · have b4 : ¬ (y = y0 ∧ z+1 = z0) := by omega
          rw [← h3.1, ← h3.2, pzm] at hp
          simp only [h0, h1, h2, b4, decide_false, Bool.false_and]
          exact ((sX T n _).2.2 hp).1
        · by_cases h4 : y = y0 ∧ z+1 = z0
          · rw [← h4.1, ← h4.2, pzp] at hp
            simp only [h0, h1, h2, h3, decide_false, Bool.false_and]
            exact ((sX T n _).2.2 hp).2
          · simp only [h0, h1, h2, h3, h4, decide_false, Bool.false_and]
            exact quiet T n false

/-- **z-tracks**: the same for columns of phase 0 or 5. -/
theorem track_z {w} (hw : LineRule w) (x0 y0 : Int) (hp : ∀ z, isZ (ph y0 z) = true) :
    Rule (field fun t x y z => decide (x = x0 ∧ y = y0) && w t z) := by
  apply rule_of
  intro t x y z
  let T : Fin 4 := ⟨(t+1)%4, by omega⟩
  let n : Fin 10 := ⟨ph y z, phlt y z⟩
  by_cases h0 : x = x0 ∧ y = y0
  · obtain ⟨rfl, rfl⟩ := h0
    have a1 : ¬ (y-1 = y) := by omega
    have a2 : ¬ (y+1 = y) := by omega
    have a3 : ¬ (x-1 = x) := by omega
    have a4 : ¬ (x+1 = x) := by omega
    simp only [a1, a2, a3, a4, hw t z, and_self, false_and, and_false, decide_true, decide_false, Bool.true_and, Bool.false_and]
    exact ownZ T n _ _ _ (hp z)
  · by_cases h1 : x-1 = x0 ∧ y = y0
    · have b2 : ¬ (x+1 = x0 ∧ y = y0) := by omega
      have b3 : ¬ (x = x0 ∧ y-1 = y0) := by omega
      have b4 : ¬ (x = x0 ∧ y+1 = y0) := by omega
      have hq := hp z
      rw [← h1.2] at hq
      simp only [h0, b2, b3, b4, decide_false, Bool.false_and]
      exact ((sZ T n _).1 hq).1
    · by_cases h2 : x+1 = x0 ∧ y = y0
      · have b3 : ¬ (x = x0 ∧ y-1 = y0) := by omega
        have b4 : ¬ (x = x0 ∧ y+1 = y0) := by omega
        have hq := hp z
        rw [← h2.2] at hq
        simp only [h0, h1, b3, b4, decide_false, Bool.false_and]
        exact ((sZ T n _).1 hq).2
      · by_cases h3 : x = x0 ∧ y-1 = y0
        · have b4 : ¬ (x = x0 ∧ y+1 = y0) := by omega
          have hq := hp z
          rw [← h3.2, pym] at hq
          simp only [h0, h1, h2, b4, decide_false, Bool.false_and]
          exact (sZ T n _).2.1 hq
        · by_cases h4 : x = x0 ∧ y+1 = y0
          · have hq := hp z
            rw [← h4.2, pyp] at hq
            simp only [h0, h1, h2, h3, decide_false, Bool.false_and]
            exact (sZ T n _).2.2 hq
          · simp only [h0, h1, h2, h3, h4, decide_false, Bool.false_and]
            exact quiet T n false

/-- the columns with y divisible by 5 are z-tracks -/
theorem z_cols (y0 : Int) (h : y0 % 5 = 0) (z : Int) : isZ (ph y0 z) = true := by
  have : ph y0 z = 0 ∨ ph y0 z = 5 := by unfold ph; omega
  rcases this with h | h <;> simp [isZ, h]

/-- one wrong cell at place 0 on slice 1: after n ticks exactly the places n and -n -/
def two (t : Nat) (x : Int) : Bool := decide (1 ≤ t ∧ (x = (t:Int) - 1 ∨ x = 1 - (t:Int)))
theorem two_rule : LineRule two := by
  intro t x
  have k : ∀ (a b c d : Prop) [Decidable a] [Decidable b] [Decidable c] [Decidable d],
      (a ↔ ((b ∧ ¬ (c ∨ d)) ∨ (¬ b ∧ (c ∨ d)))) → decide a = (decide b ^^ (decide c || decide d)) := by
    intro a b c d _ _ _ _ h
    by_cases b <;> by_cases c <;> by_cases d <;> simp_all
  exact k _ _ _ _ (by omega)

theorem shift {w} (hw : LineRule w) (c : Int) : LineRule fun t x => w t (x - c) := by
  intro t x
  have := hw t (x-c)
  have e1 : x - 1 - c = x - c - 1 := by omega
  have e2 : x + 1 - c = x - c + 1 := by omega
  simp only [e1, e2, this]

/-- **One wrong cell on an x-track** at (x0,y0,z0): afterwards exactly the two cells at x0 ± (t-1) of its row are wrong. -/
theorem single_x (x0 y0 z0 : Int) (hp : isX (ph y0 z0) = true) :
    Rule (field fun t x y z => decide (y = y0 ∧ z = z0) && two t (x - x0)) := track_x (shift two_rule x0) y0 z0 hp
/-- **One wrong cell on a z-track.** -/
theorem single_z (x0 y0 z0 : Int) (hp : y0 % 5 = 0) :
    Rule (field fun t x y z => decide (x = x0 ∧ y = y0) && two t (z - z0)) :=
  track_z (shift two_rule z0) x0 y0 (z_cols y0 hp)

end Crossed
#print axioms Crossed.bg_rule
#print axioms Crossed.track_x
#print axioms Crossed.track_z
#print axioms Crossed.single_x
#print axioms Crossed.single_z
