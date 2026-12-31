import Circuit

/-! Exact score region for arbitrary finite qubit Kraus instruments.

Nonnegative square roots and reciprocals of positive scalars are the only
extra scalar existence inputs. No assumption about optimal devices. -/
namespace Sequential
open Std Lean.Grind
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def Roots (K : Type) [CommRing K] [LE K] :=
  ∀ a : K, 0 ≤ a → ∃ b, 0 ≤ b ∧ b*b=a

def Inverses (K : Type) [CommRing K] [LE K] [LT K] :=
  ∀ a : K, 0 < a → ∃ b, 0 ≤ b ∧ b*a=1

theorem segment (inv : Inverses K) {a b x : K} (l : a ≤ x) (h : x ≤ b) :
    ∃ p q : K, 0 ≤ p ∧ 0 ≤ q ∧ p+q=1 ∧ p*a+q*b=x := by
  by_cases pos : 0 < b-a
  · obtain ⟨u, hu, eq⟩ := inv (b-a) pos
    have px := nnMul hu (show 0 ≤ b-x by grind)
    have qx := nnMul hu (show 0 ≤ x-a by grind)
    have t : u*(b-a)*x=x := by rw [eq];grind
    exact ⟨_,_,px,qx,by grind,by grind⟩
  exact ⟨1,0,by grind,by grind,by grind,by grind⟩

theorem chooseKnob (roots : Roots K) (p : Half K) {a : K} (h : a*a ≤ 1) :
    ∃ k : Knob K, k.a=a ∧ 0 ≤ k.c := by
  have b1 : a ≤ 1 := reflect (by grind) (by grind)
  have b2 : -a ≤ 1 := reflect (by grind) (by grind)
  obtain ⟨u, hu, u2⟩ := roots _ (nnMul p.hn (show 0 ≤ 1+a by grind))
  obtain ⟨v, hv, v2⟩ := roots _ (nnMul p.hn (show 0 ≤ 1-a by grind))
  have t := half p a
  have t0 := p.two
  have sum : u*u+v*v=1 := by grind
  have dif : u*u-v*v=a := by grind
  let l := p.h*(u+v)
  let o := p.h*(u-v)
  have m : 2*l=u+v := by unfold l; have := half p (u+v); grind
  have n : 2*o=u-v := by unfold o; have := half p (u-v); grind
  have m2 : (2*l)*(2*l)=(u+v)*(u+v) := by rw [m]
  have n2 : (2*o)*(2*o)=(u-v)*(u-v) := by rw [n]
  have mn : (2*l)*(2*o)=(u+v)*(u-v) := by rw [m,n]
  have uv := nnMul hu hv
  exact ⟨⟨l,o,by grind⟩,by simp only [Knob.a];grind,by simp only [Knob.c];grind⟩

def companion (k : Knob K) : Knob K :=
  ⟨k.o,k.l,by have := k.eq;grind⟩

theorem rateFlip (r : Setup K) (z : K) : rate r (-z) = 1-rate r z := by
  have h := scale r z
  have j := scale r (-z)
  grind

theorem centerBounds {x y : K} (hy : 0 ≤ 4*y-2)
    (h : (4*x-2)*(4*x-2) ≤ (4*y-2)*(4*y-2)) : 1-y ≤ x ∧ x ≤ y := by
  have := reflect hy h
  have := reflect hy (a:=-(4*x-2)) (by grind)
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem maxCross (r : Setup K) (k : Knob K) :
    (4*rate r k.a-2)*(4*rate r k.a-2)+(4*rate r k.c-2)*(4*rate r k.c-2)=2 := by
  rw [scale,scale]
  have e : (2*(r.d*r.d))*(k.a*k.a+k.c*k.c)=1 := by rw [r.hd,circle]; grind
  grind

theorem bothCross (r : Setup K) (p : Half K) (k : Knob K) :
    Experiment K (rate r k.a) (rate r 1) (1-rate r k.c) := by
  have h := circuit r (companion k) p
  have a : (companion k).a = k.a := by simp only [companion, Knob.a];grind
  have c : (companion k).c = -k.c := by simp only [companion, Knob.c];grind
  rwa [a,c,rateFlip] at h

theorem highSame (inv : Inverses K) (r : Setup K) (p : Half K) (k : Knob K)
    {X : K} (l : 1-rate r k.c ≤ X) (h : X ≤ rate r k.c) :
    Experiment K (rate r k.a) (rate r 1) X := by
  obtain ⟨u,v,hu,hv,total,w⟩ := segment inv l h
  have q := Experiment.mix u v hu hv total (bothCross r p k) (circuit r k p)
  have fix (z : K) : u*z+v*z=z := by
    have : (u+v)*z=z := by rw [total];grind
    grind
  rw [fix,fix,w] at q
  exact q

