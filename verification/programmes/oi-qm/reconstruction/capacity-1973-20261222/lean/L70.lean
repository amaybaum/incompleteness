import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- On one fixed service the complete accessible record is a sign s
   and a flag k. A separately specified reply may be determined by
   this record. All decision scores are sums of correct masses. -/
namespace RecordAudit

variable {R I : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {C : I → Bool → Bool → R} {p : Bool → I} {x : I} {e : R}

def sum (f : Bool → Bool → R) := f true true + f true false + f false true + f false false
def law (C : I → Bool → Bool → R) :=
  ∀ i, (∀ s k, 0 ≤ C i s k) ∧ sum (C i)=1
def poles (C : I → Bool → Bool → R) (p : Bool → I) :=
  law C ∧ ∀ s k, C (p (!s)) s k=0
def score (C : I → Bool → Bool → R) (d : Bool → Bool → I) :=
  sum (fun s k => C (d s k) s k)
def ceiling (C : I → Bool → Bool → R) (e : R) :=
  ∀ d, score C d ≤ 2 + e
def among (p : Bool → I) (x : I) (d : Bool → Bool → I) :=
  ∀ s k, d s k=p s ∨ d s k=p (!s) ∨ d s k=x
def triple (C : I → Bool → Bool → R) (p : Bool → I) (x : I) (e : R) :=
  ∀ d, among p x d → score C d ≤ 2+e

theorem baseline (h : poles C p) : score C (fun s _ => p s)=2 := by
  have a := (h.1 (p true)).2
  have b := (h.1 (p false)).2
  have u := h.2 true true
  have v := h.2 true false
  have w := h.2 false true
  have z := h.2 false false
  simp only [score, sum, Bool.not_true, Bool.not_false] at *
  grind

def changed (p : Bool → I) (x : I) (s k i j : Bool) :=
  if i=s ∧ j=k then x else p i

theorem separate (h : poles C p) (j : triple C p x e) (s k : Bool) :
    C x s k ≤ C (p s) s k + e := by
  have y := j (changed p x s k) (by
    intro i a
    unfold changed
    split <;> grind)
  have n := baseline h
  cases s <;> cases k <;> simp [score, sum, changed] at y n <;> grind

theorem fromCells (h : poles C p)
    (bound : ∀ i s k, C i s k ≤ C (p s) s k) : ceiling C 0 := by
  intro d
  have n := baseline h
  have a := bound (d true true) true true
  have b := bound (d true false) true false
  have c := bound (d false true) false true
  have g := bound (d false false) false false
  unfold score sum at n ⊢
  grind

theorem allTriples (h : poles C p) :
    ceiling C 0 ↔ ∀ i, triple C p i 0 := by
  constructor
  · exact fun a _ d _ => a d
  · intro j
    apply fromCells h
    intro i s k
    have v := separate h (j i) s k
    grind

theorem criterion (h : poles C p) :
    ceiling C 0 ↔ ∀ i s k, C i s k ≤ C (p s) s k := by
  refine ⟨?_,fromCells h⟩
  intro j i s k
  have v := separate h ((allTriples h).mp j i) s k
  grind

section Excess
variable [DecidableLE R]

def extra (x y : R) := if y ≤ x then 0 else y-x
def excess (C : I → Bool → Bool → R) (p : Bool → I) (x : I) :=
  sum (fun s k => extra (C (p s) s k) (C x s k))
def decideAt (C : I → Bool → Bool → R) (p : Bool → I) (x : I) (s k : Bool) :=
  if C x s k ≤ C (p s) s k then p s else x

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem localChoice (x : I) (s k : Bool) :
    C (decideAt C p x s k) s k = C (p s) s k + extra (C (p s) s k) (C x s k) := by
  unfold decideAt extra
  split <;> grind

theorem optimal (h : poles C p) (x : I) :
    among p x (decideAt C p x) ∧ score C (decideAt C p x)=2+excess C p x := by
  constructor
  · intro s k
    unfold decideAt
    split <;> grind
  · have n := baseline h
    unfold score sum at n
    simp only [score,excess,sum,localChoice]
    grind

theorem largest (h : poles C p) {d : Bool → Bool → I} (j : among p x d) :
    score C d ≤ 2+excess C p x := by
  have comp : ∀ s k, C (d s k) s k ≤ C (decideAt C p x s k) s k := by
    intro s k
    have alts := j s k
    have no := h.2 s k
    have pos := (h.1 (p s)).1 s k
    unfold decideAt
    split <;> grind
  have a := comp true true
  have b := comp true false
  have c := comp false true
  have g := comp false false
  have t := (optimal h x).2
  unfold score sum at t ⊢
  grind

/-- The four cells share one excess budget. For a uniform triple an
    excess of eta in success probability corresponds to e = 3 eta. -/
theorem budget (h : poles C p) :
    triple C p x e ↔ excess C p x ≤ e := by
  constructor
  · intro j
    obtain ⟨a,b⟩ := optimal h x
    have v := j _ a
    grind
  · intro z d hd
    have v := largest h hd
    grind

end Excess

def stable (C : I → Bool → Bool → R) (p : Bool → I) :=
  ∀ s, C (p s) s true=0
def repeats (C : I → Bool → Bool → R) (reply : Bool → Bool → Bool) :=
  ∀ i s k, 0 < C i s k → reply s k=s

/-- Here the flag is the disagreement of the actual second sign. -/
theorem transfer (h : poles C p) (s : stable C p) (k : ceiling C 0) :
    repeats C (fun a b => if b then !a else a) := by
  intro i a b pos
  have f := (criterion h).mp k i a true
  rw [s a] at f
  cases b
  · rfl
  · grind

/-- A paired preparation with the same unsorted transcript law as
    balanced poles is sufficient, even when its partner varies with i. -/
def paired (C : I → Bool → Bool → R) (p : Bool → I) :=
  ∀ i, ∃ j, ∀ s k, C i s k + C j s k = C (p s) s k + C (p (!s)) s k

theorem transferPairs (h : poles C p) (k : paired C p) : ceiling C 0 := by
  apply fromCells h
  intro i s z
  obtain ⟨j,hj⟩ := k i
  have a := hj s z
  have b := (h.1 j).1 s z
  rw [h.2] at a
  grind

/- Four inputs. The first bit marks the poles and the second their
   sign. Both transverse inputs are treated alike by these channels. -/
def anchor (s : Bool) := (true,s)

def firstMass (i : Bool × Bool) (s : Bool) : R :=
  if i.1 then (if i.2=s then 1 else 0) else 1/2

def switch (f : Bool × Bool → Bool) (i : Bool × Bool) (s k : Bool) : R :=
  if k=f i then firstMass i s else 0

theorem signLaw (f : Bool × Bool → Bool) : poles (switch (R:=R) f) anchor := by
  constructor
  · rintro ⟨i,j⟩
    constructor
    · intro s k
      unfold switch firstMass
      split
      · cases i <;> cases j <;> cases s <;> simp <;> grind
      · exact le_refl _
    · unfold sum switch
      cases c : f (i,j) <;> cases i <;> cases j <;> simp [firstMass] <;> grind
  · intro s k
    unfold switch
    split
    · cases s <;> simp [firstMass,anchor]
    · rfl

theorem constantTag (b : Bool) : ceiling (switch (R:=R) (fun _ => b)) 0 := by
  apply fromCells (signLaw _)
  rintro ⟨i,j⟩ s k
  unfold switch firstMass anchor
  by_cases z : k = b <;> cases i <;> cases j <;> cases s <;> simp [z] <;> grind

theorem stableExample :
    poles (switch (R:=R) (fun _ => false)) anchor ∧
    stable (switch (R:=R) (fun _ => false)) anchor ∧
    ceiling (switch (R:=R) (fun _ => false)) 0 ∧
    repeats (switch (R:=R) (fun _ => false)) (fun s k => if k then !s else s) := by
  have h : stable (switch (R:=R) (fun _ => false)) anchor := by
    intro s
    simp [switch]
  exact ⟨signLaw _,h,constantTag _,transfer (signLaw _) h (constantTag _)⟩

theorem flipPasses :
    ceiling (switch (R:=R) (fun _ => true)) 0 ∧
    ¬repeats (switch (R:=R) (fun _ => true)) (fun s _ => !s) := by
  constructor
  · exact constantTag _
  · intro h
    have y := h (anchor true) true true (by simp [switch,firstMass,anchor] <;> grind)
    contradiction

def readWork (s k : Bool) := if k then (false,true) else anchor s

/-- A retained work tag plus the first sign identifies the triple. -/
theorem perfectWork :
    among anchor (false,true) readWork ∧
    score (switch (R:=R) (fun i => !i.1)) readWork = 3 := by
  constructor
  · intro s k
    cases k <;> simp [readWork]
  · simp [score,sum,readWork,switch,firstMass,anchor] <;> grind

theorem workLeaks :
    poles (switch (R:=R) (fun i => !i.1)) anchor ∧
    repeats (switch (R:=R) (fun i => !i.1)) (fun s _ => s) ∧
    ¬ceiling (switch (R:=R) (fun i => !i.1)) 0 := by
  refine ⟨signLaw _,fun _ _ _ _ => rfl,?_⟩
  intro c
  have y := (criterion (signLaw _) ).mp c (false,true) true true
  simp [switch,firstMass,anchor] at y
  grind

def tag (i : Bool × Bool) (s k : Bool) : R :=
  if i.1 then firstMass i s / 2 else if k then 1/2 else 0

theorem tagLaw : poles (tag (R:=R)) anchor := by
  constructor
  · rintro ⟨i,j⟩
    constructor
    · intro s k
      cases i <;> cases j <;> cases s <;> cases k <;> simp [tag,firstMass] <;> grind
    · cases i <;> cases j <;> simp [sum,tag,firstMass] <;> grind
  · intro s k
    cases s <;> simp [tag,firstMass,anchor] <;> grind

theorem compositionFails :
    ceiling (tag (R:=R)) 0 ∧ ¬paired (tag (R:=R)) anchor ∧
    repeats (tag (R:=R)) (fun s _ => s) := by
  refine ⟨fromCells tagLaw ?_,?_,fun _ _ _ _ => rfl⟩
  · rintro ⟨i,j⟩ s k
    cases i <;> cases j <;> cases s <;> cases k <;> simp [tag,firstMass,anchor] <;> grind
  · intro h
    obtain ⟨⟨i,j⟩,g⟩ := h (false,true)
    have a := g true true
    have b := g false true
    cases i <;> cases j <;> simp [tag,firstMass,anchor] at a b <;> grind

#check sum
#print axioms sum
#check law
#print axioms law
#check poles
#print axioms poles
#check score
#print axioms score
#check ceiling
#print axioms ceiling
#check among
#print axioms among
#check triple
#print axioms triple
#check baseline
#print axioms baseline
#check changed
#print axioms changed
#check separate
#print axioms separate
#check fromCells
#print axioms fromCells
#check allTriples
#print axioms allTriples
#check criterion
#print axioms criterion
#check extra
#print axioms extra
#check excess
#print axioms excess
#check decideAt
#print axioms decideAt
#check localChoice
#print axioms localChoice
#check optimal
#print axioms optimal
#check largest
#print axioms largest
#check budget
#print axioms budget
#check stable
#print axioms stable
#check repeats
#print axioms repeats
#check transfer
#print axioms transfer
#check paired
#print axioms paired
#check transferPairs
#print axioms transferPairs
#check anchor
#print axioms anchor
#check firstMass
#print axioms firstMass
#check switch
#print axioms switch
#check signLaw
#print axioms signLaw
#check constantTag
#print axioms constantTag
#check stableExample
#print axioms stableExample
#check flipPasses
#print axioms flipPasses
#check readWork
#print axioms readWork
#check perfectWork
#print axioms perfectWork
#check workLeaks
#print axioms workLeaks
#check tag
#print axioms tag
#check tagLaw
#print axioms tagLaw
#check compositionFails
#print axioms compositionFails

end RecordAudit
