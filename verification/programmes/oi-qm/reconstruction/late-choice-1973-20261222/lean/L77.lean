import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace AccessExamples

variable {I T R : Type} [Field R]

def binary (p : I → R) (i : I) (s : Bool) := if s then p i else 1-p i
def evenRate (x : R) := x*x
def oddRate (half x : R) := half*(1+x*x*x)

theorem balance {h : R} (hh : 2*h = 1) (x : R) :
    oddRate h x + oddRate h (-x) = 1 := by
  unfold oddRate
  grind

def mask (i k : (Bool × Bool)) : (Bool × Bool) := (Bool.xor i.1 k.1,Bool.xor i.2 k.2)

theorem recover (i k : (Bool × Bool)) : mask (mask i k) k = i ∧ mask k (mask i k) = i := by
  obtain ⟨u,v⟩ := i
  obtain ⟨a,b⟩ := k
  cases u <;> cases v <;> cases a <;> cases b <;> decide

def sum4 (f : (Bool × Bool) → R) := f (true,true) + f (true,false) + f (false,true) + f (false,false)
def pad (w : R) (i k z : (Bool × Bool)) := if mask i k = z then w else 0

theorem marginals (w : R) (i z : (Bool × Bool)) :
    sum4 (fun k => pad w i k z) = w ∧ sum4 (fun k => pad w i z k) = w := by
  obtain ⟨u,v⟩ := i
  obtain ⟨a,b⟩ := z
  cases u <;> cases v <;> cases a <;> cases b <;> simp [sum4,pad,mask] <;> grind

theorem oneWire {w : R} (p : 4*w = 1) (d : (Bool × Bool) → (Bool × Bool)) :
    sum4 (fun z => sum4 (fun k => pad w (d z) k z)) = 1 ∧
    sum4 (fun z => sum4 (fun k => pad w (d z) z k)) = 1 := by
  have h : (fun z => sum4 (fun k => pad w (d z) k z)) = fun _ => w :=
    funext (fun z => (marginals w (d z) z).1)
  have k : (fun z => sum4 (fun k => pad w (d z) z k)) = fun _ => w :=
    funext (fun z => (marginals w (d z) z).2)
  rw [h,k]
  unfold sum4
  grind

theorem bothWires {w : R} (p : 4*w = 1) :
    (∀ i, sum4 (fun k => sum4 (fun z => pad w i k z)) = 1) ∧
    sum4 (fun k => sum4 (fun z => pad w (mask z k) k z)) = 4 := by
  constructor
  · intro i
    have h : (fun k => sum4 (fun z => pad w i k z)) = fun _ => w :=
      funext (fun k => (marginals w i k).2)
    rw [h]
    unfold sum4
    grind
  · have h (z k : (Bool × Bool)) : pad w (mask z k) k z = w := by
      unfold pad
      rw [(recover z k).1]
      simp
    simp only [sum4,h]
    grind

/-- A query-dependent binary response for a two-bit label. -/
def reply (i : (Bool × Bool)) (q : Bool) := if q then i.1 else i.2

theorem commonRead {J : Type} (r : (Bool × Bool) → J → T) (d : T → Bool → Bool)
    (h : ∀ i j q, d (r i j) q = reply i q) :
    ∃ g : T → (Bool × Bool), ∀ i j, g (r i j) = i := by
  refine ⟨fun t => (d t true, d t false),?_⟩
  intro i j
  exact Prod.ext (h i j true) (h i j false)

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem midpoint {h : R} (hh : 2*h = 1) :
    h*1+h*0=h ∧ 4*(h*oddRate h 1+h*oddRate h 0)=3 ∧ 16*oddRate h h=9 ∧
    h*oddRate h 1+h*oddRate h 0 ≠ oddRate h h := by
  have sq : 4*h*h=1 := by rw [show 4*h*h = (2*h)*(2*h) by grind, hh]; grind
  have quad : 16*h*h*h*h=1 := by rw [show 16*h*h*h*h = (4*h*h)*(4*h*h) by grind, sq]; grind
  unfold oddRate
  grind

def prob (p : R) := 0 ≤ p ∧ p ≤ 1
def coordinate (x : R) := -1 ≤ x ∧ x ≤ 1

theorem binaryBound {p : I → R} (h : ∀ i, prob (p i)) (d : Bool → I) :
    binary p (d true) true + binary p (d false) false ≤ 2 := by
  have u := (h (d true)).2
  have v := (h (d false)).1
  simp only [binary,if_true,Bool.false_eq_true,if_false]
  grind

