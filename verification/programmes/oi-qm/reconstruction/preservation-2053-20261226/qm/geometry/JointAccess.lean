import Coaction

/- Rows contain a common input and the scores of the two benchmark
   alternatives. Only the returned record feeds the current operation
   and its named later response. No existence of such a run is inferred. -/
namespace JointAccess
open Coaction

structure Entry (Z : Type) where
  s : Bool
  t : Bool
  benchmarkA : Option Bool
  benchmarkB : Option Bool
  record : Z

structure Readout (Z : Type) where
  reportA : Z → Option Bool
  reportB : Z → Option Bool
  later : Z → Bool
  fallbackA : Bool
  fallbackB : Bool

variable {Z : Type}

def Readout.joint (d : Readout Z) (r : Entry Z) : Trial :=
  ⟨r.s, r.t, (d.reportA r.record).getD d.fallbackA, (d.reportB r.record).getD d.fallbackB⟩

def Readout.alts (d : Readout Z) (r : Entry Z) : Trial :=
  ⟨r.s, r.t, r.benchmarkA.getD d.fallbackA, r.benchmarkB.getD d.fallbackB⟩

def observed (d : Readout Z) (rs : List (Entry Z)) : Int :=
  (rs.map fun r => if d.later r.record then w (d.joint r) else 0).sum

def Agrees (d : Readout Z) (rs : List (Entry Z)) : Prop :=
  ∀ r ∈ rs, d.later r.record = ((d.joint r).x && (d.joint r).y)

def number (rs : List (Entry Z)) (s t : Bool) : Int :=
  (rs.map fun r => if r.s == s && r.t == t then (1 : Int) else 0).sum

def Uniform (rs : List (Entry Z)) : Prop :=
  number rs true true = number rs true false ∧
  number rs true false = number rs false true ∧
  number rs false true = number rs false false

structure Common (d : Readout Z) (rs : List (Entry Z)) : Prop where
  nonempty : rs ≠ []
  uniform : Uniform rs
  first : total (rs.map d.joint) left = 0
  second : total (rs.map d.joint) right = 0
  coincidence : Agrees d rs
  hidden : observed d rs = 0

theorem parity_count (d : Readout Z) (rs : List (Entry Z)) :
    total (rs.map d.joint) w = number rs true true + number rs false false -
      number rs true false - number rs false true := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    rcases r with ⟨s,t,x,y,z⟩
    cases s <;> cases t <;>
      simp [number,total,w,Coaction.s,Readout.joint] at ih ⊢ <;> omega

theorem recorded {d : Readout Z} {rs : List (Entry Z)} (h : Agrees d rs) :
    observed d rs = total (rs.map d.joint) both := by
  unfold observed total
  rw [List.map_map]
  exact congrArg List.sum (List.map_congr_left (fun r hr => by
    simp only [Function.comp_apply,both,h r hr]))

theorem errors_nonnegative (xs : List Trial) : 0 ≤ total xs miss := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [total,List.map_cons,List.sum_cons] at *
    have g : 0 ≤ miss x := by unfold miss; split <;> omega
    omega

theorem actual {d : Readout Z} {rs : List (Entry Z)} (h : Common d rs) :
    0 < rs.length ∧
    total (rs.map d.joint) a + total (rs.map d.joint) b +
      4 * total (rs.map d.joint) miss = (rs.length : Int) := by
  have p := parity_count d rs
  have q := h.uniform
  unfold Uniform at q
  have m := recorded h.coincidence
  have n := h.hidden
  have r := exact_cost (rs.map d.joint) (by omega) h.first h.second
  rw [List.length_map] at r
  exact ⟨(by have u := h.nonempty; cases rs <;> simp_all), by omega⟩

theorem ordinary {d : Readout Z} {rs : List (Entry Z)} (h : Common d rs)
    (ha : total (rs.map d.alts) a = total (rs.map d.joint) a)
    (hb : total (rs.map d.alts) b = total (rs.map d.joint) b) :
    total (rs.map d.alts) a + total (rs.map d.alts) b ≤ (rs.length : Int) := by
  have e := actual h
  have m := errors_nonnegative (rs.map d.joint)
  omega

theorem loss {d : Readout Z} {rs : List (Entry Z)} (h : Common d rs)
    {da db : Int}
    (ha : total (rs.map d.alts) a ≤ total (rs.map d.joint) a + da)
    (hb : total (rs.map d.alts) b ≤ total (rs.map d.joint) b + db) :
    total (rs.map d.alts) a + total (rs.map d.alts) b +
      4 * total (rs.map d.joint) miss ≤ (rs.length : Int) + da + db := by
  have e := actual h
  omega

theorem perfect_excluded {d : Readout Z} {rs : List (Entry Z)} (h : Common d rs)
    (ha : total (rs.map d.alts) a = (rs.length : Int))
    (hb : total (rs.map d.alts) b = (rs.length : Int)) :
    ¬ (total (rs.map d.alts) a = total (rs.map d.joint) a ∧
       total (rs.map d.alts) b = total (rs.map d.joint) b) := by
  rintro ⟨x,y⟩
  have e := ordinary h x y
  have z := (actual h).1
  omega

end JointAccess
