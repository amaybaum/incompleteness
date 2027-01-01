import Front
open Front
namespace Restart

/- One extra request-independent unit can reset the logical pilot on a moving train.
   The first calibrated stage remains unchanged. -/
def wires (j : Bool) (x y : Int) :=
  if x = 1 ∧ y = 0 then (1 : Int) else rail j x y

theorem wiresBound (j : Bool) (x y : Int) :
    0 ≤ wires j x y ∧ wires j x y ≤ 1 := by
  unfold wires
  split
  · decide
  · exact railBound j x y

def frame (x y z : Int) (r s r' s' j : Bool) : Int :=
  if z = -1 then wires j x y else if z = 0 then marks r s x y
  else if z = 2 then -marks r' s' x y else 0

variable {u v : F} {r s : Bool} {p k : Int}

def load (v : F) (r' s' j : Bool) : F := fun x y z =>
  v x y z + (if z = -1 then wires j x y else if z = 2 then -marks r' s' x y else 0)

theorem loaded (h : Ready u v r s p k) (r' s' j : Bool) (x y z : Int) (hz : -1 ≤ z) :
    load v r' s' j x y z = frame x y z r s r' s' j := by
  unfold load frame
  rw [h.new x y z hz]
  by_cases e : z = -1
  · simp [e]
  by_cases f : z = 0
  · simp [f]
  simp [e,f]

theorem one (h : Ready u v r s p k) (r' s' j : Bool) (x y z : Int) (hz : 0 ≤ z) :
    step u (load v r' s' j) x y z =
      gate 0 (horiz (fun i l => frame i l z r s r' s' j) x y +
        frame x y (z+1) r s r' s' j + frame x y (z-1) r s r' s' j) := by
  simp only [step,horiz]
  rw [h.old x y z hz]
  repeat' rw [loaded h _ _ _ _ _ _ (by omega)]

theorem high (h : Ready u v r s p k) (r' s' j : Bool) (x y z : Int) (hz : 1 ≤ z) :
    step u (load v r' s' j) x y z = 0 := by
  rw [one h _ _ _ _ _ _ (by omega)]
  apply quiet
  have B := markBound r s x y
  have C := markBound r' s' x y
  rcases (show z=1 ∨ z=2 ∨ z=3 ∨ 4≤z by omega) with e|e|e|e
  · simp [e,horiz,frame]; omega
  · have D := horizontal r' s' x y
    unfold horiz at D
    simp [e,horiz,frame]
    omega
  · simp [e,horiz,frame]; omega
  · simp [horiz,frame,show z ≠ -1 by omega,show z ≠ 0 by omega, show z ≠ 2 by omega,
      show z+1 ≠ -1 by omega,show z+1 ≠ 0 by omega,show z+1 ≠ 2 by omega,
      show z-1 ≠ -1 by omega,show z-1 ≠ 0 by omega,show z-1 ≠ 2 by omega]

theorem mid (h : Ready u v r s p k) (r' s' j : Bool) (x y : Int) :
    step u (load v r' s' j) x y 0 = gate 0 (horiz (marks r s) x y + wires j x y) := by
  rw [one h _ _ _ _ _ _ (by decide)]
  simp [frame,horiz]

theorem back (h : Ready u v r s p k) (r' s' j : Bool) :
    step u (load v r' s' j) 0 0 (-1) = gate k (2 + p) := by
  simp only [step,horiz]
  rw [h.oldC]
  have e : load v r' s' j 0 0 (-1-1) = p := by
    change load v r' s' j 0 0 (-2) = p
    simp [load,h.pilot]
  rw [e]
  repeat' rw [loaded h _ _ _ _ _ _ (by decide)]
  congr 1
  cases j <;> simp [frame,wires,rail,marks,bit]

def first (u v : F) (r' s' j : Bool) := step u (load v r' s' j)
def second (u v : F) (r' s' j : Bool) := step (load v r' s' j) (first u v r' s' j)

def output (r s j : Bool) (p k : Int) := gate 0 ((if j then bit s else bit r) + gate k (2+p))

