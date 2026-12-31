import Dyadic

/-!
# Three different observable alphabets on one list of first-hit columns

Winner pools ticks. Time pools signs at each tick. The joint list uses
plus then minus at each tick. Missing final columns are padded by zeros.
-/
namespace Records.Race
open Std Lean.Grind Classical
noncomputable section

variable {K : Type} [Field K]

def winner (xs : List (Tick K)) := [tally xs Tick.pos, tally xs Tick.neg]
def timeOnly (xs : List (Tick K)) := xs.map Tick.mass
def joint : List (Tick K) → List K
  | [] => []
  | r::rs => r.pos :: r.neg :: joint rs

variable [LT K]

def distance : List K → List K → K
  | [], ys => tally ys magnitude
  | x::xs, [] => magnitude x + tally xs magnitude
  | x::xs, y::ys => magnitude (x-y) + distance xs ys

def tv (read : List (Tick K) → List K) (xs ys : List (Tick K)) :=
  distance (read xs) (read ys) / 2

variable [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

omit [LT K] [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem time_equal (k : Nat) (m : K) :
    timeOnly (tail false k m) = timeOnly (tail true k m) := by
  induction k generalizing m with
  | zero => rfl
  | succ k ih =>
    have eq : (only false (m/2)).mass = (only true (m/2)).mass := by
      simp only [only,Tick.mass,Bool.false_eq_true,↓reduceIte]
      grind
    unfold timeOnly at *
    rw [tail,tail,List.map_cons,List.map_cons,eq,ih]

theorem identical (xs : List K) : distance xs xs = 0 := by
  induction xs with
  | nil => rfl
  | cons r xs ih => rw [distance,ih]; grind [magnitude]

theorem single_winner (k : Nat) (m : K) :
    tally (tail false k m) Tick.pos = m*dy (k+1) ∧
    tally (tail false k m) Tick.neg = m-m*dy (k+1) ∧
    tally (tail true k m) Tick.pos = m-m*dy (k+1) ∧
    tally (tail true k m) Tick.neg = m*dy (k+1) := by
  induction k generalizing m with
  | zero => simp only [tail,tally,dy]; grind
  | succ k ih =>
    obtain ⟨a,b,c,d⟩ := ih (m/2)
    simp only [tail,tally,only,Bool.false_eq_true,↓reduceIte,a,b,c,d,
      show (dy (k+2):K) = dy (k+1)/2 by rfl]
    grind

theorem pair_tail (k : Nat) {m : K} (hm : 0 ≤ m) :
    distance (joint (tail false k m)) (joint (tail true k m)) = 2*m*(1-dy k) := by
  induction k generalizing m with
  | zero => rw [tail,tail,identical,dy]; grind
  | succ k ih =>
    rw [tail,tail,joint,joint,distance,distance,ih (show 0 ≤ m/2 by grind),dy]
    simp only [only,Bool.false_eq_true,↓reduceIte]
    grind [magnitude]

theorem winner_law (k : Nat) (side : Bool) :
    winner (history k side : List (Tick K)) =
    [start (dy (k+1)) side,1-start (dy (k+1)) side] := by
  obtain ⟨a,b,c,d⟩ := single_winner k (1/2:K)
  cases side <;> simp only [winner,history,only,start,arm,orient,tally,Bool.not_true,
    Bool.not_false,Bool.false_eq_true,↓reduceIte,a,b,c,d] <;> grind

theorem joint_law (k : Nat) :
    tv joint (history k true : List (Tick K)) (history k false) = 1-dy (k+1) := by
  simp only [tv,history,Bool.not_true,Bool.not_false]
  rw [joint,joint,distance,distance,pair_tail k (show 0 ≤ (1/2:K) by grind),dy]
  simp only [only,Bool.false_eq_true,↓reduceIte]
  grind [magnitude]

theorem comparisons (k : Nat) :
    let a := timeline (k+2) (start (dy (k+1):K) true)
    let b := timeline (k+2) (start (dy (k+1):K) false)
    tv winner a b = dy (k+1) ∧ tv timeOnly a b = 0 ∧ tv joint a b = 1-dy (k+1) := by
  simp only [history_eq]
  refine ⟨?_,?_,joint_law k⟩
  · have := small (K := K) k
    rw [tv,winner_law,winner_law]
    simp only [distance,tally,start,arm,orient,Bool.false_eq_true,↓reduceIte]
    grind [magnitude]
  · have e : timeOnly (history k true : List (Tick K)) = timeOnly (history k false) := by
      have m : (only true (1/2:K)).mass = (only false (1/2:K)).mass := by
        simp only [only,Tick.mass,Bool.false_eq_true,↓reduceIte]
        grind
      have eq := time_equal k (1/2:K)
      unfold timeOnly at *
      simp only [history,List.map_cons,m,Bool.not_true,Bool.not_false,eq]
    rw [tv,e,identical]
    grind

theorem endpoint_read :
    let a := timeline 2 (start (1/2:K) true)
    let b := timeline 2 (start (1/2:K) false)
    tv winner a b = 1/2 ∧ tv timeOnly a b = 0 ∧ tv joint a b = 1/2 := by
  have h := comparisons (K := K) 0
  rw [show (dy (0+1):K) = 1/2 by rfl,show (1-1/2:K) = 1/2 by grind] at h
  exact h

theorem quarter_read :
    let a := timeline 3 (start (1/4:K) true)
    let b := timeline 3 (start (1/4:K) false)
    tv winner a b = 1/4 ∧ tv timeOnly a b = 0 ∧ tv joint a b = 3/4 := by
  have h := comparisons (K := K) 1
  rw [show (dy (1+1):K) = 1/4 by simp only [dy]; grind,
      show (1-1/4:K) = 3/4 by grind] at h
  exact h

end
end Records.Race

#print axioms Records.Race.winner_law
#print axioms Records.Race.pair_tail
#print axioms Records.Race.joint_law
#print axioms Records.Race.comparisons
#print axioms Records.Race.endpoint_read
#print axioms Records.Race.quarter_read
