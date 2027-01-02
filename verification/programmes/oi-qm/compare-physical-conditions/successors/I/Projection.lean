import Equivalence
namespace Four
open Lean.Grind
variable {R S E C : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- Coordinate form of the three-dimensional alternative. For each c
    choose an orthonormal basis starting with its recording direction.
    The other unit vectors give sharp states b,d. The question formula
    is Coord.val_e at normalized inputs, cleared of denominators. -/
structure Chart (M : Model R S E C) (o : S) (c : C) where
  X : S → R
  Y : S → R
  Z : S → R
  b : S
  d : S
  bSharp : M.sharp b
  dSharp : M.sharp d
  zero : X o = 0 ∧ Y o = 0 ∧ Z o = 0
  first : X (M.a c) = 1 ∧ Y (M.a c) = 0 ∧ Z (M.a c) = 0
  second : X b = 0 ∧ Y b = 1 ∧ Z b = 0
  third : X d = 0 ∧ Y d = 0 ∧ Z d = 1
  val_e : ∀ a, M.sharp a → ∀ s,
    2*M.read (M.ask a) s = 1+X s*X a+Y s*Y a+Z s*Z a
  val_j : ∀ t, ∃ k l n r : R, ∀ s, M.j c t s = k*X s+l*Y s+n*Z s+r

variable (M : Model R S E C) {o : S}

theorem axes_of_chart {c : C} (B : Chart M o c) : Axes M o c B.b B.d := by
  have x (s : S) : 2*p M c s = 1 + B.X s := by
    have h := B.val_e _ (M.exposed c) s
    rw [B.first.1,B.first.2.1,B.first.2.2] at h
    unfold p
    grind
  have y (s : S) : 2*M.read (M.ask B.b) s = 1 + B.Y s := by
    have h := B.val_e _ B.bSharp s
    rw [B.second.1,B.second.2.1,B.second.2.2] at h
    grind
  have z (s : S) : 2*M.read (M.ask B.d) s = 1 + B.Z s := by
    have h := B.val_e _ B.dSharp s
    rw [B.third.1,B.third.2.1,B.third.2.2] at h
    grind
  have xo := x o
  have yo := y o
  have zo := z o
  rw [B.zero.1] at xo
  rw [B.zero.2.1] at yo
  rw [B.zero.2.2] at zo
  refine ⟨B.bSharp,B.dSharp,?_,?_,?_,?_,?_,?_,?_⟩
  · have h := x B.b
    rw [B.second.1] at h
    grind
  · have h := x B.d
    rw [B.third.1] at h
    grind
  · have h := y (M.a c)
    rw [B.first.2.1] at h
    grind
  · have h := y B.d
    rw [B.third.2.1] at h
    grind
  · have h := z (M.a c)
    rw [B.first.2.2] at h
    grind
  · have h := z B.b
    rw [B.second.2.2] at h
    grind
  · intro t
    obtain ⟨k,l,n,r,h⟩ := B.val_j t
    refine ⟨2*k,2*l,2*n,?_⟩
    intro s
    rw [h s,h o,B.zero.1,B.zero.2.1,B.zero.2.2]
    have hx := x s
    have hy := y s
    have hz := z s
    grind

/-- The two- and three-coordinate alternatives are needed only for
    systems admitting a strong link. No reconstruction conclusion used. -/
def Charts (o : S) : Prop :=
  R4 M → (∃ u v, Plane M u v) ∨ ∀ c, Nonempty (Chart M o c)

theorem certificate (center : Center M o) (coords : Charts M o) :
    (Two M ↔ R4 M ∧ R5 M) ∧ (Small M ↔ R4 M ∧ R5 M) ∧
    (R4 M ∧ R5 M → Together M) := by
  have h : Upstream M o := by
    refine ⟨center,?_⟩
    intro hs
    rcases coords hs with plane|chart
    · exact .inl plane
    · right
      intro c
      obtain ⟨B⟩ := chart c
      exact ⟨B.b,B.d,axes_of_chart M B⟩
  exact ⟨four_preparations M h,single_table M h,construct M h⟩
end Four
#print axioms Four.certificate
