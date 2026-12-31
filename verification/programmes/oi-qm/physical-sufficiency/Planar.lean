import Strength

/-!
# Planar directions and their real two-dimensional implementations

The first two Bloch coordinates in the parent development are Z and X.
A real orthogonal matrix with columns (u,v) and (v,-u) acts on this
plane by reflection with parameters (u²-v²,2uv). Both the matrix and
the readout are checked on arbitrary complex kets.
-/
namespace Sequential
namespace Converse
open Std Lean.Grind

variable {K : Type} [CommRing K]

structure Dir (K : Type) [CommRing K] where
  z : K
  x : K
  unit : z*z+x*x=1

def Dir.opp (f : Dir K) : Dir K := ⟨-f.z,-f.x,by have := f.unit; grind⟩

def signal (f : Dir K) (w : Row K) := f.z*(moment w).x + f.x*(moment w).y

/-- The same matrix supplies a binary projective meter and a qubit isometry. -/
def mirror (s : Dir K) : Matrix2 K :=
  ⟨ketR s.z s.x, ketR s.x (-s.z)⟩

def angle (s : Dir K) : Dir K := ⟨s.z*s.z-s.x*s.x, 2*s.z*s.x, by
  have e : (s.z*s.z+s.x*s.x)*(s.z*s.z+s.x*s.x) = 1 := by rw [s.unit]; grind
  grind⟩

theorem mirrorNorm (s : Dir K) (w : Row K) : norm2 (act (mirror s) w) = norm2 w := by
  have h : (s.z*s.z+s.x*s.x)*norm2 w = norm2 w := by rw [s.unit]; grind
  simp only [norm2, act, mirror, ketR, realP, imagP] at h ⊢
  grind

theorem mirrorZ (s : Dir K) (w : Row K) :
    (moment (act (mirror s) w)).x = signal (angle s) w := by
  simp only [signal, moment, act, mirror, ketR, realP, imagP, angle]
  grind

theorem mirrorX (s : Dir K) (w : Row K) :
    (moment (act (mirror s) w)).y =
    (angle s).x*(moment w).x - (angle s).z*(moment w).y := by
  simp only [moment, act, mirror, ketR, realP, imagP, angle]
  grind

def lamp (s : Dir K) : Meter K :=
  ⟨[(mirror s).u], [(mirror s).v], by
    intro w
    have := mirrorNorm s w
    simp only [read, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      mod2, norm2, act] at this ⊢
    grind⟩

theorem lampLaw (s : Dir K) (w : Row K) :
    read (lamp s).plus w - read (lamp s).minus w = signal (angle s) w := by
  rw [← mirrorZ]
  simp only [lamp, read, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    mod2, moment, act]
  grind

/-- Reflection exchanging f and g, including parallel or antipodal inputs. -/
def exchange (f g : Dir K) : Dir K :=
  ⟨f.z*g.z-f.x*g.x, f.z*g.x+f.x*g.z, by
    have h : (f.z*f.z+f.x*f.x)*(g.z*g.z+g.x*g.x) = 1 := by rw [f.unit,g.unit]; grind
    grind⟩

theorem exchangeSymm (f g : Dir K) : exchange f g = exchange g f := by
  unfold exchange
  congr 1 <;> grind

theorem exchangeLaw {s f g : Dir K} (h : angle s = exchange f g) (w : Row K) :
    signal f (act (mirror s) w) = signal g w := by
  have i : (f.z*f.z+f.x*f.x)*signal g w = signal g w := by rw [f.unit]; grind
  unfold signal
  rw [mirrorZ,mirrorX,h]
  simp only [signal,exchange] at i ⊢
  grind

def hadamard [LE K] (r : Setup K) : Matrix2 K :=
  mirror ⟨r.d,r.d,by have := r.hd; grind⟩

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem hadamardLaw (r : Setup K) (w : Row K) :
    norm2 (act (hadamard r) w) = norm2 w ∧
    (moment (act (hadamard r) w)).x = (moment w).y ∧
    (moment (act (hadamard r) w)).y = (moment w).x := by
  unfold hadamard
  refine ⟨mirrorNorm _ _, ?_⟩
  rw [mirrorZ,mirrorX]
  have a : 2*(r.d*r.d)*(moment w).x=(moment w).x := by rw [r.hd]; grind
  have b : 2*(r.d*r.d)*(moment w).y=(moment w).y := by rw [r.hd]; grind
  simp only [signal, angle]
  grind

