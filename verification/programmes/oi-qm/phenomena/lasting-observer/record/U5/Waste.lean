/-! U5, part 2.  Rounded rule, q = 2, raw rule on ℤ³ with stripes background.  D = wrong cells.  Times are integers. -/
namespace Waste
abbrev Field := Int → Int → Int → Int → Bool   -- t x y z
def fire (n : Nat) : Bool := decide (2 ≤ n ∧ n ≤ 4)
def six (X : Field) (t x y z : Int) : Nat :=
  (X t (x-1) y z).toNat + (X t (x+1) y z).toNat + (X t x (y-1) z).toNat + (X t x (y+1) z).toNat + (X t x y (z-1)).toNat + (X t x y (z+1)).toNat
def bg (t x y : Int) : Bool := decide ((t/2 + x + y) % 2 = 1)
def raw (D : Field) : Field := fun t x y z => xor (bg t x y) (D t x y z)
/-- the raw rule at one cell and tick -/
def Law (X : Field) (t x y z : Int) : Prop := X (t+2) x y z = xor (X t x y z) (fire (six X (t+1) x y z))

def sides (D : Field) (t x y z : Int) : Nat := (D t (x-1) y z).toNat + (D t (x+1) y z).toNat + (D t x (y-1) z).toNat + (D t x (y+1) z).toNat
/-- a cell changes its state of being wrong: more wrong along z than beside, or at least three more beside -/
def tog (p a : Nat) : Bool := decide (a < p ∨ p + 3 ≤ a)
def Wrong (D : Field) (t x y z : Int) : Prop :=
  D (t+2) x y z = xor (D t x y z) (tog ((D (t+1) x y (z-1)).toNat + (D (t+1) x y (z+1)).toNat) (sides D (t+1) x y z))

theorem table : ∀ g a b c d p q : Bool,
    fire ((xor (!g) a).toNat + (xor (!g) b).toNat + (xor (!g) c).toNat + (xor (!g) d).toNat + (xor g p).toNat + (xor g q).toNat)
     = !(tog (p.toNat + q.toNat) (a.toNat + b.toNat + c.toNat + d.toNat)) := by decide
theorem flip (a b : Int) (h : (a - b) % 2 = 1) : decide (a % 2 = 1) = !(decide (b % 2 = 1)) := by
  by_cases k : b % 2 = 1
  · rw [decide_eq_true k, decide_eq_false (by omega)]; rfl
  · rw [decide_eq_false k, decide_eq_true (by omega)]; rfl
/-- the law of the wrong cells is exactly the raw rule -/
theorem law_iff (D : Field) (t x y z : Int) : Law (raw D) t x y z ↔ Wrong D t x y z := by
  have b0 : bg (t+2) x y = !(bg t x y) := flip _ _ (by omega)
  have b1 : bg (t+1) (x-1) y = !(bg (t+1) x y) := flip _ _ (by omega)
  have b2 : bg (t+1) (x+1) y = !(bg (t+1) x y) := flip _ _ (by omega)
  have b3 : bg (t+1) x (y-1) = !(bg (t+1) x y) := flip _ _ (by omega)
  have b4 : bg (t+1) x (y+1) = !(bg (t+1) x y) := flip _ _ (by omega)
  unfold Law Wrong six raw sides
  rw [b0, b1, b2, b3, b4, table]
  generalize tog _ _ = w
  cases bg t x y <;> cases D (t+2) x y z <;> cases D t x y z <;> cases w <;> simp

/-! ### Waste on a clean outside -/
/-- S x y τ : a signal leaves the plane z = 0 in column (x,y) at tick τ.  Exact condition under which the outgoing train runs unchanged. -/
def Free (S : Int → Int → Int → Bool) : Prop := ∀ x y τ,
  S x y (τ+2) = xor (S x y τ) (tog ((S x y (τ+2)).toNat + (S x y τ).toNat)
    ((S (x-1) y (τ+1)).toNat + (S (x+1) y (τ+1)).toNat + (S x (y-1) (τ+1)).toNat + (S x (y+1) (τ+1)).toNat))
