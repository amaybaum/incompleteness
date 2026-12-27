import Close
import Measure
open Lean.Grind Std Lean.Grind.OrderedRing T9 T9Mask Quantum Scope Transport Join
open T9Compile T9Mixed FibreTest Maximal Assembly
namespace Classification
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem classify (arch : Distill.Arch R) (roots : Roots R) (r : R) (hr : r*r=3) (S : Fam R) :
    pass S ↔ below S ord ∨ below S (states r) := by
  have hh : (1/2:R)+(1/2:R)=1 := by
    have e := Field.div_mul_cancel (x:=(1:R)) (show (2:R)≠0 by grind)
    grind
  exact split_class arch roots r _ hr hh (Measure.detect r _ hr hh) S

theorem operational (arch : Distill.Arch R) (roots : Roots R) (r : R) (hr : r*r=3) (S : Fam R) :
    pass S ↔ allPass S := by
  refine ⟨fun k => ?_,restrict S⟩
  have hh : (1/2:R)+(1/2:R)=1 := by
    have e := Field.div_mul_cancel (x:=(1:R)) (show (2:R)≠0 by grind)
    grind
  rcases (classify arch roots r hr S).mp k with o|q
  · exact ordinary S o
  · exact quantum roots r _ hr hh (Measure.detect r _ hr hh) S q

theorem gram_eq (arch : Distill.Arch R) (roots : Roots R) (r : R) (hr : r*r=3) :
    states r = quant := by
  have hh : (1/2:R)+(1/2:R)=1 := by
    have e := Field.div_mul_cancel (x:=(1:R)) (show (2:R)≠0 by grind)
    grind
  exact polyEq arch roots r _ hr hh (Measure.detect r _ hr hh)

theorem maximal_families (arch : Distill.Arch R) (roots : Roots R) (r : R) (hr : r*r=3)
    (A : Fam R → Prop) (weak : ∀ S, A S → pass S) (strong : ∀ S, allPass S → A S)
    (S : Fam R) : isMaximal A S ↔ S = ord ∨ S = states r := by
  have spec (T : Fam R) : A T ↔ below T ord ∨ below T (states r) := by
    rw [← classify arch roots r hr T]
    exact ⟨weak T,fun k => strong T ((operational arch roots r hr T).mp k)⟩
  have oc := (spec ord).mpr (Or.inl fun _ k => k)
  have qc := (spec (states r)).mpr (Or.inr fun _ k => k)
  obtain ⟨⟨w,wo,nq⟩,⟨v,vq,no⟩⟩ := Maximal.distinct (R:=R)
  rw [← gram_eq arch roots r hr] at nq vq
  constructor
  · rintro ⟨hs,h⟩
    rcases (spec S).mp hs with a|b
    · exact Or.inl (funext fun x => propext ⟨a x,h _ oc a x⟩)
    · exact Or.inr (funext fun x => propext ⟨b x,h _ qc b x⟩)
  · rintro (rfl|rfl)
    · refine ⟨oc,?_⟩
      intro T ct ot
      rcases (spec T).mp ct with e|f
      · exact e
      · exact False.elim (nq (f w (ot w wo)))
    · refine ⟨qc,?_⟩
      intro T ct qt
      rcases (spec T).mp ct with e|f
      · exact False.elim (no (e v (qt v vq)))
      · exact f

theorem overlap (arch : Distill.Arch R) (roots : Roots R) (r : R) (hr : r*r=3) :
    ∃ w : Tab R, ord w ∧ states r w := by
  rw [gram_eq arch roots r hr]
  let t := (1/3:R)
  have e : t*3=1 := Field.div_mul_cancel (by grind)
  have a : 3*t*t=t := by have := congrArg (fun z => z*t) e; grind
  have b : 0 ≤ t := by grind
  let w : Tab R := fun i _ => if i=0 then t else 0
  refine ⟨w,⟨?_,?_⟩,?_,?_⟩
  · simp [sigma,sum3,w]; grind
  · intro i j; simp only [w]; split <;> grind
  · simp [sigma,sum3,w]; grind
  · simp [Family.Q,square,cube,lines,sigma,sum3,w,plus3]; grind
end Classification
