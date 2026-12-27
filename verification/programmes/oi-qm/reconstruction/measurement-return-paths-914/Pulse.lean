import Std

/-!
At the first six-face return, how many first currents can distinguish the mark?
One face sees a pulse of height 3k in addition to its fixed side sum.
The same argument allows any list of other faces. Only two source responses
are tested, each at a different mark. All sums and lags are integers.
-/

namespace Pulse

-- The four local definitions and remainder bound use the conventions of
-- RoundedRectangle in cumulative-access-1723/L4.lean.
def center (x : Int) : Int := (x + 32768) % 65536 - 32768
def drive (s : Int) : Int := (s + 1) / 3
def rem3 (s : Int) : Int := s - 3 * drive s
def step (s p : Int) : Int := center (drive s - p)

theorem rem3_bounds (s : Int) : -1 ≤ rem3 s ∧ rem3 s ≤ 1 := by
  unfold rem3 drive
  omega

structure Face where
  side : Int
  lag : Int

def base (i : Face) (x : Int) : Int := drive (i.side + x) - i.lag
def out (i : Face) (x k : Int) : Int := step (i.side + x + 3*k) i.lag

def sumBase (faces : List Face) (x : Int) : Int := (faces.map (base · x)).sum
def count (faces : List Face) : Int := sumBase faces 1 - sumBase faces 0

/-- First currents meeting at the source. Only the distinguished face sees 3k. -/
def arriving (p : Face) (others : List Face) (x k : Int) : Int :=
  out p x k + (others.map (out · x 0)).sum

/-- The direct source lag is x on both sides. -/
def Matches (p : Face) (others : List Face) (x k : Int) : Prop :=
  step (arriving p others x k) x = center (drive k - x)

theorem unit_step (i : Face) :
    0 ≤ base i 1 - base i 0 ∧ base i 1 - base i 0 ≤ 1 := by
  unfold base drive
  omega

theorem face_lift (i : Face) (x k : Int) :
    ∃ j : Int, out i x k = base i x + k - 65536 * j := by
  refine ⟨(drive (i.side + x + 3*k) - i.lag + 32768) / 65536, ?_⟩
  unfold out step base center drive
  omega

/-- Even at a wrap, the unit increment counts one distinct output at any k. -/
theorem changed_iff (i : Face) (k : Int) :
    out i 0 k ≠ out i 1 k ↔ base i 1 - base i 0 = 1 := by
  have h := unit_step i
  obtain ⟨a, ha⟩ := face_lift i 0 k
  obtain ⟨b, hb⟩ := face_lift i 1 k
  have inside (y : Int) : -32768 ≤ center y ∧ center y ≤ 32767 := by
    unfold center
    omega
  have h0 : -32768 ≤ out i 0 k ∧ out i 0 k ≤ 32767 := inside _
  have h1 : -32768 ≤ out i 1 k ∧ out i 1 k ≤ 32767 := inside _
  omega

theorem count_cons (i : Face) (is : List Face) :
    count (i :: is) = base i 1 - base i 0 + count is := by
  simp [count, sumBase]
  omega

theorem count_bounds (faces : List Face) :
    0 ≤ count faces ∧ count faces ≤ (faces.length : Int) := by
  induction faces with
  | nil => simp [count, sumBase]
  | cons i is ih =>
    rw [count_cons]
    have := unit_step i
    simp only [List.length_cons]
    omega

theorem change_le (faces : List Face) (i : Face) (h : i ∈ faces) :
    base i 1 - base i 0 ≤ count faces := by
  induction faces with
  | nil => cases h
  | cons j js ih =>
    rw [count_cons]
    rcases List.mem_cons.mp h with e | e
    · subst i
      have := count_bounds js
      omega
    · have := unit_step j
      have := ih e
      omega

theorem others_lift (faces : List Face) (x : Int) :
    ∃ j : Int, (faces.map (out · x 0)).sum = sumBase faces x - 65536 * j := by
  induction faces with
  | nil => exact ⟨0, by simp [sumBase]⟩
  | cons i is ih =>
    obtain ⟨a, ha⟩ := face_lift i x 0
    obtain ⟨b, hb⟩ := ih
    refine ⟨a + b, ?_⟩
    simp only [sumBase, List.map_cons, List.sum_cons] at hb ⊢
    omega

theorem matched_lift (p : Face) (others : List Face) (x k : Int)
    (h : Matches p others x k) :
    ∃ j : Int, sumBase (p :: others) x + rem3 k =
      rem3 (arriving p others x k) + 65536 * j := by
  obtain ⟨a, ha⟩ := face_lift p x k
  obtain ⟨b, hb⟩ := others_lift others x
  have e : arriving p others x k = sumBase (p :: others) x + k - 65536 * (a + b) := by
    simp only [arriving, sumBase, List.map_cons, List.sum_cons] at hb ⊢
    omega
  unfold Matches step center at h
  refine ⟨a + b + 3 * ((drive (arriving p others x k) - x + 32768) / 65536 -
                     (drive k - x + 32768) / 65536), ?_⟩
  unfold rem3
  omega

/-- A signed modular bound, with no smallness condition on the number of faces. -/
theorem two_rows (p : Face) (others : List Face) (lo hi : Int)
    (h0 : Matches p others 0 lo) (h1 : Matches p others 1 hi) :
    ∃ j : Int, -2 ≤ count (p :: others) + rem3 hi - rem3 lo - 65536 * j ∧
               count (p :: others) + rem3 hi - rem3 lo - 65536 * j ≤ 2 := by
  obtain ⟨a, ha⟩ := matched_lift p others 0 lo h0
  obtain ⟨b, hb⟩ := matched_lift p others 1 hi h1
  have := rem3_bounds (arriving p others 0 lo)
  have := rem3_bounds (arriving p others 1 hi)
  refine ⟨b - a, ?_⟩
  unfold count
  omega

theorem capacity (p : Face) (others : List Face) (lo hi : Int)
    (size : (p :: others).length ≤ 65531)
    (h0 : Matches p others 0 lo) (h1 : Matches p others 1 hi) :
    count (p :: others) ≤ 2 + rem3 lo - rem3 hi := by
  obtain ⟨j, hj⟩ := two_rows p others lo hi h0 h1
  have := count_bounds (p :: others)
  have := rem3_bounds lo
  have := rem3_bounds hi
  omega

/-- Two required outputs alone force the whole first layer to agree,
including at untested pulse strengths. -/
theorem silent (p : Face) (others : List Face)
    (size : (p :: others).length ≤ 65531)
    (h0 : Matches p others 0 5) (h1 : Matches p others 1 7) :
    ∀ i ∈ p :: others, ∀ k : Int, out i 0 k = out i 1 k := by
  have h := capacity p others 5 7 size h0 h1
  have l : rem3 5 = -1 := rfl
  have u : rem3 7 = 1 := rfl
  intro i hi k
  have := change_le (p :: others) i hi
  apply Classical.byContradiction
  intro ne
  have := (changed_iff i k).mp ne
  omega

#print axioms changed_iff
#print axioms two_rows
#print axioms capacity
#print axioms silent

end Pulse
