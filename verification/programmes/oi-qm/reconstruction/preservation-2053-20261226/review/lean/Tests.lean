import Protocol
import Maximal
/- All-length classification relative to explicit descriptions of a test event.
   The ordinary description is a finite sum of products of weights.
   The operator description is a diagonal value of a matrix branch.
   Necessity uses the six operations of Family.Menu. -/
open Lean.Grind Std Join Quantum Maximal Protocol
namespace Tests
variable {R : Type} [Field R]
inductive Raw (S : Fam R) : R → Prop
  | zero : Raw S 0
  | one : Raw S 1
  | entry (w : Tab R) (hw : S w) (i j : Z) : Raw S (w i j)
  | sum {x y : R} : Raw S x → Raw S y → Raw S (x+y)
  | prod {x y : R} : Raw S x → Raw S y → Raw S (x*y)

abbrev Events (R : Type) := Fam R → R → Prop
def formulas (r : R) (ev : Events R) : Prop :=
  ∀ S p, ev S p → Raw S p ∧
    ∃ (I : Type) (A : Mat R I) (i : I), Branch S r A ∧ p = (A i i).1

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
def passes (ev : Events R) (S : Fam R) : Prop :=
    (∀ w, S w → sigma w=1) ∧ (∀ p, ev S p → 0 ≤ p)

theorem raw_nn {S : Fam R} (o : below S ord) {p : R} (raw : Raw S p) : 0 ≤ p := by
  induction raw with
  | zero => exact le_refl _
  | one => grind
  | entry w hw i j => exact (o w hw).2 i j
  | sum _ _ ih jh => grind
  | prod _ _ ih jh => exact OrderedRing.mul_nonneg ih jh

theorem suffices_for_tests (roots : Factor.Roots R) {r : R} (hr : r*r=3)
    {ev : Events R} (both : formulas r ev) {S : Fam R}
    (h : below S ord ∨ below S quant) : passes ev S := by
  constructor
  · intro w hw
    rcases h with o|q
    · exact (o w hw).1
    · exact (q w hw).1
  intro p hp
  obtain ⟨raw,I,A,i,branch,eq⟩ := both _ _ hp
  rcases h with o|q
  · exact raw_nn o raw
  · rw [eq]
    exact Protocol.nonnegative roots hr q branch i

theorem classification_iff (roots : Factor.Roots R) (arch : Trit.Arch R)
    {r : R} (hr : r*r=3) {ev : Events R} (both : formulas r ev)
    (menu : Maximal.Tests (passes ev)) (S : Fam R) :
    passes ev S ↔ below S ord ∨ below S quant := by
  refine ⟨?_, suffices_for_tests roots hr both⟩
  intro h
  obtain ⟨norm,F,m,b⟩ := menu _ h
  rcases Family.classification arch m S b norm with o|q
  · exact .inl fun w hw => ⟨norm w hw,o w hw⟩
  · exact .inr fun w hw => ⟨norm w hw,q w hw⟩

theorem maximal_iff (roots : Factor.Roots R) (arch : Trit.Arch R)
    {r : R} (hr : r*r=3) {ev : Events R} (both : formulas r ev)
    (menu : Maximal.Tests (passes ev)) (S : Fam R) :
    isMaximal (passes ev) S ↔ S = ord ∨ S = quant :=
  Maximal.maximal arch _ menu
    (suffices_for_tests roots hr both (.inl fun _ h => h))
    (suffices_for_tests roots hr both (.inr fun _ h => h)) S
#print axioms classification_iff
#print axioms maximal_iff
end Tests
