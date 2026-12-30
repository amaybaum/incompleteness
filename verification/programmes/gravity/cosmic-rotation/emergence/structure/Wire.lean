/-! One-cell-wide wire at q = 2 in the all-zero medium.  Core Lean only. -/
namespace B2W
def R (m : Int) : Int := (m + 1) / 3

/-- wire contents: lines z-t ≡ 2,3 mod 4 hold 1; on the other lines the value alternates with a free bit -/
def w (p : Int → Int) (t z : Int) : Int := if (z - t) % 4 ≥ 2 then 1 else (t + p (z - t)) % 2

theorem w_range (p : Int → Int) (t z : Int) : 0 ≤ w p t z ∧ w p t z ≤ 1 := by
  unfold w; split <;> omega

theorem w_step (p : Int → Int) (t z : Int) :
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
def X (p : Int → Int) (t x y z : Int) : Int := if x = 0 ∧ y = 0 then w p t z else 0

/-- **Wire.** For every bit sequence `p` this is an exact solution of the full rule at q = 2 on ℤ³. -/
theorem wire (p : Int → Int) (t x y z : Int) :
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
theorem read (p : Int → Int) (n d : Int) (h : n % 4 < 2) :
    X p d 0 0 (n + d) = (d + p n) % 2 := by
  have e : n + d - d = n := by omega
  simp only [X, w, e]; simp; omega
end B2W
#print axioms B2W.wire
#print axioms B2W.read
