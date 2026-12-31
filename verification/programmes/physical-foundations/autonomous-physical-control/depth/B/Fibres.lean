import Std

/- Graph supports for arbitrary deterministic public labels f(q) with
   uniform hidden displacement on a subspace D chosen by that label.
   On a binary vector space H=D-perp and D=H-perp. Keep one label fixed.
   The coordinates below are (input q, p+p', q+q', output p'). -/
namespace Fibres

structure Space (V : Type) where
  z : V
  plus : V → V → V
  dot : V → V → Bool
  comm : ∀ x y, plus x y = plus y x
  cancel : ∀ x, plus x x = z
  left : ∀ x y, plus (plus x y) x = y
  sym : ∀ x y, dot x y = dot y x
  null : ∀ x, dot x z = false
  nd : ∀ x, (∀ y, dot x y = false) → x = z
  D : V → Prop
  H : V → Prop
  d : ∀ x, D x ↔ ∀ y, H y → dot x y = false
  h : ∀ x, H x ↔ ∀ y, D y → dot x y = false

structure Node (V : Type) where
  q : V
  d : V
  e : V
  t : V

variable {V J : Type} (s : Space V)
def center (q : V) : Node V := ⟨q,s.z,s.z,s.z⟩

/-- Pair the two displacements from center q in graph coordinates. -/
def fromCenter (q : V) (x y : Node V) : Bool :=
  s.dot (s.plus x.q q) y.d ^^ s.dot x.d (s.plus y.q q) ^^
    s.dot x.e y.t ^^ s.dot x.t y.e

def PlaneAt (q : V) (P : Node V → Prop) : Prop :=
  P (center s q) ∧ ∀ x, P x ↔ ∀ y, P y → fromCenter s q x y = false

def Block (q : V) (x : Node V) : Prop :=
  s.H (s.plus x.q q) ∧ s.D x.d ∧ x.e = s.z

def Slice (f : V → J) (a : J) (x : Node V) : Prop :=
  f x.q = a ∧ s.D x.d ∧ x.e = s.z

def Stable (f : V → J) (a : J) : Prop :=
  ∀ q, f q = a → ∀ v, s.H v → f (s.plus q v) = a

def Covered (f : V → J) (a : J) : Prop :=
  ∀ q, f q = a → ∃ P, PlaneAt s q P ∧ ∀ x, P x → Slice s f a x

theorem zeroD : s.D s.z := (s.d _).mpr (fun y _ => (s.sym _ _).trans (s.null y))
theorem zeroH : s.H s.z := (s.h _).mpr (fun y _ => (s.sym _ _).trans (s.null y))

theorem blockPlane (q : V) : PlaneAt s q (Block s q) := by
  constructor
  · simp [Block,center,s.cancel,zeroD,zeroH]
  intro x
  constructor
  · rintro ⟨hx,dx,ex⟩ y ⟨hy,dy,ey⟩
    have l := (s.h _).mp hx _ dy
    have r := (s.d _).mp dx _ hy
    simp [fromCenter,l,r,ex,ey,s.sym s.z,s.null]
  · intro hx
    refine ⟨(s.h _).mpr ?_,(s.d _).mpr ?_,s.nd _ ?_⟩
    · intro y dy
      have p : Block s q ⟨q,y,s.z,s.z⟩ := by
        simp [Block,s.cancel,zeroH,dy]
      simpa [fromCenter,s.cancel,s.null] using hx _ p
    · intro y hy
      have p : Block s q ⟨s.plus q y,s.z,s.z,s.z⟩ := by
        simp [Block,s.left,hy,zeroD]
      simpa [fromCenter,s.left,s.null] using hx _ p
    · intro y
      have p : Block s q ⟨q,s.z,s.z,y⟩ := by
        simp [Block,s.cancel,zeroD,zeroH]
      simpa [fromCenter,s.cancel,s.null] using hx _ p

theorem blockInside {f : V → J} {a : J} (ok : Stable s f a) {q : V} (hq : f q = a)
    {x : Node V} (hx : Block s q x) : Slice s f a x := by
  have h := ok q hq _ hx.1
  have eq : s.plus q (s.plus x.q q) = x.q := by
    rw [s.comm q (s.plus x.q q),s.comm x.q q,s.left]
  rw [eq] at h
  exact ⟨h,hx.2⟩

/-- Necessity uses only membership in one supported plane through
    each center. Sufficiency exhibits a full block at each center. -/
theorem criterion (f : V → J) (a : J) : Covered s f a ↔ Stable s f a := by
  constructor
  · intro cover q hq v hv
    obtain ⟨P,hP,sub⟩ := cover q hq
    have mem : P (center s (s.plus q v)) := by
      apply (hP.2 _).mpr
      intro y hy
      have h := sub y hy
      have cross := (s.h _).mp hv _ h.2.1
      simp [fromCenter,center,s.left,cross,h.2.2,s.sym s.z,s.null]
    exact (sub _ mem).1
  · intro ok q hq
    exact ⟨Block s q,blockPlane s q,fun _ hx => blockInside s ok hq hx⟩

theorem everyRow {f : V → J} {a : J} {x : Node V} (hx : Slice s f a x) :
    f x.q = a ∧ Block s x.q x := by
  exact ⟨hx.1,by simpa only [s.cancel] using zeroH s,hx.2⟩

/-- Failure gives two visible strings with different labels. At the
    selected label every permitted kick cancels against the difference. -/
theorem witness {f : V → J} {a : J} (no : ¬ Covered s f a) :
    ∃ q v, f q = a ∧ f (s.plus q v) ≠ a ∧ ∀ d, s.D d → s.dot v d = false := by
  rw [criterion] at no
  simp only [Stable,Classical.not_forall] at no
  obtain ⟨q,hq,v,hv,h⟩ := no
  exact ⟨q,v,hq,h,(s.h _).mp hv⟩

#print axioms blockPlane
#print axioms blockInside
#print axioms criterion
#print axioms everyRow
#print axioms witness
end Fibres
