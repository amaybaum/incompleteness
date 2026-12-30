/- What one device can decide about a signal of unknown launch time.  Lean 4 core only.

   An event of the lattice has one colour, t+x+y+z modulo 2, and is influenced by that colour alone.  A device
   therefore sees every second sample of a port.  Whether these are the even or the odd samples of
   the signal depends on the launch parity.  With no timing reference it sees them up to a shift.
   `half s p` is that word, idle samples cut off at both ends.  Sources and weights: observer/clock.md. -/
namespace Timing

def raw (s i : Nat) : Nat := (8 * (i/8 + [2,1,1,0][i%4]! + 6 - s) + 4*(i%8/4)) % 48
def click (s i : Nat) : Nat := if raw s i < 24 then 1 else 0

def trim (idle : Nat) (l : List Nat) : List Nat :=
  ((l.dropWhile (· == idle)).reverse.dropWhile (· == idle)).reverse

def half (s p : Nat) : List Nat := trim 0 ((List.range 24).map fun k => raw s (2*k+p))
def halfClick (s p : Nat) : List Nat := trim 1 ((List.range 24).map fun k => click s (2*k+p))

/-- With the extra sample 24 (a missed click) one tick before the block, on the odd half. -/
def halfMarked (s p : Nat) : List Nat :=
  trim 0 ((if p = 1 then [24] else []) ++ (List.range 24).map fun k => raw s (2*k+p))

/-- The raw words that coincide although the sources have different labels. -/
theorem alias : half 1 0 = half 0 1 ∧ half 1 1 = half 2 0 := by decide +kernel
theorem aliasClick : halfClick 0 0 = halfClick 0 1 ∧ halfClick 1 0 = halfClick 0 0 ∧
    halfClick 1 1 = halfClick 2 0 ∧ halfClick 4 1 = halfClick 0 0 := by decide +kernel

/-- Weight 1 if the reader answers `true` (= B), for source B; and conversely. -/
def hit (b : Bool) : Nat := if b then 1 else 0

/-- Sixteen times the success probability of the reader `D`: equal priors, A = {0,2} equally,
    B = {1,4} with 3/4, 1/4, launch parity even or odd with equal weight. -/
def score (h : Nat → Nat → List Nat) (D : List Nat → Bool) : Nat :=
  2 * (hit (!D (h 0 0)) + hit (!D (h 0 1)) + hit (!D (h 2 0)) + hit (!D (h 2 1)))
  + 3 * (hit (D (h 1 0)) + hit (D (h 1 1))) + (hit (D (h 4 0)) + hit (D (h 4 1)))

/-- One device at the raw port: at most 12/16 = 75 %, and this is attained. -/
theorem raw_bound (D : List Nat → Bool) : score half D ≤ 12 := by
  unfold score
  rw [alias.1, alias.2]
  cases D (half 0 0) <;> cases D (half 0 1) <;> cases D (half 2 0) <;> cases D (half 2 1) <;>
    cases D (half 4 0) <;> cases D (half 4 1) <;> decide

theorem raw_attained : score half (fun w => w != half 0 0 && w != half 2 1) = 12 := by decide +kernel

/-- One device that sees clicks only: at most 10/16 = 62.5 %, no better than a single click. -/
theorem click_bound (D : List Nat → Bool) : score halfClick D ≤ 10 := by
  unfold score
  rw [aliasClick.2.1, aliasClick.2.2.1, aliasClick.2.2.2, ← aliasClick.1]
  cases D (halfClick 0 0) <;> cases D (halfClick 2 0) <;> cases D (halfClick 2 1) <;>
    cases D (halfClick 4 0) <;> decide

theorem click_attained : score halfClick (fun w => w == halfClick 1 1 || w == halfClick 4 0) = 10 := by
  decide +kernel

/-- One marker makes the raw port perfect for one device, whatever the launch parity. -/
theorem marked : score halfMarked (fun w => w == halfMarked 1 0 || w == halfMarked 1 1 ||
    w == halfMarked 4 0 || w == halfMarked 4 1) = 16 := by decide +kernel

/-- The block sent twice, 97 ticks apart: each half reaches each colour. -/
def twice (s p : Nat) : List Nat := trim 1 ((List.range 73).map fun k =>
  let i := 2*k+p; if i < 48 then click s i else if 97 ≤ i ∧ i < 145 then click s (i-97) else 1)

/-- Then one device that sees clicks only is always right, without any marker. -/
theorem repeated : score twice (fun w => w == twice 1 0 || w == twice 1 1 || w == twice 4 0 ||
    w == twice 4 1) = 16 := by decide +kernel

/-- General form: a word that occurs for both answers is read wrongly for one of them. -/
theorem clash {W : Type} (D : W → Bool) {a b : W} (h : a = b) : ¬ (D a = false ∧ D b = true) := by
  subst h; intro ⟨h1, h2⟩; rw [h1] at h2; cases h2

#print axioms alias
#print axioms aliasClick
#print axioms raw_bound
#print axioms raw_attained
#print axioms click_bound
#print axioms click_attained
#print axioms marked
#print axioms repeated
end Timing
