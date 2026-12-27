import Std

/-!
# Integer counts at a fixed release quota

The row list is in booking order. Each row permits either time and is
classified by the change of a binary singleton score from late to early.
Sharp operational use requires the classification to be fixed in advance
on accessible positions, with all schedules of the quota admissible.
-/

namespace ReleaseQuota
set_option autoImplicit false

inductive Change where
  | gain | loss | same
  deriving DecidableEq

def seats (wanted : Change) : List Change → Nat
  | [] => 0
  | e :: es => (if wanted = e then 1 else 0) + seats wanted es

/-- A complete word, true for early. The last three fields count early
releases on gain, loss and unchanged bookings, in that order. -/
inductive Plan : List Change → List Bool → Int → Int → Int → Prop where
  | nil : Plan [] [] 0 0 0
  | late {es w x y z} (e : Change) (h : Plan es w x y z) :
      Plan (e :: es) (false :: w) x y z
  | gain {es w x y z} (h : Plan es w x y z) :
      Plan (.gain :: es) (true :: w) (x+1) y z
  | loss {es w x y z} (h : Plan es w x y z) :
      Plan (.loss :: es) (true :: w) x (y+1) z
  | same {es w x y z} (h : Plan es w x y z) :
      Plan (.same :: es) (true :: w) x y (z+1)

theorem capacity {es w x y z} (h : Plan es w x y z) :
    0 ≤ x ∧ x ≤ seats .gain es ∧ 0 ≤ y ∧ y ≤ seats .loss es ∧
    0 ≤ z ∧ z ≤ seats .same es := by
  induction h with
  | nil => simp [seats]
  | late e _ ih => cases e <;> simp [seats] <;> omega
  | gain _ ih | loss _ ih | same _ ih => simp [seats] <;> omega

/-- Allocate the first requested number of each type, in original order. -/
theorem book (es : List Change) (x y z : Int)
    (hx : 0 ≤ x) (hxp : x ≤ seats .gain es)
    (hy : 0 ≤ y) (hyq : y ≤ seats .loss es)
    (hz : 0 ≤ z) (hzr : z ≤ seats .same es) :
    ∃ w, Plan es w x y z := by
  induction es generalizing x y z with
  | nil =>
    simp [seats] at hxp hyq hzr
    rw [show x = 0 by omega, show y = 0 by omega, show z = 0 by omega]
    exact ⟨[], .nil⟩
  | cons e es ih =>
    cases e <;> simp [seats] at hxp hyq hzr
    · by_cases h : x = 0
      · obtain ⟨w, hw⟩ := ih x y z hx (by omega) hy hyq hz hzr
        exact ⟨_, .late _ hw⟩
      · obtain ⟨w, hw⟩ := ih (x-1) y z (by omega) (by omega) hy hyq hz hzr
        exact ⟨true :: w, by simpa using Plan.gain hw⟩
    · by_cases h : y = 0
      · obtain ⟨w, hw⟩ := ih x y z hx hxp hy (by omega) hz hzr
        exact ⟨_, .late _ hw⟩
      · obtain ⟨w, hw⟩ := ih x (y-1) z hx hxp (by omega) (by omega) hz hzr
        exact ⟨true :: w, by simpa using Plan.loss hw⟩
    · by_cases h : z = 0
      · obtain ⟨w, hw⟩ := ih x y z hx hxp hy hyq hz (by omega)
        exact ⟨_, .late _ hw⟩
      · obtain ⟨w, hw⟩ := ih x y (z-1) hx hxp hy hyq (by omega) (by omega)
        exact ⟨true :: w, by simpa using Plan.same hw⟩

/-- d is the change from the all-late baseline at early quota k. -/
def reaches (es : List Change) (k d : Int) : Prop :=
  ∃ w x y z, Plan es w x y z ∧ x+y+z = k ∧ x-y = d

def test (p q r k d : Int) : Prop :=
  -k ≤ d ∧ -q ≤ d ∧ k-2*q-r ≤ d ∧
  d ≤ k ∧ d ≤ p ∧ d ≤ 2*p+r-k ∧
  (0 < r ∨ (k+d) % 2 = 0)

theorem exact_counts (es : List Change) (k d : Int) :
    reaches es k d ↔ test (seats .gain es) (seats .loss es) (seats .same es) k d := by
  constructor
  · rintro ⟨w, x, y, z, h, hk, hd⟩
    have bounds := capacity h
    unfold test
    omega
  · intro h
    unfold test at h
    obtain ⟨x, hx, hxp, hy, hyq, hz, hzr⟩ : ∃ x : Int,
        0 ≤ x ∧ x ≤ seats .gain es ∧ 0 ≤ x-d ∧ x-d ≤ seats .loss es ∧
        0 ≤ k+d-2*x ∧ k+d-2*x ≤ seats .same es := by
      by_cases hd : d ≤ 0
      · by_cases hs : k+d ≤ seats .same es
        · exact ⟨0, by omega⟩
        · exact ⟨(k+d-seats .same es+1)/2, by omega⟩
      · by_cases hs : k-d ≤ seats .same es
        · exact ⟨d, by omega⟩
        · exact ⟨(k+d-seats .same es+1)/2, by omega⟩
    obtain ⟨w, hw⟩ := book es x (x-d) (k+d-2*x) hx hxp hy hyq hz hzr
    exact ⟨w, _, _, _, hw, by omega, by omega⟩

def upper (p r k : Int) : Int :=
  if k ≤ p then k else if k ≤ p+r then p else 2*p+r-k

/-- The endpoints are always attained, even when an interior count is missing. -/
theorem sharp (es : List Change) (k : Int) (hk : 0 ≤ k)
    (hn : k ≤ (seats .gain es : Int) + seats .loss es + seats .same es) :
    reaches es k (-upper (seats .loss es) (seats .same es) k) ∧
    reaches es k (upper (seats .gain es) (seats .same es) k) ∧
    ∀ d, reaches es k d →
      -upper (seats .loss es) (seats .same es) k ≤ d ∧
      d ≤ upper (seats .gain es) (seats .same es) k := by
  refine ⟨?_, ?_, ?_⟩
  · rw [exact_counts]
    unfold upper test
    split
    · omega
    · split <;> omega
  · rw [exact_counts]
    unfold upper test
    split
    · omega
    · split <;> omega
  · intro d hd
    rw [exact_counts] at hd
    unfold test at hd
    constructor <;> unfold upper <;> split
    · omega
    · split <;> omega
    · omega
    · split <;> omega

#print axioms capacity
#print axioms book
#print axioms exact_counts
#print axioms sharp

end ReleaseQuota
