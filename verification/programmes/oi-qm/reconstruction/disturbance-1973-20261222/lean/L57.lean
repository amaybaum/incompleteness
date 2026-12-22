import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- For A+ and A- the conditional B+ rates are (a,b,c,d) and (f,g,h,i)
   on L+, L-, R+, R-. The first probabilities are fixed and interior. -/
namespace ConditionalAccess

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b c d e f g h i l m p q r s t u v w x y z : R}

def prob (x : R) := 0 ≤ x ∧ x ≤ 1
def band (e x : R) := -e ≤ x ∧ x ≤ e
def response (p a f : R) := p*a+(1-p)*f

def joint (p a f : R) := ((p*a,p*(1-a)),((1-p)*f,(1-p)*(1-f)))
def law (P : (R × R) × (R × R)) :=
  0 ≤ P.1.1 ∧ 0 ≤ P.1.2 ∧ 0 ≤ P.2.1 ∧ 0 ≤ P.2.2 ∧
  P.1.1+P.1.2+P.2.1+P.2.2=1

def mix (p : R) (P Q : (R × R) × (R × R)) :=
  ((p*P.1.1+(1-p)*Q.1.1,p*P.1.2+(1-p)*Q.1.2),
   (p*P.2.1+(1-p)*Q.2.1,p*P.2.2+(1-p)*Q.2.2))

def same (a b c d f g h i : R) :=
  450*a+162*b=576*c+36*d ∧ 50*f+338*g=64*h+324*i

theorem identity (a b c d f g h i : R) :
    mix (1/2) (joint (9/10) a f) (joint (81/250) b g) =
    mix (16/25) (joint (9/10) c h) (joint (1/10) d i) ↔ same a b c d f g h i := by
  simp only [joint,mix,Prod.mk.injEq,same]
  grind

theorem normalized (j : prob p) (k : prob a) (n : prob f) : law (joint p a f) := by
  have comp : ∀ x : R, prob x → prob (1-x) := by unfold prob; grind
  simp only [law,joint]
  exact ⟨mul_nonneg j.1 k.1,mul_nonneg j.1 (comp a k).1,
    mul_nonneg (comp p j).1 n.1,mul_nonneg (comp p j).1 (comp f n).1,by grind⟩

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem marginal (p a f : R) :
    (joint p a f).1.1+(joint p a f).1.2=p ∧
    (joint p a f).1.1+(joint p a f).2.1=response p a f := by
  simp only [joint,response]
  grind

def errors (e a b c d f g h i : R) :=
  band e (response (9/10) a f-81/250) ∧ band e (response (81/250) b g-9/10) ∧
  band e (response (9/10) c h-9/10) ∧ band e (response (1/10) d i-1/10)

def within (l r a : R) := prob a ∧ l ≤ a ∧ a ≤ l+r
def window (l r a b c d : R) :=
  within l r a ∧ within l r b ∧ within l r c ∧ within l r d

def possible (r e : R) :=
  ∃ a b c d f g h i l m, same a b c d f g h i ∧ errors e a b c d f g h i ∧
    window l r a b c d ∧ window m r f g h i

def bound (r e : R) :=
  1152/3125-113*r/500 ≤ e ∧ 5184-1828*r ≤ 15760*e ∧ 548-172*r ≤ 1720*e

/-- Only the excess on the -+ cell is needed for this stability bound. -/
theorem stability (k : errors e a b c d f g h i)
    (y : (50*f+338*g-64*h-324*i)/1000 ≤ t) :
    (50*f+64*(1-h)+162*(1-b)+36*d)/1000 ≤ 43*e/50-47/250+t := by
  unfold errors band response at k
  grind

theorem forced (k : errors (47/215) a b c d f g h i)
    (u : same a b c d f g h i)
    (j : prob f) (n : prob h) (s : prob b) (v : prob d) :
    f=0 ∧ h=1 ∧ b=1 ∧ d=0 := by
  have w := stability (t:=0) k (by unfold same at u; grind)
  unfold prob at *
  refine ⟨?_,?_,?_,?_⟩ <;> exact le_antisymm (by grind) (by grind)

theorem eliminate (u : same a b c d f g h i) :
    1000*response (81/250) b g=324*b+648*i+128*h-100*f := by
  unfold same at u
  unfold response
  grind

theorem necessary (p : possible r e) : bound r e := by
  obtain ⟨a,b,c,d,f,g,h,i,l,m,j,k,x,y⟩ := p
  have q := eliminate j
  have n : b-a ≤ r ∧ b-d ≤ r ∧ b ≤ 1 := by unfold window within prob at x; grind
  have v : h-f ≤ r ∧ h-i ≤ r ∧ h ≤ 1 := by unfold window within prob at y; grind
  clear x y j
  unfold errors band at k
  have left := k.1.2
  have lower := k.2.1.1
  have right := k.2.2.2.2
  clear k
  unfold response at *
  unfold bound
  refine ⟨?_,?_,?_⟩ <;> grind

