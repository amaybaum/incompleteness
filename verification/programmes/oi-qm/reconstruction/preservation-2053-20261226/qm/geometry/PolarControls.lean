import Polar

/- Sharpness of pairwise feasibility, and limitations of changing
   coverage, completeness, or the identified pairing. -/
namespace PolarControls
open Lean.Grind BinaryRows JointLaw Polar
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

def responses (a b : R) : Table R := ⟨⟨0,a,0,0⟩,⟨0,0,b,0⟩,⟨0,0,0,0⟩⟩

theorem valid_responses {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a+b ≤ 1) :
    (responses a b).Valid := by
  intro s t
  cases s <;> cases t <;>
    simp [responses, Table.eval, Column.eval, sign, Row.Valid] <;> grind

/-- Each permitted pair can have its own output law. This is strictly
    less information than one encoder and a shared two-bit reader. -/
theorem pairwise_iff {q : R} (hq : 4*q = 1) {F : Point R → Point R → Prop}
    (h : ∀ p m, F p m → Positive p ∧ Positive m) : Calibrated q F ↔ Sound F := by
  refine ⟨sound_of_trials hq,?_⟩
  intro bound p m f
  have a := h p m f
  have hv := valid_responses (OrderedRing.mul_nonneg a.1.1 a.2.1)
    (OrderedRing.mul_nonneg a.1.2 a.2.2) (bound p m f)
  obtain ⟨k,hk⟩ := every_valid_table q hq _ hv
  refine ⟨k, (hidden_iff q hq k).mp ?_, ?_, ?_⟩
  · rw [hk]
    exact ⟨rfl,rfl,rfl⟩
  · rw [hk]
    rfl
  · rw [hk]
    rfl

def Axis (p : Point R) : Prop := p.x = 0 ∨ p.y = 0
def Sparse (p m : Point R) : Prop := Square p ∧ Square m ∧ (Axis p ∨ Axis m)

theorem product_unit {x y : R} (hx : 0 ≤ x) (h : x ≤ 1) (k : y ≤ 1) : x*y ≤ 1 := by
  have v := OrderedRing.mul_nonneg hx (show 0 ≤ 1-y by grind)
  grind

theorem sparse_sound : Sound (Sparse (R := R)) := by
  rintro p m ⟨u,v,a⟩
  have x := product_unit u.1.1 u.2.1 v.2.1
  have y := product_unit u.1.2 u.2.2 v.2.2
  unfold Axis at a
  unfold dot
  rcases a with (e|e)|(e|e) <;> rw [e] <;> grind

theorem missing_pairs :
    (∀ p : Point R, Square p → Sparse p ⟨1,0⟩ ∧ Sparse p ⟨0,1⟩) ∧
    (∀ m : Point R, Square m → Sparse ⟨1,0⟩ m ∧ Sparse ⟨0,1⟩ m) ∧
    Square (⟨1,1⟩ : Point R) ∧ ¬dual Square (⟨1,1⟩ : Point R) := by
  have x : Square (⟨1,0⟩ : Point R) := by unfold Square Positive; grind
  have y : Square (⟨0,1⟩ : Point R) := by unfold Square Positive; grind
  have z : Square (⟨1,1⟩ : Point R) := by unfold Square Positive; grind
  refine ⟨fun _ h => ⟨⟨h,x,.inr (.inr rfl)⟩,⟨h,y,.inr (.inl rfl)⟩⟩,
    fun _ h => ⟨⟨x,h,.inl (.inr rfl)⟩,⟨y,h,.inl (.inl rfl)⟩⟩,z,?_⟩
  intro e
  have g := e.2 _ z
  unfold dot at g
  grind

def Triangle (p : Point R) : Prop := Positive p ∧ p.x+p.y ≤ 1

theorem triangle_all {p : Point R} (h : Triangle p) : dual Triangle p := by
  refine ⟨h.1, ?_⟩
  intro m hm
  have x := OrderedRing.mul_nonneg h.1.1 (show 0 ≤ 1-m.x by
    have u := hm.1.2; have v := hm.2; grind)
  have y := OrderedRing.mul_nonneg h.1.2 (show 0 ≤ 1-m.y by
    have u := hm.1.1; have v := hm.2; grind)
  have v := h.2
  unfold dot
  grind

theorem triangle_gap {h : R} (e : h+h = 1) :
    Disk (⟨h,h+h*h⟩ : Point R) ∧ ¬Triangle (⟨h,h+h*h⟩ : Point R) := by
  unfold Disk dot Triangle Positive
  have e₂ : (h+h)*(h+h) = 1 := by rw [e]; grind
  have e₃ : 4*(h+h*h) = 3 := by grind
  have e₄ : (4*(h+h*h)) * (4*(h+h*h)) = 9 := by rw [e₃]; grind
  grind

def Quadrilateral (p : Point R) : Prop := Positive p ∧ p.x ≤ 1 ∧ p.x+2*p.y ≤ 2
def swappedDual (M : Point R → Prop) (p : Point R) : Prop :=
  Positive p ∧ ∀ m, M m → p.x*m.y+p.y*m.x ≤ 1

theorem different_pairing {h : R} (e : h+h = 1) :
    swappedDual (Quadrilateral (R := R)) = Quadrilateral ∧
    Quadrilateral (⟨1,h⟩ : Point R) ∧ ¬Disk (⟨1,h⟩ : Point R) := by
  have f : Quadrilateral (⟨1,h⟩ : Point R) := by unfold Quadrilateral Positive; grind
  refine ⟨?_, f, ?_⟩
  · funext p
    apply propext
    constructor
    · intro s
      have x := s.2 ⟨0,1⟩ (by unfold Quadrilateral Positive; grind)
      have y := s.2 ⟨1,h⟩ f
      have z : p.x*(h+h) = p.x := by rw [e]; grind
      exact ⟨s.1,by grind,by grind⟩
    · intro t
      refine ⟨t.1,?_⟩
      intro m u
      have j := OrderedRing.mul_nonneg t.1.1
        (show 0 ≤ 2-m.x-2*m.y by have := u.2.2; grind)
      have k := OrderedRing.mul_nonneg u.1.1
        (show 0 ≤ 2-p.x-2*p.y by have := t.2.2; grind)
      have l := OrderedRing.mul_nonneg (show 0 ≤ 1-p.x by have := t.2.1; grind)
        (show 0 ≤ 1-m.x by have := u.2.1; grind)
      grind
  · unfold Disk dot
    have z := OrderedRing.mul_pos (show 0 < h by grind) (show 0 < h by grind)
    grind

end PolarControls