def train (S : Int → Int → Int → Bool) : Field := fun t x y z => S x y (t - z)
/-- **The outgoing train obeys the raw rule everywhere if and only if S is free.** -/
theorem train_iff (S) : (∀ t x y z, Law (raw (train S)) t x y z) ↔ Free S := by
  constructor
  · intro h x y τ
    have k := (law_iff _ _ _ _ _).1 (h τ x y 0)
    unfold Wrong sides train at k
    rw [show τ+2-0 = τ+2 by omega, show τ-0 = τ by omega, show τ+1-(0-1) = τ+2 by omega, show τ+1-(0+1) = τ by omega, show τ+1-0 = τ+1 by omega] at k
    exact k
  · intro h t x y z
    refine (law_iff _ _ _ _ _).2 ?_
    have k := h x y (t-z)
    unfold Wrong sides train
    rw [show t+2-z = t-z+2 by omega, show t+1-(z-1) = t-z+2 by omega, show t+1-(z+1) = t-z by omega, show t+1-z = t-z+1 by omega]
    exact k

/-- a simple sufficient condition: no column emits at distance two ticks, neighbouring columns never at distance one tick, no three neighbours of a column together -/
theorem spaced_free (S : Int → Int → Int → Bool) (own : ∀ x y τ, S x y τ = true → S x y (τ+2) = false)
    (next : ∀ x y τ x' y', ((x'-x)*(x'-x) + (y'-y)*(y'-y) = 1) → S x y τ = true → S x' y' (τ+1) = false ∧ S x' y' (τ-1) = false)
    (three : ∀ x y τ, (S (x-1) y τ).toNat + (S (x+1) y τ).toNat + (S x (y-1) τ).toNat + (S x (y+1) τ).toNat ≤ 2) : Free S := by
  have sq : ∀ x y : Int, (x-1-x)*(x-1-x) + (y-y)*(y-y) = 1 ∧ (x+1-x)*(x+1-x) + (y-y)*(y-y) = 1 ∧ (x-x)*(x-x) + (y-1-y)*(y-1-y) = 1 ∧ (x-x)*(x-x) + (y+1-y)*(y+1-y) = 1 := by
    intro x y; rw [show x-1-x = -1 by omega, show x+1-x = 1 by omega, show x-x = 0 by omega, show y-y = 0 by omega, show y-1-y = -1 by omega, show y+1-y = 1 by omega]; decide
  intro x y τ
  obtain ⟨q1, q2, q3, q4⟩ := sq x y
  have o := own x y τ
  have t3 := three x y (τ+1)
  have e : τ + 2 - 1 = τ + 1 := by omega
  cases hs : S x y τ <;> cases hs2 : S x y (τ+2)
  · unfold tog; simp only [Bool.toNat_false, Bool.false_xor]; symm; rw [decide_eq_false_iff_not]; omega
  · have k1 := (next x y (τ+2) _ _ q1 hs2).2; have k2 := (next x y (τ+2) _ _ q2 hs2).2
    have k3 := (next x y (τ+2) _ _ q3 hs2).2; have k4 := (next x y (τ+2) _ _ q4 hs2).2
    rw [e] at k1 k2 k3 k4; rw [k1, k2, k3, k4]; rfl
  · rw [(next x y τ _ _ q1 hs).1, (next x y τ _ _ q2 hs).1, (next x y τ _ _ q3 hs).1, (next x y τ _ _ q4 hs).1]; rfl
  · rw [o hs] at hs2; exact absurd hs2 (by decide)