/-- Interpolation parameter t normalized to run from 0 to 1. -/
def lerp (t x y : R) := (1-t)*x+t*y

theorem low (j : 0 ≤ r) (k : r ≤ 388/1075) (n : 1152/3125-113*r/500 ≤ e) :
    possible r e := by
  let t := 1075*r/388
  refine ⟨lerp t (2252/3125) (687/1075),lerp t (2252/3125) 1,
    lerp t (2252/3125) (6369/8600),lerp t (2252/3125) (687/1075),
    lerp t (1377/3125) (386/1075),lerp t (1377/3125) (3106/7267),
    lerp t (1377/3125) (18/25),lerp t (1377/3125) (386/1075),
    lerp t (2252/3125) (687/1075),lerp t (1377/3125) (386/1075),?_,?_,?_,?_⟩
  · unfold same lerp t; grind
  all_goals
    refine ⟨?_,?_,?_,?_⟩ <;> simp only [band,response,within,prob,lerp,t] <;> grind

theorem middle (j : 388/1075 ≤ r) (k : r ≤ 250/387) (n : 5184-1828*r ≤ 15760*e) :
    possible r e := by
  let t := (r-388/1075)/(250/387-388/1075)
  refine ⟨lerp t (687/1075) (1/2),1,
    lerp t (6369/8600) (16093/24768),lerp t (687/1075) (137/387),
    lerp t (386/1075) (137/387),lerp t (3106/7267) (31153/65403),
    lerp t (18/25) 1,lerp t (386/1075) (137/387),
    lerp t (687/1075) (137/387),lerp t (386/1075) (137/387),?_,?_,?_,?_⟩
  · unfold same lerp t; grind
  all_goals
    refine ⟨?_,?_,?_,?_⟩ <;> simp only [band,response,within,prob,lerp,t] <;> grind

theorem high (j : 250/387 ≤ r) (k : r ≤ 1) (n : 548-172*r ≤ 1720*e) :
    possible r e := by
  let t := (r-250/387)/(1-250/387)
  refine ⟨1/2,1,lerp t (16093/24768) (43/64),lerp t (137/387) 0,
    lerp t (137/387) 0,lerp t (31153/65403) (3842/7267),1,137/387,
    lerp t (137/387) 0,lerp t (137/387) 0,?_,?_,?_,?_⟩
  · unfold same lerp t; grind
  all_goals
    refine ⟨?_,?_,?_,?_⟩ <;> simp only [band,response,within,prob,lerp,t] <;> grind

theorem sufficient (j : prob r) (k : bound r e) : possible r e := by
  by_cases n : r ≤ 388/1075
  · exact low j.1 n k.1
  by_cases m : r ≤ 250/387
  · exact middle (by grind) m k.2.1
  · exact high (by grind) j.2 k.2.2

theorem frontier (j : prob r) : possible r e ↔ bound r e := ⟨necessary,sufficient j⟩

theorem halfRange : possible (1/2:R) e ↔ 427/1576 ≤ e := by
  rw [frontier (by unfold prob; grind)]
  unfold bound
  grind

theorem fullRange : possible (1:R) e ↔ 47/215 ≤ e := by
  rw [frontier (by unfold prob; grind)]
  unfold bound
  grind

theorem screening : possible (0:R) e ↔ 1152/3125 ≤ e := by
  rw [frontier (by unfold prob; grind)]
  unfold bound
  grind

theorem signOnly :
    possible 0 e ↔ ∃ a f, prob a ∧ prob f ∧ errors e a a a a f f f f := by
  constructor
  · rintro ⟨a,b,c,d,f,g,h,i,l,m,_,k,x,y⟩
    have v : b=a ∧ c=a ∧ d=a := by
      unfold window within at x
      refine ⟨?_,?_,?_⟩ <;> exact le_antisymm (by grind) (by grind)
    have u : g=f ∧ h=f ∧ i=f := by
      unfold window within at y
      refine ⟨?_,?_,?_⟩ <;> exact le_antisymm (by grind) (by grind)
    rw [v.1,v.2.1,v.2.2,u.1,u.2.1,u.2.2] at k
    exact ⟨a,f,x.1.1,y.1.1,k⟩
  · rintro ⟨a,f,x,y,k⟩
    exact ⟨a,a,a,a,f,f,f,f,a,f,by unfold same; grind,k,
      by unfold window within; grind,by unfold window within; grind⟩

