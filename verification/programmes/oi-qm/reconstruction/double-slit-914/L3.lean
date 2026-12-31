import Std

/-!
# Local first crossings on one spatial preparation

The input at a cell is the ordered nonnegative dose list after the declared
gain and background. Each cell starts armed. Its first crossing disarms it
through the end of the acquisition. Times are zero based.
-/

namespace LocalScreen

def first (g : Nat) : List Nat → Option Nat
  | [] => none
  | d :: ds => if g ≤ d then some 0 else (first (g - d) ds).map Nat.succ

def flag (g : Nat) (ds : List Nat) : Nat :=
  if (first g ds).isSome then 1 else 0

theorem first_flag (g : Nat) (hg : 0 < g) (ds : List Nat) :
    flag g ds = if g ≤ ds.sum then 1 else 0 := by
  induction ds generalizing g with
  | nil => simp [flag, first, Nat.not_le.mpr hg]
  | cons d ds ih =>
    by_cases hd : g ≤ d
    · have h : g ≤ d + ds.sum := by omega
      simp [flag, first, hd, h]
    · have h : flag g (d :: ds) = flag (g-d) ds := by
        simp only [flag, first, if_neg hd]
        cases first (g-d) ds <;> rfl
      rw [h, ih _ (by omega), List.sum_cons]
      split <;> split <;> omega

section Menu
variable {I J : Type} (D : I → J → List Nat) (W : I → J → Bool)

/-- The greatest total at this cell on settings requiring silence, or zero. -/
def floorGap (j : J) : List I → Nat
  | [] => 0
  | i :: is => max (if W i j then 0 else (D i j).sum) (floorGap j is)

private theorem floorGap_lt (j : J) (g : Nat) (menu : List I) :
    floorGap D W j menu < g ↔
      0 < g ∧ ∀ i ∈ menu, W i j = false → (D i j).sum < g := by
  induction menu with
  | nil => simp [floorGap]
  | cons i is ih =>
    rw [floorGap, Nat.max_lt, ih]
    cases h : W i j <;> simp [h, and_left_comm]

/-- Any target matrix of first-write flags, including empty and multiple rows. -/
def Matches (menu : List I) (g : J → Nat) : Prop :=
  ∀ j, 0 < g j ∧ ∀ i ∈ menu, (flag (g j) (D i j) = 1 ↔ W i j = true)

/-- Retain the same physical gap vector across every setting in the menu. -/
theorem stock_box (menu : List I) (g : J → Nat) :
    Matches D W menu g ↔ ∀ j,
      floorGap D W j menu < g j ∧
      ∀ i ∈ menu, W i j = true → g j ≤ (D i j).sum := by
  constructor
  · intro h j
    obtain ⟨hg, hm⟩ := h j
    refine ⟨(floorGap_lt D W j _ _).mpr ⟨hg, ?_⟩, ?_⟩
    · intro i hi hw
      apply Nat.lt_of_not_ge
      intro hle
      have h1 := (hm i hi).mp (by rw [first_flag _ hg, if_pos hle])
      simp [hw] at h1
    · intro i hi hw
      have h1 := (hm i hi).mpr hw
      rw [first_flag _ hg] at h1
      split at h1 <;> omega
  · intro h j
    obtain ⟨hg, hn⟩ := (floorGap_lt D W j _ _).mp (h j).1
    refine ⟨hg, ?_⟩
    intro i hi
    rw [first_flag _ hg]
    cases hw : W i j with
    | true => simp [(h j).2 i hi hw]
    | false => simp [Nat.not_le.mpr (hn i hi hw)]

/-- Eliminate the gaps only in the comparison allowing every positive vector. -/
theorem free_gaps (menu : List I) :
    (∃ g, Matches D W menu g) ↔
      ∀ j, ∀ i ∈ menu, W i j = true → floorGap D W j menu < (D i j).sum := by
  constructor
  · rintro ⟨g, hg⟩ j i hi hw
    have h := (stock_box D W menu g).mp hg j
    exact Nat.lt_of_lt_of_le h.1 (h.2 i hi hw)
  · intro h
    refine ⟨fun j => floorGap D W j menu + 1, (stock_box D W menu _).mpr ?_⟩
    exact fun j => ⟨Nat.lt_succ_self _, h j⟩

end Menu

