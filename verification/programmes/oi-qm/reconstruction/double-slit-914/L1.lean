import Std

/-!
# Five unresolved cells with two residual gaps

Each window has one integrated drive and each armed cell fires at most once.
Cells at opposite offsets have the same residual gap. Each stock is a list of
eight consecutive blocks described by their lengths. The low-gap cells in a
block are indicated by c for the centre and u, v for the two opposite pairs.
-/

namespace DoubleSlit.L1

structure Stock where
  blank : Nat
  c : Nat
  u : Nat
  v : Nat
  cu : Nat
  cv : Nat
  uv : Nat
  cuv : Nat

/-- The last field counts windows with at least two fresh transitions.
The pair fields each count writes at one member of that pair. -/
structure Totals where
  windows : Nat
  occupied : Nat
  centre : Nat
  inner : Nat
  outer : Nat
  multiple : Nat

def join (p q : Totals) : Totals :=
  ⟨p.windows + q.windows, p.occupied + q.occupied, p.centre + q.centre,
   p.inner + q.inner, p.outer + q.outer, p.multiple + q.multiple⟩

def edge (gap dose : Nat) : Nat := if gap ≤ dose then 1 else 0

/-- The same dose reaches all five cells. The centre and the two opposite
pairs have residual gaps a, b and e. -/
def block (dose n a b e : Nat) : Totals :=
  let x := edge a dose
  let y := edge b dose
  let z := edge e dose
  let k := x + 2 * y + 2 * z
  ⟨n, if 1 ≤ k then n else 0, n*x, n*y, n*z, if 2 ≤ k then n else 0⟩

def observe (s : Stock) (lo hi d : Nat) : Totals :=
  join (block d s.blank hi hi hi)
  (join (block d s.c lo hi hi)
  (join (block d s.u hi lo hi)
  (join (block d s.v hi hi lo)
  (join (block d s.cu lo lo hi)
  (join (block d s.cv lo hi lo)
  (join (block d s.uv hi lo lo) (block d s.cuv lo lo lo)))))))

def profile (lo hi d : Nat) (r : Totals) : Totals :=
  let n := r.windows
  if d < lo then ⟨n, 0, 0, 0, 0, 0⟩
  else if hi ≤ d then ⟨n, n, n, n, n, n⟩
  else r

private theorem all_doses (s : Stock) (lo hi d : Nat) (sep : lo < hi) :
    observe s lo hi d = profile lo hi d (observe s lo hi lo) := by
  have hn := Nat.not_le.mpr sep
  by_cases hl : d < lo
  · have hh := Nat.lt_trans hl sep
    simp [profile, hl, observe, join, block, edge, Nat.not_le.mpr hl,
      Nat.not_le.mpr hh, hn]
  · have low := Nat.le_of_not_lt hl
    by_cases hh : hi ≤ d
    · simp [profile, hl, hh, observe, join, block, edge, low, hn]
    · simp [profile, hl, hh, observe, join, block, edge, low, hn]

/-- A sharp partial identification result. One and the same stock must realize
the response profile over all doses, including both threshold boundaries. -/
theorem attainable (lo hi n s c u v m : Nat) (sep : lo < hi) :
    (∃ stock : Stock, ∀ d : Nat,
      observe stock lo hi d = profile lo hi d ⟨n, s, c, u, v, m⟩) ↔
    s ≤ n ∧ c ≤ s ∧ u ≤ m ∧ v ≤ m ∧ s ≤ c + m ∧ m ≤ s ∧ m ≤ u + v := by
  have hn := Nat.not_le.mpr sep
  constructor
  · rintro ⟨stock, h⟩
    have hmid := h lo
    simp [observe, join, block, edge, profile, hn] at hmid
    omega
  · rintro ⟨_, _, _, _, _, _, _⟩
    -- Fill the disjoint inner-only, outer-only and joint groups with the
    -- remaining centre writes, after supplying all singleton windows.
    let extra := c - (s - m)
    let x := min (m - v) extra
    let y := min (m - u) (extra - x)
    let z := extra - x - y
    let stock : Stock :=
      ⟨n - s, s - m, m - v - x, m - u - y, x, y, u + v - m - z, z⟩
    have hmid : observe stock lo hi lo = ⟨n, s, c, u, v, m⟩ := by
      simp [stock, observe, join, block, edge, hn]
      dsimp [z, y, x, extra]
      omega
    exact ⟨stock, fun d => by rw [all_doses stock lo hi d sep, hmid]⟩

#print axioms attainable

end DoubleSlit.L1
