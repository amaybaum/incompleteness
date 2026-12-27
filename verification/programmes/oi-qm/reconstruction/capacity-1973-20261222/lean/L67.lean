import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A baseline row lists correct-unflagged, correct-flagged,
   wrong-flagged and wrong-unflagged masses. The default decision is
   replaced by a guess of the extra label exactly when flagged. -/
namespace FlagTransfer

variable {I : Type} {R : Type} [Field R]

def row (u v w z : R) := ((u,v),(w,z))
def flag (P : (R × R) × (R × R)) := P.1.2 + P.2.1
def wrong (P : (R × R) × (R × R)) := P.2.1 + P.2.2
def loss (P : (R × R) × (R × R)) := flag P + wrong P - P.2.1
def normal (P : (R × R) × (R × R)) := P.1.1 + P.1.2 + P.2.1 + P.2.2 = 1

def sum (f : I → R) : List I → R
  | [] => 0
  | x::xs => f x + sum f xs

def points (js : List I) (P : I → (R × R) × (R × R)) (w : I → R) :=
  sum (fun j => w j * (P j).1.1) js
def missed (js : List I) (P : I → (R × R) × (R × R)) (w : I → R) :=
  sum (fun j => w j * loss (P j)) js

theorem splitMass (js : List I) (P : I → (R × R) × (R × R)) (w : I → R)
    (h : ∀ j ∈ js, normal (P j)) :
    points js P w + missed js P w = sum w js := by
  unfold points missed
  induction js with
  | nil => simp only [sum]; grind
  | cons j js ih =>
    have rem := ih (fun k hk => h k (by simp [hk]))
    have hj := h j (by simp)
    unfold normal at hj
    have unit : (P j).1.1 + loss (P j) = 1 := by
      unfold loss flag wrong
      grind
    have scaled : w j * ((P j).1.1 + loss (P j)) = w j := by rw [unit]; grind
    simp only [sum]
    grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
  {a b e f k p q r t u v w x y z : R}
  {P N X : (R × R) × (R × R)}

def law (P : (R × R) × (R × R)) :=
  normal P ∧ 0 ≤ P.1.1 ∧ 0 ≤ P.1.2 ∧ 0 ≤ P.2.1 ∧ 0 ≤ P.2.2

/-- Weighted ceiling U, extra-label prior p > 0, true flag frequency f.
    Each contribution of a wrong default under a flag is counted once. -/
theorem prior (js : List I) (Q : I → (R × R) × (R × R)) (weights : I → R)
    (h : ∀ j ∈ js, law (Q j)) (hw : sum weights js + p = 1) (hp : 0 < p) :
    points js Q weights + p*f ≤ u ↔ f ≤ (u-1+p+missed js Q weights)/p := by
  have j := splitMass js Q weights (fun i hi => (h i hi).1)
  rw [iff_comm, ← (Field.IsOrdered.mul_le_mul_iff_of_pos_left hp)]
  rw [show p*((u-1+p+missed js Q weights)/p) = u-1+p+missed js Q weights by grind]
  grind

/-- All d+1 success contributions have been multiplied by d+1.
    d is the sum of the baseline unit weights. -/
theorem uniform (js : List I) (Q : I → (R × R) × (R × R))
    (h : ∀ j ∈ js, law (Q j)) (d : R) (hd : sum (fun _ => (1:R)) js = d) :
    points js Q (fun _ => 1) + f ≤ d+(d+1)*e ↔
    f ≤ missed js Q (fun _ => 1) + (d+1)*e := by
  have j := splitMass js Q (fun _ => (1:R)) (fun i hi => (h i hi).1)
  grind

/- On the two poles store both sign rows in physical ++,+-,-+,-- order.
   For the negative pole the correct default is the negative sign. -/
def win (P N X : (R × R) × (R × R)) := (P.1.1 + N.2.2 + flag X)/3
def allowance (P N : (R × R) × (R × R)) (e : R) :=
  flag P + flag N + P.2.2 + N.1.1 + 3*e

theorem three (hp : law P) (hn : law N) :
    win P N X ≤ 2/3 + e ↔ flag X ≤ allowance P N e := by
  have h := hp.1
  have k := hn.1
  unfold normal at h k
  unfold win allowance flag
  grind

