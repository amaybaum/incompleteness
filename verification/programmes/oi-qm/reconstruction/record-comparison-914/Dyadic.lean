import Examples

/-!
# The complete dyadic first-hit law

The parameter k names n-1. In the tail there are k one-sign absorptions
followed by a fair split of the remaining mass. The initial column is
opposite to those k signs. Taking k = 0 includes the boundary case.
-/
namespace Records.Race
open Std Lean.Grind Classical
noncomputable section
variable {K : Type} [Field K]

def dy : Nat → K
  | 0 => 1
  | j+1 => dy j / 2

def tail (side : Bool) : Nat → K → List (Tick K)
  | 0, m => [⟨m/2,m/2⟩]
  | k+1, m => only side (m/2) :: tail side k (m/2)

def history (k : Nat) (side : Bool) : List (Tick K) :=
  only side (1/2) :: tail (!side) k (1/2)

theorem tail_length (k : Nat) (side : Bool) (m : K) :
    (tail side k m).length = k+1 := by
  induction k generalizing m with
  | zero => rfl
  | succ k ih => simp only [tail,List.length_cons,ih]

theorem tail_scale (k : Nat) (side : Bool) (m : K) :
    (tail side k m).map Tick.scale = tail side k (m/2) := by
  induction k generalizing m with
  | zero => rfl
  | succ k ih =>
    rw [tail,List.map_cons,ih,tail]
    cases side <;> simp only [only,Tick.scale,Bool.false_eq_true,↓reduceIte] <;> grind

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem dy_unit (n : Nat) : 0 < (dy n:K) ∧ (dy n:K) ≤ 1 := by
  induction n with
  | zero => rw [dy]; grind
  | succ n ih => rw [dy]; grind

theorem small (n : Nat) : 0 < (dy (n+1):K) ∧ (dy (n+1):K) ≤ 1/2 := by
  have := dy_unit (K := K) n
  rw [dy]
  grind

theorem continuing (k : Nat) :
    timeline (k+1) (dy (k+1):K) = tail false k 1 ∧
    timeline (k+1) (1-dy (k+1):K) = tail true k 1 := by
  induction k with
  | zero =>
    have e : (1-dy 1:K)=1/2 := by simp only [dy]; grind
    rw [e, show (dy 1:K)=1/2 by rfl,midpoint]
    exact ⟨rfl,rfl⟩
  | succ k ih =>
    have := small (K := K) k
    have p : 0 < (dy (k+2):K) := by rw [dy]; grind
    have l : (dy (k+2):K) < 1/2 := by rw [dy]; grind
    have u : 2*(dy (k+2):K)=dy (k+1) := by rw [dy]; grind
    have d : 2*(1-dy (k+2):K)-1=1-dy (k+1) := by grind
    rw [lower_half _ p l,upper_half _ (w := (1-dy (k+2):K)) (by grind) (by grind),
        u,d,ih.1,ih.2,tail_scale,tail_scale]
    exact ⟨rfl,rfl⟩

theorem history_eq (k : Nat) (side : Bool) :
    timeline (k+2) (start (dy (k+1):K) side) = history k side := by
  have := small (K := K) k
  cases side
  · have e : start (dy (k+1):K) false = (1-dy (k+1))/2 := by
      simp only [start,orient,arm]
      grind
    rw [e,lower_half _ (by grind) (by grind),
        show 2*((1-dy (k+1):K)/2) = 1-dy (k+1) by grind,
        (continuing k).2,tail_scale]
    rfl
  · have e : start (dy (k+1):K) true = (1+dy (k+1))/2 := by rfl
    rw [e,upper_half _ (by grind) (by grind),
        show 2*((1+dy (k+1):K)/2)-1 = dy (k+1) by grind,
        (continuing k).1,tail_scale]
    rfl

theorem tail_mass (k : Nat) (side : Bool) (m : K) :
    tally (tail side k m) Tick.mass = m := by
  induction k generalizing m with
  | zero => simp only [tail,tally,Tick.mass]; grind
  | succ k ih =>
    rw [tail,tally,ih]
    cases side <;> simp only [Tick.mass,only,Bool.false_eq_true,↓reduceIte] <;> grind

theorem complete (k : Nat) (side : Bool) :
    let w := start (dy (k+1):K) side
    (timeline (k+2) w).length = k+2 ∧
    tally (timeline (k+2) w) Tick.mass = 1 ∧ stopped active (k+2) w = 0 := by
  let w := start (dy (k+1):K) side
  have := small (K := K) k
  have live : ¬done w := by unfold w; grind [done,start,arm,orient]
  have h := coverage (k+2) w live
  have n : tally (timeline (k+2) w) Tick.mass = 1 := by
    unfold w
    rw [history_eq,history,tally,tail_mass]
    cases side <;> simp only [Tick.mass,only,Bool.false_eq_true,↓reduceIte] <;> grind
  refine ⟨?_,n,?_⟩
  · rw [history_eq,history,List.length_cons,tail_length]
  · exact show stopped active (k+2) w = 0 by grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem single_side {j k : Nat} (hj : j < k) (side : Bool) (m : K) :
    column (tail side k m) j = only side (m*dy (j+1)) := by
  induction k generalizing j m with
  | zero => omega
  | succ k ih =>
    cases j with
    | zero =>
      rw [tail,column]
      congr 1
      simp only [dy]
      grind
    | succ j =>
      rw [tail,column,ih (show j < k by omega),show (dy (j+2):K) = dy (j+1)/2 by rfl]
      congr 1
      grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem final_split (k : Nat) (side : Bool) (m : K) :
    column (tail side k m) k = ⟨m*dy (k+1),m*dy (k+1)⟩ := by
  induction k generalizing m with
  | zero => simp only [tail,column,dy]; congr 1 <;> grind
  | succ k ih =>
    rw [tail,column,ih,show (dy (k+2):K) = dy (k+1)/2 by rfl]
    congr 1 <;> grind

end
end Records.Race

#print axioms Records.Race.continuing
#print axioms Records.Race.history_eq
#print axioms Records.Race.complete
#print axioms Records.Race.single_side
#print axioms Records.Race.final_split
