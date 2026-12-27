import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Coordinates along A and an orthogonal unit F. The second probe (c,h)
   sees the two fixed output means (x,y), (u,v) on occupied signs.
   The argument uses a choice between probes on different trials. -/
namespace CommonReturn

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b c d h k m p q r s t u v x y : R}

def disk (x y : R) := x*x+y*y ≤ 1
def allowed (x y u v : R) := disk x y ∧ disk u v
def proj (c h x y : R) := c*x+h*y
def plus (p : R) := (1+p)/2
def later (c h x y u v a : R) :=
  plus a * plus (proj c h x y) + plus (-a) * plus (proj c h u v)
def bound (d z : R) := -d ≤ z ∧ z ≤ d
def test (c h x y u v d : R) :=
  ∀ a b, disk a b → bound d (later c h x y u v a - plus (proj c h a b))
def plane (m k h d : R) :=
  ∀ a b, disk a b → bound d (m+k*a-h*b)
def B (x y u v : R) := test (7/25) (24/25) x y u v (12/25)
def C (x y u v : R) := test (7/25) (-24/25) x y u v (12/25)
def both (x y u v : R) := B x y u v ∧ C x y u v
def poles (x y u v : R) := x=1 ∧ y=0 ∧ u= -1 ∧ v=0
def fresh (x u : R) := plus x=1 ∧ plus (-u)=1
def globalScore (x y u v d : R) := ∀ c h, c*c+h*h=1 → test c h x y u v d