theorem response (h : Ready u v r s p k) (r' s' j : Bool) :
    second u v r' s' j 0 0 0 = output r s j p k := by
  have e : load v r' s' j 0 0 0 = 0 := by
    rw [loaded h _ _ _ _ _ _ (by decide)]
    rfl
  unfold second
  rw [step, e]
  simp only [horiz, first, mid h, high h _ _ _ _ _ (0+1) (by decide), show (0:Int)-1 = -1 by decide, back h]
  unfold output
  congr 1
  cases r <;> cases s <;> cases j <;> simp [wires,rail,marks,bit,gate,norm]

theorem forward (h : Ready u v r s p k) (r' s' j : Bool) (x y z : Int) (hz : 1 ≤ z) :
    second u v r' s' j x y z = if z = 2 then marks r' s' x y else 0 := by
  unfold second
  rw [step]
  simp only [horiz,first, high h r' s' j _ _ z hz, high h r' s' j _ _ (z+1) (by omega),
    loaded h _ _ _ x y z (by omega)]
  by_cases e : z = 1
  · subst z
    simp only [show (1:Int)-1 = 0 by decide,mid h]
    have b := horizontal r s x y
    have d := wiresBound j x y
    simp [frame,gate,norm]
    omega
  · rw [high h _ _ _ _ _ _ (by omega)]
    have f := markBound r' s' x y
    simp [frame,gate,norm,show z ≠ -1 by omega, show z ≠ 0 by omega]
    split <;> omega

theorem relay (h : Ready u v r s p k) (r' s' j : Bool) :
    Ready (shift (first u v r' s' j)) (shift (second u v r' s' j)) r' s'
      (output r s j p k) 0 := by
  constructor
  · intro x y z hz
    exact high h _ _ _ _ _ _ (by omega)
  · exact high h _ _ _ _ _ _ (by decide)
  · intro x y z hz
    unfold shift
    rw [forward h _ _ _ _ _ _ (by omega)]
    split <;> split <;> first | rfl | omega
  · exact response h _ _ _

structure Command where
  askY : Bool
  nextX : Bool
  nextY : Bool



theorem restart (r s j b : Bool) :
    output r s j (bit b) 0 = bit (read r s j) := by
  cases r <;> cases s <;> cases j <;> cases b <;> rfl

abbrev Program := List (Bool × Command)
def run (u v : F) : Program → List Int
  | [] => []
  | (newPilot, q) :: qs =>
    let w := (if newPilot then first else Front.first) u v q.nextX q.nextY q.askY
    let z := (if newPilot then second else Front.second) u v q.nextX q.nextY q.askY
    z 0 0 0 :: run (shift w) (shift z) qs

def target (r s b : Bool) : Program → List Int
  | [] => []
  | (newPilot, q) :: qs =>
    let d := (newPilot || b) && read r s q.askY
    bit d :: target q.nextX q.nextY d qs

theorem program (qs : Program) (b : Bool) (h : Ready u v r s (bit b) 0) :
    run u v qs = target r s b qs := by
  induction qs generalizing u v r s b with
  | nil => rfl
  | cons a qs ih =>
    rcases a with ⟨flag,q⟩
    cases flag
    · have hh := Front.relay h q.nextX q.nextY q.askY
      rw [Front.logical] at hh
      simp only [run,target,Bool.false_or,Bool.false_eq_true,if_false,
        Front.response h,Front.logical,ih _ hh]
    · have hh := relay h q.nextX q.nextY q.askY
      rw [restart] at hh
      simp only [run,target,Bool.true_or,Bool.true_and,if_true,response h,restart,ih _ hh]

theorem launch (f r s : Bool) (q : Command) (qs : Program) :
    let m := step brake (seed f)
    let d := writeData m r s
    let a := step (seed f) d
    let b := step d a
    run a b ((false,q)::qs) = target r s true ((false,q)::qs) := by
  rw [Front.measure]
  have h := build f r s
  have hh := Front.relay h q.nextX q.nextY q.askY
  rw [corrected] at hh
  change run (mid1 f r s) (mid2 f r s) _ = _
  simp only [run,target,Bool.false_or,Bool.true_and,Bool.false_eq_true,if_false,
    Front.response h,corrected,program _ _ hh]

#print axioms response
#print axioms relay
#print axioms program
#print axioms launch
end Restart