theorem radial (iv : Inverses K) {a z x : K} (ha : 0 ≤ a) (len : z*z+x*x=a*a) :
    ∃ f : Dir K, a*f.z=z ∧ a*f.x=x := by
  by_cases pos : 0 < a
  · obtain ⟨v,_,va⟩ := iv a pos
    have one : v*v*(z*z+x*x)=1 := by
      rw [len]
      have i : (v*a)*(v*a)=1 := by rw [va]; grind
      grind
    have az : v*a*z=z := by rw [va]; grind
    have ax : v*a*x=x := by rw [va]; grind
    exact ⟨⟨v*z,v*x,by grind⟩, by grind, by grind⟩
  · have za : a = 0 := by grind
    rw [za] at len
    have sz := sq z
    have sx := sq x
    have l := reflect (b:=0) (a:=z) (by grind) (by grind)
    have m := reflect (b:=0) (a:=-z) (by grind) (by grind)
    have n := reflect (b:=0) (a:=x) (by grind) (by grind)
    have p := reflect (b:=0) (a:=-x) (by grind) (by grind)
    exact ⟨⟨1,0,by grind⟩, by grind, by grind⟩

theorem aim (iv : Inverses K) {a z x : K} (len : z*z+x*x=a*a) :
    ∃ f : Dir K, f.z*z+f.x*x=a := by
  have pos (y : K) (hy : 0 ≤ y) (l : z*z+x*x=y*y) :
      ∃ f : Dir K, f.z*z+f.x*x=y := by
    obtain ⟨f,b,c⟩ := radial iv hy l
    refine ⟨f, ?_⟩
    rw [← b,← c]
    have : (f.z*f.z+f.x*f.x)*y=y := by rw [f.unit]; grind
    grind
  by_cases ha : 0 ≤ a
  · exact pos a ha len
  obtain ⟨f,h⟩ := pos (-a) (by grind) (by grind)
  exact ⟨f.opp,by simp only [Dir.opp]; grind⟩

theorem chooseSpin (rt : Roots K) (p : Half K) (r : Setup K) (f : Dir K) :
    ∃ s : Dir K, angle s = f := by
  have eq := f.unit
  have z := sq f.z
  obtain ⟨k,kx,pc⟩ := chooseKnob rt p (a:=f.x) (by grind)
  have circ := circle k
  have abs : k.c*k.c = f.z*f.z := by rw [kx] at circ; grind
  have choose : ∃ m : Knob K, m.a=f.x ∧ m.c=f.z := by
    by_cases h : 0 ≤ f.z
    · have h0 := reflect h (a:=k.c) (by grind)
      have h1 := reflect pc (a:=f.z) (by grind)
      exact ⟨k,kx,by grind⟩
    · have h0 := reflect (b:=-f.z) (by grind) (a:=k.c) (by grind)
      have h1 := reflect pc (a:=-f.z) (by grind)
      have a : (companion k).a=k.a := by simp only [companion,Knob.a]; grind
      have c : (companion k).c= -k.c := by simp only [companion,Knob.c]; grind
      exact ⟨companion k,by grind,by grind⟩
  obtain ⟨m,mx,mz⟩ := choose
  have scale2 (t : K) : 2*(r.d*r.d)*t=t := by rw [r.hd]; grind
  have l := scale2 (m.l*m.l)
  have o := scale2 (m.o*m.o)
  have u := scale2 (m.l*m.o)
  have n := m.eq
  let s : Dir K := ⟨2*r.d*m.l,2*r.d*m.o,by grind⟩
  refine ⟨s,?_⟩
  have a : (angle s).z = f.z := by rw [← mz]; simp only [s,angle,Knob.c]; grind
  have b : (angle s).x = f.x := by rw [← mx]; simp only [s,angle,Knob.a]; grind
  cases e : angle s
  rw [e] at a b
  cases f
  congr 1 <;> grind

end Converse
end Sequential

#print axioms Sequential.Converse.lampLaw
#print axioms Sequential.Converse.exchangeLaw
#print axioms Sequential.Converse.hadamardLaw
#print axioms Sequential.Converse.aim
#print axioms Sequential.Converse.chooseSpin
