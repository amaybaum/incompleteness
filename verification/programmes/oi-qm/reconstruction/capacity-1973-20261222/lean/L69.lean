import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace DirectionalPareto

variable {R S J : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/- Smaller scores are better. A rival must improve one coordinate
   by more than e while worsening none of the other coordinates. -/
def undominated (F : S → Prop) (cost : S → J → R) (e : R) (s : S) :=
  F s ∧ ¬ ∃ t, F t ∧ (∀ j, cost t j ≤ cost s j) ∧ ∃ j, cost t j + e < cost s j

def commonMinimum (F : S → Prop) (cost : S → J → R) (f : J → R) :=
  (∀ s, F s → ∀ j, f j ≤ cost s j) ∧ (∃ t, F t ∧ ∀ j, cost t j=f j)

theorem tolerance {F : S → Prop} {cost : S → J → R} {f : J → R}
    (h : commonMinimum F cost f) (e : R) (s : S) :
    undominated F cost e s ↔ F s ∧ ∀ j, cost s j ≤ f j+e := by
  obtain ⟨bound,t,fit,eq⟩ := h
  constructor
  · rintro ⟨hs,hn⟩
    refine ⟨hs,?_⟩
    intro j
    by_cases k : cost s j ≤ f j + e
    · exact k
    · apply False.elim
      apply hn
      refine ⟨t,fit,fun i => ?_,j,?_⟩
      · rw [eq]
        exact bound s hs i
      · rw [eq]
        grind
  · rintro ⟨hs,close⟩
    refine ⟨hs,?_⟩
    rintro ⟨u,hu,_,j,hj⟩
    have w := bound u hu j
    have v := close j
    grind

theorem exactScores {F : S → Prop} {cost : S → J → R} {f : J → R}
    (h : commonMinimum F cost f) (s : S) :
    undominated F cost 0 s ↔ F s ∧ ∀ j, cost s j = f j := by
  rw [tolerance h]
  constructor
  · rintro ⟨hs,p⟩
    refine ⟨hs,fun j => le_antisymm ?_ (h.1 s hs j)⟩
    have a := p j
    grind
  · rintro ⟨hs,p⟩
    refine ⟨hs,fun j => ?_⟩
    rw [p]
    grind

theorem operational {F : S → Prop} {cost : S → J → R} {f : J → R}
    (h : commonMinimum F cost f) (task : S → Prop)
    (character : ∀ s, F s → ((∀ j, cost s j=f j) ↔ task s)) (s : S) :
    undominated F cost 0 s ↔ F s ∧ task s := by
  rw [exactScores h]
  constructor
  · rintro ⟨hs,p⟩
    exact ⟨hs,(character s hs).mp p⟩
  · rintro ⟨hs,p⟩
    exact ⟨hs,(character s hs).mpr p⟩

/- Concrete assumed score representation of the earlier full-disk
   problem. x,y are the two projections on one chosen reader. -/
def angular (x y d : R) :=
  ∃ m r : R, 0 ≤ m ∧ m*m=((x+y)/2)*((x+y)/2) ∧ 0 ≤ r ∧
    r*r=((x-y)/2-7/25)*((x-y)/2-7/25)+(24/25)*(24/25) ∧ 2*d=m+r

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem angleFloor {x y d : R} (h : angular x y d) :
    12/25 ≤ d ∧ (d=12/25 ↔ x=7/25 ∧ y= -7/25) := by
  obtain ⟨m,r,hm,a,hr,b,c⟩ := h
  have sq := square ((x-y)/2-7/25)
  have floor : 24/25 ≤ r := by
    by_cases p : 0 < 24/25-r
    · have k := mul_pos p (show 0 < 24/25+r by grind)
      grind
    · grind
  refine ⟨by grind,?_⟩
  constructor
  · intro p
    have eq : r=24/25 := le_antisymm (by grind) floor
    have zero : m=0 := le_antisymm (by grind) hm
    rw [eq] at b
    rw [zero] at a
    have j : (x+y)/2=0 := by grind
    have k : (x-y)/2-7/25=0 := by grind
    constructor <;> exact le_antisymm (by grind) (by grind)
  · rintro ⟨rfl,rfl⟩
    have l : m=0 := by grind
    have j : (r-24/25)*(r+24/25)=0 := by grind
    have v : r=24/25 := by
      by_cases u : 0 < r-24/25
      · have k := mul_pos u (show 0 < r+24/25 by grind)
        grind
      · exact le_antisymm (by grind) floor
    grind

def disk (z : R × R) := z.1*z.1+z.2*z.2 ≤ 1
def project (j : Bool) (z : R × R) := (7*z.1 + (if j then 24 else -24)*z.2)/25
def ready (s : (R × R) × (R × R) × (Bool → R)) :=
  disk s.1 ∧ disk s.2.1 ∧ ∀ j, angular (project j s.1) (project j s.2.1) (s.2.2 j)
def fresh (s : (R × R) × (R × R) × (Bool → R)) :=
  (1+s.1.1)/2=1 ∧ (1-s.2.1.1)/2=1
def score (s : (R × R) × (R × R) × (Bool → R)) (j : Bool) := s.2.2 j
def pole : (R × R) × (R × R) × (Bool → R) := ((1,0),(-1,0),fun _ => 12/25)

theorem available : ready (pole (R:=R)) := by
  refine ⟨?_,?_,?_⟩
  · simp only [disk,pole]; grind
  · simp only [disk,pole]; grind
  · intro j
    refine ⟨0,24/25,?_⟩
    cases j <;> simp [project,pole] <;> grind

theorem minimum :
    commonMinimum (ready (R:=R)) score (fun _ => 12/25) := by
  exact ⟨fun _ h j => (angleFloor (h.2.2 j)).1, pole,available,fun _ => rfl⟩

theorem reduced {s : (R × R) × (R × R) × (Bool → R)} (h : ready s) :
    (∀ j, score s j=12/25) ↔
      s.1.1=1 ∧ s.1.2=0 ∧ s.2.1.1= -1 ∧ s.2.1.2=0 := by
  constructor
  · intro p
    have b := (angleFloor (h.2.2 true)).2.mp (p true)
    have c := (angleFloor (h.2.2 false)).2.mp (p false)
    simp [project] at b c
    refine ⟨?_,?_,?_,?_⟩ <;> exact le_antisymm (by grind) (by grind)
  · rintro ⟨a,b,c,d⟩ j
    apply (angleFloor (h.2.2 j)).2.mpr
    cases j <;> simp [project,a,b,c,d] <;> grind

theorem repetition {s : (R × R) × (R × R) × (Bool → R)} (h : ready s) :
    (∀ j, score s j=12/25) ↔ fresh s := by
  rw [reduced h]
  unfold fresh
  obtain ⟨a,b,_⟩ := h
  unfold disk at a b
  constructor
  · grind
  · intro p
    have i : s.1.1=1 := le_antisymm (by grind) (by grind)
    have j : s.2.1.1= -1 := le_antisymm (by grind) (by grind)
    rw [i] at a
    rw [j] at b
    have k := square s.1.2
    have l := square s.2.1.2
    have m : s.1.2*s.1.2=0 := le_antisymm (by grind) k
    have n : s.2.1.2*s.2.1.2=0 := le_antisymm (by grind) l
    grind

theorem paretoRepeat (s : (R × R) × (R × R) × (Bool → R)) :
    undominated ready score 0 s ↔ ready s ∧ fresh s :=
  operational minimum fresh (fun _ h => repetition h) s

/-- If the only feasible option is a center return, no rival exists.
    It has the honest two-direction score, but fails both fresh repeats. -/
def center : (R × R) × (R × R) × (Bool → R) := ((0,0),(0,0),fun _ => 1/2)

theorem blocked :
    ready (center (R:=R)) ∧ ¬fresh (center (R:=R)) ∧
    undominated (fun s => ready s ∧ s=center) score (0:R) center := by
  have c : ready (center (R:=R)) := by
    refine ⟨?_,?_,?_⟩
    · simp only [disk,center]; grind
    · simp only [disk,center]; grind
    · intro j
      refine ⟨0,1,?_⟩
      cases j <;> simp [project,center] <;> grind
  refine ⟨c,?_,⟨c,rfl⟩,?_⟩
  · simp only [fresh,center]; grind
  · rintro ⟨s,⟨_,rfl⟩,_,j,hj⟩
    grind

/-- Only the positive tilt is scored. The untested coordinate of the
    score record is ignored. The same pole remains feasible. -/
def restricted (s : (R × R) × (R × R) × (Bool → R)) :=
  disk s.1 ∧ disk s.2.1 ∧ angular (project true s.1) (project true s.2.1) (s.2.2 true)

def onlyB (s : (R × R) × (R × R) × (Bool → R)) (_ : Unit) := s.2.2 true

def transverse : (R × R) × (R × R) × (Bool → R) :=
  ((0,7/24),(0,-7/24),fun _ => 12/25)

theorem restrictedTie :
    restricted (pole (R:=R)) ∧
    undominated restricted onlyB (0:R) transverse ∧ ¬fresh (transverse (R:=R)) := by
  have a := available (R:=R)
  have p : restricted (pole (R:=R)) := ⟨a.1,a.2.1,a.2.2 true⟩
  have j : commonMinimum (restricted (R:=R)) onlyB (fun _ => 12/25) :=
    ⟨fun _ h _ => (angleFloor h.2.2).1, pole, p, fun _ => rfl⟩
  refine ⟨p,(exactScores j transverse).mpr ⟨?_,fun _ => rfl⟩,?_⟩
  · refine ⟨?_,?_,0,24/25,?_⟩
    · simp only [disk,transverse]; grind
    · simp only [disk,transverse]; grind
    · simp [project,transverse] <;> grind
  · simp only [fresh,transverse]; grind

#check undominated
#print axioms undominated
#check commonMinimum
#print axioms commonMinimum
#check tolerance
#print axioms tolerance
#check exactScores
#print axioms exactScores
#check operational
#print axioms operational
#check angular
#print axioms angular
#check square
#print axioms square
#check angleFloor
#print axioms angleFloor
#check disk
#print axioms disk
#check project
#print axioms project
#check ready
#print axioms ready
#check fresh
#print axioms fresh
#check score
#print axioms score
#check pole
#print axioms pole
#check available
#print axioms available
#check minimum
#print axioms minimum
#check reduced
#print axioms reduced
#check repetition
#print axioms repetition
#check paretoRepeat
#print axioms paretoRepeat
#check center
#print axioms center
#check blocked
#print axioms blocked
#check restricted
#print axioms restricted
#check onlyB
#print axioms onlyB
#check transverse
#print axioms transverse
#check restrictedTie
#print axioms restrictedTie

end DirectionalPareto
