import Wigner
/- Maximality is an inclusion statement. The full two sets have to pass, and
   passing families must pass the six tests. These two bridges are explicit. -/
open Lean.Grind Std Join Family
namespace Maximal
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
abbrev Fam (R : Type) := Tab R → Prop
def below (A B : Fam R) := ∀ w, A w → B w
def isMaximal (C : Fam R → Prop) (S : Fam R) :=
  C S ∧ ∀ T, C T → below S T → below T S
def ord (w : Tab R) := sigma w=1 ∧ O w
def quant (w : Tab R) := sigma w=1 ∧ Q w

theorem distinct :
    (∃ w : Tab R, ord w ∧ ¬quant w) ∧ (∃ v : Tab R, quant v ∧ ¬ord v) := by
  have h : (6:R) ≠ 0 := by grind
  let t : R := 1/6
  have ht : 6*t=1 := by
    have e := Field.div_mul_cancel (x:=(1:R)) h
    unfold t; grind
  have ht2 : 36*t*t = 1 := by have := congrArg (fun u => u*u) ht; grind
  constructor
  · refine ⟨iso 1 0, ?_, ?_⟩
    · constructor
      · simp [sigma,sum3,iso]; grind
      · intro i j; unfold iso; split <;> grind
    · intro hq
      have hh := hq.2.1
      simp [square,sigma,sum3,iso] at hh; grind
  · refine ⟨iso (-2*t) t, ?_, ?_⟩
    · simp only [quant,Q,sigma,sum3,iso,square,cube,lines,plus3]
      simp
      grind
    · intro ho
      have hh := ho.2 0 0
      simp [iso] at hh; grind

def Tests (C : Fam R → Prop) := ∀ S, C S →
  (∀ w, S w → sigma w = 1) ∧ ∃ F, Menu F ∧ below S F

theorem maximal (arch : Trit.Arch R) (C : Fam R → Prop)
    (legal : Tests C) (oc : C ord) (qc : C quant) (S : Fam R) :
    isMaximal C S ↔ S = ord ∨ S = quant := by
  have contain (T : Fam R) (h : C T) : below T ord ∨ below T quant := by
    obtain ⟨norm,F,menu,base⟩ := legal T h
    rcases classification arch menu T base norm with h|h
    · exact .inl fun w hw => ⟨norm w hw,h w hw⟩
    · exact .inr fun w hw => ⟨norm w hw,h w hw⟩
  obtain ⟨⟨w,wo,nq⟩,⟨v,vq,no⟩⟩ := distinct (R:=R)
  constructor
  · rintro ⟨hs,h⟩
    rcases contain S hs with o|q
    · exact .inl (funext fun x => propext ⟨o x,h _ oc o x⟩)
    · exact .inr (funext fun x => propext ⟨q x,h _ qc q x⟩)
  · rintro (rfl|rfl)
    · refine ⟨oc,?_⟩
      intro T ct ot
      rcases contain T ct with h|h
      · exact h
      · exact False.elim (nq (h w (ot w wo)))
    · refine ⟨qc,?_⟩
      intro T ct qt
      rcases contain T ct with h|h
      · exact False.elim (no (h v (qt v vq)))
      · exact h
#print axioms distinct
#print axioms maximal
end Maximal
