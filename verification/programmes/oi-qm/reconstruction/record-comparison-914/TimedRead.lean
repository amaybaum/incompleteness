import ReadTimes

/-!
# The joint direct tables with an accessible timestamp

The same six labels index every preparation. Their weights come from
the actual stopping recursion. No balanced or calibration row is dropped.
-/
namespace Records.Race
open Std Lean.Grind Classical
noncomputable section

inductive Stamp where
  | plus1 | minus1 | plus2 | minus2 | plus3 | minus3
deriving DecidableEq
open Stamp

def stamps : Alphabet Stamp where
  labels := [plus1,minus1,plus2,minus2,plus3,minus3]
  unique := by simp
  exhaustive := by intro r; cases r <;> simp

def signRead : Stamp → Bool
  | plus1 | plus2 | plus3 => true
  | minus1 | minus2 | minus3 => false

def timeIndex : Stamp → Nat
  | plus1 | minus1 => 0
  | plus2 | minus2 => 1
  | plus3 | minus3 => 2

variable {K : Type}

def six (a b c d e f : K) : Stamp → K
  | plus1 => a
  | minus1 => b
  | plus2 => c
  | minus2 => d
  | plus3 => e
  | minus3 => f

variable [Field K]

def delivered (xs : List (Tick K)) (r : Stamp) :=
  let t := column xs (timeIndex r)
  if signRead r then t.pos else t.neg

variable [LT K]

def timed (p : K) :=
  readout p (1/4) signRead (delivered (timeline 3 (share p (1/4))))

variable [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem stamped_laws :
    timed (1:K) = ⟨six (1/2) 0 0 (1/4) (1/8) (1/8), six 0 0 0 0 0 0⟩ ∧
    timed (0:K) = ⟨six 0 0 0 0 0 0, six 0 (1/2) (1/4) 0 (1/8) (1/8)⟩ ∧
    timed (1/2:K) = ⟨six (5/16) (3/16) 0 0 0 0, six (3/16) (5/16) 0 0 0 0⟩ := by
  obtain ⟨a,b,c⟩ := launch (1/4:K)
  unfold timed
  rw [a,b,c,quarter_table,quarter_table,midpoint]
  refine ⟨?_,?_,?_⟩ <;> unfold readout <;> congr 1 <;> funext r <;> cases r <;>
    simp only [delivered,timeIndex,signRead,column,tableTwo,only,orient,six,fraction,share,arm,
      Bool.not_false,Bool.not_true,Bool.false_eq_true,↓reduceIte] <;> grind

theorem stamped_normal :
    (timed (1:K)).Normal stamps ∧ (timed (0:K)).Normal stamps ∧
      (timed (1/2:K)).Normal stamps := by
  obtain ⟨a,b,c⟩ := stamped_laws (K := K)
  rw [a,b,c]
  refine ⟨⟨?_,?_,?_⟩,⟨?_,?_,?_⟩,⟨?_,?_,?_⟩⟩ <;>
    first
    | intro r; cases r <;> simp only [six] <;> grind
    | simp only [stamps,tally,Direct.mass,six]; grind

theorem calibrated_pair :
    separation stamps (timed (1:K)) (timed 0) = 3/4 ∧
    error stamps (timed (1:K)) (timed 0) = 0 ∧
    (timed (1/2:K)).advantage stamps = 1/4 := by
  obtain ⟨a,b,c⟩ := stamped_laws (K := K)
  rw [a,b,c]
  simp only [separation,variation,stamps,tally,Direct.mass,error,Direct.advantage,six]
  refine ⟨?_,?_,?_⟩ <;> grind [magnitude]

theorem distance_pair :
    jointTV stamps (timed (1/2:K)) (pooled (timed 1) (timed 0)) = 1/2 := by
  obtain ⟨a,b,c⟩ := stamped_laws (K := K)
  rw [a,b,c]
  simp only [jointTV,stamps,tally,six,pooled]
  grind [magnitude]

theorem timed_visibility {x y : K} (h : Held (1/4) x y) :
    let ok := (stamped_normal (K := K)).2.2
    Direct.visSq ok (fun _ => x) (fun _ => y) = 15/16 ∧
    separation stamps (timed 1) (timed 0) * separation stamps (timed 1) (timed 0) +
      Direct.visSq ok (fun _ => x) (fun _ => y) = 3/2 ∧
    (timed (1/2)).advantage stamps * (timed (1/2)).advantage stamps +
      Direct.visSq ok (fun _ => x) (fun _ => y) = 1 := by
  let ok := (stamped_normal (K := K)).2.2
  have v : Direct.visSq ok (fun _ => x) (fun _ => y) = 15/16 := by
    exact (h.visibility (winner := signRead)
      (w := delivered (timeline 3 (share (1/2) (1/4)))) ok).trans (by grind)
  obtain ⟨d,_,k⟩ := calibrated_pair (K := K)
  exact ⟨v,by rw [d,v]; grind,by rw [k,v]; grind⟩

end
end Records.Race

#print axioms Records.Race.stamped_laws
#print axioms Records.Race.stamped_normal
#print axioms Records.Race.calibrated_pair
#print axioms Records.Race.distance_pair
#print axioms Records.Race.timed_visibility
