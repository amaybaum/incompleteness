import Std

/-!
# Reusing an H3 reference between bookings

The H3 equations and thresholds give the spent index 8v and the hit bit
below. One unit of transfer is Cd/(8γ). Bounds are rounded down after
fixing all common errors. Stocks in increasing order of (t,g) have codes
0 to 5. A slot rejecting the first s codes admits exactly codes ≥ s
when its admissible set is a suffix. The paper checks when that holds.
-/

namespace ReferenceTrain
set_option autoImplicit false

def fits (spent next outgoing incoming : Nat) : Prop :=
  8*next ≤ spent + outgoing ∧ spent ≤ 8*next + incoming

/-- At t = 4, d is 0, 2 or 3 for zero, one or two contacts.
The two stocks can both pass precisely in the common window. -/
theorem middle {d next outgoing incoming : Nat} (hd : d ≤ 3) :
    fits (32-d) next outgoing incoming ∧ fits (32+d) next outgoing incoming ↔
    8*next + d ≤ 32 + outgoing ∧ 32 + d ≤ 8*next + incoming := by
  unfold fits
  omega

/-- The change to high reference 12 forces a minimum release of
charge for every two-contact hit. The bound is attained at (t,g)=(4,3). -/
theorem exit_hit {t g outgoing incoming : Nat}
    (old : g = 3 ∨ g = 5) (low : t = 2 ∨ t = 4 ∨ t = 6)
    (hit : t = 2 ∨ t = 4 ∧ g = 3)
    (path : fits (3*g+5*t) 12 outgoing incoming) : 67 ≤ outgoing := by
  unfold fits at path
  omega

/-- The full interval of outgoing allowances between the two middle
thresholds. It admits precisely the two-contact misses at such a change. -/
theorem exit_window {t g outgoing incoming : Nat}
    (old : g = 3 ∨ g = 5) (low : t = 2 ∨ t = 4 ∨ t = 6)
    (lo : 61 ≤ outgoing) (hi : outgoing < 67) :
    fits (3*g+5*t) 12 outgoing incoming ↔ ¬ (t = 2 ∨ t = 4 ∧ g = 3) := by
  unfold fits
  omega

/-- On a slot list this counts slots willing to take at least one of
the first r codes. On a booked word it counts actual codes below r. -/
def below : List Nat → Nat → Nat
  | [], _ => 0
  | s :: ss, r => (if s < r then 1 else 0) + below ss r

/-- One stock per slot in the original order. -/
inductive Booked : List Nat → List Nat → Prop where
  | nil : Booked [] []
  | cons {s t : Nat} {ss w : List Nat} (can : s ≤ t) (valid : t < 6)
      (tail : Booked ss w) : Booked (s :: ss) (t :: w)

private theorem size (ss : List Nat) (r : Nat) : below ss r ≤ ss.length := by
  induction ss with
  | nil => simp [below]
  | cons s ss ih =>
    rw [below, List.length_cons]
    split <;> omega

private theorem more (ss : List Nat) {i j : Nat} (h : i ≤ j) :
    below ss i ≤ below ss j := by
  induction ss with
  | nil => simp [below]
  | cons s ss ih =>
    rw [below, below]
    split <;> split <;> omega

private theorem necessary {ss w : List Nat} (h : Booked ss w) (r : Nat) :
    below w r ≤ below ss r := by
  induction h with
  | nil => simp [below]
  | cons can _ _ ih =>
    rw [below, below]
    split <;> split <;> omega

private theorem rise (f : Nat → Nat) (hz : f 0 = 0) (s n : Nat)
    (large : f s < f n) :
    ∃ t, t < n ∧ f s < f (t+1) ∧ f t ≤ f s := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases e : f s < f n
    · obtain ⟨t, ht, a, b⟩ := ih e
      exact ⟨t, by omega, a, b⟩
    · exact ⟨n, by omega⟩