/-! Three matched settings. A row below represents one physical cell. -/

structure Cell where
  g : Nat
  pos : 0 < g
  a : List Nat
  b : List Nat
  u : List Nat

/-- Count a cell whose gap lies at or below the weakest dose, or strictly
above the middle dose and at most the strongest. -/
def exceptionAt (c : Cell) : Nat :=
  let x := c.a.sum
  let y := c.b.sum
  let z := c.u.sum
  let lo := min x (min y z)
  let hi := max x (max y z)
  let mid := x + y + z - lo - hi
  if c.g ≤ lo ∨ (mid < c.g ∧ c.g ≤ hi) then 1 else 0

theorem local_parity (c : Cell) :
    (flag c.g c.a + flag c.g c.b + flag c.g c.u) % 2 = exceptionAt c := by
  simp only [first_flag c.g c.pos, exceptionAt]
  split <;> split <;> split <;> split <;> omega

def hits (s : Cell → List Nat) : List Cell → Nat
  | [] => 0
  | c :: cs => flag c.g (s c) + hits s cs

def exceptions : List Cell → Nat
  | [] => 0
  | c :: cs => exceptionAt c + exceptions cs

def total (cs : List Cell) := hits Cell.a cs + hits Cell.b cs + hits Cell.u cs

theorem screen_parity (cs : List Cell) : total cs % 2 = exceptions cs % 2 := by
  unfold total
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [hits, exceptions]
    have h := local_parity c
    omega

def bad (n : Nat) : Nat := if n = 1 then 0 else 1

/-- A pathwise bound before censoring. The second bound assumes no multiple
writes. The third assumes no empty acquisitions. -/
theorem failure_bound (cs : List Cell) :
    let a := hits Cell.a cs
    let b := hits Cell.b cs
    let u := hits Cell.u cs
    let e := exceptions cs % 2
    1 ≤ bad a + bad b + bad u + e ∧
    (a ≤ 1 → b ≤ 1 → u ≤ 1 → total cs ≤ 2 + e) ∧
    (1 ≤ a → 1 ≤ b → 1 ≤ u → 4 ≤ total cs + e) := by
  have h := screen_parity cs
  simp only [total] at h ⊢
  refine ⟨?_, ?_, ?_⟩
  · unfold bad
    split <;> split <;> split <;> omega
  · omega
  · omega

/-- Six simultaneous raw sites for the two-column control, in horizontal
order. The arguments are arbitrary gaps minus one. -/
def six (l p c d q r : Nat) : List Cell :=
  [⟨l+1, by omega, [1], [0], [1]⟩, ⟨p+1, by omega, [1], [1], [0]⟩,
   ⟨c+1, by omega, [1], [0], [1]⟩, ⟨d+1, by omega, [0], [1], [1]⟩,
   ⟨q+1, by omega, [1], [1], [0]⟩, ⟨r+1, by omega, [0], [1], [1]⟩]

theorem control (l p c d q r : Nat) :
    let s := six l p c d q r
    1 ≤ bad (hits Cell.a s) + bad (hits Cell.b s) + bad (hits Cell.u s) := by
  have h : exceptions (six l p c d q r) = 0 := by
    simp [six, exceptions, exceptionAt]
    omega
  have k := (failure_bound (six l p c d q r)).1
  simpa only [h, Nat.zero_mod, Nat.add_zero] using k

/-- Conditional two-tick squared-current interface. Input rows are supplied
here, independently checked by the propagation branch. -/
theorem two_ticks (g : Nat) (hg : 0 < g) :
    (flag g [1,9] = 1 ↔ g ≤ 10) ∧
    (flag g [1,4] = 1 ↔ g ≤ 5) ∧
    (flag g [0,9] = 1 ↔ g ≤ 9) ∧
    ((flag g [1,9] = 1 ∧ flag g [1,4] = 0 ∧ flag g [0,9] = 0) ↔ g = 10) := by
  by_cases a : g ≤ 10 <;> by_cases b : g ≤ 5 <;> by_cases c : g ≤ 9 <;>
    simp [first_flag g hg, a, b, c] <;> omega

#print axioms first_flag
#print axioms stock_box
#print axioms free_gaps
#print axioms local_parity
#print axioms screen_parity
#print axioms failure_bound
#print axioms control
#print axioms two_ticks

end LocalScreen