/-- **Waste never returns.**  X = raw D.  The raw rule is assumed only at the cells z > L.  Below and on the plane z = L anything may happen (observer, faults,
new material).  S is the record of what the plane z = L shows.  At the ticks T, T+1 the part z > L carries nothing but this record (e.g. it is clean).
If S is free, then for ever: every cell above the plane shows exactly what the plane showed z - L ticks earlier, and nothing else. -/
theorem never_returns (D : Field) (S) (hS : Free S) (L T : Int) (rule : ∀ t x y z, L < z → Law (raw D) t x y z)
    (plane : ∀ t x y, T ≤ t → D t x y L = S x y (t - L)) (s0 : ∀ x y z, L < z → D T x y z = S x y (T - z)) (s1 : ∀ x y z, L < z → D (T+1) x y z = S x y (T + 1 - z)) :
    ∀ (n : Nat) x y z, L ≤ z → D (T+n) x y z = S x y (T + n - z) := by
  have key : ∀ n : Nat, (∀ x y z, L ≤ z → D (T+n) x y z = S x y (T + n - z)) ∧ (∀ x y z, L ≤ z → D (T+n+1) x y z = S x y (T + n + 1 - z)) := by
    intro n; induction n with
    | zero =>
      constructor <;> intro x y z hz <;> by_cases h : z = L
      · subst h; simpa using plane T x y (by omega)
      · simpa using s0 x y z (by omega)
      · subst h; simpa using plane (T+1) x y (by omega)
      · simpa using s1 x y z (by omega)
    | succ n ih =>
      have e : T + ((n+1 : Nat) : Int) = T + n + 1 := by push_cast; omega
      rw [e]
      refine ⟨ih.2, fun x y z hz => ?_⟩
      by_cases h : z = L
      · subst h; exact plane _ x y (by omega)
      have k := (law_iff _ _ _ _ _).1 (rule (T+n) x y z (by omega))
      have f := (law_iff _ _ _ _ _).1 ((train_iff S).2 hS (T+n) x y z)
      unfold Wrong sides at k f
      rw [ih.1 x y z hz, ih.2 x y (z-1) (by omega), ih.2 x y (z+1) (by omega), ih.2 (x-1) y z hz, ih.2 (x+1) y z hz, ih.2 x (y-1) z hz, ih.2 x (y+1) z hz] at k
      unfold train at f
      rw [show T + (n:Int) + 1 + 1 = T + n + 2 by omega, k, ← f]
  exact fun n => (key n).1

/-! ### Endless return after one outgoing signal has met one wrong cell -/
/-- columns (0,0) and (0,1) -/
def A (t z : Int) : Bool := decide ((0 ≤ z ∧ z ≤ t-1 ∧ (t-1-z) % 6 = 0) ∨ (z ≤ 0 ∧ -z ≤ t-5 ∧ (t-5+z) % 6 = 0) ∨ (z = 0 ∧ 3 ≤ t ∧ t % 6 = 3))
def B (t z : Int) : Bool := decide ((0 ≤ z ∧ z ≤ t-4 ∧ (t-4-z) % 6 = 0) ∨ (z ≤ 0 ∧ -z ≤ t-2 ∧ (t-2+z) % 6 = 0) ∨ (z = 0 ∧ 6 ≤ t ∧ t % 6 = 0))
def E : Field := fun t x y z => if x = 0 then (if y = 0 then A t z else if y = 1 then B t z else false) else false
/-- the start: slices 1 and 2 hold three wrong cells: the signal (0,0,0) → (0,0,1), and the cell (0,1,0) beside it -/
theorem E_start (x y z : Int) : (E 1 x y z = true ↔ x = 0 ∧ y = 0 ∧ z = 0) ∧ (E 2 x y z = true ↔ x = 0 ∧ ((y = 0 ∧ z = 1) ∨ (y = 1 ∧ z = 0))) := by
  unfold E A B
  by_cases hx : x = 0 <;> by_cases hy : y = 0 <;> by_cases hy1 : y = 1 <;> simp [hx, hy, hy1] <;> omega
theorem one_step : ∀ {d2 d p q a : Bool}, ((d2 = true) ↔ (d = true ↔ ¬ ((p = true ∧ (q = true ∨ a = false)) ∨ (q = true ∧ a = false)))) →
    d2 = xor d (tog (p.toNat + q.toNat) a.toNat) := by
  intro d2 d p q a; cases d2 <;> cases d <;> cases p <;> cases q <;> cases a <;> decide
