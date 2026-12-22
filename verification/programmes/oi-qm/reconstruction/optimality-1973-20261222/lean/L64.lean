import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A row stores the two diagonal cells (H,M). Its fixed first
   marginal determines both remaining cells. No screening assumption. -/
namespace FifthPreparation

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {e f l m n t w : R} {p q r s a x : R × R}

def cells (b : R) (z : R × R) := ((z.1,b-z.1),(1-b-z.2,z.2))
def ok (b : R) (z : R × R) := 0 ≤ z.1 ∧ z.1 ≤ b ∧ 0 ≤ z.2 ∧ z.2 ≤ 1-b
def second (b : R) (z : R × R) := z.1+1-b-z.2
def fit (e b c : R) (z : R × R) :=
  ok b z ∧ c-e ≤ second b z ∧ second b z ≤ c+e
def mix (b : R) (P Q : (R × R) × (R × R)) :=
  ((b*P.1.1+(1-b)*Q.1.1,b*P.1.2+(1-b)*Q.1.2),
   (b*P.2.1+(1-b)*Q.2.1,b*P.2.2+(1-b)*Q.2.2))

def equalOld (p q r s : R × R) :=
  mix (1/2) (cells (9/10) p) (cells (81/250) q) =
  mix (16/25) (cells (9/10) r) (cells (1/10) s)
def four (e : R) (p q r s : R × R) :=
  fit e (9/10) (81/250) p ∧ fit e (81/250) (9/10) q ∧
  fit e (9/10) (9/10) r ∧ fit e (1/10) (1/10) s ∧ equalOld p q r s
def old (l m n t : R) := 25*(l+m)=32*n+18*t
def Aleft (a s : R × R) := mix (8/9) (cells 1 a) (cells (1/10) s)
def Aright (p r : R × R) := mix (5/9) (cells (9/10) p) (cells (9/10) r)
def Xleft (x s : R × R) := mix (10/11) (cells (49/50) x) (cells (1/10) s)
def Xright (p r : R × R) := mix (1/3) (cells (9/10) p) (cells (9/10) r)
def gapA (a p r s : R × R) := (Aright p r).2.1-(Aleft a s).2.1
def gapX (x p r s : R × R) := (Xleft x s).2.2-(Xright p r).2.2

theorem normalized (b : R) (h : ok b p) :
    let P := cells b p
    0 ≤ P.1.1 ∧ 0 ≤ P.1.2 ∧ 0 ≤ P.2.1 ∧ 0 ≤ P.2.2 ∧
    P.1.1+P.1.2=b ∧ P.1.1+P.2.1=second b p ∧
    P.1.1+P.1.2+P.2.1+P.2.2=1 := by
  simp only [cells,second]
  unfold ok at h
  grind

def first (x z : R) := (1+3*x/5+4*z/5)/2
def solo (x z : R) := (1-3*x/5+4*z/5)/2

theorem calibration :
    first (3/5:R) (4/5)=1 ∧ solo (3/5:R) (4/5)=16/25 ∧
    first (44/125:R) (117/125)=49/50 ∧ solo (44/125:R) (117/125)=961/1250 ∧
    (44/125:R)*(44/125)+(117/125)*(117/125)=1 := by
  unfold first solo
  grind

theorem means :
    ((8*(3/5)+0)/9:R)=(5*(24/25)+4*0)/9 ∧
    ((8*(4/5)-1)/9:R)=(5*(7/25)+4)/9 ∧
    ((10*(44/125)+0)/11:R)=(24/25+2*0)/3 ∧
    ((10*(117/125)-1)/11:R)=(7/25+2)/3 := by grind

theorem oldLaw : equalOld p q r s ↔ old p.1 q.1 r.1 s.1 ∧ old p.2 q.2 r.2 s.2 := by
  simp only [equalOld,old,mix,cells,Prod.mk.injEq]
  grind

theorem addedA : Aleft a s=Aright p r ↔
    8*a.1+s.1=5*p.1+4*r.1 ∧ 8*a.2+s.2=5*p.2+4*r.2 := by
  simp only [Aleft,Aright,mix,cells,Prod.mk.injEq]
  grind

theorem addedX : Xleft x s=Xright p r ↔
    30*x.1+3*s.1=11*p.1+22*r.1 ∧ 30*x.2+3*s.2=11*p.2+22*r.2 := by
  simp only [Xleft,Xright,mix,cells,Prod.mk.injEq]
  grind

theorem aContrast : 9*gapA a p r s=8*a.2+s.2-5*p.2-4*r.2 := by
  simp only [gapA,Aleft,Aright,mix,cells]
  grind

theorem xContrast : 33*gapX x p r s=30*x.2+3*s.2-11*p.2-22*r.2 := by
  simp only [gapX,Xleft,Xright,mix,cells]
  grind

def limits (e l m n t : R) :=
  old l m n t ∧ l ≤ 1/10 ∧ m ≤ 1/10+e ∧ 0 ≤ n ∧ 4/5-e ≤ t

