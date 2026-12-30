import Std

/- For signs (r,t) of the chosen pole, relabel each outcome by r,t.
   w is the mass of a secret subexperiment with the specified independent
   product kernel. No normalization or geometric claim is hidden in a type. -/
namespace TwoOutputs
structure Pole where
  pp : Rat
  pm : Rat
  mp : Rat
  mm : Rat
  pos : 0 ≤ mm
  norm : pp+pm+mp+mm=1

def A (p : Pole) := p.pp + p.pm - p.mp - p.mm
def B (p : Pole) := p.pp - p.pm + p.mp - p.mm
def signProduct (p : Pole) := p.pp - p.pm - p.mp + p.mm

theorem identity (p : Pole) : signProduct p = 4*p.mm + A p + B p - 1 := by
  unfold signProduct A B
  have := p.norm
  grind only

theorem joint (p : Pole) (x y : Rat) (ha : A p=x) (hb : B p=y)
    (sum : x+y=1) (wrong : p.mm = 0) :
    p.pp=1/2 ∧ 2*p.pm=x ∧ 2*p.mp=y ∧ signProduct p=0 := by
  have h := p.norm
  unfold A at ha
  unfold B at hb
  unfold signProduct
  grind only

def gap (p q s t : Pole) :=
  (signProduct p + signProduct q + signProduct s + signProduct t)/4

theorem errors (p q s t : Pole) (loss d : Rat)
    (hp : 1-loss ≤ A p+B p) (hq : 1-loss ≤ A q+B q)
    (hs : 1-loss ≤ A s+B s) (ht : 1-loss ≤ A t+B t)
    (hide : gap p q s t ≤ d) :
    p.mm + q.mm + s.mm + t.mm ≤ d + loss := by
  unfold gap at hide
  rw [identity, identity, identity, identity] at hide
  grind only

theorem rigid (p q s t : Pole) (x y : Rat) (sum : x+y=1)
    (m : ∀ r : Pole, r=p ∨ r=q ∨ r=s ∨ r=t → A r=x ∧ B r=y)
    (hide : gap p q s t ≤ 0) :
    ∀ r : Pole, r=p ∨ r=q ∨ r=s ∨ r=t →
      r.pp=1/2 ∧ 2*r.pm=x ∧ 2*r.mp=y ∧ signProduct r=0 := by
  have hp := m p (by simp)
  have hq := m q (by simp)
  have hs := m s (by simp)
  have ht := m t (by simp)
  have z := errors p q s t 0 0 (by grind) (by grind) (by grind) (by grind) hide
  have pn := p.pos
  have qn := q.pos
  have sn := s.pos
  have tn := t.pos
  intro r hr
  exact joint r x y (m r hr).1 (m r hr).2 sum (by grind)

theorem fraction (p q s t : Pole) (x y wp wq ws wt d loss : Rat)
    (hp : 1-loss ≤ A p+B p) (hq : 1-loss ≤ A q+B q)
    (hs : 1-loss ≤ A s+B s) (ht : 1-loss ≤ A t+B t)
    (hide : gap p q s t ≤ d)
    (bp : wp*x*y ≤ 4*p.mm) (bq : wq*x*y ≤ 4*q.mm)
    (bs : ws*x*y ≤ 4*s.mm) (bt : wt*x*y ≤ 4*t.mm) :
    (wp+wq+ws+wt)*x*y ≤ 4*(d+loss) := by
  have h := errors p q s t loss d hp hq hs ht hide
  grind only

#print axioms identity
#print axioms joint
#print axioms errors
#print axioms rigid
#print axioms fraction
end TwoOutputs
