import Mathlib.Data.Int.Interval
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Exact signals of the rounded rule on `ℤ³`

Rule: `X (t+1) = (⌊(sum of the six neighbours + 1) / 3⌋ - X (t-1)) mod q`, representatives `0 .. q-1`.

* `pair` : `q = 20`.  Two pulses `U`, `V`, uniform over the plane apart from a period of four cells and exchanged by a quarter-turn,
  travel along the third axis with speed `1/3`.  `10 + (-1)^t (a U + b V)` is an exact solution for all nine choices
  `a, b ∈ {-1, 0, 1}`.
* `pair_read` : one value at one cell and one time determines `a` and `b`.
* `wire`, `read` : `q = 2`.  One column of cells in an empty lattice carries an arbitrary sequence of bits at one cell per step.
-/

namespace ExactSignals

def R (m : ℤ) : ℤ := (m + 1) / 3

/-- sum over the six neighbours -/
def nb (X : ℤ → ℤ → ℤ → ℤ) (x y z : ℤ) : ℤ :=
  X (x+1) y z + X (x-1) y z + X x (y+1) z + X x (y-1) z + X x y (z+1) + X x y (z-1)

/-! ### Two transverse signals -/

/-- number of ways to write `j` as a sum of one member of a centred run of `m` and one of a centred run of `K`: a trapezium -/
def trap (s w j : ℤ) : ℤ := max 0 (min s (w - |j|))

/-- the three profiles, for `n = 2 j`; zero at odd `n` -/
def prof (g n : ℤ) : ℤ :=
  if n % 2 = 0 then (if (n / 2) % 2 = 0 then 1 else -1) *
    (if g = 2 then trap 2 6 (n / 2) else if g = 3 then trap 3 12 (n / 2) else trap 5 14 (n / 2)) else 0

def width (s : ℤ) : ℤ := if s % 4 = 0 then 2 else if s % 4 = 1 then 3 else if s % 4 = 2 then 2 else 5

def U (x y n : ℤ) : ℤ := (if y % 2 = 0 then 1 else -1) * prof (width (x + y)) n
/-- `U` after a quarter-turn about the centre of a cell face -/
def V (x y n : ℤ) : ℤ := U y (1 - x) n

def sig (a b x y n : ℤ) : ℤ := a * U x y n + b * V x y n

/-- the quantity that rounding must not see -/
def defect (a b x y n : ℤ) : ℤ :=
  sig a b (x+1) y n + sig a b (x-1) y n + sig a b x (y+1) n + sig a b x (y-1) n + sig a b x y (n+3) + sig a b x y (n-3)
    + 3 * sig a b x y (n-1) + 3 * sig a b x y (n+1)

theorem defect_table : ∀ a b : Fin 3, ∀ x y : Fin 4, ∀ n : Fin 61,
    -1 ≤ defect (a.val - 1) (b.val - 1) x.val y.val (n.val - 30) ∧
      defect (a.val - 1) (b.val - 1) x.val y.val (n.val - 30) ≤ 1 := by decide +kernel

theorem size_table : ∀ a b : Fin 3, ∀ x y : Fin 4, ∀ n : Fin 61,
    -7 ≤ sig (a.val - 1) (b.val - 1) x.val y.val (n.val - 30) ∧
      sig (a.val - 1) (b.val - 1) x.val y.val (n.val - 30) ≤ 7 := by decide +kernel

theorem read_table : ∀ a b a' b' : Fin 3, ∀ x y : Fin 4,
    sig (a.val - 1) (b.val - 1) x.val y.val 0 = sig (a'.val - 1) (b'.val - 1) x.val y.val 0 → a = a' ∧ b = b' := by
  decide +kernel

theorem width_mod {s s' : ℤ} (h : s % 4 = s' % 4) : width s = width s' := by unfold width; rw [h]

