import Mixed
/- Use of the T9 compiler at the already proved necessity interface.
   The conclusion uses the historical polynomial definition of quant. -/
open Lean.Grind Std Join Distill Maximal T9 T9Mask T9Circuit T9Compile T9Mixed
namespace FibreTest

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

inductive invited (S : Fam R) : Finish R → Prop where
  | single (w : Tab R) (f : Finish R) (hw : S w) (h : ∀ v ∈ f.supply.labels, v=w) : invited S f
  | mixed {w v : Tab R} (hw : S w) (hv : S v) (ne : w ≠ v)
      (i j : Z) (n m : Nat) (hn : 0<n) (hm : 0<m) : invited S (experiment w v i j n m)

def split (f : Finish R) :=
  InverseTranspose f.supply.layout f.code.out f.code.p.G f.code.p.H

def weight (f : Finish R) :=
  fibre f.supply f.code.out f.code.p.G f.code.p.H f.code.tests

theorem necessary (arch : Distill.Arch R) (S : Fam R) (mass : ∀ w, S w → sigma w=1)
    (pass : ∀ f, invited S f → split f → 0 ≤ weight f) :
    below S ord ∨ below S quant := by
  refine Records.necessity arch S mass ?_ ?_
  · intro w hw
    apply (T9Bridge.pure_iff w).mpr
    intro f hf
    exact pass f (.single w f hw hf) f.global.1
  · apply (T9Mixed.cross_iff S).mpr
    intro w v hw hv ne i j n m hn hm
    exact pass _ (.mixed hw hv ne i j n m hn hm) (experiment w v i j n m).global.1

theorem witness (arch : Distill.Arch R) (S : Fam R) (mass : ∀ w, S w → sigma w=1)
    (badO : ¬ below S ord) (badQ : ¬ below S quant) :
    ∃ f, invited S f ∧ split f ∧ weight f < 0 := by
  classical
  by_cases h : ∃ f, invited S f ∧ split f ∧ weight f < 0
  · exact h
  · exfalso
    apply (necessary arch S mass ?_).elim badO badQ
    intro f a b
    have he : ¬ weight f < 0 := fun t => h ⟨f,a,b,t⟩
    grind

theorem exercised (arch : Distill.Arch R) :
    ∃ S : Fam R, (∀ w, S w → sigma w = 1) ∧
      ∃ f, invited S f ∧ split f ∧ weight f < 0 := by
  obtain ⟨⟨w,hw,hq⟩,⟨v,hv,ho⟩⟩ := Maximal.distinct (R:=R)
  let S : Fam R := fun x => x=w ∨ x=v
  have mass : ∀ x, S x → sigma x = 1 := by
    intro x e
    rcases e with rfl|rfl
    · exact hw.1
    · exact hv.1
  exact ⟨S,mass,witness arch S mass (fun b => ho (b v (.inr rfl))) (fun b => hq (b w (.inl rfl)))⟩

end FibreTest
