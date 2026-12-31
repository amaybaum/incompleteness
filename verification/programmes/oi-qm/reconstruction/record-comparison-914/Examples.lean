import FirstHits

/-! # Two- and three-tick controls derived directly from the clock -/
namespace Records.Race
open Std Lean.Grind Classical
noncomputable section
variable {K : Type} [Field K]

def start (d : K) (side : Bool) := arm (orient d side)

def tableOne (side : Bool) : List (Tick K) :=
  [only side (1/2),⟨1/4,1/4⟩]

def tableTwo (side : Bool) : List (Tick K) :=
  [only side (1/2),only (!side) (1/4),⟨1/8,1/8⟩]

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem launch (d : K) :
    share 1 d = start d true ∧ share 0 d = start d false ∧ share (1/2) d = 1/2 := by
  simp only [share,start,orient,arm,Bool.false_eq_true,↓reduceIte]
  grind

theorem endpoint_table (side : Bool) :
    timeline 2 (start (1/2:K) side) = tableOne side := by
  cases side
  · have e : start (1/2:K) false = 1/4 := by simp only [start,arm,orient]; grind
    rw [e,lower_half 1 (by grind) (by grind), show 2*(1/4:K) = 1/2 by grind,midpoint]
    simp only [List.map_cons,List.map_nil,Tick.scale,tableOne]
    congr 3 <;> grind
  · have e : start (1/2:K) true = 3/4 := by simp only [start,arm,orient]; grind
    rw [e,upper_half 1 (by grind) (by grind), show 2*(3/4:K)-1 = 1/2 by grind,midpoint]
    simp only [List.map_cons,List.map_nil,Tick.scale,tableOne]
    congr 3 <;> grind

theorem quarter_table (side : Bool) :
    timeline 3 (start (1/4:K) side) = tableTwo side := by
  cases side
  · have e : start (1/4:K) false = 3/8 := by simp only [start,arm,orient]; grind
    have c : 2*(3/8:K) = start (1/2) true := by simp only [start,arm,orient]; grind
    rw [e,lower_half 2 (by grind) (by grind), c, endpoint_table]
    simp only [tableOne,tableTwo,List.map_cons,List.map_nil,Tick.scale,only,
      Bool.not_false,Bool.false_eq_true,↓reduceIte]
    simp only [show (1/2:K)/2=1/4 by grind, show (1/4:K)/2=1/8 by grind,
      show (0:K)/2=0 by grind]
  · have e : start (1/4:K) true = 5/8 := by simp only [start,arm,orient]; grind
    have c : 2*(5/8:K)-1 = start (1/2) false := by simp only [start,arm,orient]; grind
    rw [e,upper_half 2 (by grind) (by grind), c, endpoint_table]
    simp only [tableOne,tableTwo,List.map_cons,List.map_nil,Tick.scale,only,
      Bool.not_true,Bool.false_eq_true,↓reduceIte]
    simp only [show (1/2:K)/2=1/4 by grind, show (1/4:K)/2=1/8 by grind,
      show (0:K)/2=0 by grind]

theorem controls_stop (side : Bool) :
    stopped active 2 (start (1/2:K) side) = 0 ∧
    stopped active 3 (start (1/4:K) side) = 0 := by
  have h := coverage 2 (start (1/2:K) side) (by grind [start,arm,orient,done])
  have q := coverage 3 (start (1/4:K) side) (by grind [start,arm,orient,done])
  rw [endpoint_table] at h
  rw [quarter_table] at q
  cases side <;> simp only [tableOne,tableTwo,tally,Tick.mass,only,Bool.not_false,Bool.not_true,
    Bool.false_eq_true,↓reduceIte] at h q <;> grind

end
end Records.Race

#print axioms Records.Race.launch
#print axioms Records.Race.endpoint_table
#print axioms Records.Race.quarter_table
#print axioms Records.Race.controls_stop
