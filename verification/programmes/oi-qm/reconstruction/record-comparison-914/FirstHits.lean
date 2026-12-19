import Clock

/-!
# First-hit columns and the exact interior recursion

Index zero in a timeline denotes tick one. The clock tests both
successor shares. No trajectory count or supplied terminal table enters.
-/
namespace Records.Race
open Std Lean.Grind Classical
noncomputable section

variable {K : Type} [Field K]

def only (side : Bool) (p : K) : Tick K := if side then ⟨p,0⟩ else ⟨0,p⟩

def column : List (Tick K) → Nat → Tick K
  | [], _ => ⟨0,0⟩
  | x::_, 0 => x
  | _::xs, n+1 => column xs n


theorem map_column (xs : List (Tick K)) (n : Nat) :
    column (xs.map Tick.scale) n = (column xs n).scale := by
  induction xs generalizing n with
  | nil => simp only [List.map_nil,column,Tick.scale]; congr 1 <;> grind
  | cons x xs ih =>
    cases n with
    | zero => rfl
    | succ n => exact ih n

theorem blend_column (xs ys : List (Tick K)) (n : Nat) :
    column (blend xs ys) n = (column xs n).mid (column ys n) := by
  induction xs generalizing ys n with
  | nil =>
    rw [blend,map_column,column]
    simp only [Tick.scale,Tick.mid]
    congr 1 <;> grind
  | cons x xs ih =>
    cases ys with
    | nil =>
      rw [blend,map_column]
      simp only [Tick.scale,Tick.mid,column]
      congr 1 <;> grind
    | cons y ys =>
      cases n with
      | zero => rfl
      | succ n => exact ih ys n

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]
omit [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem first_column (n : Nat) (w : K) (live : ¬done w) :
    column (timeline (n+1) w) 0 = (terminal (up w)).mid (terminal (down w)) := by
  rw [timeline,if_neg live,column]

omit [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem later_column (n j : Nat) (w : K) (live : ¬done w) :
    column (timeline (n+1) w) (j+1) =
      (column (timeline n (up w)) j).mid (column (timeline n (down w)) j) := by
  rw [timeline,if_neg live,column,blend_column]

theorem column_nonneg (n : Nat) (w : K) (j : Nat) :
    0 ≤ (column (timeline n w) j).pos ∧ 0 ≤ (column (timeline n w) j).neg := by
  induction n generalizing w j with
  | zero => simp only [timeline,column]; grind
  | succ n ih =>
    by_cases h : done w
    · rw [empty_timeline _ h,column]
      grind
    cases j with
    | zero =>
      rw [first_column n w h]
      simp only [Tick.mid,terminal]
      grind
    | succ j =>
      rw [later_column n j w h]
      have := ih (up w) j
      have := ih (down w) j
      simp only [Tick.mid]
      grind

theorem lower_half (n : Nat) {w : K} (p : 0 < w) (h : w < 1/2) :
    timeline (n+1) w = only false (1/2) ::
      (timeline n (2*w)).map Tick.scale := by
  have live : ¬done w := by grind [done]
  have u : up w = 2*w := by grind [up,lower]
  have d : down w = 0 := by grind [down,lower]
  have now : (terminal (2*w)).mid (terminal (0:K)) = only false (1/2) := by
    simp only [Tick.mid,terminal,only,Bool.false_eq_true,↓reduceIte]
    congr 1 <;> grind
  rw [timeline,if_neg live,u,d,now,empty_timeline n (show done (0:K) by grind [done]),
      blend_right]

theorem upper_half (n : Nat) {w : K} (p : 1/2 < w) (h : w < 1) :
    timeline (n+1) w = only true (1/2) ::
      (timeline n (2*w-1)).map Tick.scale := by
  have live : ¬done w := by grind [done]
  have u : up w = 1 := by grind [up,lower]
  have d : down w = 2*w-1 := by grind [down,lower]
  have now : (terminal (1:K)).mid (terminal (2*w-1)) = only true (1/2) := by
    simp only [Tick.mid,terminal,only,↓reduceIte]
    congr 1 <;> grind
  rw [timeline,if_neg live,u,d,now,empty_timeline n (show done (1:K) by grind [done]),blend]

theorem midpoint (n : Nat) :
    timeline (n+1) (1/2:K) = [⟨1/2,1/2⟩] := by
  have live : ¬done (1/2:K) := by grind [done]
  have u : up (1/2:K) = 1 := by grind [up,lower]
  have d : down (1/2:K) = 0 := by grind [down,lower]
  have now : (terminal (1:K)).mid (terminal 0) = ⟨1/2,1/2⟩ := by
    simp only [Tick.mid,terminal,↓reduceIte]
    congr 1 <;> grind
  rw [timeline,if_neg live,u,d,now,empty_timeline n (show done (1:K) by grind [done]),
      empty_timeline n (show done (0:K) by grind [done])]
  rfl

theorem midpoint_done (n : Nat) : stopped active (n+1) (1/2:K) = 0 := by
  have h := coverage (n+1) (1/2:K) (by grind [done])
  rw [midpoint] at h
  simp only [tally,Tick.mass] at h
  grind
end
end Records.Race

#print axioms Records.Race.first_column
#print axioms Records.Race.later_column
#print axioms Records.Race.column_nonneg
#print axioms Records.Race.lower_half
#print axioms Records.Race.upper_half
#print axioms Records.Race.midpoint
#print axioms Records.Race.midpoint_done