theorem U_mod {x x' y y' : ℤ} (hx : x % 4 = x' % 4) (hy : y % 4 = y' % 4) (n : ℤ) : U x y n = U x' y' n := by
  unfold U
  rw [width_mod (show (x + y) % 4 = (x' + y') % 4 by omega), show y % 2 = y' % 2 by omega]

theorem V_mod {x x' y y' : ℤ} (hx : x % 4 = x' % 4) (hy : y % 4 = y' % 4) (n : ℤ) : V x y n = V x' y' n :=
  U_mod hy (by omega) n

theorem sig_mod (a b : ℤ) {x x' y y' : ℤ} (hx : x % 4 = x' % 4) (hy : y % 4 = y' % 4) (n : ℤ) :
    sig a b x y n = sig a b x' y' n := by unfold sig; rw [U_mod hx hy, V_mod hx hy]

theorem defect_mod (a b : ℤ) {x x' y y' : ℤ} (hx : x % 4 = x' % 4) (hy : y % 4 = y' % 4) (n : ℤ) :
    defect a b x y n = defect a b x' y' n := by
  unfold defect
  rw [sig_mod a b hx hy, sig_mod a b hx hy, sig_mod a b hx hy, sig_mod a b hx hy,
    sig_mod a b (show (x+1) % 4 = (x'+1) % 4 by omega) hy, sig_mod a b (show (x-1) % 4 = (x'-1) % 4 by omega) hy,
    sig_mod a b hx (show (y+1) % 4 = (y'+1) % 4 by omega), sig_mod a b hx (show (y-1) % 4 = (y'-1) % 4 by omega)]

theorem trap_zero {s w j : ℤ} (h : w ≤ |j|) : trap s w j = 0 := by
  unfold trap; exact max_eq_left ((min_le_right _ _).trans (by linarith))

theorem prof_zero (g : ℤ) {n : ℤ} (h : n < -27 ∨ 27 < n) : prof g n = 0 := by
  unfold prof
  split
  · have k : 14 ≤ |n / 2| := by rcases h with h | h <;> [rw [abs_of_neg (by omega)]; rw [abs_of_pos (by omega)]] <;> omega
    rw [trap_zero (show 6 ≤ |n / 2| by linarith), trap_zero (show 12 ≤ |n / 2| by linarith), trap_zero k]
    simp
  · rfl

theorem sig_zero (a b x y : ℤ) {n : ℤ} (h : n < -27 ∨ 27 < n) : sig a b x y n = 0 := by
  unfold sig V U; rw [prof_zero _ h, prof_zero _ h]; ring

theorem trit (a : ℤ) (h : -1 ≤ a ∧ a ≤ 1) : ∃ i : Fin 3, (i.val : ℤ) - 1 = a := ⟨⟨(a + 1).toNat, by omega⟩, by simp only []; omega⟩
theorem four (x : ℤ) : ∃ i : Fin 4, (i.val : ℤ) = x % 4 := ⟨⟨(x % 4).toNat, by omega⟩, by simp only []; omega⟩

theorem defect_small {a b : ℤ} (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1) (x y n : ℤ) :
    -1 ≤ defect a b x y n ∧ defect a b x y n ≤ 1 := by
  by_cases h : n < -30 ∨ 30 < n
  · have : defect a b x y n = 0 := by
      unfold defect
      rw [sig_zero a b (x+1) y (by omega), sig_zero a b (x-1) y (by omega), sig_zero a b x (y+1) (by omega),
        sig_zero a b x (y-1) (by omega), sig_zero a b x y (n := n+3) (by omega), sig_zero a b x y (n := n-3) (by omega),
        sig_zero a b x y (n := n-1) (by omega), sig_zero a b x y (n := n+1) (by omega)]
      rfl
    omega
  · obtain ⟨i, rfl⟩ := trit a ha; obtain ⟨j, rfl⟩ := trit b hb
    obtain ⟨u, hu⟩ := four x; obtain ⟨v, hv⟩ := four y
    obtain ⟨k, hk⟩ : ∃ k : Fin 61, (k.val : ℤ) - 30 = n := ⟨⟨(n + 30).toNat, by omega⟩, by simp only []; omega⟩
    rw [defect_mod _ _ (show x % 4 = (u.val : ℤ) % 4 by omega) (show y % 4 = (v.val : ℤ) % 4 by omega), ← hk]
    exact defect_table i j u v k

theorem sig_small {a b : ℤ} (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1) (x y n : ℤ) : -7 ≤ sig a b x y n ∧ sig a b x y n ≤ 7 := by
  by_cases h : n < -30 ∨ 30 < n
  · rw [sig_zero a b x y (by omega)]; omega
  · obtain ⟨i, rfl⟩ := trit a ha; obtain ⟨j, rfl⟩ := trit b hb
    obtain ⟨u, hu⟩ := four x; obtain ⟨v, hv⟩ := four y
    obtain ⟨k, hk⟩ : ∃ k : Fin 61, (k.val : ℤ) - 30 = n := ⟨⟨(n + 30).toNat, by omega⟩, by simp only []; omega⟩
    rw [sig_mod _ _ (show x % 4 = (u.val : ℤ) % 4 by omega) (show y % 4 = (v.val : ℤ) % 4 by omega), ← hk]
    exact size_table i j u v k

/-- the field: background ten, both signals superposed -/
def field (a b t x y z : ℤ) : ℤ := 10 + (if t % 2 = 0 then 1 else -1) * sig a b x y (3 * z - t)

/-- **Two independent transverse signals.** -/
theorem pair {a b : ℤ} (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1) (t x y z : ℤ) :
    field a b (t+1) x y z = (R (nb (field a b t) x y z) - field a b (t-1) x y z) % 20 := by
  have d := defect_small ha hb x y (3 * z - t)
  have s1 := sig_small ha hb x y (3 * z - t - 1)
  unfold defect at d
  unfold nb field R
  rw [show 3 * (z+1) - t = 3 * z - t + 3 by ring, show 3 * (z-1) - t = 3 * z - t - 3 by ring,
    show 3 * z - (t+1) = 3 * z - t - 1 by ring, show 3 * z - (t-1) = 3 * z - t + 1 by ring]
  by_cases p : t % 2 = 0
  · rw [if_neg (show ¬ (t+1) % 2 = 0 by omega), if_pos p, if_neg (show ¬ (t-1) % 2 = 0 by omega)]; omega
  · rw [if_pos (show (t+1) % 2 = 0 by omega), if_neg p, if_pos (show (t-1) % 2 = 0 by omega)]; omega

/-- One reading, at the cell `(x, y, z)` and the time `3 z`, determines both signals. -/
theorem pair_read {a b a' b' : ℤ} (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1) (ha' : -1 ≤ a' ∧ a' ≤ 1) (hb' : -1 ≤ b' ∧ b' ≤ 1)
    (x y z : ℤ) (h : field a b (3 * z) x y z = field a' b' (3 * z) x y z) : a = a' ∧ b = b' := by
  obtain ⟨i, rfl⟩ := trit a ha; obtain ⟨j, rfl⟩ := trit b hb
  obtain ⟨i', rfl⟩ := trit a' ha'; obtain ⟨j', rfl⟩ := trit b' hb'
  obtain ⟨u, hu⟩ := four x; obtain ⟨v, hv⟩ := four y
  have e : sig (i.val - 1) (j.val - 1) x y 0 = sig (i'.val - 1) (j'.val - 1) x y 0 := by
    unfold field at h; rw [show 3 * z - 3 * z = 0 by ring] at h
    split at h <;> linarith
  rw [sig_mod _ _ (show x % 4 = (u.val : ℤ) % 4 by omega) (show y % 4 = (v.val : ℤ) % 4 by omega),
    sig_mod _ _ (show x % 4 = (u.val : ℤ) % 4 by omega) (show y % 4 = (v.val : ℤ) % 4 by omega)] at e
  obtain ⟨rfl, rfl⟩ := read_table i j i' j' u v e
  exact ⟨rfl, rfl⟩

/-- `V` is `U` after a quarter-turn, and a second quarter-turn gives `-U`. -/
theorem quarter_turn (x y n : ℤ) : V y (1 - x) n = -U x y n := by
  unfold V U
  have w : width (1 - x + (1 - y)) = width (x + y) := by
    unfold width
    have : (x + y) % 4 = 0 ∨ (x + y) % 4 = 1 ∨ (x + y) % 4 = 2 ∨ (x + y) % 4 = 3 := by omega
    rcases this with k | k | k | k <;> [rw [k, show (1 - x + (1 - y)) % 4 = 2 by omega]; rw [k, show (1 - x + (1 - y)) % 4 = 1 by omega];
      rw [k, show (1 - x + (1 - y)) % 4 = 0 by omega]; rw [k, show (1 - x + (1 - y)) % 4 = 3 by omega]] <;> decide
  rw [w]
  by_cases p : y % 2 = 0
  · rw [if_neg (show ¬ (1 - y) % 2 = 0 by omega), if_pos p]; ring
  · rw [if_pos (show (1 - y) % 2 = 0 by omega), if_neg p]; ring

/-! ### A wire of one column at `q = 2` -/

/-- wire contents: lines z-t ≡ 2,3 mod 4 hold 1; on the other lines the value alternates with a free bit -/
def w (p : ℤ → ℤ) (t z : ℤ) : ℤ := if (z - t) % 4 ≥ 2 then 1 else (t + p (z - t)) % 2

theorem w_range (p : ℤ → ℤ) (t z : ℤ) : 0 ≤ w p t z ∧ w p t z ≤ 1 := by
  unfold w; split <;> omega

theorem w_step (p : ℤ → ℤ) (t z : ℤ) :
    w p (t+1) z = (R (w p t (z+1) + w p t (z-1)) - w p (t-1) z) % 2 := by
  unfold w R
  have e1 : z - (t+1) = z - 1 - t := by omega
  have e2 : z - (t-1) = z + 1 - t := by omega
  rw [e1, e2]
  have h : (z-1-t) % 4 = 0 ∨ (z-1-t) % 4 = 1 ∨ (z-1-t) % 4 = 2 ∨ (z-1-t) % 4 = 3 := by omega
  rcases h with h|h|h|h
  · have k : (z+1-t) % 4 = 2 := by omega
    simp only [h, k]; simp; omega
  · have k : (z+1-t) % 4 = 3 := by omega
    simp only [h, k]; simp; omega
  · have k : (z+1-t) % 4 = 0 := by omega
    simp only [h, k]; simp; omega
  · have k : (z+1-t) % 4 = 1 := by omega
    simp only [h, k]; simp; omega

/-- the field on ℤ³: the wire on the z axis, zero everywhere else -/
def X (p : ℤ → ℤ) (t x y z : ℤ) : ℤ := if x = 0 ∧ y = 0 then w p t z else 0

/-- **Wire.** For every bit sequence `p` this is an exact solution of the full rule at q = 2 on ℤ³. -/
theorem wire (p : ℤ → ℤ) (t x y z : ℤ) :
    X p (t+1) x y z = (R (X p t (x+1) y z + X p t (x-1) y z + X p t x (y+1) z + X p t x (y-1) z
      + X p t x y (z+1) + X p t x y (z-1)) - X p (t-1) x y z) % 2 := by
  have a := w_range p t z
  by_cases hx : x = 0
  · by_cases hy : y = 0
    · subst hx; subst hy
      have := w_step p t z
      simp only [X]; simpa using this
    · by_cases h1 : y + 1 = 0
      · have h2 : ¬ (y - 1 = 0) := by omega
        simp [X, hx, hy, h1, h2, R]; omega
      · by_cases h2 : y - 1 = 0
        · simp [X, hx, hy, h1, h2, R]; omega
        · simp [X, hx, hy, h1, h2, R]
  · by_cases hy : y = 0
    · by_cases h1 : x + 1 = 0
      · have h2 : ¬ (x - 1 = 0) := by omega
        simp [X, hx, hy, h1, h2, R]; omega
      · by_cases h2 : x - 1 = 0
        · simp [X, hx, hy, h1, h2, R]; omega
        · simp [X, hx, hy, h1, h2, R]
    · simp [X, hx, hy, R]

/-- Reading: at distance `d` and tick `d + s` the cell shows the bit that sat at `0` at tick `s`,
up to the known alternation. -/
theorem read (p : ℤ → ℤ) (n d : ℤ) (h : n % 4 < 2) :
    X p d 0 0 (n + d) = (d + p n) % 2 := by
  have e : n + d - d = n := by omega
  simp only [X, w, e]; simp; omega
end ExactSignals

#print axioms ExactSignals.pair
#print axioms ExactSignals.pair_read
#print axioms ExactSignals.quarter_turn
#print axioms ExactSignals.wire
#print axioms ExactSignals.read