theorem evenCounter {x : R} (h : coordinate x) :
    prob (evenRate x) ∧
    evenRate (1 : R)+evenRate (-1) ≠ evenRate 0+evenRate (-0) := by
  unfold coordinate at h
  have u := mul_nonneg (show 0 ≤ 1+x by grind) (show 0 ≤ 1-x by grind)
  have v : 0 ≤ x*x := by
    rcases (le_total : 0 ≤ x ∨ x ≤ 0) with k|k
    · exact mul_nonneg k k
    · have n : 0 ≤ -x := by grind
      have := mul_nonneg n n
      grind
  unfold prob evenRate
  grind

theorem oddValid {x h : R} (w : 2*h = 1) (z : coordinate x) : prob (oddRate h x) := by
  have p := (evenCounter z).1
  unfold prob evenRate at p
  have l := mul_le_mul_of_nonneg_left z.1 p.1
  have u := mul_le_mul_of_nonneg_left z.2 p.1
  have b := mul_nonneg (show 0 ≤ h by grind) (show 0 ≤ 1+x*x*x by grind)
  have a := mul_nonneg (show 0 ≤ h by grind) (show 0 ≤ 1-x*x*x by grind)
  unfold prob oddRate
  grind

/-- One actual binary contact after a label-independent question.
    The record includes the question. p need not factor through a
    common pre-question statistic. -/
def trials (t : R) (p : Bool → I → R) (d : Bool → Bool → I) :=
  t*(binary (p true) (d true true) true+binary (p true) (d true false) false)+
  (1-t)*(binary (p false) (d false true) true+binary (p false) (d false false) false)

theorem solo {t : R} {p : Bool → I → R} (prior : prob t) (h : ∀ q i, prob (p q i))
    (d : Bool → Bool → I) : trials t p d ≤ 2 := by
  have a := mul_le_mul_of_nonneg_left (binaryBound (h true) (d true)) prior.1
  have b := mul_le_mul_of_nonneg_left (binaryBound (h false) (d false))
    (show 0 ≤ 1-t by have := prior.2; grind)
  unfold trials
  grind

def selector (q : Bool) (i : (Bool × Bool)) : R := if reply i q then 1 else 0

theorem independentChoice {t : R} (h : prob t) :
    (∀ d, trials t selector d ≤ 2) ∧
    trials t selector (fun _ s => (s,s)) = 2 ∧
    (∀ i q, binary (selector q) i (reply i q) = (1 : R)) := by
  refine ⟨solo h ?_,?_,?_⟩
  · intro q i
    unfold selector prob
    split <;> grind
  · simp [trials,binary,selector,reply]
    grind
  · intro i q
    unfold selector binary
    split <;> grind

/-- Adverse three-output affine table along a triangle vertex.
    The center probabilities are equal and the longitudinal projections
    are (1,-1/2,-1/2). After multiplying probabilities by six,
    positive-pole weights are (4,1,1), negative-pole weights (0,3,3).
    a,b,c are arbitrary positive-answer probabilities. -/
theorem triangle {a b c e : R} (ok : prob a)
    (positive : 6*(1-e) ≤ 4*a+b+c) (negative : 3*b+3*c ≤ 6*e) :
    1 ≤ 4*e := by
  have cap := ok.2
  grind

theorem triangleEquality {x : R} (h : 4*x = 1) :
    prob (1:R) ∧ prob x ∧ 6*(1-x) = 4*1+x+x ∧ 3*x+3*x = 6*x := by
  unfold prob
  grind

#check binary
#print axioms binary
#check evenRate
#print axioms evenRate
#check oddRate
#print axioms oddRate
#check balance
#print axioms balance
#check mask
#print axioms mask
#check recover
#print axioms recover
#check sum4
#print axioms sum4
#check pad
#print axioms pad
#check marginals
#print axioms marginals
#check oneWire
#print axioms oneWire
#check bothWires
#print axioms bothWires
#check reply
#print axioms reply
#check commonRead
#print axioms commonRead
#check midpoint
#print axioms midpoint
#check prob
#print axioms prob
#check coordinate
#print axioms coordinate
#check binaryBound
#print axioms binaryBound
#check evenCounter
#print axioms evenCounter
#check oddValid
#print axioms oddValid
#check trials
#print axioms trials
#check solo
#print axioms solo
#check selector
#print axioms selector
#check independentChoice
#print axioms independentChoice
#check triangle
#print axioms triangle
#check triangleEquality
#print axioms triangleEquality

end AccessExamples