theorem allSame (inv : Inverses K) (r : Setup K) (p : Half K) (k : Knob K)
    {S X : K} (lo : 1-rate r 1 ≤ S) (hi : S ≤ rate r 1)
    (l : 1-rate r k.c ≤ X) (h : X ≤ rate r k.c) :
    Experiment K (rate r k.a) S X := by
  have e := highSame inv r p k l h
  have f := reverseExperiment (highSame inv r p k (X:=1-X) (by grind) (by grind))
  have g : 1-(1-X)=X := by grind
  rw [g] at f
  obtain ⟨u,v,hu,hv,total,w⟩ := segment inv lo hi
  have q := Experiment.mix u v hu hv total f e
  have fix (z : K) : u*z+v*z=z := by
    have : (u+v)*z=z := by rw [total];grind
    grind
  rw [w,fix,fix] at q
  exact q

theorem baseExists (roots : Roots K) (inv : Inverses K) :
    ∃ (_ : Half K) (_ : Setup K), True := by
  obtain ⟨h,hn,h2⟩ := inv 2 (by grind)
  obtain ⟨d,dn,ds⟩ := roots h hn
  have h4 : 4*(h*h)=1 := by
    have hh : (h*2)*(h*2)=1 := by rw [h2]; grind
    grind
  exact ⟨⟨h,hn,by grind⟩,⟨h*h,d,h4,sq h,by grind, dn,0,0,0,by grind,by grind⟩,trivial⟩

theorem tune (r : Setup K) (p : Half K) (roots : Roots K) {B : K}
    (hb : (4*B-2)*(4*B-2) ≤ 2) :
    ∃ k : Knob K, rate r k.a=B ∧ 0 ≤ k.c := by
  have u := OrderedRing.mul_le_mul_of_nonneg_left hb (sq r.d)
  have h := r.hd
  obtain ⟨k,e,c⟩ := chooseKnob roots p (a:=r.d*(4*B-2)) (by grind)
  exact ⟨k,by rw [e,invert],c⟩

/-- Exact region for the finite matrix instrument model, including mixtures.
All scalar constants and circuit choices are constructed in the proof. -/
theorem instrumentIff (roots : Roots K) (inv : Inverses K) (B S X : K) :
    Experiment K B S X ↔
    (4*B-2)*(4*B-2)+(4*X-2)*(4*X-2) ≤ 2 ∧ (4*S-2)*(4*S-2) ≤ 2 := by
  refine ⟨instrumentRegion, ?_⟩
  rintro ⟨h1,h2⟩
  obtain ⟨p,r,_⟩ := baseExists roots inv
  have hx := sq (4*X-2)
  obtain ⟨k,hb,hc⟩ := tune r p roots (B:=B) (by grind)
  have hd := r.hd
  have hn := r.pn
  have hh := scale r 1
  have hs : (4*rate r 1-2)*(4*rate r 1-2)=2 := by rw [hh];grind
  obtain ⟨lo,hi⟩ := centerBounds (x:=S) (y:=rate r 1) (by grind) (by grind)
  have hm := maxCross r k
  rw [hb] at hm
  have ep := nnMul hn hc
  have ek := scale r k.c
  obtain ⟨l,h⟩ := centerBounds (x:=X) (y:=rate r k.c) (by grind) (by grind)
  rw [← hb]
  exact allSame inv r p k lo hi l h

/-- Fixed first score, sharp average limits. The endpoint root may be zero.
The success arguments of Experiment are the raw probabilities, in order
first, second on matching requests, second on crossed requests. -/
theorem averageIff (roots : Roots K) (inv : Inverses K)
    {B C r t : K} (pr : 0 ≤ r) (rr : r*r=2)
    (pt : 0 ≤ t) (tt : t*t=2-(4*B-2)*(4*B-2)) :
    (∃ S X, Experiment K B S X ∧ 2*C=S+X) ↔
    4-r-t ≤ 8*C ∧ 8*C ≤ 4+r+t := by
  constructor
  · rintro ⟨S,X,h,hc⟩
    exact (instrumentBenchmark h hc pr rr pt tt).2
  intro h
  obtain ⟨q,u,_⟩ := baseExists roots inv
  let s := rate u 1
  let x := u.q*(2+t)
  have hs : 4*s-2=r := by
    have p := u.pn
    have z : (2*u.d)*(2*u.d)=2 := by have := u.hd;grind
    have a := reflect pr (a:=2*u.d) (by grind)
    have b := reflect (a:=r) (b:=2*u.d) (by grind) (by grind)
    unfold s
    rw [scale]
    grind
  have hx : 4*x-2=t := by
    have : 4*u.q*(2+t)=2+t := by rw [u.hq];grind
    unfold x
    grind
  have upper : Experiment K B s x := by
    rw [instrumentIff roots inv,hs,hx]
    grind
  have lower := reverseExperiment upper
  obtain ⟨a,b,ha,hb,h1,h2⟩ := segment inv (a:=1-s+(1-x)) (b:=s+x) (x:=2*C)
    (by grind) (by grind)
  have e := Experiment.mix a b ha hb h1 lower upper
  have f : a*B+b*B=B := by
    have : (a+b)*B=B := by rw [h1];grind
    grind
  rw [f] at e
  exact ⟨_,_,e,by grind⟩

end Sequential

#print axioms Sequential.segment
#print axioms Sequential.chooseKnob
#print axioms Sequential.baseExists
#print axioms Sequential.tune
#print axioms Sequential.instrumentIff
#print axioms Sequential.averageIff
