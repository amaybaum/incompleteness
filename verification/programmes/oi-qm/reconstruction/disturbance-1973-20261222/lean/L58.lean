import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Earlier and later options can be infinite. Refinements below have
   arbitrary finite baseline and conditional alphabets on the same run. -/
namespace CompatibleRecord

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {X Y : Type} {x y u v e p q d : R}

def ceiling (f : X → R) (d : R) := ∀ a, f a ≤ d
def optimum (f : X → R) (d : R) := ceiling f d ∧ ∀ t, ceiling f t → d ≤ t

def includes (f : X → R) (g : Y → R) := ∀ b, ∃ a, g b=f a
def approximates (f : X → R) (g : Y → R) (e : R) := ∀ b, ∃ a, g b ≤ f a+e

omit [Field R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem inclusion {f : X → R} {g : Y → R}
    (i : includes f g) (j : ceiling f x) (k : optimum g y) : y ≤ x := by
  apply k.2
  intro b
  obtain ⟨a,h⟩ := i b
  rw [h]
  exact j a

theorem approximate {f : X → R} {g : Y → R}
    (i : approximates f g e) (j : ceiling f x) (k : optimum g y) : y ≤ x+e := by
  apply k.2
  intro b
  obtain ⟨a,h⟩ := i b
  have n := j a
  grind

theorem uncovered {f : X → R} {g : Y → R}
    (j : ceiling f x) (k : optimum g y) (n : x+e < y) :
    ∃ b, ∀ a, f a+e < g b := by
  apply Classical.byContradiction
  intro c
  have i : approximates f g e := by
    intro b
    apply Classical.byContradiction
    intro r
    apply c
    exact ⟨b,by intro a; grind⟩
  have m := approximate i j k
  grind

def total (g : X → R) : List X → R
  | [] => 0
  | a::l => g a+total g l

def valid (k : List (R × R)) :=
  (∀ a ∈ k, 0 ≤ a.1 ∧ 0 ≤ a.2) ∧ total Prod.fst k=1 ∧ total Prod.snd k=1

def allowed (a : R × R × List (R × R)) :=
  0 ≤ a.1 ∧ 0 ≤ a.2.1 ∧ valid a.2.2

def compatible (L : List (R × R × List (R × R))) :=
  (∀ a ∈ L, allowed a) ∧ total (fun a => a.1) L=1 ∧ total (fun a => a.2.1) L=1

variable [DecidableLE R] {K : List (R × R)}
  {L : List (R × R × List (R × R))}

def meet (x y : R) := if x ≤ y then x else y
def base (a : R × R × List (R × R)) := meet a.1 a.2.1
def shared (K : List (R × R)) := total (fun a => meet a.1 a.2) K
def jointMass (p q : R) (K : List (R × R)) :=
  total (fun a => meet (p*a.1) (q*a.2)) K
def refined (a : R × R × List (R × R)) := jointMass a.1 a.2.1 a.2.2
def allowance (a : R × R × List (R × R)) := base a*(1-shared a.2.2)
def initialTV (L : List (R × R × List (R × R))) := 1-total base L
def jointTV (L : List (R × R × List (R × R))) := 1-total refined L
def budget (L : List (R × R × List (R × R))) := total allowance L

theorem meetL (p q : R) : meet p q ≤ p := by unfold meet; split <;> grind
theorem meetR (p q : R) : meet p q ≤ q := by unfold meet; split <;> grind

omit [Field R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem lower (i : x ≤ p) (j : x ≤ q) : x ≤ meet p q := by
  unfold meet
  split <;> grind

theorem product (i : 0 ≤ p) (j : 0 ≤ q) (m : 0 ≤ u) (n : 0 ≤ v) :
    meet p q*meet u v ≤ meet (p*u) (q*v) := by
  have a := lower i j
  apply lower
  · exact le_trans (mul_le_mul_of_nonneg_left (meetL u v) a)
      (mul_le_mul_of_nonneg_right (meetL p q) m)
  · exact le_trans (mul_le_mul_of_nonneg_left (meetR u v) a)
      (mul_le_mul_of_nonneg_right (meetR p q) n)

theorem sumUpper (K : List (R × R)) (p q : R) :
    jointMass p q K ≤ p*total Prod.fst K ∧ jointMass p q K ≤ q*total Prod.snd K := by
  unfold jointMass
  induction K with
  | nil => simp only [total]; grind
  | cons a tail ih =>
    have h := meetL (p*a.1) (q*a.2)
    have k := meetR (p*a.1) (q*a.2)
    simp only [total]
    grind

theorem sumLower (i : 0 ≤ p) (j : 0 ≤ q) (n : ∀ a ∈ K, 0 ≤ a.1 ∧ 0 ≤ a.2) :
    meet p q*shared K ≤ jointMass p q K := by
  unfold shared jointMass
  induction K with
  | nil => simp only [total]; grind
  | cons a tail ih =>
    have m := n a (by simp)
    have s := product i j m.1 m.2
    have t := ih (by intro b h; exact n b (by simp [h]))
    simp only [total]
    grind

theorem row {a : R × R × List (R × R)} (n : allowed a) :
    refined a ≤ base a ∧ base a-refined a ≤ allowance a := by
  have h := sumUpper a.2.2 a.1 a.2.1
  rw [n.2.2.2.1,n.2.2.2.2] at h
  have k := sumLower n.1 n.2.1 n.2.2.1
  unfold allowance refined base
  exact ⟨lower (by grind) (by grind),by grind⟩

theorem splitMass (n : ∀ a ∈ L, allowed a) :
    total refined L ≤ total base L ∧ total base L-total refined L ≤ total allowance L := by
  induction L with
  | nil => simp only [total]; grind
  | cons a tail ih =>
    have m := row (n a (by simp))
    have t := ih (by intro b h; exact n b (by simp [h]))
    simp only [total]
    grind

theorem gain (n : compatible L) :
    0 ≤ jointTV L-initialTV L ∧ jointTV L-initialTV L ≤ budget L := by
  have i := splitMass n.1
  unfold jointTV initialTV budget
  grind

theorem sharpRows (n : ∀ a ∈ L, allowed a) :
    total base L-total refined L=total allowance L ↔
    ∀ a ∈ L, refined a=base a*shared a.2.2 := by
  induction L with
  | nil => simp only [total,List.not_mem_nil,false_implies,implies_true]; grind
  | cons a tail ih =>
    have m := row (n a (by simp))
    have k : ∀ b ∈ tail, allowed b := by intro b h; exact n b (by simp [h])
    have t := splitMass k
    have v := ih k
    simp only [total,List.forall_mem_cons]
    rw [← v]
    have h : base a-refined a ≤ allowance a := m.2
    have eq : allowance a=base a*(1-shared a.2.2) := rfl
    constructor
    · intro u
      constructor <;> exact le_antisymm (by grind) (by grind)
    · intro u
      grind

theorem sharp (n : compatible L) :
    jointTV L-initialTV L=budget L ↔ ∀ a ∈ L, refined a=base a*shared a.2.2 := by
  rw [← sharpRows n.1]
  unfold jointTV initialTV budget
  grind

theorem commonRow (i : ∀ a ∈ K, a.1=a.2) : shared K=total Prod.fst K := by
  unfold shared
  induction K with
  | nil => rfl
  | cons a tail ih =>
    have t := ih (by intro b h; exact i b (by simp [h]))
    have m : meet a.1 a.2=a.1 := by
      have h := i a (by simp)
      unfold meet
      split <;> grind
    simp only [total,t,m]

theorem noBudget (n : ∀ a ∈ L, allowed a)
    (i : ∀ a ∈ L, ∀ b ∈ a.2.2, b.1=b.2) : budget L=0 := by
  unfold budget
  induction L with
  | nil => rfl
  | cons a tail ih =>
    have t := ih (by intro b h; exact n b (by simp [h])) (by intro b h; exact i b (by simp [h]))
    have h := commonRow (i a (by simp))
    rw [(n a (by simp)).2.2.2.1] at h
    rw [total,t]
    unfold allowance
    rw [h]
    grind

theorem common (n : compatible L) (i : ∀ a ∈ L, ∀ b ∈ a.2.2, b.1=b.2) :
    initialTV L=jointTV L := by
  have t := gain n
  rw [noBudget n.1 i] at t
  exact le_antisymm (by grind) (by grind)

theorem recovery (n : compatible L) (i : initialTV L ≤ 12/25)
    (k : 84/125 ≤ jointTV L) : 24/125 ≤ budget L := by
  have t := gain n
  grind

def parity (R : Type) [Field R] : List (R × R × List (R × R)) :=
  [(1/2,1/2,[(1,0),(0,1)]),(1/2,1/2,[(0,1),(1,0)])]

def unequal (R : Type) [Field R] : List (R × R × List (R × R)) :=
  [(3/4,1/4,[(1/2,1),(1/2,0)]),(1/4,3/4,[(1,1/2),(0,1/2)])]

theorem parityCheck : compatible (parity R) ∧ initialTV (parity R)=0 ∧
    jointTV (parity R)=1 ∧ budget (parity R)=1 := by
  constructor
  · simp [compatible,allowed,valid,parity,total]
    grind
  · simp only [jointTV,initialTV,budget,parity,total,refined,base,allowance,shared,jointMass,meet]
    grind

theorem strict : compatible (unequal R) ∧ initialTV (unequal R)=1/2 ∧
    jointTV (unequal R)=1/2 ∧ budget (unequal R)=1/4 := by
  constructor
  · simp [compatible,allowed,valid,unequal,total]
    grind
  · simp only [jointTV,initialTV,budget,unequal,total,refined,base,allowance,shared,jointMass,meet]
    grind

/-- Scores keep record labels, even when different labels have identical weights. -/
def advantage (S : List X) (P Q t : X → R) := total (fun a => t a*(P a-Q a)) S
def prefer (P Q : X → R) (a : X) := if P a ≤ Q a then (0:R) else 1
def decision (t : X → R) := ∀ a, 0 ≤ t a ∧ t a ≤ 1
def overlap (S : List X) (P Q : X → R) := total (fun a => meet (P a) (Q a)) S

theorem preferValid (P Q : X → R) : decision (prefer P Q) := by
  intro a
  unfold prefer
  split <;> grind

theorem scoreCap (S : List X) (P Q : X → R) {t : X → R} (j : decision t) :
    advantage S P Q t ≤ total P S-overlap S P Q := by
  unfold advantage overlap
  induction S with
  | nil => simp only [total]; grind
  | cons a tail ih =>
    have i := j a
    have w : t a*(P a-Q a) ≤ P a-meet (P a) (Q a) := by
      unfold meet
      split
      · have k := mul_nonneg i.1 (show 0 ≤ Q a-P a by grind)
        grind
      · have k := mul_nonneg (show 0 ≤ 1-t a by grind) (show 0 ≤ P a-Q a by grind)
        grind
    simp only [total]
    grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem scoreBest (S : List X) (P Q : X → R) :
    advantage S P Q (prefer P Q) = total P S-overlap S P Q := by
  unfold advantage overlap
  induction S with
  | nil => simp only [total]; grind
  | cons a tail ih =>
    have w : prefer P Q a*(P a-Q a)=P a-meet (P a) (Q a) := by
      unfold prefer meet
      split <;> grind
    simp only [total,w,ih]
    grind

theorem optimalTV (S : List X) (P Q : X → R) (n : total P S=1) :
    (∀ t, decision t → advantage S P Q t ≤ d) ↔ 1-overlap S P Q ≤ d := by
  constructor
  · intro k
    have t := k _ (preferValid P Q)
    rw [scoreBest,n] at t
    exact t
  · intro k t j
    have a := scoreCap S P Q j
    rw [n] at a
    exact le_trans a k

def firstSupplement (a : R × R × List (R × R)) : R × R :=
  match a.2.2 with
  | [] => (0,0)
  | k::_ => (a.1*k.1,a.2.1*k.2)

omit [DecidableLE R] in
theorem paritySupplement :
    total (fun a => (firstSupplement a).1) (parity R)=1/2 ∧
    total (fun a => (firstSupplement a).2) (parity R)=1/2 := by
  simp only [firstSupplement,parity,total]
  grind

#check ceiling
#print axioms ceiling
#check optimum
#print axioms optimum
#check includes
#print axioms includes
#check approximates
#print axioms approximates
#check inclusion
#print axioms inclusion
#check approximate
#print axioms approximate
#check uncovered
#print axioms uncovered
#check total
#print axioms total
#check valid
#print axioms valid
#check allowed
#print axioms allowed
#check compatible
#print axioms compatible
#check meet
#print axioms meet
#check base
#print axioms base
#check shared
#print axioms shared
#check jointMass
#print axioms jointMass
#check refined
#print axioms refined
#check allowance
#print axioms allowance
#check initialTV
#print axioms initialTV
#check jointTV
#print axioms jointTV
#check budget
#print axioms budget
#check meetL
#print axioms meetL
#check meetR
#print axioms meetR
#check lower
#print axioms lower
#check product
#print axioms product
#check sumUpper
#print axioms sumUpper
#check sumLower
#print axioms sumLower
#check row
#print axioms row
#check splitMass
#print axioms splitMass
#check gain
#print axioms gain
#check sharpRows
#print axioms sharpRows
#check sharp
#print axioms sharp
#check commonRow
#print axioms commonRow
#check noBudget
#print axioms noBudget
#check common
#print axioms common
#check recovery
#print axioms recovery
#check parity
#print axioms parity
#check unequal
#print axioms unequal
#check parityCheck
#print axioms parityCheck
#check strict
#print axioms strict
#check advantage
#print axioms advantage
#check prefer
#print axioms prefer
#check decision
#print axioms decision
#check overlap
#print axioms overlap
#check preferValid
#print axioms preferValid
#check scoreCap
#print axioms scoreCap
#check scoreBest
#print axioms scoreBest
#check optimalTV
#print axioms optimalTV
#check firstSupplement
#print axioms firstSupplement
#check paritySupplement
#print axioms paritySupplement

end CompatibleRecord
