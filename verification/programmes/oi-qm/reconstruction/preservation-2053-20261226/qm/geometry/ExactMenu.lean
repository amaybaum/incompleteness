import GainMenu
import JointLaw

/- Existential feasibility over actual conditional probabilities. This
   does not assert the availability of that class of encoders or readers. -/
namespace ExactMenu
open Lean.Grind BinaryRows GainBounds MenuBounds GainMenu JointLaw
variable {R : Type} [Field R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

/-- All scores use unconditional biases of the uniform four inputs.
    One reader serves every preparation, including its zero-support rows. -/
def Feasible (q : R) (P : R → R → Prop) (u v : R) : Prop :=
  ∃ k : Bool → Bool → Law R, ∀ a b, P a b → ∃ p : Bool → Bool → Law R,
    Matched p ∧ (table q p).A.left = a ∧ (table q p).B.right = b ∧
    ObservedHidden (compose p k) ∧ (table q (compose p k)).A.left = a*u ∧
    (table q (compose p k)).B.right = b*v

theorem law_iff {q : R} (hq : 4*q = 1) (P : R → R → Prop) (u v : R) :
    Feasible q P u v ↔ Fits P u v := by
  constructor
  · rintro ⟨k,H⟩
    refine ⟨table q k,table_valid q hq k,?_⟩
    intro a b h
    obtain ⟨p,hp,ha,hb,hh,hu,hv⟩ := H a b h
    refine ⟨table q p,table_valid q hq p,(matched_iff q hq p).mpr hp,ha,hb,?_⟩
    rw [actual_composition q hq]
    exact ⟨(hidden_iff q hq _).mpr hh,hu,hv⟩
  · rintro ⟨k,hk,H⟩
    obtain ⟨K,rfl⟩ := every_valid_table q hq k hk
    refine ⟨K,?_⟩
    intro a b h
    obtain ⟨p,hp,m,ha,hb,hh,hu,hv⟩ := H a b h
    obtain ⟨S,rfl⟩ := every_valid_table q hq p hp
    rw [actual_composition q hq] at hh hu hv
    exact ⟨S,(matched_iff q hq _).mp m,ha,hb,(hidden_iff q hq _).mp hh,hu,hv⟩

theorem criterion_all {P : R → R → Prop} {rx ry u v : R}
    (hrx : Greatest (Swap P) rx) (hry : Greatest P ry) (hu : InUnit u) (hv : InUnit v)
    (hP : ∀ a b, P a b → 0 ≤ a ∧ 0 ≤ b) :
    Fits P u v ↔ Criterion rx ry u v := by
  by_cases g : ∃ a b, P a b ∧ 1 < a+b
  · exact menu_iff hrx hry hu hv hP g
  have l : Allows (Swap P) 1 := by
    refine ⟨by unfold InUnit; grind, ?_⟩
    intro b a h
    have n : ¬1 < a+b := fun f => g ⟨a,b,h,f⟩
    grind
  have e := hrx.2 1 l
  have c : Criterion rx ry u v := by
    refine ⟨1,by unfold InUnit; grind,?_,?_⟩
    · have := hu.2
      grind
    · have := hv.2
      grind
  obtain ⟨k,hk,H⟩ := fixed_encoders hrx.1 hry.1 hu hv hP c
  exact ⟨fun _ => c, fun _ => ⟨k,hk,fun a b hab => ⟨_, H a b hab⟩⟩⟩

theorem exact_menu {q rx ry u v : R} {P : R → R → Prop}
    (hq : 4*q = 1) (hrx : Greatest (Swap P) rx) (hry : Greatest P ry)
    (hu : InUnit u) (hv : InUnit v) (hP : ∀ a b, P a b → 0 ≤ a ∧ 0 ≤ b) :
    Feasible q P u v ↔ Criterion rx ry u v := by
  rw [law_iff hq]
  exact criterion_all hrx hry hu hv hP

theorem axes_limit {u v : R} (hu : InUnit u) : Criterion 0 0 u v ↔ u+v ≤ 1 := by
  constructor
  · rintro ⟨t,_,h₁,h₂⟩
    grind
  · intro h
    exact ⟨u,hu,by grind,by grind⟩

theorem one_score {d e r a : R} (h : Within e (1-d)) (hr : InUnit r) (ha : 0 ≤ a) :
    d*a + e*(r*a) ≤ a := by
  unfold Within at h
  unfold InUnit at hr
  have u := OrderedRing.mul_nonneg (show 0 ≤ 1-d-e by grind) hr.1
  have v := OrderedRing.mul_nonneg (show 0 ≤ 1-d by grind) (show 0 ≤ 1-r by grind)
  have w := OrderedRing.mul_nonneg (show 0 ≤ 1-d-e*r by grind) ha
  grind

/-- Even a receiver inspecting BOTH encoded bits cannot improve either
    reference score in this construction. Here it may expose parity. -/
theorem optimal_references {rx ry a b : R} {k : Table R}
    (hx : InUnit rx) (hy : InUnit ry) (ha : 0 ≤ a) (hb : 0 ≤ b) (hk : k.Valid) :
    (through (encode rx ry a b) k).A.left ≤ a ∧
    (through (encode rx ry a b) k).B.right ≤ b := by
  have e := one_score (cross hk).1 hy ha
  have f := one_score (cross hk).2 hx hb
  simp only [through, encode, Column.after]
  grind

end ExactMenu