theorem unique (j : errors (1152/3125) a a a a f f f f) :
    a=2252/3125 ∧ f=1377/3125 := by
  unfold errors band response at j
  constructor <;> exact le_antisymm (by grind) (by grind)

theorem optimum : errors (1152/3125:R) (2252/3125) (2252/3125) (2252/3125) (2252/3125)
    (1377/3125) (1377/3125) (1377/3125) (1377/3125) := by
  unfold errors band response
  grind

def disk (x y : R) := x*x+y*y ≤ 1
def first (x : R) := (1+x)/2
def tilted (x y : R) := (1+7*x/25+24*y/25)/2

theorem square (t : R) : 0 ≤ t*t := by
  by_cases h : 0 ≤ t
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem pole (j : disk x y) (k : first x=1) : x=1 ∧ y=0 := by
  unfold disk at j
  unfold first at k
  have h : x=1 := by grind
  rw [h] at j
  have w := square y
  have u : y*y=0 := le_antisymm (by grind) w
  exact ⟨h,by grind⟩

/-- In coordinates along the selected first sign, positivity of one affine
    subevent on the disk suffices. Only four test points enter the proof. -/
def refinement (a b c : R) :=
  ∀ x y, disk x y → 0 ≤ a+b*x+c*y ∧ a+b*x+c*y ≤ first x

theorem affineSign (j : refinement a b c) :
    prob (2*a) ∧ b=a ∧ c=0 := by
  have n := j (-1) 0 (by unfold disk; grind)
  have p := j 1 0 (by unfold disk; grind)
  have q := j 0 1 (by unfold disk; grind)
  unfold first at n p q
  have i : b=a := le_antisymm (by grind) (by grind)
  have k : c*c ≤ 1 := by
    have m := mul_nonneg (show 0 ≤ 1-c by grind) (show 0 ≤ 1+c by grind)
    grind
  have g := square c
  have w := mul_le_mul_of_nonneg_left k g
  have v := j (c*c-1) (-c) (by unfold disk; grind)
  rw [i] at v
  have s := mul_le_mul_of_nonneg_right (show a ≤ 1/2 by grind) g
  have t : c*c=0 := le_antisymm (by grind) g
  exact ⟨by unfold prob; grind,i,by grind⟩

theorem subevent (j : refinement a b c) :
    ∃ q, prob q ∧ ∀ x y, a+b*x+c*y=q*first x := by
  obtain ⟨p,h,k⟩ := affineSign j
  rw [h,k]
  exact ⟨2*a,p,by intro x y; unfold first; grind⟩

theorem repeatTilt (j : disk x y) (k : first x=1)
    (n : disk u v) (m : first (-u)=1) :
    tilted x y=16/25 ∧ tilted u v=9/25 := by
  have a := pole j k
  have b := pole (x:=-u) (y:=v) (by unfold disk at *; grind) m
  unfold tilted
  grind

theorem repeatPrice :
    errors e (16/25) (16/25) (16/25) (16/25) (9/25) (9/25) (9/25) (9/25) ↔
      1404/3125 ≤ e := by
  unfold errors band response
  grind

#check prob
#print axioms prob
#check band
#print axioms band
#check response
#print axioms response
#check joint
#print axioms joint
#check law
#print axioms law
#check mix
#print axioms mix
#check same
#print axioms same
#check identity
#print axioms identity
#check normalized
#print axioms normalized
#check marginal
#print axioms marginal
#check errors
#print axioms errors
#check within
#print axioms within
#check window
#print axioms window
#check possible
#print axioms possible
#check bound
#print axioms bound
#check stability
#print axioms stability
#check forced
#print axioms forced
#check eliminate
#print axioms eliminate
#check necessary
#print axioms necessary
#check lerp
#print axioms lerp
#check low
#print axioms low
#check middle
#print axioms middle
#check high
#print axioms high
#check sufficient
#print axioms sufficient
#check frontier
#print axioms frontier
#check halfRange
#print axioms halfRange
#check fullRange
#print axioms fullRange
#check screening
#print axioms screening
#check signOnly
#print axioms signOnly
#check unique
#print axioms unique
#check optimum
#print axioms optimum
#check disk
#print axioms disk
#check first
#print axioms first
#check tilted
#print axioms tilted
#check square
#print axioms square
#check pole
#print axioms pole
#check refinement
#print axioms refinement
#check affineSign
#print axioms affineSign
#check subevent
#print axioms subevent
#check repeatTilt
#print axioms repeatTilt
#check repeatPrice
#print axioms repeatPrice

end ConditionalAccess