theorem sq (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem unitBand (p : x*x ≤ 1) : bound 1 x := by
  unfold bound
  constructor
  · by_cases q : 0 < -x-1
    · have w := mul_pos q (show 0 < -x+1 by grind)
      grind
    · grind
  · by_cases q : 0 < x-1
    · have w := mul_pos q (show 0 < x+1 by grind)
      grind
    · grind

theorem readout (p : c*c+h*h=1) (q : disk a b) :
    0 ≤ plus (proj c h a b) ∧ plus (proj c h a b) ≤ 1 := by
  have w := sq (c*b-h*a)
  have n := mul_le_mul_of_nonneg_left q (sq c)
  have m := mul_le_mul_of_nonneg_left q (sq h)
  have z := unitBand (x:=c*a+h*b) (by grind)
  unfold bound at z
  unfold plus proj
  grind

theorem score : test c h x y u v d ↔
    plane ((proj c h x y+proj c h u v)/2)
      ((proj c h x y-proj c h u v)/2-c) h (2*d) := by
  constructor <;> intro j a b w <;> have n := j a b w <;>
    simp only [bound,later,plus,proj] at n ⊢ <;> grind

theorem reflect : plane m k (-h) d ↔ plane m k h d := by
  constructor <;> intro j a b w <;>
    have n := j a (-b) (by unfold disk at *; grind) <;> unfold bound at * <;> grind

theorem transverse (j : plane m k h d) : h ≤ d ∧ -h ≤ d ∧ m+h ≤ d ∧ -m+h ≤ d := by
  have i := j 0 1 (by unfold disk; grind)
  have n := j 0 (-1) (by unfold disk; grind)
  unfold bound at i n
  grind

theorem lowerB (j : test (7/25) (24/25) x y u v d) : 12/25 ≤ d := by
  have w := transverse (score.mp j)
  grind

theorem lowerC (j : test (7/25) (-24/25) x y u v d) : 12/25 ≤ d := by
  have w := transverse (score.mp j)
  grind

theorem rigidity : plane m k (24/25) (2*(12/25)) ↔ m=0 ∧ k=0 := by
  constructor
  · intro j
    have n := transverse j
    have f : m=0 := le_antisymm (by grind) (by grind)
    have w := j 1 0 (by unfold disk; grind)
    unfold bound at w
    have z := sq k
    have b := mul_nonneg (show 0 ≤ 1-k by grind) (show 0 ≤ 1+k by grind)
    have t := mul_le_mul_of_nonneg_left (show k*k ≤ 1 by grind) z
    have p := j k (k*k-1) (by unfold disk; grind)
    unfold bound at p
    have g : k*k=0 := le_antisymm (by grind) z
    exact ⟨f,by grind⟩
  · rintro ⟨rfl,rfl⟩ a b w
    have z := sq a
    have t := unitBand (x:=b) (by unfold disk at w; grind)
    unfold bound at *
    grind

theorem optimalB : B x y u v ↔ 7*x+24*y=7 ∧ 7*u+24*v= -7 := by
  unfold B
  rw [score,rigidity]
  unfold proj
  grind

theorem optimalC : C x y u v ↔ 7*x-24*y=7 ∧ 7*u-24*v= -7 := by
  unfold C
  rw [score,show (-24/25:R)= -(24/25) by grind,reflect,rigidity]
  unfold proj
  grind

/- Arbitrary two independent projections identify a planar vector. -/
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem identify (j : c*s ≠ h*r)
    (f : proj c h x y=c*t) (g : proj r s x y=r*t) :
    x=t ∧ y=0 := by
  unfold proj at f g
  have e : (c*s-h*r)*(x-t)=0 := by grind
  have z : (c*s-h*r)*y=0 := by grind
  grind

theorem select : both x y u v ↔ poles x y u v := by
  unfold both poles
  rw [optimalB,optimalC]
  constructor
  · intro j
    refine ⟨?_,?_,?_,?_⟩ <;> exact le_antisymm (by grind) (by grind)
  · grind

theorem fixed (p : disk x y) (j : plus x=1) : x=1 ∧ y=0 := by
  unfold disk at p
  unfold plus at j
  have a : x=1 := by grind
  rw [a] at p
  have q : y*y=0 := le_antisymm (by grind) (sq y)
  exact ⟨a,by grind⟩

theorem equivalence (p : allowed x y u v) : both x y u v ↔ fresh x u := by
  rw [select]
  constructor
  · intro j
    unfold fresh plus
    rw [j.1,j.2.2.1]
    grind
  · intro j
    have i := fixed p.1 j.1
    have n := fixed (x:=-u) (y:=v) (by have w := p.2; unfold disk at w ⊢; grind) j.2
    exact ⟨i.1,i.2,by grind,n.2⟩

theorem transition (j : both x y u v) (c h : R) :
    plus (proj c h x y)=(1+c)/2 ∧ plus (proj c h u v)=(1-c)/2 := by
  obtain ⟨rfl,rfl,rfl,rfl⟩ := select.mp j
  unfold plus proj
  grind

theorem possible : allowed (1:R) 0 (-1) 0 ∧ both (1:R) 0 (-1) 0 :=
  ⟨by unfold allowed disk; grind,select.mpr ⟨rfl,rfl,rfl,rfl⟩⟩

/-- Both individual tests can be passed by different nonrepeatable returns. -/
theorem switched :
    allowed (49/625:R) (168/625) (-49/625) (-168/625) ∧
    allowed (49/625:R) (-168/625) (-49/625) (168/625) ∧
    B (49/625:R) (168/625) (-49/625) (-168/625) ∧
    C (49/625:R) (-168/625) (-49/625) (168/625) ∧
    ¬ C (49/625:R) (168/625) (-49/625) (-168/625) ∧
    ¬ fresh (49/625:R) (-49/625) ∧ plus (49/625:R)=337/625 := by
  rw [optimalB,optimalC,optimalC]
  unfold allowed disk fresh plus
  grind

theorem globalLower (j : globalScore x y u v d) : 1/2 ≤ d := by
  have n := transverse (score.mp (j 0 1 (by grind)))
  grind

theorem center : allowed (0:R) 0 0 0 ∧ globalScore (0:R) 0 0 0 (1/2) ∧
    ¬ fresh (0:R) 0 ∧ ¬ B (0:R) 0 0 0 := by
  refine ⟨by unfold allowed disk; grind,?_,by unfold fresh plus; grind,?_⟩
  · intro c h j a b w
    have z := readout j w
    unfold bound later plus proj
    unfold plus proj at z
    grind
  · rw [optimalB]
    grind

#check disk
#print axioms disk
#check allowed
#print axioms allowed
#check proj
#print axioms proj
#check plus
#print axioms plus
#check later
#print axioms later
#check bound
#print axioms bound
#check test
#print axioms test
#check plane
#print axioms plane
#check B
#print axioms B
#check C
#print axioms C
#check both
#print axioms both
#check poles
#print axioms poles
#check fresh
#print axioms fresh
#check globalScore
#print axioms globalScore
#check sq
#print axioms sq
#check unitBand
#print axioms unitBand
#check readout
#print axioms readout
#check score
#print axioms score
#check reflect
#print axioms reflect
#check transverse
#print axioms transverse
#check lowerB
#print axioms lowerB
#check lowerC
#print axioms lowerC
#check rigidity
#print axioms rigidity
#check optimalB
#print axioms optimalB
#check optimalC
#print axioms optimalC
#check identify
#print axioms identify
#check select
#print axioms select
#check fixed
#print axioms fixed
#check equivalence
#print axioms equivalence
#check transition
#print axioms transition
#check possible
#print axioms possible
#check switched
#print axioms switched
#check globalLower
#print axioms globalLower
#check center
#print axioms center

end CommonReturn
