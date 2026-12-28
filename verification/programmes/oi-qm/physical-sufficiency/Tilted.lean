import MatrixSignals

/-!
# A real symmetric two-answer instrument

The two matrices are l I ± z Z ± x X with the two signs taken together.
After summing the two outputs, a planar Bloch vector is transformed
by the symmetric matrix with columns (A,D) and (D,C).
-/
namespace Sequential
namespace Converse
open Std Lean.Grind

variable {K : Type} [CommRing K]

structure Tilt (K : Type) [CommRing K] where
  l : K
  z : K
  x : K
  eq : 2*(l*l+z*z+x*x)=1

def Tilt.firstZ (k : Tilt K) := 4*k.l*k.z
def Tilt.firstX (k : Tilt K) := 4*k.l*k.x
def Tilt.A (k : Tilt K) := 2*(k.l*k.l+k.z*k.z-k.x*k.x)
def Tilt.D (k : Tilt K) := 4*k.z*k.x
def Tilt.C (k : Tilt K) := 2*(k.l*k.l-k.z*k.z+k.x*k.x)

def gate (l z x : K) : Matrix2 K :=
  ⟨ketR (l+z) x,ketR x (l-z)⟩

def Tilt.gates (k : Tilt K) : GatePair K :=
  ⟨gate k.l k.z k.x,gate k.l (-k.z) (-k.x),by
    intro w
    have e : 2*(k.l*k.l+k.z*k.z+k.x*k.x)*norm2 w=norm2 w := by rw [k.eq]; grind
    simp only [gate,ketR,act,realP,imagP,norm2] at e ⊢
    grind⟩

theorem Tilt.first (k : Tilt K) (w : Row K) :
    firstSignal k.gates w = linearSignal k.firstZ k.firstX w := by
  simp only [firstSignal,gates,gate,ketR,act,realP,imagP,norm2,linearSignal,moment,
    firstZ,firstX]
  grind

theorem Tilt.last (k : Tilt K) (f : Dir K) (w : Row K) :
    lastSignal k.gates f w =
      linearSignal (f.z*k.A+f.x*k.D) (f.z*k.D+f.x*k.C) w := by
  simp only [lastSignal,gates,gate,ketR,act,realP,imagP,signal,linearSignal,moment,A,D,C]
  grind

theorem Tilt.lengths (k : Tilt K) :
    k.A*k.A+k.D*k.D=1-k.firstX*k.firstX ∧
    k.D*k.D+k.C*k.C=1-k.firstZ*k.firstZ := by
  have h : 2*(k.l*k.l+k.z*k.z+k.x*k.x)*(2*(k.l*k.l+k.z*k.z+k.x*k.x)) = 1 := by
    rw [k.eq]; grind
  simp only [firstZ,firstX,A,D,C]
  grind

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem chooseTilt (rt : Roots K) (iv : Inverses K) (p : Half K)
    {b t : K} (h : b*b+t*t ≤ 1) : ∃ k : Tilt K, k.firstZ=b ∧ k.firstX=t := by
  have pos : 0 ≤ b*b+t*t := by have := sq b; have := sq t; grind
  obtain ⟨a,na,aa⟩ := rt _ pos
  obtain ⟨n,nz,nx⟩ := radial iv na aa.symm
  obtain ⟨m,ma,_⟩ := chooseKnob rt p (a:=a) (by grind)
  have one : (m.o*m.o)*(n.z*n.z+n.x*n.x)=m.o*m.o := by rw [n.unit]; grind
  have eq := m.eq
  let k : Tilt K := ⟨m.l,m.o*n.z,m.o*n.x,by grind⟩
  have u : m.a*n.z=b := by rw [ma,nz]
  have v : m.a*n.x=t := by rw [ma,nx]
  refine ⟨k,?_⟩
  simp only [k,Tilt.firstZ,Tilt.firstX,Knob.a] at u v ⊢
  grind

/-- Two single-Kraus devices and two common projective meters.
The same pair of meter rows is used for both devices. All signs of the
three scores are allowed by the hypotheses. -/
theorem chooseFour (rt : Roots K) (iv : Inverses K) (p : Half K) (r : Setup K)
    {b t a c : K} (small : b*b+t*t ≤ 1) (aa : a*a = 1-t*t) (cc : c*c = 1-b*b) :
    ∃ k l : GatePair K, ∃ s u : Dir K,
      (∀ w, axis (joint p k.device w) = ⟨b,t,0⟩) ∧
      (∀ w, axis (joint p l.device w) = ⟨t,b,0⟩) ∧
      (axis (joint p k.device (lamp s)).swap).x = a ∧
      (axis (joint p l.device (lamp u)).swap).y = a ∧
      (axis (joint p k.device (lamp u)).swap).y = c ∧
      (axis (joint p l.device (lamp s)).swap).x = c := by
  obtain ⟨k,kz,kx⟩ := chooseTilt rt iv p small
  obtain ⟨ad,dc⟩ := k.lengths
  rw [kx,← aa] at ad
  rw [kz,← cc] at dc
  obtain ⟨f,ha⟩ := aim iv ad
  obtain ⟨g,hc⟩ := aim iv dc
  obtain ⟨s,hs⟩ := chooseSpin rt p r f
  obtain ⟨u,hu⟩ := chooseSpin rt p r g
  obtain ⟨v,hv⟩ := chooseSpin rt p r (exchange f g)
  have rev : angle v = exchange g f := hv.trans (exchangeSymm f g)
  refine ⟨k.gates,reorient k.gates r v,s,u,?_,?_,?_,?_,?_,?_⟩
  · rw [← kz,← kx]
    exact axisFirst p k.first
  · rw [← kz,← kx]
    exact axisFirst p (firstTurn r v k.first)
  · rw [axisLast p hs (k.last f)]
    exact ha
  · rw [axisLast p hu (lastTurn r rev (k.last f))]
    exact ha
  · rw [axisLast p hu (k.last g)]
    exact hc
  · rw [axisLast p hs (lastTurn r hv (k.last g))]
    exact hc

end Converse
end Sequential

#print axioms Sequential.Converse.Tilt.first
#print axioms Sequential.Converse.Tilt.last
#print axioms Sequential.Converse.Tilt.lengths
#print axioms Sequential.Converse.chooseTilt
#print axioms Sequential.Converse.chooseFour