theorem reduce (j : four e p q r s) : limits e p.2 q.2 r.2 s.2 := by
  have i := (oldLaw.mp j.2.2.2.2).2
  refine ⟨i,by have z := j.1.1.2.2.2; grind,?_,j.2.2.1.1.2.2.1,?_⟩
  · have h := j.2.1.1.2.1
    have k := j.2.1.2.1
    unfold second at k
    grind
  · have h := j.2.2.2.1.1.1
    have k := j.2.2.2.1.2.2
    unfold second at k
    grind

theorem floorOld (h : limits e l m n t) : 47/215 ≤ e := by
  unfold limits old at h
  grind

theorem forced (h : limits (47/215) l m n t) :
    l=1/10 ∧ m=1/10+47/215 ∧ n=0 ∧ t=4/5-47/215 := by
  unfold limits old at h
  refine ⟨?_,?_,?_,?_⟩ <;> exact le_antisymm (by grind) (by grind)

theorem oldA (j : four (47/215) p q r s) (k : ok 1 a) :
    gapA a p r s=7/774 := by
  have h := forced (reduce j)
  have g := aContrast (a:=a) (p:=p) (r:=r) (s:=s)
  unfold ok at k
  exact le_antisymm (by grind) (by grind)

theorem oldX (j : four (47/215) p q r s) (k : ok (49/50) x) :
    277/14190 ≤ gapX x p r s := by
  have h := forced (reduce j)
  have g := xContrast (x:=x) (p:=p) (r:=r) (s:=s)
  unfold ok at k
  grind

/-- Corrected elimination for the added A preparation. -/
theorem eliminateA (h : old l m n t) (k : t=5*l+4*n) : 416*t=1040*l+400*m := by
  unfold old at h
  grind

theorem eliminateX (h : old l m n t) (k : 3*t ≤ 11*l+22*n) :
    246*t ≤ 451*l+275*m := by
  unfold old at h
  grind

theorem requireA (j : ok 1 a) (g : gapA a p r s=0) : s.2=5*p.2+4*r.2 := by
  have h := aContrast (a:=a) (p:=p) (r:=r) (s:=s)
  unfold ok at j
  exact le_antisymm (by grind) (by grind)

theorem requireX (j : ok (49/50) x) (g : gapX x p r s=0) : 3*s.2 ≤ 11*p.2+22*r.2 := by
  have h := xContrast (x:=x) (p:=p) (r:=r) (s:=s)
  unfold ok at j
  grind

theorem priceA (i : four e p q r s) (j : ok 1 a) (g : gapA a p r s=0) :
    59/255 ≤ e := by
  have h := reduce i
  have f := eliminateA h.1 (requireA j g)
  unfold limits at h
  grind

theorem priceX (i : four e p q r s) (j : ok (49/50) x) (g : gapX x p r s=0) :
    621/2605 ≤ e := by
  have h := reduce i
  have f := eliminateX h.1 (requireX j g)
  unfold limits at h
  grind

theorem priceBoth (i : four e p q r s) (j : ok 1 a) (g : gapA a p r s=0)
    (k : ok (49/50) x) (f : gapX x p r s=0) : 3439/13580 ≤ e := by
  have h := reduce i
  have z := requireA j g
  have w := requireX k f
  unfold limits old at h
  grind

def extraA : R × R := (747/1280,0)
def extraX : R × R := (1947/3200,0)
def row1 (l : R) : R × R := (9/20,l)
def row2 (m : R) : R × R := (81/250,m)
def row3 (n : R) : R × R := (387/640,n)
def row4 (t : R) : R × R := (0,t)

theorem extras (h : 47/215 ≤ e) :
    fit e 1 (16/25) extraA ∧ fit e (49/50) (961/1250) extraX := by
  simp only [fit,ok,second,extraA,extraX]
  grind

theorem witnessOld (h : 47/215 ≤ f) (w : f ≤ 621/2605) (k : f ≤ e) :
    four e (row1 (1/10)) (row2 (1/10+f))
      (row3 ((215*f-47)/160)) (row4 (4/5-f)) := by
  unfold four
  rw [oldLaw]
  refine ⟨?_,?_,?_,?_,?_⟩ <;>
    simp only [fit,ok,second,old,row1,row2,row3,row4] <;> grind

theorem leastGaps : ∃ p q r s a x : R × R,
    four (47/215) p q r s ∧ fit (47/215) 1 (16/25) a ∧
    fit (47/215) (49/50) (961/1250) x ∧
    gapA a p r s=7/774 ∧ gapX x p r s=277/14190 ∧
    (Aleft a s).1=(Aright p r).1 ∧ (Xleft x s).1=(Xright p r).1 := by
  have h := witnessOld (f:=(47/215:R)) (e:=47/215) (by grind) (by grind) (by grind)
  have z := extras (e:=(47/215:R)) (by grind)
  refine ⟨_,_,_,_,_,_,h,z.1,z.2,oldA h z.1.1,?_,?_,?_⟩ <;>
    simp only [gapX,Aleft,Aright,Xleft,Xright,mix,cells,row1,row3,row4,extraA,extraX,Prod.mk.injEq] <;> grind