theorem A_up {t z : Int} (h : 1 ≤ z) : A t z = decide (1 ≤ t - z ∧ (t-z) % 6 = 1) := by unfold A; congr 1; apply propext; omega
theorem B_up {t z : Int} (h : 1 ≤ z) : B t z = decide (4 ≤ t - z ∧ (t-z) % 6 = 4) := by unfold B; congr 1; apply propext; omega
theorem A_dn {t z : Int} (h : z ≤ -1) : A t z = decide (5 ≤ t + z ∧ (t+z) % 6 = 5) := by unfold A; congr 1; apply propext; omega
theorem B_dn {t z : Int} (h : z ≤ -1) : B t z = decide (2 ≤ t + z ∧ (t+z) % 6 = 2) := by unfold B; congr 1; apply propext; omega
theorem A_0 {t : Int} : A t 0 = decide (1 ≤ t ∧ (t % 6 = 1 ∨ (5 ≤ t ∧ t % 6 = 5) ∨ t % 6 = 3)) := by unfold A; congr 1; apply propext; omega
theorem B_0 {t : Int} : B t 0 = decide (2 ≤ t ∧ (t % 6 = 4 ∨ t % 6 = 2 ∨ t % 6 = 0)) := by unfold B; congr 1; apply propext; omega
theorem zcases (z : Int) : z ≤ -2 ∨ z = -1 ∨ z = 0 ∨ z = 1 ∨ 2 ≤ z := by omega
theorem A_step (t z : Int) (ht : 1 ≤ t) : A (t+2) z = xor (A t z) (tog ((A (t+1) (z-1)).toNat + (A (t+1) (z+1)).toNat) (B (t+1) z).toNat) := by
  apply one_step
  rcases zcases z with h | h | h | h | h
  · rw [A_dn (by omega), A_dn (by omega), A_dn (by omega), A_dn (by omega), B_dn (by omega)]; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
  · subst h; rw [A_dn (by omega), A_dn (by omega), A_dn (by omega), B_dn (by omega), show (-1:Int)+1 = 0 by omega, A_0]; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
  · subst h; rw [A_0, A_0, B_0, A_dn (by omega), A_up (by omega)]; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
  · subst h; rw [A_up (by omega), A_up (by omega), show (1:Int)-1 = 0 by omega, A_0, A_up (by omega), B_up (by omega)]; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
  · rw [A_up (by omega), A_up (by omega), A_up (by omega), A_up (by omega), B_up (by omega)]; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
theorem B_step (t z : Int) (ht : 1 ≤ t) : B (t+2) z = xor (B t z) (tog ((B (t+1) (z-1)).toNat + (B (t+1) (z+1)).toNat) (A (t+1) z).toNat) := by
  apply one_step
  rcases zcases z with h | h | h | h | h
  · rw [B_dn (by omega), B_dn (by omega), B_dn (by omega), B_dn (by omega), A_dn (by omega)]; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
  · subst h; rw [B_dn (by omega), B_dn (by omega), B_dn (by omega), A_dn (by omega), show (-1:Int)+1 = 0 by omega, B_0]; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
  · subst h; rw [B_0, B_0, A_0, B_dn (by omega), B_up (by omega)]; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
  · subst h; rw [B_up (by omega), B_up (by omega), show (1:Int)-1 = 0 by omega, B_0, B_up (by omega), A_up (by omega)]; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
  · rw [B_up (by omega), B_up (by omega), B_up (by omega), B_up (by omega), A_up (by omega)]; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
theorem s1 : ∀ a : Bool, tog 0 a.toNat = false := by decide
theorem E_off {t x y z : Int} (h : ¬ (x = 0 ∧ (y = 0 ∨ y = 1))) : E t x y z = false := by
  unfold E; by_cases hx : x = 0 <;> by_cases hy : y = 0 <;> by_cases h1 : y = 1 <;> simp_all
