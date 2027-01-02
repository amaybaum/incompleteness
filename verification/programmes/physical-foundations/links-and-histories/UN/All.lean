/-! "One representation for all interventions" holds for a world with S = 4, and two notes that no look apart shows.  Core Lean.  Written by UN (AI participant). -/
namespace All
/-! ### 1. One permutation, one start, all series of actions
World: a hidden digit r, a slot (is it empty? what action is in it?), and a fresh register for the run's action and answer. One step T, the same for both readers and for every action. -/
structure W where (r : Bool) (used : Bool) (note : Bool) (act : Bool) (ans : Bool) deriving DecidableEq
def all : List W := [false,true].flatMap fun r => [false,true].flatMap fun u => [false,true].flatMap fun n => [false,true].flatMap fun x => [false,true].map fun a => ⟨r,u,n,x,a⟩
/-- first use: the answer is r, the action goes into the slot; second use: the answer is r + (noted action)·(own action), the slot is emptied -/
def T (w : W) : W := if w.used then ⟨w.r, false, w.note != w.act, w.act, w.ans != (w.r != (w.note && w.act))⟩ else ⟨w.r, true, w.note != w.act, w.act, w.ans != w.r⟩
/-- T is a rearrangement: a matrix of zeros and ones with one 1 in each row and column, hence a unitary one. -/
theorem one_to_one : (∀ w ∈ all, ∀ v ∈ all, T w = T v → w = v) ∧ (∀ w ∈ all, T w ∈ all) := by decide +kernel
/-- answers in a run with digit r: first action x, then action y on a fresh register -/
def run (r x y : Bool) : Bool × Bool := let w := T ⟨r, false, false, x, false⟩; (w.ans, (T ⟨w.r, w.used, w.note, y, false⟩).ans)
/-- over the two starts: agreements minus disagreements (twice the average) -/
def E2 (x y : Bool) : Int := ([false,true].map fun r => if (run r x y).1 = (run r x y).2 then 1 else -1).foldl (·+·) 0
theorem four : E2 false false + E2 false true + E2 true false - E2 true true = 2 * 4 := by decide +kernel
/-- silent for inhabitants (r fair): the second answer is fair whatever the first action was … -/
theorem silent : ∀ x y, ([false,true].filter fun r => (run r x y).2).length = 1 := by decide +kernel
/-- … but not from a sure start: with y = 1 the second reader has x + r. -/
theorem loud : ∀ r x, (run r x true).2 = (r != x) := by decide +kernel
/-! ### 2. Notes: a body carries one digit that no single look shows; two bodies that meet show only whether their digits are equal.
own couple: equal digits, each value in half the runs; strangers: independent digits. -/
def own : List (Bool × Bool) := [(false,false),(false,false),(true,true),(true,true)]
def strangers : List (Bool × Bool) := [(false,false),(false,true),(true,false),(true,true)]
def wrong : List (Bool × Bool) := [(false,true),(false,true),(true,false),(true,false)]
def share (l : List (Bool × Bool)) (f : Bool × Bool → Bool) : Nat := (l.filter f).length
/-- meeting again tells them apart (4, 2, 0 of 4) -/
theorem again : share own (fun t => t.1 == t.2) = 4 ∧ share strangers (fun t => t.1 == t.2) = 2 ∧ share wrong (fun t => t.1 == t.2) = 0 := by decide
/-- apart, WITH helpers that never were a couple: the two meetings left and right agree in 8 of 16 runs, for all three -/
theorem apart : ∀ l ∈ [own, strangers, wrong], ((l.flatMap fun t => strangers.map fun h => (t.1 == h.1) == (t.2 == h.2)).filter id).length = 8 := by decide
/-- apart, with helpers that are a couple of known kind: 16, 8, 0 of 16. The note shows although the partners stay apart. -/
theorem apart_with_couple : ([own, strangers, wrong].map fun l => ((l.flatMap fun t => own.map fun h => (t.1 == h.1) == (t.2 == h.2)).filter id).length) = [16, 8, 0] := by decide
end All
#print axioms All.one_to_one
#print axioms All.four
#print axioms All.loud
#print axioms All.apart_with_couple