def solvesA (e : R) (p r s a : R × R) :=
  fit e 1 (16/25) a ∧ Aleft a s=Aright p r
def solvesX (e : R) (p r s x : R × R) :=
  fit e (49/50) (961/1250) x ∧ Xleft x s=Xright p r

theorem sharpA : (∃ p q r s a, four e p q r s ∧ solvesA e p r s a) ↔ 59/255 ≤ e := by
  constructor
  · rintro ⟨p,q,r,s,a,i,j⟩
    exact priceA i j.1.1 (by unfold gapA; rw [j.2]; grind)
  · intro k
    have i := witnessOld (f:=(59/255:R)) (by grind) (by grind) k
    refine ⟨_,_,_,_,extraA,i,(extras (show 47/215 ≤ e by grind)).1,?_⟩
    rw [addedA]
    simp only [extraA,row1,row3,row4]
    grind

theorem sharpX : (∃ p q r s x, four e p q r s ∧ solvesX e p r s x) ↔ 621/2605 ≤ e := by
  constructor
  · rintro ⟨p,q,r,s,x,i,j⟩
    exact priceX i j.1.1 (by unfold gapX; rw [j.2]; grind)
  · intro k
    have i := witnessOld (f:=(621/2605:R)) (by grind) (by grind) k
    refine ⟨_,_,_,_,extraX,i,(extras (show 47/215 ≤ e by grind)).2,?_⟩
    rw [addedX]
    simp only [extraX,row1,row3,row4]
    grind

theorem jointRows (k : 3439/13580 ≤ e) (j : t=4/5-3439/13580) :
    four e (row1 (5*t/33)) (row2 (1/10+3439/13580)) (row3 (2*t/33)) (row4 t) := by
  unfold four
  rw [oldLaw]
  refine ⟨?_,?_,?_,?_,?_⟩ <;>
    simp only [fit,ok,second,old,row1,row2,row3,row4] <;> grind

theorem sharpBoth : (∃ p q r s a x,
    four e p q r s ∧ solvesA e p r s a ∧ solvesX e p r s x) ↔ 3439/13580 ≤ e := by
  constructor
  · rintro ⟨p,q,r,s,a,x,i,j,k⟩
    exact priceBoth i j.1.1 (by unfold gapA; rw [j.2]; grind)
      k.1.1 (by unfold gapX; rw [k.2]; grind)
  · intro k
    have i := jointRows k rfl
    have g := extras (e:=e) (by grind)
    refine ⟨_,_,_,_,_,_,i,⟨g.1,?_⟩,⟨g.2,?_⟩⟩
    · rw [addedA]
      simp only [extraA,row1,row3,row4]
      grind
    · rw [addedX]
      simp only [extraX,row1,row3,row4]
      grind

#check cells
#print axioms cells
#check ok
#print axioms ok
#check second
#print axioms second
#check fit
#print axioms fit
#check mix
#print axioms mix
#check equalOld
#print axioms equalOld
#check four
#print axioms four
#check old
#print axioms old
#check Aleft
#print axioms Aleft
#check Aright
#print axioms Aright
#check Xleft
#print axioms Xleft
#check Xright
#print axioms Xright
#check gapA
#print axioms gapA
#check gapX
#print axioms gapX
#check normalized
#print axioms normalized
#check first
#print axioms first
#check solo
#print axioms solo
#check calibration
#print axioms calibration
#check means
#print axioms means
#check oldLaw
#print axioms oldLaw
#check addedA
#print axioms addedA
#check addedX
#print axioms addedX
#check aContrast
#print axioms aContrast
#check xContrast
#print axioms xContrast
#check limits
#print axioms limits
#check reduce
#print axioms reduce
#check floorOld
#print axioms floorOld
#check forced
#print axioms forced
#check oldA
#print axioms oldA
#check oldX
#print axioms oldX
#check eliminateA
#print axioms eliminateA
#check eliminateX
#print axioms eliminateX
#check requireA
#print axioms requireA
#check requireX
#print axioms requireX
#check priceA
#print axioms priceA
#check priceX
#print axioms priceX
#check priceBoth
#print axioms priceBoth
#check extraA
#print axioms extraA
#check extraX
#print axioms extraX
#check row1
#print axioms row1
#check row2
#print axioms row2
#check row3
#print axioms row3
#check row4
#print axioms row4
#check extras
#print axioms extras
#check witnessOld
#print axioms witnessOld
#check leastGaps
#print axioms leastGaps
#check solvesA
#print axioms solvesA
#check solvesX
#print axioms solvesX
#check sharpA
#print axioms sharpA
#check sharpX
#print axioms sharpX
#check jointRows
#print axioms jointRows
#check sharpBoth
#print axioms sharpBoth

end FifthPreparation
