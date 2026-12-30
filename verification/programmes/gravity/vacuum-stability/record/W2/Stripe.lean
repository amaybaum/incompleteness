/-! q = 2. Rule: X(t+1,r) = (floor((S+1)/3) - X(t-1,r)) mod 2, S = sum of the six neighbours at t.  Lean 4 core only. -/
abbrev Field := Int → Int → Int → Int → Int   -- t x y z

def nsum (X : Field) (t x y z : Int) : Int :=
  X t (x+1) y z + X t (x-1) y z + X t x (y+1) z + X t x (y-1) z + X t x y (z+1) + X t x y (z-1)

/-- the rule holds between the slices t-1, t, t+1 -/
def Step (X : Field) (t : Int) : Prop :=
  ∀ x y z, X (t+1) x y z = ((nsum X t x y z + 1) / 3 - X (t-1) x y z) % 2

/-- striped background: 0,0,1,1 in time, checkerboard in (x,y), constant along z -/
def bg : Field := fun t x y _ => (t/2 + x + y) % 2

theorem bx1 (t x y z : Int) : bg t (x+1) y z = 1 - bg t x y z := by simp only [bg]; omega
theorem bx2 (t x y z : Int) : bg t (x-1) y z = 1 - bg t x y z := by simp only [bg]; omega
theorem by1 (t x y z : Int) : bg t x (y+1) z = 1 - bg t x y z := by simp only [bg]; omega
theorem by2 (t x y z : Int) : bg t x (y-1) z = 1 - bg t x y z := by simp only [bg]; omega
theorem bz (t x y z z' : Int) : bg t x y z = bg t x y z' := by simp only [bg]
theorem bt (t x y z : Int) : bg (t+1) x y z = 1 - bg (t-1) x y z := by
  simp only [bg]
  have h : (t+1)/2 = (t-1)/2 + 1 := by omega
  rw [h]; omega
theorem b01 (t x y z : Int) : bg t x y z = 0 ∨ bg t x y z = 1 := by simp only [bg]; omega

theorem bg_step (t : Int) : Step bg t := by
  intro x y z
  have c := b01 t x y z
  have d := b01 (t-1) x y z
  simp only [nsum, bx1, bx2, by1, by2, bt, bz t x y (z+1) z, bz t x y (z-1) z]; omega

theorem bg_period (t x y z : Int) : bg (t+4) x y z = bg t x y z ∧ bg t (x+2) y z = bg t x y z ∧
    bg t x (y+2) z = bg t x y z ∧ bg t x y (z+1) = bg t x y z := by
  simp only [bg]; refine ⟨by omega, by omega, by omega, trivial⟩

/-- background with the cells of a set D of the column (x0,y0) flipped -/
def col (x0 y0 : Int) (D : Int → Int → Prop) [∀ t z, Decidable (D t z)] : Field :=
  fun t x y z => if x = x0 ∧ y = y0 ∧ D t z then 1 - bg t x y z else bg t x y z

/-- one column: the flipped set obeys "new = old xor (left or right)" ⇒ the full 3-D rule holds -/
theorem col_step (x0 y0 : Int) (D : Int → Int → Prop) [∀ t z, Decidable (D t z)] (t : Int)
    (h : ∀ z, D (t+1) z ↔ ¬ (D (t-1) z ↔ (D t (z+1) ∨ D t (z-1)))) : Step (col x0 y0 D) t := by
  intro x y z
  have hz := h z
  have c0 := b01 t x y z
  have d0 := b01 (t-1) x y z
  simp only [nsum, col, bx1, bx2, by1, by2, bt, bz t x y (z+1) z, bz t x y (z-1) z]
  generalize bg t x y z = b at *
  generalize bg (t-1) x y z = b' at *
  by_cases hx : x = x0 <;> by_cases hy : y = y0
  · subst hx; subst hy
    have e1 : ¬ (x+1 = x) := by omega
    have e2 : ¬ (x-1 = x) := by omega
    have e3 : ¬ (y+1 = y) := by omega
    have e4 : ¬ (y-1 = y) := by omega
    simp only [e1, e2, e3, e4, false_and, and_false, true_and, ite_false]
    by_cases a : D t (z+1) <;> by_cases b : D t (z-1) <;> by_cases c : D (t-1) z <;>
      simp only [a, b, c, or_true, true_or, or_false, iff_true, iff_false, not_true, not_false_iff] at hz <;>
      simp only [a, b, c, hz, ite_true, ite_false] <;> omega
  · have e : ¬ (y = y0) := hy
    simp only [e, hx, false_and, and_false, ite_false]
    repeat' split
    all_goals omega
  · simp only [hx, hy, false_and, and_false, ite_false]
    repeat' split
    all_goals omega
  · simp only [hx, hy, false_and, and_false, ite_false]
    repeat' split
    all_goals omega

/-- error in one cell (x0,y0,z0) at tick t0: afterwards exactly the cells z0 ± (t-t0) are wrong -/
def err (t0 x0 y0 z0 : Int) : Field :=
  col x0 y0 (fun t z => t0 ≤ t ∧ (z = z0 + (t-t0) ∨ z = z0 - (t-t0)))

theorem err_step (t0 x0 y0 z0 t : Int) (ht : t0 ≤ t) : Step (err t0 x0 y0 z0) t := by
  apply col_step; intro z; omega

theorem err_before (t0 x0 y0 z0 x y z : Int) : err t0 x0 y0 z0 (t0-1) x y z = bg (t0-1) x y z := by
  have : ¬ (t0 ≤ t0 - 1) := by omega
  simp [err, col, this]

theorem err_start (t0 x0 y0 z0 x y z : Int) : err t0 x0 y0 z0 t0 x y z =
    if x = x0 ∧ y = y0 ∧ z = z0 then 1 - bg t0 x y z else bg t0 x y z := by
  simp [err, col]

/-- two consecutive slices fix the future -/
theorem unique (X Y : Field) (t0 : Int) (hX : ∀ t, t0 ≤ t → Step X t) (hY : ∀ t, t0 ≤ t → Step Y t)
    (h0 : ∀ x y z, X (t0-1) x y z = Y (t0-1) x y z) (h1 : ∀ x y z, X t0 x y z = Y t0 x y z) :
    ∀ n : Nat, ∀ x y z, X (t0+n) x y z = Y (t0+n) x y z := by
  have key : ∀ n : Nat, (∀ x y z, X (t0+n-1) x y z = Y (t0+n-1) x y z) ∧ (∀ x y z, X (t0+n) x y z = Y (t0+n) x y z) := by
    intro n
    induction n with
    | zero => simpa using ⟨h0, h1⟩
    | succ n ih =>
      have e : t0 + ((n+1 : Nat) : Int) = t0 + n + 1 := by omega
      have e' : t0 + (n:Int) + 1 - 1 = t0 + n := by omega
      rw [e, e']
      refine ⟨ih.2, fun x y z => ?_⟩
      rw [hX (t0+n) (by omega) x y z, hY (t0+n) (by omega) x y z]
      simp only [nsum, ih.1, ih.2]
  exact fun n => (key n).2

/-- MAIN: whatever cell is flipped at whatever tick, n ticks later exactly the cells z0+n and z0-n of that column are wrong -/
theorem every_single_error_leaves (X : Field) (t0 x0 y0 z0 : Int) (hX : ∀ t, t0 ≤ t → Step X t)
    (h0 : ∀ x y z, X (t0-1) x y z = bg (t0-1) x y z)
    (h1 : ∀ x y z, X t0 x y z = if x = x0 ∧ y = y0 ∧ z = z0 then 1 - bg t0 x y z else bg t0 x y z)
    (n : Nat) (x y z : Int) :
    X (t0+n) x y z ≠ bg (t0+n) x y z ↔ x = x0 ∧ y = y0 ∧ (z = z0 + n ∨ z = z0 - n) := by
  have u := unique X (err t0 x0 y0 z0) t0 hX (fun t ht => err_step t0 x0 y0 z0 t ht)
    (fun x y z => by rw [h0, err_before]) (fun x y z => by rw [h1, err_start]) n x y z
  rw [u]
  have v := b01 (t0+n) x y z
  have a : t0 ≤ t0 + (n:Int) := by omega
  have b : t0 + (n:Int) - t0 = n := by omega
  simp only [err, col, a, b, true_and]
  constructor
  · intro h
    by_cases c : x = x0 ∧ y = y0 ∧ (z = z0 + (n:Int) ∨ z = z0 - n)
    · exact c
    · simp [c] at h
  · intro c
    rw [if_pos c]; omega

/-- signals: any set A of rays without two rays at distance 2 runs along the column unchanged at speed 1 (all t) -/
theorem stream (x0 y0 : Int) (A : Int → Prop) [∀ u, Decidable (A u)] (hA : ∀ u, ¬ (A u ∧ A (u+2))) (t : Int) :
    Step (col x0 y0 (fun t z => A (z - t))) t := by
  apply col_step; intro z
  have h := hA (z - (t+1))
  have e1 : z - (t+1) + 2 = z - (t-1) := by omega
  have e2 : z + 1 - t = z - (t-1) := by omega
  have e3 : z - 1 - t = z - (t+1) := by omega
  rw [e1] at h
  simp only [e2, e3]
  by_cases a : A (z-(t+1)) <;> by_cases b : A (z-(t-1)) <;> simp_all

/-- outside the prism x1≤x≤x2, y1≤y≤y2 (z arbitrary) -/
def Out (x1 x2 y1 y2 x y : Int) : Prop := x < x1 ∨ x2 < x ∨ y < y1 ∨ y2 < y

/-- any errors (also infinitely many) inside x1≤x≤x2, y1≤y≤y2 stay in that prism for ever -/
theorem prism (X : Field) (t0 x1 x2 y1 y2 : Int) (hX : ∀ t, t0 ≤ t → Step X t)
    (hv : ∀ t x y z, t0-1 ≤ t → X t x y z = 0 ∨ X t x y z = 1)
    (h0 : ∀ x y z, Out x1 x2 y1 y2 x y → X (t0-1) x y z = bg (t0-1) x y z)
    (h1 : ∀ x y z, Out x1 x2 y1 y2 x y → X t0 x y z = bg t0 x y z) (n : Nat) :
    ∀ x y z, Out x1 x2 y1 y2 x y → X (t0+n) x y z = bg (t0+n) x y z := by
  have one : ∀ s, t0 ≤ s → (∀ x y z, Out x1 x2 y1 y2 x y → X (s-1) x y z = bg (s-1) x y z) →
      (∀ x y z, Out x1 x2 y1 y2 x y → X s x y z = bg s x y z) →
      ∀ x y z, Out x1 x2 y1 y2 x y → X (s+1) x y z = bg (s+1) x y z := by
    intro s hs i0 i1 x y z ho
    rw [hX s hs x y z, i0 x y z ho]
    have c0 := b01 s x y z
    have d0 := b01 (s-1) x y z
    have q5 := i1 x y (z+1) ho
    have q6 := i1 x y (z-1) ho
    rw [bz s x y (z+1) z] at q5
    rw [bz s x y (z-1) z] at q6
    simp only [nsum, q5, q6, bt]
    unfold Out at ho
    rcases ho with h | h | h | h
    · have q2 := i1 (x-1) y z (by unfold Out; omega)
      have q3 := i1 x (y+1) z (by unfold Out; omega)
      have q4 := i1 x (y-1) z (by unfold Out; omega)
      have v := hv s (x+1) y z (by omega)
      rw [bx2] at q2; rw [by1] at q3; rw [by2] at q4
      rw [q2, q3, q4]; clear i0 i1 hv hX h0 h1; omega
    · have q1 := i1 (x+1) y z (by unfold Out; omega)
      have q3 := i1 x (y+1) z (by unfold Out; omega)
      have q4 := i1 x (y-1) z (by unfold Out; omega)
      have v := hv s (x-1) y z (by omega)
      rw [bx1] at q1; rw [by1] at q3; rw [by2] at q4
      rw [q1, q3, q4]; clear i0 i1 hv hX h0 h1; omega
    · have q1 := i1 (x+1) y z (by unfold Out; omega)
      have q2 := i1 (x-1) y z (by unfold Out; omega)
      have q4 := i1 x (y-1) z (by unfold Out; omega)
      have v := hv s x (y+1) z (by omega)
      rw [bx1] at q1; rw [bx2] at q2; rw [by2] at q4
      rw [q1, q2, q4]; clear i0 i1 hv hX h0 h1; omega
    · have q1 := i1 (x+1) y z (by unfold Out; omega)
      have q2 := i1 (x-1) y z (by unfold Out; omega)
      have q3 := i1 x (y+1) z (by unfold Out; omega)
      have v := hv s x (y-1) z (by omega)
      rw [bx1] at q1; rw [bx2] at q2; rw [by1] at q3
      rw [q1, q2, q3]; clear i0 i1 hv hX h0 h1; omega
  have key : ∀ n : Nat, (∀ x y z, Out x1 x2 y1 y2 x y → X (t0+n-1) x y z = bg (t0+n-1) x y z) ∧
      (∀ x y z, Out x1 x2 y1 y2 x y → X (t0+n) x y z = bg (t0+n) x y z) := by
    intro n
    induction n with
    | zero =>
      have e : t0 + ((0:Nat):Int) = t0 := by omega
      rw [e]; exact ⟨h0, h1⟩
    | succ n ih =>
      have e : t0 + ((n+1 : Nat) : Int) = t0 + n + 1 := by omega
      have e' : t0 + (n:Int) + 1 - 1 = t0 + n := by omega
      rw [e, e']
      exact ⟨ih.2, one (t0+n) (by omega) ih.1 ih.2⟩
  exact (key n).2

#print axioms bg_step
#print axioms every_single_error_leaves
#print axioms stream
#print axioms prism
#print axioms bg_period
#print axioms err_start
#print axioms err_before
#print axioms err_step