/-- A histogram given by cumulative counts f has a whole ordered
assignment exactly when each initial segment fits. The proof books
the smallest remaining acceptable code at each original position. -/
theorem assign (ss : List Nat) (f : Nat → Nat) (hz : f 0 = 0)
    (hm : ∀ i j, i ≤ j → f i ≤ f j) (total : f 6 = ss.length) :
    (∃ w, Booked ss w ∧ ∀ r, below w r = f r) ↔
    ∀ r, f r ≤ below ss r := by
  constructor
  · rintro ⟨w, ok, hist⟩ r
    rw [← hist]
    exact necessary ok r
  · intro cut
    induction ss generalizing f with
    | nil =>
      refine ⟨[], .nil, fun r => ?_⟩
      have h := cut r
      simp only [below] at h ⊢
      omega
    | cons s ss ih =>
      have left := cut s
      rw [below, if_neg (Nat.lt_irrefl s), Nat.zero_add] at left
      rw [List.length_cons] at total
      have big : f s < f 6 := by
        have := size ss s
        omega
      obtain ⟨t, valid, large, small⟩ := rise f hz s 6 big
      have can : s ≤ t := by
        apply Nat.le_of_not_gt
        intro bad
        have := hm (t+1) s (by omega)
        omega
      let g := fun r => f r - (if t < r then 1 else 0)
      have glue (r : Nat) : (if t < r then 1 else 0) + g r = f r := by
        unfold g
        split
        · have := hm (t+1) r (by omega)
          omega
        · omega
      have gz : g 0 = 0 := by simp [g, hz]
      have gm (i j : Nat) (ij : i ≤ j) : g i ≤ g j := by
        have gi := glue i
        have gj := glue j
        have pair := hm i j ij
        by_cases a : t < i
        · rw [if_pos a] at gi
          rw [if_pos (by omega : t < j)] at gj
          omega
        · rw [if_neg a] at gi
          by_cases b : t < j
          · rw [if_pos b] at gj
            have := hm i t (by omega)
            have := hm (t+1) j (by omega)
            omega
          · rw [if_neg b] at gj
            omega
      have gt : g 6 = ss.length := by
        have top := glue 6
        rw [if_pos valid] at top
        omega
      have gc (r : Nat) : g r ≤ below ss r := by
        have cap := cut r
        rw [below] at cap
        have eq := glue r
        by_cases a : t < r
        · rw [if_pos a] at eq
          rw [if_pos (by omega : s < r)] at cap
          omega
        · rw [if_neg a] at eq
          by_cases b : s < r
          · have := hm r t (by omega)
            have := more ss (Nat.le_of_lt b)
            omega
          · rw [if_neg b] at cap
            omega
      obtain ⟨w, hw, hist⟩ := ih g gz gm gt gc
      refine ⟨t :: w, .cons can valid hw, fun r => ?_⟩
      rw [below, hist]
      exact glue r

/-- S3's joint test at the calibrated site, with M slots admitting
all codes and 8-M slots admitting only codes 3,4,5. Under these
suffixes the only extra cut on the histogram is Q ≤ M. -/
def calibrated (M P Q : Nat) : Prop :=
  Q ≤ M ∧ ∃ x y : Nat, 4 ≤ x+y ∧ x ≤ Q ∧ Q+y ≤ 8 ∧
    24+Q+x ≤ 33 ∧ 31+y ≤ 32+Q ∧ P+x = Q+y

theorem range (M Q : Nat) :
    (∃ P, calibrated M P Q) ↔ 2 ≤ Q ∧ Q ≤ 6 ∧ Q ≤ M := by
  constructor
  · rintro ⟨P, cap, x, y, h⟩
    omega
  · rintro ⟨lo, hi, cap⟩
    exact ⟨Q, cap, 2, 2, by omega⟩

#print axioms middle
#print axioms exit_hit
#print axioms exit_window
#print axioms assign
#print axioms range

end ReferenceTrain