theorem withErrors (hp : law P) (hn : law N) (j : win P N X ≤ 2/3+e)
    (h : flag P ≤ a) (k : flag N ≤ b)
    (i : P.2.1+P.2.2 ≤ p) (l : N.1.1+N.1.2 ≤ q) :
    flag X ≤ a+b+p+q+3*e := by
  have t := (three hp hn).mp j
  have u := hp.2.2.2.1
  have v := hn.2.2.1
  unfold allowance at t
  grind

theorem exactRepeat (hp : law P) (hn : law N) (hx : law X)
    (sp : P.2.1+P.2.2 = 0) (sn : N.1.1+N.1.2 = 0)
    (fp : flag P = 0) (fn : flag N = 0)
    (cap : win P N X ≤ 2/3) :
    X.1.2=0 ∧ X.2.1=0 := by
  have k := withErrors hp hn (X:=X) (e:=0) (by grind)
    (le_of_eq fp) (le_of_eq fn) (le_of_eq sp) (le_of_eq sn)
  have u := hx.2.2.1
  have v := hx.2.2.2.1
  unfold flag at k
  grind

theorem occupied (hp : law P) (hn : law N) (hx : law X)
    (j : win P N X ≤ 2/3 + e)
    (s : (p=X.1.1+X.1.2 ∧ x=X.1.2) ∨ (p=X.2.1+X.2.2 ∧ x=X.2.1))
    (pos : 0 < p) :
    x/p ≤ 1 ∧ x/p ≤ allowance P N e / p := by
  have h := (three hp hn).mp j
  unfold flag at h
  obtain ⟨_,_,_,_,_⟩ := hx
  have m : p*(x/p) = x := by grind
  have n : p*(allowance P N e / p) = allowance P N e := by grind
  constructor
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
    rw [m]
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
    rw [m,n]
    grind

/-- Every allowed pair of target flag masses is realizable for this one
    decoder on distinct freely assignable rows. -/
theorem realize (hp : law P) (hn : law N) (h : 0 ≤ x) (k : x ≤ p)
    (i : 0 ≤ y) (l : y ≤ 1-p) (j : x+y ≤ allowance P N e) :
    law (row (p-x) x y (1-p-y)) ∧ win P N (row (p-x) x y (1-p-y)) ≤ 2/3 + e := by
  constructor
  · unfold law normal row
    simp only
    grind
  · exact (three hp hn).mpr j

def report (r t x : R) := r*x+t*(1-x)

theorem noisy (p : t < r) :
    (2-report r t a-report r t b+report r t x)/3 ≤ 2/3+e ↔
    x ≤ a+b+(t+3*e)/(r-t) := by
  have h : 0 < r-t := by grind
  have k : (r-t)*((t+3*e)/(r-t)) = t+3*e := by grind
  rw [iff_comm, ← (Field.IsOrdered.mul_le_mul_iff_of_pos_left h)]
  unfold report
  grind

/-- The pooled error can tend to zero while the only positive-sign result
    on the test input always disagrees. -/
theorem rare (h : 0 < p) (k : p ≤ 1) :
    law (row (0:R) p 0 (1-p)) ∧
    win (row 1 0 0 0) (row 0 0 0 1) (row 0 p 0 (1-p)) = 2/3+p/3 ∧
    p / (0+p) = 1 := by
  simp only [law, normal, win, flag, row]
  grind

#check row
#print axioms row
#check flag
#print axioms flag
#check wrong
#print axioms wrong
#check loss
#print axioms loss
#check normal
#print axioms normal
#check sum
#print axioms sum
#check points
#print axioms points
#check missed
#print axioms missed
#check splitMass
#print axioms splitMass
#check law
#print axioms law
#check prior
#print axioms prior
#check uniform
#print axioms uniform
#check win
#print axioms win
#check allowance
#print axioms allowance
#check three
#print axioms three
#check withErrors
#print axioms withErrors
#check exactRepeat
#print axioms exactRepeat
#check occupied
#print axioms occupied
#check realize
#print axioms realize
#check report
#print axioms report
#check noisy
#print axioms noisy
#check rare
#print axioms rare

end FlagTransfer