/-- it obeys the raw rule at every cell for ever -/
theorem E_law (t x y z : Int) (ht : 1 ≤ t) : Law (raw E) t x y z := by
  refine (law_iff _ _ _ _ _).2 ?_
  unfold Wrong sides
  by_cases h0 : x = 0 ∧ y = 0
  · obtain ⟨rfl, rfl⟩ := h0
    rw [E_off (x := 0-1) (by omega), E_off (x := 0+1) (by omega), E_off (y := 0-1) (by omega)]
    have := A_step t z ht; simpa [E] using this
  by_cases h1 : x = 0 ∧ y = 1
  · obtain ⟨rfl, rfl⟩ := h1
    rw [E_off (x := 0-1) (by omega), E_off (x := 0+1) (by omega), E_off (y := 1+1) (by omega)]
    have := B_step t z ht; simpa [E] using this
  have off : ∀ t z, E t x y z = false := fun t z => E_off (by omega)
  rw [off, off, off, off]
  -- at most one of the four side columns is active
  by_cases a : x - 1 = 0 ∧ (y = 0 ∨ y = 1)
  · rw [E_off (x := x+1) (by omega), E_off (y := y-1) (by omega), E_off (y := y+1) (by omega)]; simp [s1]
  by_cases b : x + 1 = 0 ∧ (y = 0 ∨ y = 1)
  · rw [E_off (x := x-1) (by omega), E_off (y := y-1) (by omega), E_off (y := y+1) (by omega)]; simp [s1]
  by_cases c : x = 0 ∧ (y - 1 = 0 ∨ y - 1 = 1)
  · rw [E_off (x := x-1) (by omega), E_off (x := x+1) (by omega), E_off (y := y+1) (by omega)]; simp [s1]
  rw [E_off (x := x-1) (by omega), E_off (x := x+1) (by omega), E_off (y := y-1) (by omega)]; simp [s1]
/-- **a signal returns to every height below, every six ticks, for ever** -/
theorem E_returns (h : Nat) (k : Nat) : E (h + 5 + 6*k) 0 0 (-(h:Int)) = true := by
  unfold E A; simp; omega
/-- control: the wrong cell alone (slices 1, 2: only the cell (0,1,0) at slice 2) leaves as two signals, for ever, and nothing else happens -/
def lone : Field := fun t x y z => decide (x = 0 ∧ y = 1 ∧ 2 ≤ t ∧ (z = t-2 ∨ z = -(t-2)))
theorem lone_law (t x y z : Int) (ht : 1 ≤ t) : Law (raw lone) t x y z := by
  refine (law_iff _ _ _ _ _).2 ?_
  have off : ∀ {t x y z : Int}, ¬ (x = 0 ∧ y = 1) → lone t x y z = false := by intro t x y z h; unfold lone; rw [decide_eq_false_iff_not]; omega
  unfold Wrong sides
  by_cases h : x = 0 ∧ y = 1
  · obtain ⟨rfl, rfl⟩ := h
    rw [off (x := 0-1) (by omega), off (x := 0+1) (by omega), off (y := 1-1) (by omega), off (y := 1+1) (by omega)]
    apply one_step (a := false); unfold lone; simp only [decide_eq_true_eq, or_true, and_true, true_and]; omega
  rw [off h, off h, off h, off h]
  by_cases a : x - 1 = 0 ∧ y = 1
  · rw [off (x := x+1) (by omega), off (y := y-1) (by omega), off (y := y+1) (by omega)]; simp [s1]
  by_cases b : x + 1 = 0 ∧ y = 1
  · rw [off (x := x-1) (by omega), off (y := y-1) (by omega), off (y := y+1) (by omega)]; simp [s1]
  by_cases c : x = 0 ∧ y - 1 = 1
  · rw [off (x := x-1) (by omega), off (x := x+1) (by omega), off (y := y+1) (by omega)]; simp [s1]
  rw [off (x := x-1) (by omega), off (x := x+1) (by omega), off (y := y-1) (by omega)]; simp [s1]
end Waste
#print axioms Waste.law_iff
#print axioms Waste.train_iff
#print axioms Waste.spaced_free
#print axioms Waste.never_returns
#print axioms Waste.E_start
#print axioms Waste.E_law
#print axioms Waste.E_returns
#print axioms Waste.lone_law
